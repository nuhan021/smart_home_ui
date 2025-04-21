import 'dart:convert';
import 'dart:io';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:persistent_bottom_nav_bar/persistent_bottom_nav_bar.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smart_home/core/resources/api_url.dart';
import 'package:smart_home/core/resources/colors.dart';
import 'package:smart_home/core/services/injection_container.dart';
import 'package:smart_home/features/Schedule/presentaation/views/schedul_screen.dart';
import 'package:smart_home/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:smart_home/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:smart_home/features/dashboard/presentation/cubit/internet_cubit.dart';
import 'package:smart_home/features/dashboard/presentation/cubit/websocket_cubit.dart';
import 'package:smart_home/features/devices/presentation/views/devices_screen.dart';
import 'package:smart_home/features/fan/presentation/views/fan_view.dart';
import 'package:smart_home/features/home/presentation/views/home_screen.dart';

class Dashboard extends StatefulWidget {
  Dashboard({super.key});

  static const routeName = '/dashboard';

  final PersistentTabController _controller = PersistentTabController(
    initialIndex: 0,
  );

  List<Widget> _buildScreens() {
    return [
      BlocProvider(
        create: (context) => InternetCubit(connectivity: Connectivity()),
        child: const HomeScreen(),
      ),

      const FanView(),
      const SchedulScreen(),
      const DevicesScreen(),
    ];
  }

  List<PersistentBottomNavBarItem> _navBarsItems() {
    return [
      PersistentBottomNavBarItem(
        icon: const Icon(Icons.smart_button_rounded),
        title: 'Switch',
        activeColorPrimary: Colours.primaryColor,
        inactiveColorPrimary: Colors.grey,
      ),

      PersistentBottomNavBarItem(
        icon: const Icon(Icons.speed_rounded),
        title: 'Fan',
        activeColorPrimary: Colours.primaryColor,
        inactiveColorPrimary: Colors.grey,
      ),

      PersistentBottomNavBarItem(
        icon: const Icon(Icons.schedule_outlined),
        title: 'Schedule',
        activeColorPrimary: Colours.primaryColor,
        inactiveColorPrimary: Colors.grey,
      ),
      PersistentBottomNavBarItem(
        icon: const Icon(Icons.device_hub_rounded),
        title: 'Devices',
        activeColorPrimary: Colours.primaryColor,
        inactiveColorPrimary: Colors.grey,
      ),
    ];
  }

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  late SharedPreferences prefs;
  String? access;
  String? refresh;
  String? apiKey;
  String? smartDeviceIp;

  Future<String?> scanForSpecificESP32(String targetDeviceID) async {
    final socket = await RawDatagramSocket.bind(InternetAddress.anyIPv4, 4210);
    print('Scanning for ESP32...');

    await for (RawSocketEvent event in socket) {
      if (event == RawSocketEvent.read) {
        Datagram? datagram = socket.receive();
        if (datagram != null) {
          String message = utf8.decode(datagram.data);
          // Check if the message contains the target device ID
          if (message.startsWith(targetDeviceID)) {
            final esp32IP = message.split(":")[1];
            print('Found $targetDeviceID at: $esp32IP');
            return esp32IP;
          }
        }
      }
    }
    return null;
  }


  @override
  void initState() {
    prefs = sl<SharedPreferences>();

    access = prefs.getString(kAccessKey);
    refresh = prefs.getString(kRefreshKey);
    apiKey = prefs.getString(kApiKey);

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      smartDeviceIp = await scanForSpecificESP32('smart_home');
      await prefs.setString(ksmartDeviceIp, smartDeviceIp.toString());
    });

    final wsUrl = '${ApiUrl.websocketUrl}$apiKey';

    if (access != null && refresh != null) {
      context.read<AuthCubit>().getUser(
        access: access.toString(),
        refresh: refresh.toString(),
      );
    }

    context.read<WebSocketCubit>().connect(wsUrl);

    super.initState();
  }

  @override
  void dispose() {
    context.read<WebSocketCubit>().disconnect();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PersistentTabView(
      context,
      controller: widget._controller,
      screens: widget._buildScreens(),
      items: widget._navBarsItems(),
      decoration: NavBarDecoration(
        borderRadius: BorderRadius.circular(10),
        colorBehindNavBar: Colours.backgroundLight,
      ),
      animationSettings: const NavBarAnimationSettings(
        screenTransitionAnimation: ScreenTransitionAnimationSettings(
          animateTabTransition: true,
          duration: Duration(milliseconds: 200),
        ),
      ),
      navBarHeight: 65,
      navBarStyle: NavBarStyle.style9,
    );
  }
}
