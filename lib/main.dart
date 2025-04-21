import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:provider/provider.dart';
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
import 'package:smart_home/core/common/app/pwms_provider.dart';
import 'package:smart_home/core/common/app/switch_subtitle_provider.dart';
import 'package:smart_home/core/common/app/switch_title_provider.dart';
import 'package:smart_home/core/common/app/used_room_switch_list.dart';
import 'package:smart_home/core/common/app/user_provider.dart';
import 'package:smart_home/core/services/injection_container.dart';
import 'package:smart_home/core/services/router.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => UserProvider()),
        ChangeNotifierProvider(create: (_) => PinsProvider()),
        ChangeNotifierProvider(create: (_) => PwmsProvider()),
        ChangeNotifierProvider(create: (_) => LivingRoomProvider()),
        ChangeNotifierProvider(create: (_) => DiningRoomProvider()),
        ChangeNotifierProvider(create: (_) => Bedroom1Provider()),
        ChangeNotifierProvider(create: (_) => Bedroom2Provider()),
        ChangeNotifierProvider(create: (_) => Bedroom3Provider()),
        ChangeNotifierProvider(create: (_) => KitchenProvider()),
        ChangeNotifierProvider(create: (_) => BalconyProvider()),
        ChangeNotifierProvider(create: (_) => CorridorProvider()),
        ChangeNotifierProvider(create: (_) => SwitchTitleProvider()),
        ChangeNotifierProvider(create: (_) => SwitchSubtitleProvider()),
        ChangeNotifierProvider(create: (_) => UsedRoomSwitchListProvider()),
        ChangeNotifierProvider(create: (_) => OnOffSchedulProvider()),
      ],
      child: MaterialApp(
        title: 'New app',
        theme: ThemeData(useMaterial3: true),
        onGenerateRoute: generateRoute,
      ),
    );
  }
}
