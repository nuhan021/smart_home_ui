import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:smart_home/core/common/views/loading_view.dart';
import 'package:smart_home/core/extensions/context_extensions.dart';
import 'package:smart_home/core/resources/colors.dart';
import 'package:smart_home/features/on_boarding/domain/entities/page_content.dart';
import 'package:smart_home/features/on_boarding/presentation/cubit/on_boarding_cubit.dart';
import 'package:smart_home/features/on_boarding/presentation/widgets/on_boarding_body.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnBoardingScreen extends StatefulWidget {
  const OnBoardingScreen({super.key});

  static const routeName = '/';

  @override
  State<OnBoardingScreen> createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen> {
  final pageController = PageController();

  @override
  void initState() {
    super.initState();
    context.read<OnBoardingCubit>().checkIfUserIsFirstTimer();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocConsumer<OnBoardingCubit, OnBoardingState>(
        listener: (context, state) {
          if (state is OnBoardingStatus && !state.isFirstTimer) {
            Navigator.pushReplacementNamed(context, '/home');
          } else if (state is UserCached) {
            Navigator.pushReplacementNamed(context, '/');
          }
        },
        builder: (context, state) {
          if (state is CachingIfUserIsFirsTimer || state is CachingFirstTimer) {
            return const LoadingView();
          }
          return Stack(
            children: [
              PageView(
                controller: pageController,
                children: const [
                  OnBoardingBody(
                    pageContent: PageContent.first(),
                    pageIndex: 0,
                  ),
                  OnBoardingBody(
                    pageContent: PageContent.second(),
                    pageIndex: 1,
                  ),
                  OnBoardingBody(
                    pageContent: PageContent.third(),
                    pageIndex: 2,
                  ),
                ],
              ),
              Align(
                alignment: const Alignment(0, 0.70),
                child: SmoothPageIndicator(
                  controller: pageController,
                  count: 3,
                  onDotClicked: (index) {
                    pageController.animateToPage(
                      index,
                      duration: const Duration(microseconds: 500),
                      curve: Curves.easeInOut,
                    );
                  },
                  effect: WormEffect(
                    dotHeight: 10,
                    dotWidth: 10,
                    spacing: 20,
                    activeDotColor: Colours.primaryColor,
                    dotColor: Colours.primaryColor.withOpacity(0.2),
                  ),
                ),
              ),
              Align(
                alignment: Alignment.bottomCenter,
                child: Padding(
                  padding: EdgeInsets.only(bottom: context.height * 0.05),
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 50,
                        vertical: 17,
                      ),
                      backgroundColor: Colours.primaryColor,
                      foregroundColor: Colors.white,
                    ),
                    onPressed: () {
                      context.read<OnBoardingCubit>().cacheFirstTimer();
                    },
                    child: Text(
                      'Get Started',
                      style: GoogleFonts.oswald(
                        fontWeight: FontWeight.w500,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}