import 'package:flutter/services.dart';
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

  @override
  Future<int?> getBatteryLevel() => Future.value(12);

}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final platform = MethodChannelSystemMonitor();
  const channel = MethodChannel('system_monitor');
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;

  tearDown(() => messenger.setMockMethodCallHandler(channel, null));

  test('getPlatformVersion', () async {
    SystemMonitor systemMonitorPlugin = SystemMonitor();
    MockSystemMonitorPlatform fakePlatform = MockSystemMonitorPlatform();
    SystemMonitorPlatform.instance = fakePlatform;

    expect(await systemMonitorPlugin.getPlatformVersion(), '42');
  });
  test('getDeviceModel', () async {
    SystemMonitor systemMonitorPlugin = SystemMonitor();
    MockSystemMonitorPlatform fakePlatform = MockSystemMonitorPlatform();
    SystemMonitorPlatform.instance = fakePlatform;

    expect(await systemMonitorPlugin.getDeviceModel(), 'TEST_MANU TEST_MODEl_32');
  });

  test('getBatteryLevel returns the native value', () async {
    messenger.setMockMethodCallHandler(channel, (MethodCall call) async {
      expect(call.method, 'getBatteryLevel'); // guards against name typos
      return 55;
    });

    expect(await platform.getBatteryLevel(), 55);
  });

  test('getBatteryLevel surfaces a PlatformException', () async {
    messenger.setMockMethodCallHandler(channel, (MethodCall call) async {
      throw PlatformException(code: 'UNAVAILABLE', message: 'Battery level not available');
    });

    expect(
      platform.getBatteryLevel(),
      throwsA(isA<PlatformException>().having((e) => e.code, 'code', 'UNAVAILABLE')),
    );
  });
}
