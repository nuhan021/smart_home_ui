import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:smart_home/core/common/app/on_off_schedul_provider.dart';
import 'package:smart_home/core/common/app/switch_subtitle_provider.dart';
import 'package:smart_home/core/common/app/switch_title_provider.dart';
import 'package:smart_home/features/Schedule/presentaation/widget/schedul_card.dart';

class SchedulScreen extends StatefulWidget {
  const SchedulScreen({super.key});

  @override
  State<SchedulScreen> createState() => _SchedulScreenState();
}

class _SchedulScreenState extends State<SchedulScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              Text(
                'Switch Scheduler',
                style: GoogleFonts.bebasNeue(
                  fontSize: 33,
                  fontWeight: FontWeight.w500,
                  color: Colors.black,
                ),
                overflow: TextOverflow.ellipsis,
                textScaler: const TextScaler.linear(1.2),
              ),

              const SizedBox(height: 20),

              Expanded(
                child: Consumer<OnOffSchedulProvider>(
                  builder: (context, value, child) {
                    final onSchedule = value.onScheduleModel.onSchedule;
                    final offSchedule = value.offScheduleModel.offSchedule;
                    final switchTitleList =
                        context
                            .read<SwitchTitleProvider>()
                            .switchTitlesModel
                            .titles
                            .toList();
                    final switchSubtitleList =
                        context
                            .read<SwitchSubtitleProvider>()
                            .switchSubtitlesModel
                            .subtitles
                            .toList();
                    return ListView.separated(
                      separatorBuilder:
                          (context, index) => const SizedBox(height: 10),
                      itemCount: onSchedule.length,
                      itemBuilder: (context, index) {
                        final onItem = onSchedule[index];
                        final offItem = offSchedule[index];
                        final key = onItem.keys.first;
                        final onValue = onItem.values.first;
                        final offValue = offItem.values.first;
                        final title = switchTitleList[index];
                        final subtitle = switchSubtitleList[index];
                        return SchedulCard(
                          title: title.toString(),
                          subtitle: subtitle.toString(),
                          pinKey: key.toString(),
                          onValue: onValue.toString(),
                          offValue: offValue.toString(),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
