import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smart_home/core/common/app/pwms_provider.dart';
import 'package:smart_home/core/services/injection_container.dart';
import 'package:smart_home/core/utils/core_utils.dart';
import 'package:smart_home/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:smart_home/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:smart_home/features/dashboard/presentation/cubit/websocket_cubit.dart';
import 'package:smart_home/features/fan/presentation/widget/custom_fan_card.dart';
import 'package:wifi_iot/wifi_iot.dart';

class FanView extends StatefulWidget {
  const FanView({super.key});

  @override
  State<FanView> createState() => _FanViewState();
}

class _FanViewState extends State<FanView> {


  List<dynamic> pwmsData = [];

  late SharedPreferences prefs;
  String? access;
  String? refresh;
  String? localWifi;
  String? connectedWifi;

  late AnimationController _controller;
  bool isSpinning = false; // To track fan state

  void updateSpeed({required String pwmKey, required int value}) {
    Provider.of<PwmsProvider>(context, listen: false).updatePwm(pwmKey, value);
  }

  Future<void> updateFanSpeed({
    required String pwmKey,
    required int value,
  }) async {
    final data = jsonEncode({pwmKey: value});

    if (connectedWifi != null && connectedWifi == localWifi) {
      updateSpeed(pwmKey: pwmKey, value: value);
      await context.read<AuthCubit>().updatePwm(
        pinKey: pwmKey,
        newValue: value,
      );
    } else {
      context.read<WebSocketCubit>().sendMessage(data);
      updateSpeed(pwmKey: pwmKey, value: value);
    }
  }

  @override
  void initState() {
    prefs = sl<SharedPreferences>();
    access = prefs.getString(kAccessKey);
    refresh = prefs.getString(kRefreshKey);
    localWifi = prefs.getString(KLocalWifi) ?? '';

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      connectedWifi = await WiFiForIoTPlugin.getSSID();
      await Provider.of<PwmsProvider>(context, listen: false).initPrefs();
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              Text(
                'Control Fan',
                style: GoogleFonts.bebasNeue(
                  fontSize: 33,
                  fontWeight: FontWeight.w500,
                  color: Colors.black,
                ),
                overflow: TextOverflow.ellipsis,
                textScaler: const TextScaler.linear(1.2),
              ),

              const SizedBox(height: 20),

              // fan control
              BlocConsumer<AuthCubit, AuthState>(
                listener: (context, state) {
                  if (state is Error) {
                    CoreUtils.showSnackBar(
                      context: context,
                      message: state.message,
                      statusCode: state.statusCode,
                      backgroundColor: Colors.red,
                    );
                  }
                  if (state is PwmUpdated) {
                    // final pinKey = state.pinKey;
                    // final newValue = state.value;
                    // Provider.of<PwmsProvider>(
                    //   context,
                    //   listen: false,
                    // ).updatePwm(pinKey, newValue);
                  }
                  if (state is UserFetched) {
                    Provider.of<PwmsProvider>(
                      context,
                      listen: false,
                    ).initPrefs();
                  }
                },
                builder: (context, state) {
                  return Consumer<PwmsProvider>(
                    builder: (context, pwms, child) {
                      pwmsData =
                          pwms.pwmsModel?.pwms.entries.map((entry) {
                            return {'key': entry.key, 'value': entry.value};
                          }).toList() ??
                          [];

                      if (pwmsData.isEmpty) {
                        return const Center(child: CircularProgressIndicator());
                      }

                      return Expanded(
                        child: GridView.builder(
                          physics: const BouncingScrollPhysics(),
                          shrinkWrap: true,
                          itemCount: pwmsData.length,
                          gridDelegate:
                              const SliverGridDelegateWithMaxCrossAxisExtent(
                                maxCrossAxisExtent: 200, // Max width per item
                                childAspectRatio: 1, // Square items
                                crossAxisSpacing: 20, // Spacing between columns
                                mainAxisSpacing: 20, // Spacing between rows
                              ),
                          itemBuilder: (context, index) {
                            final pwm = pwmsData[index];
                            final pwmKey = pwm['key'].toString();
                            final pwmValue = int.parse(pwm['value'].toString());
                            return CustomFanCard(
                              updateSpeed:
                                  (key, value) =>
                                      updateFanSpeed(pwmKey: key, value: value),
                              index: index,
                              pwmKey: pwmKey,
                              pwmValue: pwmValue,
                            );
                          },
                        ),
                      );
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
