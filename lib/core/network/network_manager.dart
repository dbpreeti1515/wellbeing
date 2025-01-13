import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../components/snackbar/app_snackbar.dart';

class NetworkManager extends GetxController {
  static NetworkManager get instance => Get.find();

  final Connectivity _connectivity = Connectivity();
  late StreamSubscription<List<ConnectivityResult>> _connectivitySubscription;
  final Rx<ConnectivityResult> _connectionStatus = ConnectivityResult.none.obs;

  // Initialize the network manager and set up a stream to continually check the connection status.
  @override
  void onInit() {
    super.onInit();
    isConnected();
    _connectivitySubscription = _connectivity.onConnectivityChanged.listen((List<ConnectivityResult> results) {
      final result = results.isNotEmpty ? results.last : ConnectivityResult.none;
      _updateConnectionStatus(result);
    });
  }

  // Update the connection status based on changes in connectivity and show a relevant popup for no internet connection.
  Future<void> _updateConnectionStatus(ConnectivityResult result) async {
    _connectionStatus.value = result;
    if (_connectionStatus.value == ConnectivityResult.none) {
      AppSnackBar.customToastWithIcon(
        message: "You are currently offline.",
        icon: Icons.wifi_off_outlined,
      );
    }
  }

  // Check the internet connection status
  // Return 'true' if connected, 'false' otherwise
  Future<bool> isConnected() async {
    try {
      final results = await _connectivity.checkConnectivity();
      final result = results.isNotEmpty ? results.last : ConnectivityResult.none;
      if (result == ConnectivityResult.none) {
        AppSnackBar.customToastWithIcon(
          message: "You are currently offline.",
          icon: Icons.wifi_off_outlined,
        );
        return false;
      } else {
        return true;
      }
    } on PlatformException catch (_) {
      return false;
    }
  }

  // Dispose or close the native connectivity status
  @override
  void onClose() {
    super.onClose();
    _connectivitySubscription.cancel();
  }
}
