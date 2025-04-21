import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:liquid_pull_to_refresh/liquid_pull_to_refresh.dart';
import 'package:provider/provider.dart';
import 'package:smart_home/core/common/app/pins_provider.dart';
import 'package:smart_home/core/common/app/switch_subtitle_provider.dart';
import 'package:smart_home/core/common/app/switch_title_provider.dart';
import 'package:smart_home/core/resources/colors.dart';
import 'package:smart_home/features/auth/data/models/login_user_model.dart';
import 'package:smart_home/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:smart_home/features/dashboard/presentation/cubit/websocket_cubit.dart';
import 'package:smart_home/features/home/presentation/widgets/custom_cart.dart';

class AllSwitchTab extends StatefulWidget {
  const AllSwitchTab({
    required this.access,
    required this.refresh,
    required this.localWifiName,
    required this.user,
    required this.apiKey,
    required this.connectedWifi,
    super.key,
  });

  final String access;
  final String refresh;
  final String localWifiName;
  final String apiKey;
  final String connectedWifi;
  final LocalUserModel user;

  @override
  State<AllSwitchTab> createState() => _AllSwitchTabState();
}

class _AllSwitchTabState extends State<AllSwitchTab> {
  Future<void> _refreshDevices(String access, String refresh) async {
    await context.read<AuthCubit>().getUser(access: access, refresh: refresh);
  }

  void updateLocalWifiName(
    BuildContext context,
    String apiKey,
    String localWifiName,
    String newWifiName,
  ) {
    if (localWifiName != newWifiName && newWifiName.isNotEmpty) {
      context.read<AuthCubit>().addDevice(
        apiKey: apiKey.toString(),
        homeWifiSsid: newWifiName,
      );
    }
  }

  Future<void> updatePin(
    BuildContext context,
    String pinKey,
    bool newValue,
  ) async {
    final data = jsonEncode({pinKey: !newValue});

    if (widget.connectedWifi != null &&
        widget.connectedWifi == widget.localWifiName) {
      await context.read<AuthCubit>().updatePin(
        pinKey: pinKey,
        newValue: !newValue,
      );
    } else {
      context.read<WebSocketCubit>().sendMessage(data);
      Provider.of<PinsProvider>(
        context,
        listen: false,
      ).updatePin(pinKey, !newValue);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer3<PinsProvider, SwitchTitleProvider, SwitchSubtitleProvider>(
      builder: (context, pinsProvider, titleProvider, subtitleProvider, child) {
        final pinsData = pinsProvider.pinsModel?.pins.entries.toList() ?? [];
        final titles = titleProvider.switchTitlesModel.toMap().toList();
        final subtitles =
            subtitleProvider.switchSubtitlesModel.toMap().toList();

        if (titles.isEmpty || subtitles.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: LiquidPullToRefresh(
            color: Colours.primaryColor,
            onRefresh:
                () => _refreshDevices(
                  widget.access.toString(),
                  widget.refresh.toString(),
                ),
            child: GridView.builder(
              physics: const BouncingScrollPhysics(),
              itemCount: pinsData.length,
              gridDelegate:  const SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: 200,
                childAspectRatio: 1,
                crossAxisSpacing: 20,
                mainAxisSpacing: 20,
              ),
              itemBuilder: (context, index) {
                final entry = pinsData[index];
                final pinKey = entry.key;
                final pinValue = entry.value;
                final title = titles[index];
                final subtitle = subtitles[index];

                return Selector<PinsProvider, bool>(
                  selector:
                      (_, provider) =>
                          provider.pinsModel?.pins[pinKey] ?? false,
                  builder: (context, currentValue, child) {
                    return InkWell(
                      onTap: () {
                        HapticFeedback.mediumImpact();
                        final apiKey = widget.apiKey ?? '';
                        updatePin(context, pinKey, currentValue);
                        updateLocalWifiName(
                          context,
                          apiKey,
                          widget.user.local_wifi,
                          widget.localWifiName.toString(),
                        );
                      },
                      child: CustomCart(
                        index: index,
                        pinKey: pinKey,
                        pinValue: currentValue,
                        title: title.toString(),
                        subtitle: subtitle.toString(),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        );
      },
    );
  }
}
