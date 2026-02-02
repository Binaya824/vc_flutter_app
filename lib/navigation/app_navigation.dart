import 'package:flutter/material.dart';
import '../services/config_service.dart';

class AppNavigation {
  static final AppNavigation instance = AppNavigation._internal();
  AppNavigation._internal();

  final ValueNotifier<int> tabIndex = ValueNotifier<int>(0);

  final ConfigService _service = ConfigService();

  /// Called when navbar item tapped
  void goToIndex(int index) {
    tabIndex.value = index;
  }

  /// Called when a widget wants to navigate by route string
  Future<void> goToRoute(String route) async {
    final navConfig = await _service.getNavConfig();

    final items = (navConfig["items"] as List)
        .where((item) => item["visible"] == true)
        .toList();

    final index = items.indexWhere((item) => item["route"] == route);

    if (index != -1) {
      tabIndex.value = index;
    }
  }
}
