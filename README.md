<div align="center">

<img src="assets/icons/logo.png" width="110" alt="">

# Scolect

**Take control of your digital habits**

[![Release](https://img.shields.io/github/v/release/HarmanPreet-Singh-XYT/Scolect-ScreenTimeApp?color=4e7bff)](https://github.com/HarmanPreet-Singh-XYT/Scolect-ScreenTimeApp/releases/latest)
[![Flutter](https://img.shields.io/badge/Flutter-3.38%2B-4e7bff?logo=flutter&logoColor=white)](https://flutter.dev)
[![Languages](https://img.shields.io/badge/languages-12-1e293b)](#more-screenshots)
[![License](https://img.shields.io/badge/license-AGPL--3.0-1e293b)](LICENSE)
[![Stars](https://img.shields.io/github/stars/HarmanPreet-Singh-XYT/Scolect-ScreenTimeApp?style=flat&color=1e293b)](https://github.com/HarmanPreet-Singh-XYT/Scolect-ScreenTimeApp/stargazers)

<a href="https://apps.microsoft.com/detail/9phbzxnpvhsq?hl=en-US&gl=CA"><img height="46" src="https://art.maximjsx.com/api/button?text=Windows&color=4e7bff&icon=box" alt="Get it from the Microsoft Store"></a>
<a href="https://github.com/HarmanPreet-Singh-XYT/Scolect-ScreenTimeApp/releases/latest"><img height="46" src="https://art.maximjsx.com/api/button?text=macOS&color=1e293b&icon=box" alt="Download for macOS"></a>
<a href="https://chromewebstore.google.com/detail/scolect-%E2%80%93-screen-time-web/bhmdflomhhikleikahmfmjbpfmfglbff"><img height="46" src="https://art.maximjsx.com/api/button?text=Chrome&color=1e293b&icon=globe" alt="Add to Chrome"></a>

[Website](https://scolect.com) | [Install](#install) | [Connect an AI assistant](#connect-an-ai-assistant) | [Privacy](#privacy) | [FAQ](#faq)

<img src="demo/1.png" alt="Scolect overview with today's screen time, productive time and most used apps">

</div>

Scolect is a screen time tracker for Windows, macOS and Chrome. It shows how long you use each app and website, and how much of that time was productive. You can set limits, block what distracts you and work in focus sessions. The desktop app and the browser extension work on their own or together.

## What it does

| Alerts and limits | Every app in detail |
|---|---|
| ![Alerts and limits](demo/2.png) | ![Usage of a single app](demo/3.png) |
| **Focus mode** | **Your own themes** |
| ![Focus mode with a Pomodoro timer](demo/6.png) | ![Theme editor](demo/4.png) |

| Area | Included |
|---|---|
| Dashboard | Today's screen time, productive time and productivity score, your most used apps, focus sessions |
| Tracking | Apps in the foreground, websites through the extension, idle detection, automatic categories |
| Apps | Search and filter, mark as productive or not, hide an app or stop tracking it, settings and limits per app |
| Limits | For the whole day, per app or per category, with an alert, a soft block or a hard block. Pop-ups, system notifications and sounds can be set separately |
| Focus | Pomodoro timer with Deep Work (60 min), Quick Tasks (25 min) and Reading (45 min), your own work and break times, break reminders, a session history, trends and how your focus time is divided |
| Reports | Daily trends, categories, morning to night, comparison by week, any date range, recommendations based on your patterns, Excel export |
| Parental controls | A PIN for limits and settings, downtime schedules, requests for more time (desktop) |
| AI | A built-in assistant with your own API key or a local model, and an MCP server for other assistants |
| Look | Light, dark and system mode, your own themes where every color can be changed, with a live preview, import and export |
| Data | Backup and restore as JSON (replace, merge or append), reset the statistics and keep the settings |
| Everyday use | Tray icon with a quick view, start with the system, start minimized |

### More screenshots

| Idle detection | Backup and restore | 12 languages |
|---|---|---|
| ![Idle detection](demo/7.png) | ![Backup and restore](demo/5.png) | ![Languages](demo/8.png) |

Arabic, Bengali, Chinese, English, French, Hindi, Indonesian, Japanese, Portuguese, Russian, Spanish and Urdu.

<details>
<summary>What is in the Excel report</summary>

| Sheet | Content |
|---|---|
| Summary | Key numbers with trends |
| Daily breakdown | Usage per day with sparklines |
| Apps | Ranking with usage levels |
| Insights | Recommendations based on your patterns |

Examples of insights:

- "Excellent Productivity: 78% of your screen time is productive work! 🎯"
- "Your most active time is around 3 PM ⏰"
- "Consider setting app limits on leisure applications 🎮"

</details>

## Install

| Platform | How |
|---|---|
| Windows 10 and 11 | [Microsoft Store](https://apps.microsoft.com/detail/9phbzxnpvhsq?hl=en-US&gl=CA), verified and updates itself |
| macOS | `.dmg` or `.zip` from the [releases](https://github.com/HarmanPreet-Singh-XYT/Scolect-ScreenTimeApp/releases/latest), drag Scolect to Applications |
| Chrome | [Chrome Web Store](https://chromewebstore.google.com/detail/scolect-%E2%80%93-screen-time-web/bhmdflomhhikleikahmfmjbpfmfglbff), on its own or together with the desktop app, updates itself. Pin it to see your web time quickly |
| Linux | In development |

> [!NOTE]
> On macOS, right-click the app and choose **Open** the first time. Tracking needs the Accessibility permission. Keyboard tracking is optional and needs Input Monitoring.

## Using it

1. Start Scolect. It finds and sorts your apps by itself.
2. Mark apps as productive or not in **Applications**.
3. Set your daily limit and limits per app in **Alerts & Limits**.
4. Leave it running in the tray, and turn on **Launch at Startup** so no day is missing.
5. Look at your trends in **Usage Analytics** and export a report from there.
6. Start a Pomodoro session in **Focus Mode** when you want to concentrate.

Back up your data now and then under **Settings > Data Management**.

## Connect an AI assistant

The desktop app has an MCP server, so assistants such as Claude or Codex can read your usage, limits and focus sessions. It is off by default, listens only on your own computer, gives every assistant its own access code and is read-only until you allow changes.

1. Open the AI assistant in the title bar, then **AI settings > MCP server**.
2. Switch on **Let AI assistants connect**.
3. Choose your app under **Connect your AI app** and follow the steps.

Setup by hand and all tools are in [MCP.md](MCP.md).

## Privacy

Your usage data is stored on your device and there is no cloud sync. Two things can leave your computer:

- **AI, only if you set it up.** The built-in assistant sends your question and the data it needs, such as app names and times, to the provider you connect. With a local model nothing is sent. You can limit what it may read.
- **Anonymous crash reports** through Sentry, with the error details, your OS version and the app version. They contain no usage data or app names. You can turn them off in **Settings > Data > Crash Reporting**.

## Build it

You need Flutter 3.38 or newer.

```bash
git clone https://github.com/HarmanPreet-Singh-XYT/Scolect-ScreenTimeApp.git
cd Scolect-ScreenTimeApp
flutter pub get
flutter run -d windows     # or: flutter run -d macos
```

| Target | Command |
|---|---|
| Windows | `flutter build windows` |
| macOS | `flutter build macos` |
| Browser extension (Chrome and Firefox) | `./build_extension.sh`, see [BUILD_EXTENSION.md](BUILD_EXTENSION.md) |

Scolect is written in Flutter with Fluent UI. Data is stored with Hive and Shared Preferences, charts come from fl_chart, percentage_indicator and pie_chart, and the active window is read through native code: `ForegroundWindow.cpp` and FFI on Windows, and its own code on macOS.

## Known issues

| Where | Problem | What helps |
|---|---|---|
| Windows | The app opens at every startup although that is turned off | Turn on **Launch as Minimized** |
| macOS | Nothing is tracked | Allow Scolect under **Accessibility** in the privacy settings |
| macOS | Keyboard activity is not tracked | Allow it under **Input Monitoring** |
| All | "Hive is not opening" | Clear the data in the settings, or delete the files in the Documents folder |

Everything else is in the [issues](https://github.com/HarmanPreet-Singh-XYT/Scolect-ScreenTimeApp/issues).

## FAQ

<details>
<summary>How does Scolect track screen time?</summary>

It looks at which app is in the foreground and measures how long it stays there. The extension does the same for website domains.

</details>

<details>
<summary>Does it slow down my computer?</summary>

Scolect is designed to be lightweight, with minimal impact on battery and CPU while it runs in the background.

</details>

<details>
<summary>Can I use it on several devices?</summary>

Yes. Export your data with **Backup & Restore** and import it on the other device. When importing you can replace, merge or append.

</details>

<details>
<summary>Can I choose which apps are tracked?</summary>

Yes. In **Applications** you can hide an app, stop tracking it or mark it as productive or not.

</details>

<details>
<summary>Is it free?</summary>

Yes, in both stores and here.

</details>

## Contributing

Bug reports, ideas, translations and code are welcome. Fork the repository, work on a branch, follow [Effective Dart](https://dart.dev/guides/language/effective-dart), run `flutter analyze` before you commit, comment complex logic and add tests for new features. More in [CONTRIBUTING.md](CONTRIBUTING.md).

## Support

Open an [issue](https://github.com/HarmanPreet-Singh-XYT/Scolect-ScreenTimeApp/issues), write to harman@scolect.com or to `harmanpreet_singh` on Discord. If Scolect helps you, a ⭐ here or a rating in the [Microsoft Store](https://apps.microsoft.com/detail/9phbzxnpvhsq?hl=en-US&gl=CA) or the [Chrome Web Store](https://chromewebstore.google.com/detail/scolect-%E2%80%93-screen-time-web/bhmdflomhhikleikahmfmjbpfmfglbff) helps back, and you can [buy me a coffee](https://buymeacoffee.com/harmanpreetsingh.xyt).

## License

[GNU Affero General Public License v3.0](LICENSE)

**Third-party data:** the website categories in [`assets/data/website_categories.json`](assets/data/website_categories.json) include domain lists adapted from the [UT1 Blacklists](https://dsi.ut-capitole.fr/blacklists/) by Université Toulouse 1 Capitole, licensed under [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/). That data file remains under CC BY-SA 4.0. Sources and the changes made are listed in [`assets/data/README.md`](assets/data/README.md).

Built with [Flutter](https://flutter.dev/), [Fluent UI](https://pub.dev/packages/fluent_ui) and [fl_chart](https://pub.dev/packages/fl_chart).
