import 'package:smart_home/core/utils/typedef.dart';
import 'package:smart_home/features/auth/domain/entities/login_user.dart';

class LocalUserModel extends LocalUser {
  const LocalUserModel({
    required super.id,
    required super.email,
    required super.name,
    required super.created_at,
    required super.local_ip,
    required super.api_key,
    required super.local_wifi,
  });

  factory LocalUserModel.fromJson(DataMap map) {
    return LocalUserModel(
      id: map['id'].toString(),
      email: map['email'] as String,
      name: map['name'] as String,
      created_at: map['created_at'] as String,
      local_ip: map['local_ip'] as String,
      api_key: map['api_key'] as String,
      local_wifi: map['local_wifi'] as String,
    );
  }

  LocalUserModel copyWith({
    String? id,
    String? email,
    String? name,
    String? created_at,
    String? local_ip,
    String? api_key,
    String? local_wifi,
  }) {
    return LocalUserModel(
      id: id ?? this.id,
      email: email ?? this.email,
      name: name ?? this.name,
      created_at: created_at ?? this.created_at,
      local_ip: local_ip ?? this.local_ip,
      api_key: api_key ?? this.api_key,
      local_wifi: local_wifi ?? this.local_wifi,
    );
  }

  DataMap toMap() {
    return {
      'id': id,
      'email': email,
      'name': name,
      'created_at': created_at,
      'local_ip': local_ip,
      'api_key': api_key,
      'local_wifi': local_wifi,
    };
  }
}

class PinsModel extends Pins {
  const PinsModel({required super.pins});

  factory PinsModel.fromJson(List<dynamic> pinsList) {
    Map<String, bool> pins = {};
    for (var pin in pinsList) {
      pin.forEach((key, value) {
        pins[key as String] = value as bool;
      });
    }

    return PinsModel(pins: pins);
  }

  PinsModel copyWith({Map<String, bool>? newPins}) {
    return PinsModel(pins: newPins ?? this.pins);
  }

  DataMap toMap() => pins;
}

class PwmsModel extends Pwms {
  const PwmsModel({required super.pwms});

  factory PwmsModel.fromJson(List<dynamic> pwmsList) {
    Map<String, int> pwms = {};
    for (var pwm in pwmsList) {
      pwm.forEach((key, value) {
        pwms[key as String] = value as int;
      });
    }

    return PwmsModel(pwms: pwms);
  }

  PwmsModel copyWith({Map<String, int>? newPwms}) {
    return PwmsModel(pwms: newPwms ?? this.pwms);
  }

  DataMap toMap() => pwms;
}

class LivingRoomModel extends LivingRoom {
  const LivingRoomModel({required super.living_room});

  factory LivingRoomModel.fromJson(List<dynamic> list) {
    return LivingRoomModel(living_room: List<dynamic>.from(list));
  }

  LivingRoomModel copyWith({List<dynamic>? newList}) {
    return LivingRoomModel(living_room: newList ?? this.living_room);
  }

  List<dynamic> toMap() => living_room;
}

class DiningModel extends Dining {
  const DiningModel({required super.dining});

  factory DiningModel.fromJson(List<dynamic> list) {
    return DiningModel(dining: List<dynamic>.from(list));
  }

  DiningModel copyWith({List<dynamic>? newList}) {
    return DiningModel(dining: newList ?? this.dining);
  }

  List<dynamic> toMap() => dining;
}

class Bedroom1Model extends Bedroom1 {
  const Bedroom1Model({required super.bedroom1});

  factory Bedroom1Model.fromJson(List<dynamic> list) {
    return Bedroom1Model(bedroom1: List<dynamic>.from(list));
  }

  Bedroom1Model copyWith({List<dynamic>? newList}) {
    return Bedroom1Model(bedroom1: newList ?? this.bedroom1);
  }

  List<dynamic> toMap() => bedroom1;
}

class Bedroom2Model extends Bedroom2 {
  const Bedroom2Model({required super.bedroom2});

