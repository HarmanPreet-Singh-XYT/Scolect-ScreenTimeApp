import 'package:screentime/sections/controller/application_controller.dart';
import 'package:screentime/sections/controller/services/app_blocking_service.dart';
import 'package:screentime/utils/device_snapshot.dart';
import 'package:screentime/utils/device_sync.dart';

// Desktop-only pieces behind [McpFeatures] (they use dart:io or native code).

bool syncEnabled() => DeviceSync.instance.enabled;
DateTime? syncedAt() => DeviceSync.instance.lastSyncedAt;
String thisDeviceName() => DeviceSync.instance.deviceName;
List<DeviceSnapshot> peers() => DeviceSync.instance.peers;

Future<void> setIdleTimeout(int seconds) =>
    BackgroundAppTracker().updateIdleTimeout(seconds);

void setBlockingBehavior(String value) => AppBlockingService().setBehavior(
    value == 'soft'
        ? BlockingBehavior.soft
        : value == 'hard'
            ? BlockingBehavior.hard
            : BlockingBehavior.none);
