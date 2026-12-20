import 'package:fluent_ui/fluent_ui.dart';
import 'package:screentime/l10n/app_localizations.dart';
import 'package:screentime/sections/widgets/Settings/reusables.dart';

import '../ai_config.dart';
import 'ai_chat_page.dart';

/// Small card on the main Settings page that leads to the AI settings.
class AiSettingsCard extends StatefulWidget {
  const AiSettingsCard({super.key});

  @override
  State<AiSettingsCard> createState() => _AiSettingsCardState();
}

class _AiSettingsCardState extends State<AiSettingsCard> {
  final AiProviders _providers = AiProviders.instance;

  @override
  void initState() {
    super.initState();
    _providers.load();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return ListenableBuilder(
      listenable: _providers,
      builder: (context, _) {
        final n = _providers.providers.length;
        return SettingsCard(
          title: l10n.aiCardTitle,
          icon: FluentIcons.robot,
          children: [
            SettingRow(
              title: l10n.aiCardDescription,
              description: n == 0 ? l10n.aiCardStatusNone : l10n.aiCardStatusProvider(n),
              showDivider: false,
              control: FilledButton(
                onPressed: () => AiNavigator.open(kAiSettingsIndex),
                child: Text(l10n.aiCardOpen),
              ),
            ),
          ],
        );
      },
    );
  }
}
