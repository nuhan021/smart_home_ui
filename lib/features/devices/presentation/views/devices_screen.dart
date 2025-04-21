import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:provider/provider.dart';
import 'package:smart_home/core/common/app/user_provider.dart';
import 'package:smart_home/core/common/widgets/custom_loading_indicator.dart';
import 'package:smart_home/core/common/widgets/rounded_rectangular_button.dart';
import 'package:smart_home/core/resources/colors.dart';
import 'package:smart_home/core/resources/media_res.dart';
import 'package:smart_home/core/services/injection_container.dart';
import 'package:smart_home/core/utils/constants.dart';
import 'package:smart_home/core/utils/core_utils.dart';
import 'package:smart_home/features/auth/presentation/widgets/i_form_field.dart';
import 'package:smart_home/features/devices/presentation/cubit/send_wifi_cubit.dart';
import 'package:wifi_iot/wifi_iot.dart';

class DevicesScreen extends StatefulWidget {
  const DevicesScreen({super.key});

  @override
  State<DevicesScreen> createState() => _DevicesState();
}

class _DevicesState extends State<DevicesScreen> {
  List<WifiNetwork> _networks = [];
  String _currentSsid = 'No Wi-Fi found';
  final String _deviceName = Constants.deviceName;
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    super.dispose();
    _passwordController.dispose();
  }

  @override
  void initState() {
    super.initState();
    _getCurrentWifi();
    _scanForWifi();
  }

  Future<void> _checkWifiPermission() async {
    final status = await Permission.location.status;

    if (status.isDenied) {
      if (await Permission.location.request().isGranted) {
        await _getCurrentWifi();
        await _scanForWifi();
      } else {
        _openAppSettingsDialog();
      }
    } else if (status.isPermanentlyDenied) {
      _openAppSettingsDialog();
    } else {
      await _getCurrentWifi();
      await _scanForWifi();
    }
  }

  void _openAppSettingsDialog() {
    showDialog(
      context: context,
      builder:
          (_) => AlertDialog(
            title: const Text('Need Location Permission'),
            content: const Text(
              'Please grant location permission from app setting',
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.of(context, rootNavigator: true).pop();
                  openAppSettings();
                },
                child: const Text('Open Setting'),
              ),
            ],
          ),
    );
  }

  Future<void> _getCurrentWifi() async {
    String? ssid = await WiFiForIoTPlugin.getSSID();
    setState(() {
      _currentSsid = ssid ?? 'Not Connected';
    });
  }

  Future<void> _scanForWifi() async {
    List<WifiNetwork> networks = await WiFiForIoTPlugin.loadWifiList();
    setState(() {
      _networks = networks;
    });
  }

  void _showPasswordBottomSheet(String ssid, String apiKey) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true, // Add this line
      builder: (BuildContext context) {
        return BlocProvider(
          create: (context) => sl<SendWifiCubit>(),
          child: Padding(
            // Add padding to avoid keyboard overlap
            padding: EdgeInsets.only(
              left: 16,
              right: 16,
              top: 16,
              bottom: MediaQuery.of(context).viewInsets.bottom + 16,
            ),
            child: SizedBox(
              height: MediaQuery.of(context).size.height * 0.3,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 40),
                  Text(
                    'Enter Password for $ssid',
                    style: GoogleFonts.ubuntu(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 20),
                  IFormField(
                    controller: _passwordController,
                    label: 'Password',
                    hintText: 'Enter 8 digit password',
                    textInputType: TextInputType.visiblePassword,
                  ),
                  const SizedBox(height: 20),
                  BlocConsumer<SendWifiCubit, SendWifiState>(
                    listener: (context, state) {
                      if (state is SendWifiSuccess) {
                        _passwordController.clear();
                        Navigator.of(context).pop();
                        CoreUtils.showSnackBar(
                          context: context,
                          message: 'Connected to $ssid',
                          statusCode: 200,
                          backgroundColor: Colors.green,
                        );
                      }
                    },
                    builder: (context, state) {
                      if (state is SendWifiLoading) {
                        return const CustomLoadingIndicator();
                      }
                      return RoundedRectangularButton(
                        onPressed: () {
                          FocusManager.instance.primaryFocus?.unfocus();
                          if (_passwordController.text.trim().isEmpty) {
                            CoreUtils.showSnackBar(
                              context: context,
                              message: 'Please enter password',
                              statusCode: 500,
                              backgroundColor: Colors.red,
                            );
                          } else if (_passwordController.text.trim().length <
                              8) {
                            CoreUtils.showSnackBar(
                              context: context,
                              message: 'Password must be 8 digit',
                              statusCode: 500,
                              backgroundColor: Colors.red,
                            );
                          } else {
                            context.read<SendWifiCubit>().sendWifiCredential(
                              ssid: ssid,
                              password: _passwordController.text.trim(),
                              apiKey: apiKey,
                            );
                          }
                        },
                        label: 'Connect',
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child:
              _currentSsid != _deviceName
                  ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Lottie.asset(MediaRes.noWifi,width: 140),
                        Text(
                          'Please connect smart device Wi-Fi to see available Wi-Fi networks',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.ubuntu(
                            fontWeight: FontWeight.bold,
                            fontSize: 17,
                            color: Colors.grey.shade500,
                          ),
                        ),
                      ],
                    ),
                  )
                  : SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 150),
                        Center(
                          child: Text(
                            'Wi-Fi',
                            style: GoogleFonts.bebasNeue(
                              fontSize: 33,
                              fontWeight: FontWeight.w500,
                              color: Colors.black,
                            ),
                            textScaler: const TextScaler.linear(1.2),
                          ),
                        ),

                        const SizedBox(height: 20),
                        // ----------------- current wifi -------------------------
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Current network',
                              style: GoogleFonts.ubuntu(fontSize: 13),
                            ),

                            IconButton(
                              onPressed: () {
                                _checkWifiPermission();
                                _getCurrentWifi();
                              },
                              icon: const Icon(Icons.refresh_rounded),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Container(
                          decoration: BoxDecoration(
                            color: Colours.accentColor.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: Colours.accentColor),
                          ),
                          child: ListTile(
                            title: Text(
                              _currentSsid,
                              style: GoogleFonts.ubuntu(
                                fontSize: 17,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            subtitle: Text(
                              'Connected',
                              style: GoogleFonts.ubuntu(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            leading: Icon(
                              Icons.wifi_password_rounded,
                              color: Colors.black.withOpacity(0.7),
                            ),
                          ),
                        ),

                        // -------------------- Available wifi -------------------
                        const SizedBox(height: 30),
                        Text(
                          'Available networks\n'
                          'Select your home Wi-Fi network for smart device',

                          style: GoogleFonts.ubuntu(fontSize: 13),
                          overflow: TextOverflow.fade,
                        ),
                        const SizedBox(height: 10),

                        Consumer<UserProvider>(
                          builder: (context, userProvider, child) {
                            final user = userProvider.user;
                            return ListView.separated(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              separatorBuilder:
                                  (context, index) =>
                                      const SizedBox(height: 15),
                              itemBuilder:
                                  (context, index) => Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: ListTile(
                                      onTap: () {
                                        _showPasswordBottomSheet(
                                          _networks[index].ssid.toString(),
                                          user!.api_key,
                                        );
                                      },
                                      title: Text(
                                        _networks[index].ssid.toString(),
                                        style: GoogleFonts.ubuntu(
                                          fontSize: 17,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      leading: Icon(
                                        Icons.wifi_password_rounded,
                                        color: Colors.black.withOpacity(0.7),
                                      ),
                                    ),
                                  ),
                              itemCount: _networks.length,
                            );
                          },
                        ),
                      ],
                    ),
                  ),
        ),
      ),
    );
  }
}
