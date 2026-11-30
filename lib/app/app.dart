import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'theme/app_theme.dart';
import '../features/auth/data/repositories/auth_repository_impl.dart';
import '../features/auth/presentation/bloc/auth_bloc.dart';
import '../features/auth/presentation/pages/login_page.dart';
import '../features/dashboard/data/repositories/dashboard_repository_impl.dart';
import '../features/dashboard/presentation/bloc/dashboard_bloc.dart';
import '../features/masjid/data/repositories/masjid_repository_impl.dart';
import '../features/masjid/presentation/bloc/masjid_bloc.dart';
import '../features/executive/data/repositories/executive_repository_impl.dart';
import '../features/executive/presentation/bloc/executive_bloc.dart';
import '../features/digital_clock/data/repositories/digital_clock_repository_impl.dart';
import '../features/digital_clock/presentation/bloc/digital_clock_bloc.dart';
import '../features/distributor/data/repositories/distributor_repository_impl.dart';
import '../features/distributor/presentation/bloc/distributor_bloc.dart';
import '../features/dispatch/data/repositories/dispatch_repository_impl.dart';
import '../features/dispatch/presentation/bloc/dispatch_bloc.dart';
import '../features/reports/data/repositories/reports_repository_impl.dart';
import '../features/reports/presentation/bloc/reports_bloc.dart';

class JamaathApp extends StatelessWidget {
  const JamaathApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<AuthBloc>(
          create: (_) => AuthBloc(
            authRepository: AuthRepositoryImpl(),
          ),
        ),
        BlocProvider<DashboardBloc>(
          create: (_) => DashboardBloc(
            repository: DashboardRepositoryImpl(),
          ),
        ),
        BlocProvider<MasjidBloc>(
          create: (_) => MasjidBloc(
            repository: MasjidRepositoryImpl(),
          ),
        ),
        BlocProvider<ExecutiveBloc>(
          create: (_) => ExecutiveBloc(
            repository: ExecutiveRepositoryImpl(),
          ),
        ),
        BlocProvider<DigitalClockBloc>(
          create: (_) => DigitalClockBloc(
            repository: DigitalClockRepositoryImpl(),
          ),
        ),
        BlocProvider<DistributorBloc>(
          create: (_) => DistributorBloc(
            repository: DistributorRepositoryImpl(),
          ),
        ),
        BlocProvider<DispatchBloc>(
          create: (_) => DispatchBloc(
            repository: DispatchRepositoryImpl(),
          ),
        ),
        BlocProvider<ReportsBloc>(
          create: (_) => ReportsBloc(
            repository: ReportsRepositoryImpl(),
          ),
        ),
      ],
      child: MaterialApp(
        title: 'Jamaath Web Management',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        builder: (context, child) {
          final mediaQuery = MediaQuery.of(context);
          return MediaQuery(
            data: mediaQuery.copyWith(
              textScaler: const TextScaler.linear(0.88),
            ),
            child: child!,
          );
        },
        home: const LoginPage(),
      ),
    );
  }
}
