import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:smart_home/core/common/app/user_provider.dart';
import 'package:smart_home/core/resources/colors.dart';
import 'package:smart_home/core/utils/core_utils.dart';
import 'package:smart_home/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:smart_home/features/on_boarding/presentation/views/on_boarding_screen.dart';

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  const Icon(Icons.person_outline, size: 50),
                  const SizedBox(width: 10),
                  Consumer<UserProvider>(
                    builder: (context, userProvider, child) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            userProvider.user!.name,
                            style: GoogleFonts.ubuntu(
                                fontWeight: FontWeight.bold),
                          ),
                          Text(
                            userProvider.user!.email,
                            style: GoogleFonts.ubuntu(color: Colors.grey),
                          ),
                        ],
                      );
                    },
                  ),
                ],
              ),
            ),

            const Divider(),

            // 📋 Menu Items
            Expanded(
              child: ListView(
                children: [
                  ListTile(
                    leading: const Icon(Icons.person),
                    title: Text('Profile', style: GoogleFonts.ubuntu(),),
                    onTap: () {},
                  ),
                  ListTile(
                    leading: const Icon(Icons.settings),
                    title: Text('Settings', style: GoogleFonts.ubuntu()),
                    onTap: () {},
                  ),
                  ListTile(
                    leading: const Icon(Icons.description),
                    title: Text(
                        'Terms & Conditions', style: GoogleFonts.ubuntu()),
                    onTap: () {},
                  ),
                  ListTile(
                    leading: const Icon(Icons.help_outline),
                    title: Text('Help', style: GoogleFonts.ubuntu()),
                    onTap: () {},
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(16.0),
              child: BlocConsumer<AuthCubit, AuthState>(
                listener: (context, state) {
                  if (state is Error) {
                    CoreUtils.showSnackBar(
                      context: context,
                      message: state.message,
                      statusCode: state.statusCode,
                      backgroundColor: Colors.red,
                    );
                  } else if (state is LoggedOut) {
                    CoreUtils.showSnackBar(
                      context: context,
                      message: 'Logout successfully',
                      statusCode: 206,
                      backgroundColor: Colours.accentColor,
                    );

                    Navigator.of(
                      context,
                      rootNavigator: true,
                    ).pushReplacementNamed(OnBoardingScreen.routeName);
                  }
                },
                builder: (context, state) {
                  return ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size(double.infinity, 50),
                      backgroundColor: Colours.primaryColor.withOpacity(0.2),
                      shadowColor: Colors.transparent,
                    ),
                    icon: const Icon(
                      Icons.logout,
                      color: Colours.primaryColor,
                      size: 20,
                    ),
                    label: Text(
                      'Logout',
                      style: GoogleFonts.ubuntu(
                        color: Colours.primaryColor,
                        fontSize: 16,
                      ),
                    ),
                    onPressed: () {
                      context.read<AuthCubit>().logout();
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
