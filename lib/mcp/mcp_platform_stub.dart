import 'package:screentime/utils/device_snapshot.dart';

// Web build: none of this exists in the browser extension.

bool syncEnabled() => false;
DateTime? syncedAt() => null;
String thisDeviceName() => '';
List<DeviceSnapshot> peers() => const [];
Future<void> setIdleTimeout(int seconds) async {}
void setBlockingBehavior(String value) {}
