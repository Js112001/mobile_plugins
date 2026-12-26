import 'system_monitor_platform_interface.dart';

class SystemMonitor {
  Future<String?> getPlatformVersion() {
    return SystemMonitorPlatform.instance.getPlatformVersion();
  }

  Future<String?> getDeviceModel() {
    return SystemMonitorPlatform.instance.getDeviceModel();
  }

  Future<int?> getBatteryLevel() {
    return SystemMonitorPlatform.instance.getBatteryLevel();
  }
}
