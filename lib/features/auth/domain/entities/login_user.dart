import 'package:equatable/equatable.dart';

class LocalUser extends Equatable {
  const LocalUser({
    required this.id,
    required this.email,
    required this.name,
    required this.created_at,
    required this.local_ip,
    required this.api_key,
    required this.local_wifi,
  });

  final String id;
  final String email;
  final String name;
  final String created_at;
  final String local_ip;
  final String api_key;
  final String local_wifi;

  @override
  List<Object?> get props => [id, email, name, created_at, local_ip, api_key, local_wifi];
}

class Pins extends Equatable {
  const Pins({required this.pins});

  final Map<String, bool> pins;

  @override
  List<Object?> get props => [pins];
}

class Pwms extends Equatable {
  const Pwms({required this.pwms});

  final Map<String, int> pwms;

  @override
  List<Object?> get props => [pwms];
}

class LivingRoom extends Equatable {
  const LivingRoom({required this.living_room});
  final List<dynamic> living_room;

  @override
  List<Object?> get props => [living_room];
}

class Dining extends Equatable {
  const Dining({required this.dining});
  final List<dynamic> dining;

  @override
  List<Object?> get props => [dining];
}

class Bedroom1 extends Equatable {
  const Bedroom1({required this.bedroom1});
  final List<dynamic> bedroom1;

  @override
    List<Object?> get props => [bedroom1];
}

class Bedroom2 extends Equatable {
  const Bedroom2({required this.bedroom2});
  final List<dynamic> bedroom2;

  @override
    List<Object?> get props => [bedroom2];
}

class Bedroom3 extends Equatable {
  const Bedroom3({required this.bedroom3});
  final List<dynamic> bedroom3;

  @override
    List<Object?> get props => [bedroom3];
}

class Kitchen extends Equatable {
  const Kitchen({required this.kitchen});
  final List<dynamic> kitchen;

  @override
    List<Object?> get props => [kitchen];
}

class Balcony extends Equatable {
  const Balcony({required this.balcony});
  final List<dynamic> balcony;

  @override
    List<Object?> get props => [balcony];
}

class Corridor extends Equatable {
  const Corridor({required this.corridor});
  final List<dynamic> corridor;

  @override
    List<Object?> get props => [corridor];
}

class SwitchTitles extends Equatable {
  const SwitchTitles({required this.titles});
  final List<dynamic> titles;

  @override
  List<Object?> get props => [titles];
}

class SwitchSubtitles extends Equatable {
  const SwitchSubtitles({required this.subtitles});
  final List<dynamic> subtitles;

  @override
  List<Object?> get props => [subtitles];
}

class UsedPinList extends Equatable {
  const UsedPinList({required this.usedPinList});
  final List<dynamic> usedPinList;

  @override
  List<Object?> get props => [usedPinList];
}


class OnSchedule extends Equatable {
  const OnSchedule({required this.onSchedule});
  final List<dynamic> onSchedule;

  @override
  List<Object?> get props => [onSchedule];
}

class OffSchedule extends Equatable {
  const OffSchedule({required this.offSchedule});
  final List<dynamic> offSchedule;

  @override
  List<Object?> get props => [offSchedule];
}
