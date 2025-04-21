import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:iconly/iconly.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smart_home/core/common/app/balcony_provider.dart';
import 'package:smart_home/core/common/app/bedroom1_provider.dart';
import 'package:smart_home/core/common/app/bedroom2_provider.dart';
import 'package:smart_home/core/common/app/bedroom3_provider.dart';
import 'package:smart_home/core/common/app/corridor_provider.dart';
import 'package:smart_home/core/common/app/dining_room_provider.dart';
import 'package:smart_home/core/common/app/kitchen_provider.dart';
import 'package:smart_home/core/common/app/living_room_provider.dart';
import 'package:smart_home/core/common/app/on_off_schedul_provider.dart';
import 'package:smart_home/core/common/app/pins_provider.dart';
import 'package:smart_home/core/common/app/switch_subtitle_provider.dart';
import 'package:smart_home/core/common/app/switch_title_provider.dart';
import 'package:smart_home/core/common/app/used_room_switch_list.dart';
import 'package:smart_home/core/common/app/user_provider.dart';
import 'package:smart_home/core/resources/colors.dart';
import 'package:smart_home/core/services/injection_container.dart';
import 'package:smart_home/core/utils/core_utils.dart';
import 'package:smart_home/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:smart_home/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:smart_home/features/dashboard/presentation/cubit/websocket_cubit.dart';
import 'package:smart_home/features/dashboard/presentation/cubit/websocket_state.dart';
import 'package:smart_home/features/home/presentation/tabs/all_switch_tab.dart';
import 'package:smart_home/features/home/presentation/tabs/balcony_tab.dart';
import 'package:smart_home/features/home/presentation/tabs/bedroom1_tab.dart';
import 'package:smart_home/features/home/presentation/tabs/bedroom2_tab.dart';
import 'package:smart_home/features/home/presentation/tabs/bedroom3_tab.dart';
import 'package:smart_home/features/home/presentation/tabs/corridor_tab.dart';
import 'package:smart_home/features/home/presentation/tabs/dining_room_tab.dart';
import 'package:smart_home/features/home/presentation/tabs/kitchen_tab.dart';
import 'package:smart_home/features/home/presentation/tabs/living_room_tab.dart';
import 'package:smart_home/features/home/presentation/widgets/custom_drawer.dart';
import 'package:wifi_iot/wifi_iot.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  late SharedPreferences prefs;
  String? apiKey;
  String? access;
  String? refresh;
  String? localWifi;
  String? connectedWifi;

  void _disconnectWebsocket() {
    Future.delayed(const Duration(seconds: 8), () {
      if (connectedWifi != null) {
        if (connectedWifi == localWifi) {
          // context.read<WebSocketCubit>().disconnect();
        }
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 9, vsync: this);
    prefs = sl<SharedPreferences>();
    access = prefs.getString(kAccessKey);
    refresh = prefs.getString(kRefreshKey);
    localWifi = prefs.getString(KLocalWifi) ?? '';
    apiKey = prefs.getString(kApiKey);
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await Provider.of<UserProvider>(context, listen: false).initPrefs();
      await Provider.of<PinsProvider>(context, listen: false).initPrefs();
      await Provider.of<LivingRoomProvider>(context, listen: false).initPrefs();
      await Provider.of<DiningRoomProvider>(context, listen: false).initPrefs();
      await Provider.of<Bedroom1Provider>(context, listen: false).initPrefs();
      await Provider.of<Bedroom2Provider>(context, listen: false).initPrefs();
      await Provider.of<Bedroom3Provider>(context, listen: false).initPrefs();
      await Provider.of<KitchenProvider>(context, listen: false).initPrefs();
      await Provider.of<BalconyProvider>(context, listen: false).initPrefs();
      await Provider.of<CorridorProvider>(context, listen: false).initPrefs();
      await Provider.of<SwitchTitleProvider>(
        context,
        listen: false,
      ).initPrefs();
      await Provider.of<SwitchSubtitleProvider>(
        context,
        listen: false,
      ).initPrefs();
      await Provider.of<UsedRoomSwitchListProvider>(
        context,
        listen: false,
      ).initPrefs();
      await Provider.of<OnOffSchedulProvider>(context, listen: false).initPrefs();
      connectedWifi = await WiFiForIoTPlugin.getSSID();
      _disconnectWebsocket();
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is Error) {
          CoreUtils.showSnackBar(
            context: context,
            message: state.message,
            statusCode: state.statusCode,
            backgroundColor: Colors.red,
          );
        }
        if (state is PinUpdated) {
          final pinKey = state.pinKey;
          final newValue = state.value;
          Provider.of<PinsProvider>(
            context,
            listen: false,
          ).updatePin(pinKey, newValue);
        }
        if (state is UserFetched) {
          Provider.of<UserProvider>(context, listen: false).initPrefs();
          Provider.of<PinsProvider>(context, listen: false).initPrefs();
          Provider.of<LivingRoomProvider>(context, listen: false).initPrefs();
          Provider.of<DiningRoomProvider>(context, listen: false).initPrefs();
          Provider.of<Bedroom1Provider>(context, listen: false).initPrefs();
          Provider.of<Bedroom2Provider>(context, listen: false).initPrefs();
          Provider.of<Bedroom3Provider>(context, listen: false).initPrefs();
          Provider.of<KitchenProvider>(context, listen: false).initPrefs();
          Provider.of<BalconyProvider>(context, listen: false).initPrefs();
          Provider.of<CorridorProvider>(context, listen: false).initPrefs();
          Provider.of<SwitchTitleProvider>(context, listen: false).initPrefs();

          Provider.of<SwitchSubtitleProvider>(
            context,
            listen: false,
          ).initPrefs();
          Provider.of<SwitchSubtitleProvider>(
            context,
            listen: false,
          ).initPrefs();
          Provider.of<UsedRoomSwitchListProvider>(
            context,
            listen: false,
          ).initPrefs();

        }

        if (state is PinDetailsUpdated) {
          context.read<AuthCubit>().getUser(
            access: access.toString(),
            refresh: refresh.toString(),
          );
          CoreUtils.showSnackBar(
            context: context,
            message: 'Title updated',
            statusCode: 200,
            backgroundColor: Colors.green,
          );
        }

        if (state is RoomSwitchAdded) {
          context.read<AuthCubit>().getUser(
            access: access.toString(),
            refresh: refresh.toString(),
          );
          CoreUtils.showSnackBar(
            context: context,
            message: 'Added switch',
            statusCode: 200,
            backgroundColor: Colors.green,
          );
        }

        if (state is RoomSwitchDelete) {
          context.read<AuthCubit>().getUser(
            access: access.toString(),
            refresh: refresh.toString(),
          );
          CoreUtils.showSnackBar(
            context: context,
            message: 'Removed switch',
            statusCode: 200,
            backgroundColor: Colors.green,
          );
        }
      },
      builder: (context, state) {
        return Consumer<UserProvider>(
          builder: (context, userProvider, child) {
            final user = userProvider.user;

            if (user == null) {
              return const Scaffold(
                body: Center(child: CircularProgressIndicator()),
              );
            }
            return Scaffold(
              extendBody: true,
              appBar: AppBar(
                leading: Builder(
                  builder: (BuildContext context) {
                    return IconButton(
                      icon: const Icon(IconlyLight.more_square),
                      onPressed: () {
                        Scaffold.of(context).openDrawer();
                      },
                    );
                  },
                ),
              ),
              drawer: BlocProvider(
                create: (context) => sl<AuthCubit>(),
                child: const CustomDrawer(),
              ),
              body: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.only(
                    bottom: 10,
                    left: 10,
                    right: 10,
                  ),
                  child: Column(
                    children: [
                      // Full-width card at the top
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Hello ${user?.name}',
                                style: GoogleFonts.bebasNeue(
                                  fontSize: 33,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.black,
                                ),
                                overflow: TextOverflow.ellipsis,
                                textScaler: const TextScaler.linear(1.2),
                              ),
                              BlocConsumer<WebSocketCubit, WebSocketState>(
                                listener: (context, state) {
                                  if (state is WebSocketConnected) {
                                    context.read<AuthCubit>().getUser(
                                      access: access.toString(),
                                      refresh: refresh.toString(),
                                    );
                                    CoreUtils.showSnackBar(
                                      context: context,
                                      message: 'Server Connected',
                                      backgroundColor: Colors.green,
                                      statusCode: 200,
                                    );
                                  }
                                  if (state is WebSocketDisconnected) {
                                    CoreUtils.showSnackBar(
                                      context: context,
                                      message: state.reason!,
                                      backgroundColor: Colors.red,
                                      statusCode: 500,
                                    );
                                  }
                                  if (state is WebSocketError) {
                                    CoreUtils.showSnackBar(
                                      context: context,
                                      message: state.message,
                                      backgroundColor: Colors.red,
                                      statusCode: 500,
                                    );
                                  }
                                },
                                builder: (context, state) {
                                  if (state is WebSocketConnected) {
                                    return SingleChildScrollView(
                                      scrollDirection: Axis.horizontal,
                                      child: Row(
                                        children: [
                                          const Icon(
                                            Icons.cloud_done_outlined,
                                            size: 18,
                                            color: Colors.green,
                                          ),
                                          const SizedBox(width: 10),
                                          Text(
                                            'Server Connected',
                                            style: GoogleFonts.ubuntu(
                                              fontSize: 11,
                                              fontWeight: FontWeight.w500,
                                              color: Colors.grey,
                                            ),
                                            overflow: TextOverflow.ellipsis,
                                            textScaler: const TextScaler.linear(
                                              1.2,
                                            ),
                                          ),
                                        ],
                                      ),
                                    );
                                  }
                                  if (state is WebSocketDisconnected) {
                                    return InkWell(
                                      onTap: () {
                                        if (connectedWifi == localWifi) {
                                          CoreUtils.showSnackBar(
                                            context: context,
                                            message:
                                                'You are under local network.',
                                            statusCode: 500,
                                            backgroundColor: Colors.grey,
                                          );
                                        } else {
                                          context
                                              .read<WebSocketCubit>()
                                              .reconnect();
                                        }
                                      },
                                      child: SingleChildScrollView(
                                        scrollDirection: Axis.horizontal,
                                        child: Row(
                                          children: [
                                            const Icon(
                                              Icons.cloud_off,
                                              size: 18,
                                              color: Colors.red,
                                            ),
                                            const SizedBox(width: 10),
                                            Text(
                                              'Server Disconnected. Tap to Reconnect',
                                              style: GoogleFonts.ubuntu(
                                                fontSize: 11,
                                                fontWeight: FontWeight.w500,
                                                color: Colors.black,
                                              ),
                                              overflow: TextOverflow.ellipsis,
                                              textScaler:
                                                  const TextScaler.linear(1.2),
                                            ),
                                          ],
                                        ),
                                      ),
                                    );
                                  }

                                  if (state is WebSocketError) {
                                    return InkWell(
                                      onTap: () {
                                        if (connectedWifi == localWifi) {
                                          CoreUtils.showSnackBar(
                                            context: context,
                                            message:
                                                'You are under local network.',
                                            statusCode: 500,
                                            backgroundColor: Colors.grey,
                                          );
                                        } else {
                                          context
                                              .read<WebSocketCubit>()
                                              .reconnect();
                                        }
                                      },
                                      child: SingleChildScrollView(
                                        scrollDirection: Axis.horizontal,
                                        child: Row(
                                          children: [
                                            const Icon(
                                              Icons.error_outline,
                                              color: Colors.red,
                                            ),
                                            const SizedBox(width: 10),
                                            Text(
                                              'Error! Tap to reconnect',
                                              style: GoogleFonts.ubuntu(
                                                fontSize: 11,
                                                fontWeight: FontWeight.w500,
                                                color: Colors.black,
                                              ),
                                              overflow: TextOverflow.ellipsis,
                                              textScaler:
                                                  const TextScaler.linear(1.2),
                                            ),
                                          ],
                                        ),
                                      ),
                                    );
                                  }

                                  return InkWell(
                                    onTap: () {
                                      if (connectedWifi == localWifi) {
                                        CoreUtils.showSnackBar(
                                          context: context,
                                          message:
                                              'You are under local network.',
                                          statusCode: 500,
                                          backgroundColor: Colors.grey,
                                        );
                                      } else {
                                        context
                                            .read<WebSocketCubit>()
                                            .reconnect();
                                      }
                                    },
                                    child: Row(
                                      children: [
                                        Text(
                                          'Something wrong! Tap to reconnect',
                                          style: GoogleFonts.ubuntu(
                                            fontSize: 11,
                                            fontWeight: FontWeight.w500,
                                            color: Colors.black,
                                          ),
                                          overflow: TextOverflow.ellipsis,
                                          textScaler: const TextScaler.linear(
                                            1.2,
                                          ),
                                        ),

                                        const SizedBox(width: 10),
                                        const Icon(
                                          Icons.cloud_off,
                                          size: 18,
                                          color: Colors.red,
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              ),
                            ],
                          ),
                        ),
                      ),

                      Padding(
                        padding: const EdgeInsets.only(
                          top: 20,
                          left: 10,
                          right: 10,
                          bottom: 10,
                        ),
                        child: TabBar(
                          controller: _tabController,
                          tabAlignment: TabAlignment.start,
                          labelColor: Colours.primaryColor,
                          indicator: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: Colours.primaryColor.withOpacity(0.1),
                          ),
                          indicatorSize: TabBarIndicatorSize.tab,
                          indicatorWeight: 1,
                          indicatorAnimation: TabIndicatorAnimation.elastic,
                          labelStyle: GoogleFonts.ubuntu(
                            fontSize: 11,
                            fontWeight: FontWeight.w500,
                          ),
                          splashBorderRadius: BorderRadius.circular(10),

                          unselectedLabelStyle: GoogleFonts.ubuntu(
                            fontSize: 11,
                            fontWeight: FontWeight.w500,
                          ),
                          dividerColor: Colors.transparent,
                          isScrollable: true,
                          tabs: const [
                            Tab(text: 'All'),
                            Tab(text: 'Living'),
                            Tab(text: 'Dining'),
                            Tab(text: 'Bedroom 1'),
                            Tab(text: 'Bedroom 2'),
                            Tab(text: 'Bedroom 3'),
                            Tab(text: 'Kitchen'),
                            Tab(text: 'Balcony'),
                            Tab(text: 'Corridor'),
                          ],
                        ),
                      ),

                      Expanded(
                        child: TabBarView(
                          controller: _tabController,
                          children: [
                            AllSwitchTab(
                              access: access.toString(),
                              refresh: refresh.toString(),
                              localWifiName: localWifi.toString(),
                              user: user,
                              apiKey: apiKey.toString(),
                              connectedWifi: connectedWifi.toString(),
                            ),

                            const LivingRoomTab(),
                            const DiningRoomTab(),
                            const Bedroom1Tab(),
                            const Bedroom2Tab(),
                            const Bedroom3Tab(),
                            const KitchenTab(),
                            const BalconyTab(),
                            const CorridorTab(),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}
