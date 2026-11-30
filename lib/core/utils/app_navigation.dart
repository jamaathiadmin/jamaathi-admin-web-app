import 'package:flutter/material.dart';
import '../../features/dashboard/presentation/pages/dashboard_page.dart';
import '../../features/masjid/presentation/pages/masjid_management_page.dart';
import '../../features/executive/presentation/pages/executive_management_page.dart';
import '../../features/digital_clock/presentation/pages/clock_production_page.dart';
import '../../features/digital_clock/presentation/pages/clock_management_page.dart';
import '../../features/distributor/presentation/pages/distributor_management_page.dart';
import '../../features/dispatch/presentation/pages/dispatch_management_page.dart';
import '../../features/reports/presentation/pages/masjid_report_page.dart';
import '../../features/reports/presentation/pages/executive_report_page.dart';

class AppNavigation {
  AppNavigation._();

  static void navigateTo(BuildContext context, String pageKey, {String? currentPage}) {
    if (pageKey == currentPage) return;

    Widget targetPage;
    if (pageKey == 'Overview') {
      targetPage = const DashboardPage();
    } else if (pageKey == 'Masjid') {
      targetPage = const MasjidManagementPage();
    } else if (pageKey == 'Executive') {
      targetPage = const ExecutiveManagementPage();
    } else if (pageKey == 'Distributors') {
      targetPage = const DistributorManagementPage();
    } else if (pageKey == 'Dispatch Management') {
      targetPage = const DispatchManagementPage();
    } else if (pageKey == 'Home Clock Production') {
      targetPage = const ClockProductionPage(category: 'Home');
    } else if (pageKey == 'Home Clock Management') {
      targetPage = const ClockManagementPage(category: 'Home');
    } else if (pageKey == 'Masjid Clock Management' || pageKey == 'Clock Management') {
      targetPage = const ClockManagementPage(category: 'Masjid');
    } else if (pageKey == 'Masjid Clock Production' || pageKey == 'Clock Production' || pageKey == 'Digital Clock') {
      targetPage = const ClockProductionPage(category: 'Masjid');
    } else if (pageKey == 'Executive Report') {
      targetPage = const ExecutiveReportPage();
    } else if (pageKey == 'Masjid Report' || pageKey == 'Reports') {
      targetPage = const MasjidReportPage();
    } else {
      return;
    }

    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) => targetPage,
        transitionDuration: Duration.zero,
        reverseTransitionDuration: Duration.zero,
      ),
    );
  }
}
