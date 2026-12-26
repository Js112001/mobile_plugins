import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'system_monitor_platform_interface.dart';

/// An implementation of [SystemMonitorPlatform] that uses method channels.
class MethodChannelSystemMonitor extends SystemMonitorPlatform {
  /// The method channel used to interact with the native platform.
  @visibleForTesting
  final methodChannel = const MethodChannel('system_monitor');

  @override
  Future<String?> getPlatformVersion() async {
    final version = await methodChannel.invokeMethod<String>('getPlatformVersion');
    return version;
  }

  @override
  Future<String?> getDeviceModel() async {
    final model = await methodChannel.invokeMethod<String>('getDeviceModel');
    return model;
  }

  @override
  Future<int?> getBatteryLevel() async {
    final level = await methodChannel.invokeMethod<int>('getBatteryLevel');
    return level;
  }
}
