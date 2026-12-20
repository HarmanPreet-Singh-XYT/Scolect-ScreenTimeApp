
import 'package:flutter_test/flutter_test.dart';
import 'package:screentime/ai/ai_memory_tools.dart';
import 'package:screentime/ai/ai_models.dart';
import 'package:screentime/ai/ai_settings.dart';
import 'package:screentime/sections/controller/settings_data_controller.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await SettingsManager().init();
  });

  group('memory tools', () {
    test('remember saves, dedupes and forget removes', () {
      expect(AiMemoryTools.run('remember', {'note': '  Studies   9 to 12 '}), 'Saved.');
      expect(AiSettings.memory, ['Studies 9 to 12']);
      expect(AiMemoryTools.run('remember', {'note': 'studies 9 to 12'}), 'Already saved.');
      expect(AiMemoryTools.run('forget', {'text': 'studies'}), startsWith('Removed 1'));
      expect(AiSettings.memory, isEmpty);
      expect(AiMemoryTools.run('forget', {'text': 'x'}), contains('Say which'));
    });

    test('memory has a size limit', () {
      for (var i = 0; i < AiSettings.memoryLimit; i++) {
        AiMemoryTools.run('remember', {'note': 'note $i'});
      }
      expect(AiMemoryTools.run('remember', {'note': 'one more'}), contains('full'));
      expect(AiSettings.memory.length, AiSettings.memoryLimit);
    });

    test('empty note is refused', () {
      expect(AiMemoryTools.run('remember', {'note': '   '}), 'Nothing to save.');
    });
  });

  group('effort', () {
    test('settings round trip', () {
      expect(AiSettings.effort, isNull);
      AiSettings.setValue('effort', 'high');
      expect(AiSettings.effort, AiEffort.high);
      AiSettings.setValue('effort', 'bogus');
      expect(AiSettings.effort, isNull);
    });
  });
}