  factory Bedroom2Model.fromJson(List<dynamic> list) {
    return Bedroom2Model(bedroom2: List<dynamic>.from(list));
  }

  Bedroom2Model copyWith({List<dynamic>? newList}) {
    return Bedroom2Model(bedroom2: newList ?? this.bedroom2);
  }

  List<dynamic> toMap() => bedroom2;
}

class Bedroom3Model extends Bedroom3 {
  const Bedroom3Model({required super.bedroom3});

  factory Bedroom3Model.fromJson(List<dynamic> list) {
    return Bedroom3Model(bedroom3: List<dynamic>.from(list));
  }
  Bedroom3Model copyWith({List<dynamic>? newList}) {
    return Bedroom3Model(bedroom3: newList ?? this.bedroom3);
  }

  List<dynamic> toMap() => bedroom3;
}

class KitchenModel extends Kitchen {
  const KitchenModel({required super.kitchen});

  factory KitchenModel.fromJson(List<dynamic> list) {
    return KitchenModel(kitchen: List<dynamic>.from(list));
  }

  KitchenModel copyWith({List<dynamic>? newList}) {
    return KitchenModel(kitchen: newList ?? this.kitchen);
  }

  List<dynamic> toMap() => kitchen;
}

class BalconyModel extends Balcony {
  const BalconyModel({required super.balcony});

  factory BalconyModel.fromJson(List<dynamic> list) {
    return BalconyModel(balcony: List<dynamic>.from(list));
  }

  BalconyModel copyWith({List<dynamic>? newList}) {
    return BalconyModel(balcony: newList ?? this.balcony);
  }

  List<dynamic> toMap() => balcony;
}

class CorridorModel extends Corridor {
  const CorridorModel({required super.corridor});

  factory CorridorModel.fromJson(List<dynamic> list) {
    return CorridorModel(corridor: List<dynamic>.from(list));
  }

  CorridorModel copyWith({List<dynamic>? newList}) {
    return CorridorModel(corridor: newList ?? this.corridor);
  }

  List<dynamic> toMap() => corridor;
}

class SwitchTitlesModel extends SwitchTitles {
  const SwitchTitlesModel({required super.titles});

  factory SwitchTitlesModel.fromJson(List<dynamic> list) {
    return SwitchTitlesModel(titles: List<dynamic>.from(list));
  }

  SwitchTitlesModel copyWith({List<dynamic>? newList}) {
    return SwitchTitlesModel(titles: newList ?? this.titles);
  }

  List<dynamic> toMap() => titles;
}

class SwitchSubtitlesModel extends SwitchSubtitles {
  const SwitchSubtitlesModel({required super.subtitles});

  factory SwitchSubtitlesModel.fromJson(List<dynamic> list) {
    return SwitchSubtitlesModel(subtitles: List<dynamic>.from(list));
  }

  SwitchSubtitlesModel copyWith({List<dynamic>? newList}) {
    return SwitchSubtitlesModel(subtitles: newList ?? this.subtitles);
  }

  List<dynamic> toMap() => subtitles;
}

class UsedPinListModel extends UsedPinList {
  const UsedPinListModel({required super.usedPinList});

  factory UsedPinListModel.fromJson(List<dynamic> list) {
    return UsedPinListModel(usedPinList: List<dynamic>.from(list));
  }

  UsedPinListModel copyWith({List<dynamic>? newList}) {
    return UsedPinListModel(usedPinList: newList ?? this.usedPinList);
  }

  List<dynamic> toMap() => usedPinList;
}


class OnScheduleModel extends OnSchedule {
  const OnScheduleModel({required super.onSchedule});

  factory OnScheduleModel.fromJson(List<dynamic> list) => OnScheduleModel(onSchedule: List<dynamic>.from(list));

  List<dynamic> toMap() => onSchedule;
}

class OffScheduleModel extends OffSchedule {
  const OffScheduleModel({required super.offSchedule});

  factory OffScheduleModel.fromJson(List<dynamic> list) => OffScheduleModel(offSchedule: List<dynamic>.from(list));

  List<dynamic> toMap() => offSchedule;
}