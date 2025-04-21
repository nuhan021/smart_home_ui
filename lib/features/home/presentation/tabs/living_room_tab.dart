import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smart_home/core/common/app/living_room_provider.dart';
import 'package:smart_home/core/common/app/pins_provider.dart';
import 'package:smart_home/core/common/app/switch_subtitle_provider.dart';
import 'package:smart_home/core/common/app/switch_title_provider.dart';
import 'package:smart_home/core/common/app/used_room_switch_list.dart';
import 'package:smart_home/core/common/app/user_provider.dart';
import 'package:smart_home/core/services/injection_container.dart';
import 'package:smart_home/core/utils/constants.dart';
import 'package:smart_home/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:smart_home/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:smart_home/features/dashboard/presentation/cubit/websocket_cubit.dart';
import 'package:smart_home/features/home/presentation/widgets/add_button.dart';
import 'package:smart_home/features/home/presentation/widgets/custom_cart.dart';
import 'package:wifi_iot/wifi_iot.dart';

class LivingRoomTab extends StatefulWidget {
  const LivingRoomTab({super.key});

  @override
  State<LivingRoomTab> createState() => _LivingRoomTabState();
}

class _LivingRoomTabState extends State<LivingRoomTab> {
  List<dynamic> pinsData = [];
  final applianceMap = Constants.applianceMap;
  late SharedPreferences prefs;
  String? access;
  String? refresh;
  String? localWifi;
  String? connectedWifi;

  late List<String> newPinList = [];
  late String dropdownValue;
  late List<DropdownMenuEntry<String>> menuEntries;

  String getIconByName(String name) {
    final item = applianceMap.firstWhere(
      (element) => element['name'] == name,
      orElse: () => {}, // fallback if not found
    );
    return item['icon'].toString();
  }

