import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'system_monitor_method_channel.dart';

abstract class SystemMonitorPlatform extends PlatformInterface {
  /// Constructs a SystemMonitorPlatform.
  SystemMonitorPlatform() : super(token: _token);

  static final Object _token = Object();

  static SystemMonitorPlatform _instance = MethodChannelSystemMonitor();

  /// The default instance of [SystemMonitorPlatform] to use.
  ///
  /// Defaults to [MethodChannelSystemMonitor].
  static SystemMonitorPlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [SystemMonitorPlatform] when
  /// they register themselves.
  static set instance(SystemMonitorPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<String?> getPlatformVersion() {
    throw UnimplementedError('platformVersion() has not been implemented.');
  }

  Future<String?> getDeviceModel() {
    throw UnimplementedError('getDeviceModel() has not been implemented.');
  }

  Future<int?> getBatteryLevel() {
    throw UnimplementedError('getDeviceModel() has not been implemented.');
  }
}
