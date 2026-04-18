import 'package:flutter/material.dart';
import 'pages/login_page.dart';
import 'pages/dashboard_page.dart';
import 'pages/counter_page.dart';
import 'pages/profile_page.dart';
import 'pages/setting_page.dart';

Route<dynamic>? generateRoute(RouteSettings settings) {
  Widget page;

  if (settings.name!.startsWith('/profile/')) {
    final username = settings.name!.split('/profile/')[1];
    page = ProfilePage(username: username);
  } else {
    switch (settings.name) {
      case '/login':
        page = LoginPage();
        break;
      case '/dashboard':
        page = DashboardPage();
        break;
      case '/counter':
        page = CounterPage();
        break;
      case '/setting':
        page = SettingPage();
        break;
      default:
        return null;
    }
  }

  //  ANIMASI SLIDE + FADE
  return PageRouteBuilder(
    pageBuilder: (_, animation, secondaryAnimation) => page,
    transitionsBuilder: (_, animation, secondaryAnimation, child) {
      return FadeTransition(
        opacity: animation,
        child: SlideTransition(
          position: Tween<Offset>(
            begin: Offset(1, 0),
            end: Offset.zero,
          ).animate(animation),
          child: child,
        ),
      );
    },
  );
}