  void updateLocalWifiName(
    BuildContext context,
    String apiKey,
    String localWifiName,
    String newWifiName,
  ) {
    if (localWifiName != newWifiName && newWifiName.isNotEmpty) {
      context.read<AuthCubit>().addDevice(
        apiKey: apiKey,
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

    if (connectedWifi != null && connectedWifi == localWifi) {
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

  void addSwitchButton(BuildContext context) {
    showModalBottomSheet(
      showDragHandle: true,
      context: context,
      builder: (context) {
        return SizedBox(
          height: 500,
          child: Padding(
            padding: EdgeInsets.only(
              left: 20,
              right: 20,
              bottom: MediaQuery.of(context).viewInsets.bottom + 20,
              top: 20,
            ),
            child: Column(
              children: [
                Align(
                  alignment: Alignment.topCenter,
                  child: Text(
                    'Select Switch',
                    style: GoogleFonts.ubuntu(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                      child: DropdownMenu<String>(
                        initialSelection: dropdownValue,
                        width: double.infinity,
                        menuHeight: MediaQuery.of(context).size.height * 0.4,
                        textStyle: GoogleFonts.ubuntu(
                          fontWeight: FontWeight.bold,
                        ),

                        inputDecorationTheme: InputDecorationTheme(
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        onSelected: (String? value) {
                          dropdownValue = value!;
                        },
                        dropdownMenuEntries: menuEntries,
                      ),
                    ),

                    IconButton(
                      onPressed: () {
                        Navigator.pop(context);
                        context.read<AuthCubit>().addRoomSwitch(
                          room: Constants.livingRoom,
                          pinKey: dropdownValue,
                        );
                      },
                      icon: const Icon(Icons.check),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  void initState() {
    prefs = sl<SharedPreferences>();
    access = prefs.getString(kAccessKey);
    refresh = prefs.getString(kRefreshKey);
    localWifi = prefs.getString(KLocalWifi) ?? '';
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      connectedWifi = await WiFiForIoTPlugin.getSSID();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    void deleteSwitch(String pinKey) {
      context.read<AuthCubit>().deleteRoomSwitch(
        room: Constants.livingRoom,
        pinKey: pinKey,
      );
    }

    return Consumer6<
      UserProvider,
      PinsProvider,
      UsedRoomSwitchListProvider,
      SwitchTitleProvider,
      SwitchSubtitleProvider,
      LivingRoomProvider
    >(
      builder: (
        context,
        userProvider,
        pinsProvider,
        usedRoomSwitchListProvider,
        switchTitleProvider,
        switchSubtitleProvider,
        livingRoomProvider,
        child,
      ) {
        final user = userProvider.user;

        if (user == null) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        final pinsProvider = Provider.of<PinsProvider>(context, listen: false);
        pinsData =
            pinsProvider.pinsModel?.pins.entries.map((entry) {
              return {'key': entry.key, 'value': entry.value};
            }).toList() ??
            [];

        final pinsDataList =
            pinsProvider.pinsModel?.pins.entries.toList() ?? [];

        final switchTitleList =
            switchTitleProvider.switchTitlesModel.toMap().toList();

        final switchSubtitleList =
            switchSubtitleProvider.switchSubtitlesModel.toMap().toList();

        final usedRoomPinList =
            usedRoomSwitchListProvider.usedPinListModel
                .toMap()
                .toList()
                .cast<String>();

        newPinList =
            pinsDataList
                .where((entry) => !usedRoomPinList.contains(entry.key))
                .map((entry) => entry.key)
                .toList();

        menuEntries =
            newPinList
                .map(
                  (pin) => DropdownMenuEntry(
                value: pin,
                label:'${switchTitleList[pinsData.indexWhere(
                      (p) => p['key'].toString() == pin,
                )]
                    }\n${switchSubtitleList[pinsData.indexWhere(
                      (p) => p['key'].toString() == pin,
                )]
                    }',
                leadingIcon: Image.asset(
                  getIconByName(
                    switchTitleList[pinsData.indexWhere(
                          (p) => p['key'].toString() == pin,
                    )]
                        .toString(),
                  ),
                  width: 24,
                  height: 24,
                ),
              ),
            )
                .toList();

        final pinsTitle =
            switchTitleProvider.switchTitlesModel.toMap().toList();
        final pinsSubtitle =
            switchSubtitleProvider.switchSubtitlesModel.toMap().toList();

        final livingRoomPinList =
            livingRoomProvider.livingRoomModel.toMap().toList();

        dropdownValue = newPinList.first;

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: GridView(
            physics: const BouncingScrollPhysics(),
            // Prevents inner scroll
            shrinkWrap: true,
            // Adjusts to content size
            gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent: 200, // Max width per item
              crossAxisSpacing: 20, // Spacing between columns
              mainAxisSpacing: 20, // Spacing between rows
            ),
            children: [
              ...pinsData
                  .where(
                    (pin) => livingRoomPinList.contains(pin['key'].toString()),
                  )
                  .toList()
                  .asMap()
                  .entries
                  .map((entry) {
                    final index = entry.key;
                    final pin = entry.value;
                    final pinKey = pin['key'].toString();
                    final pinValue = pin['value'] as bool? ?? false;

                    final originalIndex = pinsData.indexWhere(
                      (p) => p['key'].toString() == pinKey,
                    );

                    final title = pinsTitle[originalIndex];
                    final subTitle = pinsSubtitle[originalIndex];

                    return InkWell(
                      onLongPress: () async {
                        await HapticFeedback.mediumImpact();
                        await showDialog(
                          builder:
                              (context) => AlertDialog(
                                title: Text(
                                  'Delete',
                                  style: GoogleFonts.ubuntu(),
                                ),
                                content: Text(
                                  'Do you want to Delete this switch?',
                                  style: GoogleFonts.ubuntu(),
                                ),
                                actions: <Widget>[
                                  TextButton(
                                    child: Text(
                                      'Cancel',
                                      style: GoogleFonts.ubuntu(),
                                    ),
                                    onPressed: () {
                                      Navigator.of(context).pop();
                                    },
                                  ),

                                  TextButton(
                                    child: Text(
                                      'Delete',
                                      style: GoogleFonts.ubuntu(
                                        color: Colors.red,
                                      ),
                                    ),
                                    onPressed: () {
                                      deleteSwitch(pinKey);
                                      Navigator.of(context).pop();
                                    },
                                  ),
                                ],
                              ),
                          context: context,
                        );
                      },
                      onTap: () {
                        HapticFeedback.mediumImpact();
                        final apiKey = prefs.getString(kApiKey).toString();
                        updatePin(context, pinKey, pinValue);
                        updateLocalWifiName(
                          context,
                          apiKey,
                          user.local_wifi,
                          localWifi.toString(),
                        );
                      },
                      child: CustomCart(
                        index: index,
                        pinKey: pinKey,
                        pinValue: pinValue,
                        title: title.toString(),
                        subtitle: subTitle.toString(),
                      ),
                    );
                  }),

              InkWell(
                onTap: () {
                  addSwitchButton(context);
                },
                child: const AddButton(),
              ),
            ],
          ),
        );
      },
    );
  }
}
