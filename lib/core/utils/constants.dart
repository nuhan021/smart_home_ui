import 'package:smart_home/core/resources/media_res.dart';

class Constants {
  const Constants._();
  // device description
  static const deviceName = 'Smart Home';
  static const deviceIpMessage = 'smart_home';

  //room names
  static const livingRoom = 'living_room';
  static const diningRoom = 'dining';
  static const bedroom1 = 'bedroom1';
  static const bedroom2 = 'bedroom2';
  static const bedroom3 = 'bedroom3';
  static const kitchen = 'kitchen';
  static const balcony = 'balcony';
  static const corridor = 'corridor';

  static const applianceMap = [
    {'name': 'Switch', 'icon': MediaRes.lightBulb},
    {'name': 'Light', 'icon': MediaRes.lightBulb},
    {'name': 'Smart TV', 'icon': MediaRes.smartTv},
    {'name': 'Wi-Fi Router', 'icon': MediaRes.wifiRouter},
    {'name': 'Refrigerator', 'icon': MediaRes.refrigerator},
    {'name': 'Electric Fan', 'icon': MediaRes.electricFan},
    {'name': 'Table Lamp', 'icon': MediaRes.tableLamp},
    {'name': 'Water Purifier', 'icon': MediaRes.waterPurifier},
    {'name': 'CCTV Camera', 'icon': MediaRes.cctvCamera},
    {'name': 'Speaker', 'icon': MediaRes.speaker},
    {'name': 'Network Switch', 'icon': MediaRes.networkSwitch},
    {'name': 'Mosquito Killer', 'icon': MediaRes.mosquitoKiller},
    {'name': 'Aquarium Light', 'icon': MediaRes.aquariumLight},
    {'name': 'Aquarium Motor', 'icon': MediaRes.aquariumMotor},
    {'name': 'Charging Station', 'icon': MediaRes.chargingStation},
    {'name': 'Set Top Box', 'icon': MediaRes.setTopBox},
    {'name': 'Room Heater', 'icon': MediaRes.roomHeater},
    {'name': 'Coffee Maker', 'icon': MediaRes.coffeeMaker},
    {'name': 'Rice Cooker', 'icon': MediaRes.riceCooker},
    {'name': 'Mirror Light', 'icon': MediaRes.mirrorLight},
    {'name': 'Electric Kettle', 'icon': MediaRes.electricKettle},
  ];
}