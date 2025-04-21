import 'package:equatable/equatable.dart';
import 'package:smart_home/core/resources/media_res.dart';

class PageContent extends Equatable {
  const PageContent({
    required this.image,
    required this.title,
    required this.description,
  });
  const PageContent.first()
    : this(
        image: MediaRes.house,
        title: 'Smart Control Anywhere',
        description:
            'Take full control of your home appliances and fans with just a tap on your device',
      );

  const PageContent.second()
    : this(
        image: MediaRes.sifi,
        title: 'Home Automation',
        description:
            'Seamlessly connect and control 15 appliances and 4 fans in your home',
      );

  const PageContent.third()
    : this(
        image: MediaRes.light,
        title: 'Effortless Smart Living',
        description: 'Relax and let your smart home do the work',
      );

  final String image;
  final String title;
  final String description;

  @override
  List<dynamic> get props => [image, title, description];
}
