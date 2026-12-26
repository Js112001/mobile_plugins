import 'package:flutter_test/flutter_test.dart';
import 'package:system_monitor/system_monitor.dart';
import 'package:system_monitor/system_monitor_platform_interface.dart';
import 'package:system_monitor/system_monitor_method_channel.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockSystemMonitorPlatform
    with MockPlatformInterfaceMixin
    implements SystemMonitorPlatform {

  @override
  Future<String?> getPlatformVersion() => Future.value('42');

  @override
  Future<String?> getDeviceModel() => Future.value('TEST_MANU TEST_MODEl_32');

}

void main() {
  final SystemMonitorPlatform initialPlatform = SystemMonitorPlatform.instance;

  test('$MethodChannelSystemMonitor is the default instance', () {
    expect(initialPlatform, isInstanceOf<MethodChannelSystemMonitor>());
  });

  test('getPlatformVersion', () async {
    SystemMonitor systemMonitorPlugin = SystemMonitor();
    MockSystemMonitorPlatform fakePlatform = MockSystemMonitorPlatform();
    SystemMonitorPlatform.instance = fakePlatform;

    expect(await systemMonitorPlugin.getPlatformVersion(), '42');
  });
  test('getPlatformVersion', () async {
    SystemMonitor systemMonitorPlugin = SystemMonitor();
    MockSystemMonitorPlatform fakePlatform = MockSystemMonitorPlatform();
    SystemMonitorPlatform.instance = fakePlatform;

    expect(await systemMonitorPlugin.getDeviceModel(), 'TEST_MANU TEST_MODEl_32');
  });
}
