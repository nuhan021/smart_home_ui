import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smart_home/core/services/injection_container.dart';
import 'package:smart_home/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:smart_home/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:smart_home/features/auth/presentation/views/forgot_password_email_screen.dart';
import 'package:smart_home/features/auth/presentation/views/login_screen.dart';
import 'package:smart_home/features/auth/presentation/views/sign_up_screen.dart';
import 'package:smart_home/features/auth/presentation/views/verify_otp_screen.dart';
import 'package:smart_home/features/dashboard/presentation/cubit/websocket_cubit.dart';
import 'package:smart_home/features/dashboard/presentation/views/dashboard.dart';
import 'package:smart_home/features/on_boarding/data/datasources/on_boarding_local_datasource.dart';
import 'package:smart_home/features/on_boarding/presentation/cubit/on_boarding_cubit.dart';
import 'package:smart_home/features/on_boarding/presentation/views/on_boarding_screen.dart';

part 'router.main.dart';