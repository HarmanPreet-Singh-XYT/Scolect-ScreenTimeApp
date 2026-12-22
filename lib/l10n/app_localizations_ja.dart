// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get appWindowTitle => 'Scolect - スクリーンタイム＆アプリ使用状況追跡';

  @override
  String get appName => 'Scolect';

  @override
  String get appTitle => '生産的なスクリーンタイム';

  @override
  String get sidebarTitle => 'スクリーンタイム';

  @override
  String get sidebarSubtitle => 'オープンソース';

  @override
  String get startupDataStoreWarningTitle => '使用状況データを読み込めませんでした';

  @override
  String startupDataStoreWarningBody(String path) {
    return 'Scolect がデータストレージを開けなかったため、スクリーンタイムが記録されていません。詳細は $path に保存されました。';
  }

  @override
  String get trayShowWindow => 'ウィンドウを表示';

  @override
  String get trayStartFocusMode => '集中モードを開始';

  @override
  String get trayStopFocusMode => '集中モードを停止';

  @override
  String get trayReports => 'レポート';

  @override
  String get trayAlertsLimits => 'アラート＆制限';

  @override
  String get trayApplications => 'アプリケーション';

  @override
  String get trayDisableNotifications => '通知を無効化';

  @override
  String get trayEnableNotifications => '通知を有効化';

  @override
  String get trayVersionPrefix => 'バージョン: ';

  @override
  String trayVersion(String version) {
    return 'バージョン: $version';
  }

  @override
  String get trayExit => '終了';

  @override
  String get navOverview => '概要';

  @override
  String get navApplications => 'アプリケーション';

  @override
  String get navAlertsLimits => 'アラート＆制限';

  @override
  String get navReports => 'レポート';

  @override
  String get navFocusMode => '集中モード';

  @override
  String get navBrowser => 'ブラウザ';

  @override
  String get navSettings => '設定';

  @override
  String get navHelp => 'ヘルプ';

  @override
  String get navPrivate => 'プライベート';

  @override
  String get helpTitle => 'ヘルプ';

  @override
  String get faqCategoryGeneral => '一般的な質問';

  @override
  String get faqCategoryApplications => 'アプリケーション管理';

  @override
  String get faqCategoryReports => '使用状況分析＆レポート';

  @override
  String get faqCategoryAlerts => 'アラート＆制限';

  @override
  String get faqCategoryFocusMode => '集中モード＆ポモドーロタイマー';

  @override
  String get faqCategorySettings => '設定＆カスタマイズ';

  @override
  String get faqCategoryBrowser => 'ブラウザ拡張機能';

  @override
  String get faqCategoryTroubleshooting => 'トラブルシューティング';

  @override
  String get faqGeneralQ1 => 'このアプリはどのようにスクリーンタイムを追跡しますか？';

  @override
  String get faqGeneralA1 =>
      'このアプリは、デバイスの使用状況をリアルタイムで監視し、さまざまなアプリケーションでの使用時間を追跡します。総スクリーンタイム、生産的な時間、アプリケーション固有の使用状況など、デジタル習慣に関する包括的な洞察を提供します。';

  @override
  String get faqGeneralQ2 => 'アプリが「生産的」とされる基準は何ですか？';

  @override
  String get faqGeneralA2 =>
      '「アプリケーション」セクションでアプリを手動で生産的としてマークできます。生産的なアプリは、仕事関連または有益なアプリケーションに費やしたスクリーンタイムの割合を計算する生産性スコアに貢献します。';

  @override
  String get faqGeneralQ3 => 'スクリーンタイム追跡はどの程度正確ですか？';

  @override
  String get faqGeneralA3 =>
      'このアプリは、システムレベルの追跡を使用して、デバイス使用量を正確に測定します。各アプリケーションのフォアグラウンド時間をバッテリーへの影響を最小限に抑えながらキャプチャします。';

  @override
  String get faqGeneralQ4 => 'アプリのカテゴリ分類をカスタマイズできますか？';

  @override
  String get faqGeneralA4 =>
      'もちろんです！「アプリケーション」セクションで、カスタムカテゴリを作成し、アプリを特定のカテゴリに割り当て、これらの割り当てを簡単に変更できます。これにより、より意味のある使用状況分析を作成できます。';

  @override
  String get faqGeneralQ5 => 'このアプリからどのような洞察を得られますか？';

  @override
  String get faqGeneralA5 =>
      'このアプリは、生産性スコア、時間帯別の使用パターン、詳細なアプリケーション使用状況、集中セッション追跡、グラフや円グラフなどの視覚的分析を含む包括的な洞察を提供し、デジタル習慣を理解し改善するのに役立ちます。';

  @override
  String get faqGeneralQ6 => '対応言語は何ですか？言語はどう変更しますか？';

  @override
  String get faqGeneralA6 =>
      '言語は［設定］の［一般］セクションで変更できます。利用可能な言語はすべてそこに一覧表示されます。翻訳は英語からAIで生成されているため、不完全な箇所がある場合があります。誤りを見つけた場合は、設定内の［バグを報告］ボタンから報告するか、GitHubでissueを作成してください。翻訳への貢献を歓迎します！';

  @override
  String get faqAppsQ1 => '特定のアプリを追跡から非表示にするにはどうすればよいですか？';

  @override
  String get faqAppsA1 => '「アプリケーション」セクションで、アプリの表示を切り替えることができます。';

  @override
  String get faqAppsQ2 => 'アプリケーションを検索およびフィルタリングできますか？';

  @override
  String get faqAppsA2 =>
      'はい、「アプリケーション」セクションには検索機能とフィルタリングオプションがあります。カテゴリ、生産性ステータス、追跡ステータス、表示状態でアプリをフィルタリングできます。';

  @override
  String get faqAppsQ3 => 'アプリケーションにはどのような編集オプションがありますか？';

  @override
  String get faqAppsA3 =>
      '各アプリケーションについて、カテゴリの割り当て、生産性ステータス、使用状況の追跡、レポートでの表示、個別の1日の時間制限を編集できます。';

  @override
  String get faqAppsQ4 => 'アプリケーションのカテゴリはどのように決定されますか？';

  @override
  String get faqAppsA4 =>
      '初期のカテゴリはシステムによって提案されますが、ワークフローと好みに基づいてカスタムカテゴリを作成、変更、割り当てることができます。';

  @override
  String get faqAppsQ5 => 'アプリの時間が非常に短い、またはゼロと表示されるのはなぜですか？';

  @override
  String get faqAppsA5 =>
      'トラッキングは、アプリが初めてフォアグラウンドで検出された時点から始まります。Scolectをインストールしたばかりの場合、過去の使用履歴は利用できず、今後の時間のみが記録されます。時間が非常に短い場合は、そのアプリに一瞬切り替えてすぐ離れたことを意味するのが一般的です。';

  @override
  String get faqReportsQ1 => 'どのような種類のレポートが利用できますか？';

  @override
  String get faqReportsA1 =>
      'レポートには以下が含まれます：総スクリーンタイム、生産的な時間、最も使用されているアプリ、集中セッション、1日のスクリーンタイムグラフ、カテゴリ別円グラフ、詳細なアプリケーション使用状況、週間使用傾向、時間帯別使用パターン分析。';

  @override
  String get faqReportsQ2 => 'アプリケーション使用レポートはどの程度詳細ですか？';

  @override
  String get faqReportsA2 =>
      '詳細なアプリケーション使用レポートには、アプリ名、カテゴリ、総使用時間、生産性ステータスが表示され、使用状況サマリー、1日の制限、使用傾向、生産性指標などのより深い洞察を持つ「アクション」セクションがあります。';

  @override
  String get faqReportsQ3 => '時間の経過に伴う使用傾向を分析できますか？';

  @override
  String get faqReportsA3 =>
      'はい！このアプリは週ごとの比較を提供し、過去数週間の使用状況グラフ、1日の平均使用時間、最長セッション、週間合計を表示して、デジタル習慣を追跡するのに役立ちます。';

  @override
  String get faqReportsQ4 => '「使用パターン」分析とは何ですか？';

  @override
  String get faqReportsA4 =>
      '使用パターンは、スクリーンタイムを朝、午後、夕方、夜のセグメントに分割します。これにより、デバイスで最もアクティブな時間帯を理解し、改善すべき領域を特定できます。';

  @override
  String get faqAlertsQ1 => 'スクリーンタイム制限はどの程度細かく設定できますか？';

  @override
  String get faqAlertsA1 =>
      '全体的な1日のスクリーンタイム制限と個別のアプリ制限を設定できます。制限は時間と分で設定でき、必要に応じてリセットまたは調整するオプションがあります。';

  @override
  String get faqAlertsQ2 => 'どのような通知オプションがありますか？';

  @override
  String get faqAlertsA2 =>
      'このアプリは複数の通知タイプを提供します：スクリーンタイムを超えた場合のシステムアラート、カスタマイズ可能な間隔（1、5、15、30、または60分）での頻繁なアラート、集中モード、スクリーンタイム、およびアプリケーション固有の通知の切り替え。';

  @override
  String get faqAlertsQ3 => '制限アラートをカスタマイズできますか？';

  @override
  String get faqAlertsA3 =>
      'はい、アラートの頻度をカスタマイズし、特定のタイプのアラートを有効/無効にし、全体的なスクリーンタイムと個別のアプリケーションに異なる制限を設定できます。';

  @override
  String get faqAlertsQ4 => 'アプリごとに異なる制限を設定できますか？';

  @override
  String get faqAlertsA4 =>
      'はい。［アプリケーション］セクションで任意のアプリの編集パネルを開き、アプリ別の1日の制限を設定できます。［アラート＆制限］セクションから直接設定することもできます。各アプリには独立した制限とリセットサイクルがあります。';

  @override
  String get faqFocusQ1 => 'どのような種類の集中モードがありますか？';

  @override
  String get faqFocusA1 =>
      '利用可能なモードには、ディープワーク（長時間の集中セッション）、クイックタスク（短時間の作業）、リーディングモードがあります。各モードは、作業と休憩時間を効果的に構造化するのに役立ちます。';

  @override
  String get faqFocusQ2 => 'ポモドーロタイマーはどの程度柔軟ですか？';

  @override
  String get faqFocusA2 =>
      'タイマーは高度にカスタマイズ可能です。作業時間、短い休憩の長さ、長い休憩の時間を調整できます。追加オプションには、次のセッションの自動開始と通知設定があります。';

  @override
  String get faqFocusQ3 => '集中モード履歴には何が表示されますか？';

  @override
  String get faqFocusA3 =>
      '集中モード履歴は、1日の集中セッションを追跡し、1日あたりのセッション数、傾向グラフ、平均セッション時間、合計集中時間、作業セッション、短い休憩、長い休憩を分類した時間分布円グラフを表示します。';

  @override
  String get faqFocusQ4 => '集中セッションの進捗を追跡できますか？';

  @override
  String get faqFocusA4 =>
      'このアプリは、再生/一時停止、リロード、設定ボタンを備えた円形タイマーUIを特徴としています。直感的なコントロールで集中セッションを簡単に追跡および管理できます。';

  @override
  String get faqSettingsQ1 => 'どのようなカスタマイズオプションがありますか？';

  @override
  String get faqSettingsA1 =>
      'カスタマイズには、テーマ選択（システム、ライト、ダーク）、言語設定、起動動作、包括的な通知コントロール、データのクリアや設定のリセットなどのデータ管理オプションが含まれます。';

  @override
  String get faqSettingsQ2 => 'フィードバックを送信したり、問題を報告するにはどうすればよいですか？';

  @override
  String get faqSettingsA2 =>
      '設定セクションの下部に、バグを報告、フィードバックを送信、またはサポートに連絡するためのボタンがあります。これらは適切なサポートチャネルにリダイレクトされます。';

  @override
  String get faqSettingsQ3 => 'データをクリアするとどうなりますか？';

  @override
  String get faqSettingsA3 =>
      'データをクリアすると、すべての使用統計、集中セッション履歴、カスタム設定がリセットされます。これは、新しく始めたり、トラブルシューティングに役立ちます。';

  @override
  String get faqSettingsQ4 => 'バグを報告したりフィードバックを送るにはどうすればよいですか？';

  @override
  String get faqSettingsA4 =>
      '［設定］セクションの一番下までスクロールすると、［バグを報告］、［フィードバックを送信］、［サポートに問い合わせ］のボタンがあります。これらをクリックすると、該当するリンクがブラウザで開きます。ScolectのGitHubリポジトリで直接issueを作成することもできます。';

  @override
  String get faqBrowserQ1 => 'ブラウザ拡張機能は何を記録しますか？';

  @override
  String get faqBrowserA1 =>
      '拡張機能は、訪問したすべてのウェブサイトのドメインと滞在時間を記録します。ドメインごと・日ごとの訪問回数も含まれます。すべてのデータはブラウザのストレージにローカル保存され、デバイスの外部には送信されません。';

  @override
  String get faqBrowserQ2 => '拡張機能のモード（スタンドアロン、トラッカーのみ、ハイブリッド）とは何ですか？';

  @override
  String get faqBrowserA2 =>
      'スタンドアロンモードでは、拡張機能が独自のダッシュボードで単独動作し、デスクトップアプリとは接続しません。トラッカーのみモードでは、ブラウザの使用データをScolectデスクトップアプリに送信してネイティブアプリのトラッキングと統合しますが、拡張機能のダッシュボードは使用しません。ハイブリッドモードは両方を行い、拡張機能が独自のダッシュボードを持ちつつ、データをデスクトップアプリにも同期します。';

  @override
  String get faqBrowserQ3 => '拡張機能はデスクトップアプリにどのように接続しますか？';

  @override
  String get faqBrowserA3 =>
      'デスクトップアプリはポート46000（［設定］で変更可能）でローカルHTTPサーバーを実行します。拡張機能が「トラッカーのみ」または「ハイブリッド」モードのとき、閲覧データを定期的にそのアドレスへ送信します。両方のアプリが同じマシン上で実行されている必要があります。デスクトップアプリが起動していない場合でも、拡張機能はローカルでの記録を続け、次に接続が確立されたときに同期します。';

  @override
  String get faqBrowserQ4 => 'ウェブサイトがブロックされるのはなぜですか？';

  @override
  String get faqBrowserA4 =>
      'サイトが1日の制限時間に達し、その制限でブロックが有効になっている場合にブロックされます。制限がリセットされる深夜0時までのカウントダウン付きのブロックページが表示されます。すぐにブロックを解除するには、デスクトップアプリの［アラート＆制限］で、そのサイトの制限を引き上げるか削除するか、ブロックを無効にしてください。';

  @override
  String get faqBrowserQ5 => '拡張機能はシークレット／プライベートモードでも記録しますか？';

  @override
  String get faqBrowserA5 =>
      'いいえ。デフォルトでは、Chrome拡張機能はシークレットタブにアクセスできません。Chromeの拡張機能設定で拡張機能にシークレットモードへのアクセスを明示的に許可すると、それらのタブも記録されますが、プライバシー保護のためデフォルトではオフになっています。';

  @override
  String get faqBrowserQ6 => 'ウェブサイトの使用データはどこで確認できますか？';

  @override
  String get faqBrowserA6 =>
      'ブラウザのツールバーにあるScolectアイコンをクリックして［ダッシュボードを開く］を選ぶか、拡張機能のインデックスページに移動して、拡張機能のダッシュボードを開きます。［ウェブサイト］タブには、記録されたすべてのドメインが、滞在時間、訪問回数、サイトごとの7日間の履歴グラフとともに表示されます。このデータはExcelにエクスポートすることもできます。';

  @override
  String get faqTroubleQ1 => 'データが表示されない、hiveが開かないエラー';

  @override
  String get faqTroubleA1 =>
      'この問題は認識されています。一時的な修正方法は、設定からデータをクリアすることです。それでも機能しない場合は、ドキュメントに移動して、存在する場合は次のファイルを削除してください - harman_screentime_app_usage_box.hiveとharman_screentime_app_usage.lock。アプリを最新バージョンに更新することもお勧めします。';

  @override
  String get faqTroubleQ2 => 'アプリが起動するたびに開く場合、どうすればよいですか？';

  @override
  String get faqTroubleA2 =>
      'これはWindows 10で発生する既知の問題です。一時的な修正方法は、設定で「最小化で起動」を有効にして、最小化で起動するようにすることです。';

  @override
  String get faqTroubleQ3 => 'ブラウザ拡張機能にウェブサイトのデータが表示されない';

  @override
  String get faqTroubleA3 =>
      '拡張機能のインストール後に少なくとも1つのウェブサイトを訪問したか確認してください。インストール前の履歴データはありません。拡張機能に必要な権限があることも確認してください（時間を記録するにはすべてのURLへのアクセスが必要です）。ダッシュボードは開いているのに空の場合は、ダッシュボードのタブを閉じてもう一度開いてみてください。問題が解決しない場合は、拡張機能を削除して再インストールしてください。';

  @override
  String get faqTroubleQ4 => '拡張機能とデスクトップアプリが同期しない';

  @override
  String get faqTroubleA4 =>
      'デスクトップアプリが実行中で、拡張機能のモードが「トラッカーのみ」または「ハイブリッド」（「スタンドアロン」ではない）になっていることを確認してください。両方のポート番号も確認してください。デスクトップアプリの［設定］と拡張機能の［設定］に同じポート（デフォルトは46000）が表示されている必要があります。ファイアウォールやウイルス対策ソフトがローカル接続をブロックすることがあるため、一時的に無効にして試してください。同期が有効なときは、拡張機能に接続インジケーターが表示されます。';

  @override
  String get usageAnalytics => '使用状況分析';

  @override
  String get last7Days => '過去7日間';

  @override
  String get lastMonth => '先月';

  @override
  String get last3Months => '過去3ヶ月';

  @override
  String get lifetime => '全期間';

  @override
  String get custom => 'カスタム';

  @override
  String get loadingAnalyticsData => '分析データを読み込み中...';

  @override
  String get tryAgain => '再試行';

  @override
  String get failedToInitialize => '分析の初期化に失敗しました。アプリケーションを再起動してください。';

  @override
  String unexpectedError(String error) {
    return '予期しないエラーが発生しました: $error。後でもう一度お試しください。';
  }

  @override
  String errorLoadingAnalytics(String error) {
    return '分析データの読み込みエラー: $error。接続を確認して再試行してください。';
  }

  @override
  String get customDialogTitle => 'カスタム';

  @override
  String get dateRange => '日付範囲：';

  @override
  String get specificDate => '特定の日付';

  @override
  String get startDate => '開始日: ';

  @override
  String get endDate => '終了日: ';

  @override
  String get date => '日付';

  @override
  String get cancel => 'キャンセル';

  @override
  String get apply => '適用';

  @override
  String get ok => 'OK';

  @override
  String get invalidDateRange => '無効な日付範囲';

  @override
  String get startDateBeforeEndDate => '開始日は終了日以前でなければなりません。';

  @override
  String get totalScreenTime => '合計スクリーン時間';

  @override
  String get productiveTime => '生産的時間';

  @override
  String get mostUsedApp => '最も使用されたアプリ';

  @override
  String get focusSessions => '集中セッション';

  @override
  String positiveComparison(String percent) {
    return '+$percent% 前期間比';
  }

  @override
  String negativeComparison(String percent) {
    return '$percent% 前期間比';
  }

  @override
  String iconLabel(String title) {
    return '$titleアイコン';
  }

  @override
  String get dailyScreenTime => '日別スクリーン時間';

  @override
  String get categoryBreakdown => 'カテゴリ内訳';

  @override
  String get noDataAvailable => 'データがありません';

  @override
  String sectionLabel(String title) {
    return '$titleセクション';
  }

  @override
  String get detailedApplicationUsage => '詳細なアプリケーション使用状況';

  @override
  String get searchApplications => 'アプリケーションを検索';

  @override
  String get nameHeader => '名前';

  @override
  String get categoryHeader => 'カテゴリ';

  @override
  String get totalTimeHeader => '合計時間';

  @override
  String get productivityHeader => '生産性';

  @override
  String get actionsHeader => 'アクション';

  @override
  String sortByOption(String option) {
    return '並べ替え: $option';
  }

  @override
  String get sortByName => '名前';

  @override
  String get sortByCategory => 'カテゴリ';

  @override
  String get sortByUsage => '使用状況';

  @override
  String get productive => '生産的';

  @override
  String get nonProductive => '非生産的';

  @override
  String get noApplicationsMatch => '検索条件に一致するアプリケーションがありません';

  @override
  String get viewDetails => '詳細を表示';

  @override
  String get usageSummary => '使用状況サマリー';

  @override
  String get usageOverPastWeek => '過去1週間の使用状況';

  @override
  String get usagePatternByTimeOfDay => '時間帯別使用パターン';

  @override
  String get patternAnalysis => 'パターン分析';

  @override
  String get today => '今日';

  @override
  String get dailyLimit => '1日の制限';

  @override
  String get noLimit => '制限なし';

  @override
  String get usageTrend => '使用傾向';

  @override
  String get productivity => '生産性';

  @override
  String get increasing => '増加中';

  @override
  String get decreasing => '減少中';

  @override
  String get stable => '安定';

  @override
  String get avgDailyUsage => '1日平均使用';

  @override
  String get longestSession => '最長セッション';

  @override
  String get weeklyTotal => '週間合計';

  @override
  String get noHistoricalData => '履歴データがありません';

  @override
  String get morning => '朝 (6-12)';

  @override
  String get afternoon => '午後 (12-5)';

  @override
  String get evening => '夕方 (5-9)';

  @override
  String get night => '夜 (9-6)';

  @override
  String get usageInsights => '使用状況の洞察';

  @override
  String get limitStatus => '制限ステータス';

  @override
  String get close => '閉じる';

  @override
  String primaryUsageTime(String appName, String timeOfDay) {
    return '$appNameを主に$timeOfDayに使用しています。';
  }

  @override
  String significantIncrease(String percentage) {
    return '使用量が前期間と比較して大幅に増加しました（$percentage%）。';
  }

  @override
  String get trendingUpward => '使用量は前期間と比較して上昇傾向にあります。';

  @override
  String significantDecrease(String percentage) {
    return '使用量が前期間と比較して大幅に減少しました（$percentage%）。';
  }

  @override
  String get trendingDownward => '使用量は前期間と比較して下降傾向にあります。';

  @override
  String get consistentUsage => '使用量は前期間と比較して一貫しています。';

  @override
  String get markedAsProductive => 'これは設定で生産的なアプリとしてマークされています。';

  @override
  String get markedAsNonProductive => 'これは設定で非生産的なアプリとしてマークされています。';

  @override
  String mostActiveTime(String time) {
    return '最もアクティブな時間は$time頃です。';
  }

  @override
  String get noLimitSet => 'このアプリケーションには使用制限が設定されていません。';

  @override
  String get limitReached => 'このアプリケーションの1日の制限に達しました。';

  @override
  String aboutToReachLimit(String remainingTime) {
    return '残り$remainingTimeで1日の制限に達しようとしています。';
  }

  @override
  String percentOfLimitUsed(int percent, String remainingTime) {
    return '1日の制限の$percent%を使用し、残り$remainingTimeです。';
  }

  @override
  String remainingTime(String time) {
    return '1日の制限のうち$time残っています。';
  }

  @override
  String get todayChart => '今日';

  @override
  String hourPeriodAM(int hour) {
    return '午前$hour時';
  }

  @override
  String hourPeriodPM(int hour) {
    return '午後$hour時';
  }

  @override
  String durationHoursMinutes(int hours, int minutes) {
    return '$hours時間$minutes分';
  }

  @override
  String durationMinutesOnly(int minutes) {
    return '$minutes分';
  }

  @override
  String get alertsLimitsTitle => 'アラート＆制限';

  @override
  String get notificationsSettings => '通知設定';

  @override
  String get overallScreenTimeLimit => '全体的なスクリーンタイム制限';

  @override
  String get applicationLimits => 'アプリケーション制限';

  @override
  String get popupAlerts => 'ポップアップアラート';

  @override
  String get frequentAlerts => '頻繁なアラート';

  @override
  String get soundAlerts => 'サウンドアラート';

  @override
  String get systemAlerts => 'システムアラート';

  @override
  String get dailyTotalLimit => '1日の合計制限: ';

  @override
  String get hours => '時間';

  @override
  String get minutes => '分';

  @override
  String get currentUsage => '現在の使用量: ';

  @override
  String get tableName => '名前';

  @override
  String get tableCategory => 'カテゴリ';

  @override
  String get tableDailyLimit => '1日の制限';

  @override
  String get tableCurrentUsage => '現在の使用量';

  @override
  String get tableStatus => 'ステータス';

  @override
  String get tableActions => 'アクション';

  @override
  String get addLimit => '制限を追加';

  @override
  String get noApplicationsToDisplay => '表示するアプリケーションがありません';

  @override
  String get statusActive => 'アクティブ';

  @override
  String get statusOff => 'オフ';

  @override
  String get durationNone => 'なし';

  @override
  String get addApplicationLimit => 'アプリケーション制限を追加';

  @override
  String get selectApplication => 'アプリケーションを選択';

  @override
  String get selectApplicationPlaceholder => 'アプリケーションを選択してください';

  @override
  String get enableLimit => '制限を有効化: ';

  @override
  String editLimitTitle(String appName) {
    return '制限を編集: $appName';
  }

  @override
  String failedToLoadData(String error) {
    return 'データの読み込みに失敗しました: $error';
  }

  @override
  String get resetSettingsTitle => '設定をリセットしますか？';

  @override
  String get resetSettingsContent => '設定をリセットすると、復元できません。リセットしますか？';

  @override
  String get resetAll => 'すべてリセット';

  @override
  String get refresh => '更新';

  @override
  String get save => '保存';

  @override
  String get add => '追加';

  @override
  String get error => 'エラー';

  @override
  String get retry => '再試行';

  @override
  String get applicationsTitle => 'アプリケーション';

  @override
  String get searchApplication => 'アプリケーションを検索';

  @override
  String get tracking => '追跡中';

  @override
  String get hiddenVisible => '非表示/表示';

  @override
  String get selectCategory => 'カテゴリを選択';

  @override
  String get allCategories => 'すべて';

  @override
  String get tableScreenTime => 'スクリーンタイム';

  @override
  String get tableTracking => '追跡';

  @override
  String get tableHidden => '非表示';

  @override
  String get tableEdit => '編集';

  @override
  String editAppTitle(String appName) {
    return '$appNameを編集';
  }

  @override
  String get categorySection => 'カテゴリ';

  @override
  String get customCategory => 'カスタム';

  @override
  String get customCategoryPlaceholder => 'カスタムカテゴリ名を入力';

  @override
  String get uncategorized => '未分類';

  @override
  String get isProductive => '生産的';

  @override
  String get trackUsage => '使用状況を追跡';

  @override
  String get visibleInReports => 'レポートに表示';

  @override
  String get timeLimitsSection => '時間制限';

  @override
  String get enableDailyLimit => '1日の制限を有効化';

  @override
  String get setDailyTimeLimit => '1日の時間制限を設定:';

  @override
  String get saveChanges => '変更を保存';

  @override
  String errorLoadingData(String error) {
    return '概要データの読み込みエラー: $error';
  }

  @override
  String get focusModeTitle => '集中モード';

  @override
  String get historySection => '履歴';

  @override
  String get trendsSection => '傾向';

  @override
  String get timeDistributionSection => '時間分布';

  @override
  String get sessionHistorySection => 'セッション履歴';

  @override
  String get workSession => '作業セッション';

  @override
  String get shortBreak => '短い休憩';

  @override
  String get longBreak => '長い休憩';

  @override
  String get dateHeader => '日付';

  @override
  String get durationHeader => '時間';

  @override
  String get monday => '月曜日';

  @override
  String get tuesday => '火曜日';

  @override
  String get wednesday => '水曜日';

  @override
  String get thursday => '木曜日';

  @override
  String get friday => '金曜日';

  @override
  String get saturday => '土曜日';

  @override
  String get sunday => '日曜日';

  @override
  String get focusModeSettingsTitle => '集中モード設定';

  @override
  String get modeCustom => 'カスタム';

  @override
  String get modeDeepWork => 'ディープワーク (60分)';

  @override
  String get modeQuickTasks => 'クイックタスク (25分)';

  @override
  String get modeReading => 'リーディング (45分)';

  @override
  String workDurationLabel(int minutes) {
    return '作業時間: $minutes分';
  }

  @override
  String shortBreakLabel(int minutes) {
    return '短い休憩';
  }

  @override
  String longBreakLabel(int minutes) {
    return '長い休憩';
  }

  @override
  String get autoStartNextSession => '次のセッションを自動開始';

  @override
  String get blockDistractions => '集中モード中に気が散るものをブロック';

  @override
  String get enableNotifications => '通知を有効化';

  @override
  String get saved => '保存しました';

  @override
  String errorLoadingFocusModeData(String error) {
    return '集中モードデータの読み込みエラー: $error';
  }

  @override
  String get overviewTitle => '今日の概要';

  @override
  String get startFocusMode => '集中モードを開始';

  @override
  String get loadingProductivityData => '生産性データを読み込み中...';

  @override
  String get noActivityDataAvailable => 'アクティビティデータはまだありません';

  @override
  String get startUsingApplications =>
      'スクリーンタイムと生産性を追跡するには、アプリケーションの使用を開始してください。';

  @override
  String get refreshData => 'データを更新';

  @override
  String get topApplications => 'トップアプリケーション';

  @override
  String get noAppUsageDataAvailable => 'アプリケーション使用データはまだありません';

  @override
  String get noApplicationDataAvailable => 'アプリケーションデータはありません';

  @override
  String get noCategoryDataAvailable => 'カテゴリデータはありません';

  @override
  String get noApplicationLimitsSet => 'アプリケーション制限は設定されていません';

  @override
  String get screenLabel => 'スクリーン';

  @override
  String get timeLabel => 'タイム';

  @override
  String get productiveLabel => '生産的';

  @override
  String get scoreLabel => 'スコア';

  @override
  String get defaultNone => 'なし';

  @override
  String get defaultTime => '0時間0分';

  @override
  String get defaultCount => '0';

  @override
  String get unknownApp => '不明';

  @override
  String get settingsTitle => '設定';

  @override
  String get generalSection => '一般';

  @override
  String get notificationsSection => '通知';

  @override
  String get dataSection => 'データ';

  @override
  String get versionSection => 'バージョン';

  @override
  String get languageTitle => '言語';

  @override
  String get languageDescription => 'アプリケーションの言語';

  @override
  String get startupBehaviourTitle => '起動動作';

  @override
  String get startupBehaviourDescription => 'OS起動時に起動';

  @override
  String get launchMinimizedTitle => '最小化で起動';

  @override
  String get launchMinimizedDescription => 'システムトレイでアプリケーションを起動（Windows 10に推奨）';

  @override
  String get browserExtensionTitle => 'ブラウザ拡張機能';

  @override
  String get browserExtensionDescription =>
      'Scolectブラウザ拡張機能の接続とウェブサイト利用データの同期を許可します';

  @override
  String get crashReportingTitle => 'クラッシュレポート';

  @override
  String get crashReportingDescription =>
      'Scolectの改善に役立つ匿名クラッシュレポートを送信します。個人データや使用履歴は含まれません。';

  @override
  String get notificationsTitle => '通知';

  @override
  String get notificationsAllDescription => 'アプリケーションのすべての通知';

  @override
  String get focusModeNotificationsTitle => '集中モード';

  @override
  String get focusModeNotificationsDescription => '集中モードのすべての通知';

  @override
  String get screenTimeNotificationsTitle => 'スクリーンタイム';

  @override
  String get screenTimeNotificationsDescription => 'スクリーンタイム制限のすべての通知';

  @override
  String get appScreenTimeNotificationsTitle => 'アプリケーションスクリーンタイム';

  @override
  String get appScreenTimeNotificationsDescription =>
      'アプリケーションスクリーンタイム制限のすべての通知';

  @override
  String get frequentAlertsTitle => '頻繁なアラート間隔';

  @override
  String get frequentAlertsDescription => '頻繁な通知の間隔を設定（分）';

  @override
  String get clearDataTitle => 'データをクリア';

  @override
  String get clearDataDescription => 'すべての履歴および関連データをクリア';

  @override
  String get resetSettingsTitle2 => '設定をリセット';

  @override
  String get resetSettingsDescription => 'すべての設定をリセット';

  @override
  String get versionTitle => 'バージョン';

  @override
  String get versionDescription => 'アプリの現在のバージョン';

  @override
  String get contactButton => 'お問い合わせ';

  @override
  String get reportBugButton => 'バグを報告';

  @override
  String get submitFeedbackButton => 'フィードバックを送信';

  @override
  String get githubButton => 'Github';

  @override
  String get clearDataDialogTitle => 'データをクリアしますか？';

  @override
  String get clearDataDialogContent =>
      'これにより、すべての履歴と関連データがクリアされます。復元できません。続行しますか？';

  @override
  String get clearDataButtonLabel => 'データをクリア';

  @override
  String get resetSettingsDialogTitle => '設定をリセットしますか？';

  @override
  String get resetSettingsDialogContent =>
      'これにより、すべての設定がデフォルト値にリセットされます。続行しますか？';

  @override
  String get resetButtonLabel => 'リセット';

  @override
  String get cancelButton => 'キャンセル';

  @override
  String couldNotLaunchUrl(String url) {
    return '$urlを開けませんでした';
  }

  @override
  String errorMessage(String message) {
    return 'エラー: $message';
  }

  @override
  String get chart_focusTrends => '集中傾向';

  @override
  String get chart_sessionCount => 'セッション数';

  @override
  String get chart_avgDuration => '平均時間';

  @override
  String get chart_totalFocus => '合計集中';

  @override
  String get chart_yAxis_sessions => 'セッション';

  @override
  String get chart_yAxis_minutes => '分';

  @override
  String get chart_yAxis_value => '値';

  @override
  String get chart_monthOverMonthChange => '前月比変化: ';

  @override
  String get chart_customRange => 'カスタム範囲';

  @override
  String get day_monday => '月曜日';

  @override
  String get day_mondayShort => '月';

  @override
  String get day_mondayAbbr => '月';

  @override
  String get day_tuesday => '火曜日';

  @override
  String get day_tuesdayShort => '火';

  @override
  String get day_tuesdayAbbr => '火';

  @override
  String get day_wednesday => '水曜日';

  @override
  String get day_wednesdayShort => '水';

  @override
  String get day_wednesdayAbbr => '水';

  @override
  String get day_thursday => '木曜日';

  @override
  String get day_thursdayShort => '木';

  @override
  String get day_thursdayAbbr => '木';

  @override
  String get day_friday => '金曜日';

  @override
  String get day_fridayShort => '金';

  @override
  String get day_fridayAbbr => '金';

  @override
  String get day_saturday => '土曜日';

  @override
  String get day_saturdayShort => '土';

  @override
  String get day_saturdayAbbr => '土';

  @override
  String get day_sunday => '日曜日';

  @override
  String get day_sundayShort => '日';

  @override
  String get day_sundayAbbr => '日';

  @override
  String time_hours(int count) {
    return '$count時間';
  }

  @override
  String time_hoursMinutes(int hours, int minutes) {
    return '$hours時間$minutes分';
  }

  @override
  String time_minutesFormat(String count) {
    return '$count分';
  }

  @override
  String tooltip_dateScreenTime(String date, int hours, int minutes) {
    return '$date: $hours時間$minutes分';
  }

  @override
  String tooltip_hoursFormat(String count) {
    return '$count時間';
  }

  @override
  String get month_january => '1月';

  @override
  String get month_januaryShort => '1月';

  @override
  String get month_february => '2月';

  @override
  String get month_februaryShort => '2月';

  @override
  String get month_march => '3月';

  @override
  String get month_marchShort => '3月';

  @override
  String get month_april => '4月';

  @override
  String get month_aprilShort => '4月';

  @override
  String get month_may => '5月';

  @override
  String get month_mayShort => '5月';

  @override
  String get month_june => '6月';

  @override
  String get month_juneShort => '6月';

  @override
  String get month_july => '7月';

  @override
  String get month_julyShort => '7月';

  @override
  String get month_august => '8月';

  @override
  String get month_augustShort => '8月';

  @override
  String get month_september => '9月';

  @override
  String get month_septemberShort => '9月';

  @override
  String get month_october => '10月';

  @override
  String get month_octoberShort => '10月';

  @override
  String get month_november => '11月';

  @override
  String get month_novemberShort => '11月';

  @override
  String get month_december => '12月';

  @override
  String get month_decemberShort => '12月';

  @override
  String get categoryAll => 'すべて';

  @override
  String get categoryProductivity => '生産性';

  @override
  String get categoryDevelopment => '開発';

  @override
  String get categorySocialMedia => 'ソーシャルメディア';

  @override
  String get categoryEntertainment => 'エンターテイメント';

  @override
  String get categoryGaming => 'ゲーム';

  @override
  String get categoryCommunication => 'コミュニケーション';

  @override
  String get categoryWebBrowsing => 'ウェブブラウジング';

  @override
  String get categoryCreative => 'クリエイティブ';

  @override
  String get categoryEducation => '教育';

  @override
  String get categoryUtility => 'ユーティリティ';

  @override
  String get categoryUncategorized => '未分類';

  @override
  String get categoryNews => 'ニュース';

  @override
  String get categoryShopping => 'ショッピング';

  @override
  String get categoryFinance => '金融';

  @override
  String get categoryHealthFitness => '健康とフィットネス';

  @override
  String get categoryTravel => '旅行';

  @override
  String get categoryMusic => '音楽';

  @override
  String get categorySports => 'スポーツ';

  @override
  String get categoryFoodDrink => 'グルメ';

  @override
  String get categoryReference => 'リファレンス';

  @override
  String get categorySearch => '検索';

  @override
  String get categorySecurity => 'セキュリティ';

  @override
  String get categoryAITools => 'AIツール';

  @override
  String get categoryBusiness => 'ビジネス';

  @override
  String get categoryAdult => 'アダルト';

  @override
  String get categoryDating => '出会い';

  @override
  String get categoryGambling => 'ギャンブル';

  @override
  String get categoryBlogsPublishing => 'ブログと出版';

  @override
  String get categoryJobsCareers => '求人とキャリア';

  @override
  String get categoryGovernment => '行政';

  @override
  String get categoryBooksReading => '書籍と読書';

  @override
  String get categorySystem => 'システム';

  @override
  String get categoryLifestyle => 'ライフスタイル';

  @override
  String get categoryRealEstate => '不動産';

  @override
  String get categoryPhotography => '写真';

  @override
  String get appMicrosoftWord => 'Microsoft Word';

  @override
  String get appExcel => 'Excel';

  @override
  String get appPowerPoint => 'PowerPoint';

  @override
  String get appGoogleDocs => 'Google ドキュメント';

  @override
  String get appNotion => 'Notion';

  @override
  String get appEvernote => 'Evernote';

  @override
  String get appTrello => 'Trello';

  @override
  String get appAsana => 'Asana';

  @override
  String get appSlack => 'Slack';

  @override
  String get appMicrosoftTeams => 'Microsoft Teams';

  @override
  String get appZoom => 'Zoom';

  @override
  String get appGoogleCalendar => 'Google カレンダー';

  @override
  String get appAppleCalendar => 'カレンダー';

  @override
  String get appVisualStudioCode => 'Visual Studio Code';

  @override
  String get appTerminal => 'ターミナル';

  @override
  String get appCommandPrompt => 'コマンドプロンプト';

  @override
  String get appChrome => 'Chrome';

  @override
  String get appFirefox => 'Firefox';

  @override
  String get appSafari => 'Safari';

  @override
  String get appEdge => 'Edge';

  @override
  String get appOpera => 'Opera';

  @override
  String get appBrave => 'Brave';

  @override
  String get appNetflix => 'Netflix';

  @override
  String get appYouTube => 'YouTube';

  @override
  String get appSpotify => 'Spotify';

  @override
  String get appAppleMusic => 'Apple Music';

  @override
  String get appCalculator => '電卓';

  @override
  String get appNotes => 'メモ';

  @override
  String get appSystemPreferences => 'システム環境設定';

  @override
  String get appTaskManager => 'タスクマネージャー';

  @override
  String get appFileExplorer => 'エクスプローラー';

  @override
  String get appDropbox => 'Dropbox';

  @override
  String get appGoogleDrive => 'Google ドライブ';

  @override
  String get loadingApplication => 'アプリケーションを読み込み中...';

  @override
  String get loadingData => 'データを読み込み中...';

  @override
  String get reportsError => 'エラー';

  @override
  String get reportsRetry => '再試行';

  @override
  String get backupRestoreSection => 'バックアップ＆復元';

  @override
  String get backupRestoreTitle => 'バックアップ＆復元';

  @override
  String get exportDataTitle => 'データをエクスポート';

  @override
  String get exportDataDescription => 'すべてのデータのバックアップを作成';

  @override
  String get importDataTitle => 'データをインポート';

  @override
  String get importDataDescription => 'バックアップファイルから復元';

  @override
  String get exportButton => 'エクスポート';

  @override
  String get importButton => 'インポート';

  @override
  String get closeButton => '閉じる';

  @override
  String get noButton => 'いいえ';

  @override
  String get shareButton => '共有';

  @override
  String get exportStarting => 'エクスポートを開始しています...';

  @override
  String get exportSuccessful => 'エクスポート成功';

  @override
  String get exportFailed => 'エクスポート失敗';

  @override
  String get exportComplete => 'エクスポート完了';

  @override
  String get shareFailed => 'ファイルの共有に失敗しました';

  @override
  String get shareBackupQuestion => 'バックアップファイルを共有しますか？';

  @override
  String get importStarting => 'インポートを開始しています...';

  @override
  String get importSuccessful => 'インポート成功！';

  @override
  String get importFailed => 'インポートに失敗しました';

  @override
  String get importOptionsTitle => 'インポートオプション';

  @override
  String get importOptionsQuestion => 'データをどのようにインポートしますか？';

  @override
  String get replaceModeTitle => '置換';

  @override
  String get replaceModeDescription => '既存のすべてのデータを置換';

  @override
  String get mergeModeTitle => 'マージ';

  @override
  String get mergeModeDescription => '既存のデータと結合';

  @override
  String get appendModeTitle => '追加';

  @override
  String get appendModeDescription => '新しいレコードのみを追加';

  @override
  String get warningTitle => '⚠️ 警告';

  @override
  String get replaceWarningMessage => 'これにより既存のすべてのデータが置換されます。続行してもよろしいですか？';

  @override
  String get replaceAllButton => 'すべて置換';

  @override
  String get fileLabel => 'ファイル';

  @override
  String get sizeLabel => 'サイズ';

  @override
  String get recordsLabel => 'レコード';

  @override
  String get usageRecordsLabel => '使用記録';

  @override
  String get focusSessionsLabel => '集中セッション';

  @override
  String get appMetadataLabel => 'アプリメタデータ';

  @override
  String get updatedLabel => '更新済み';

  @override
  String get skippedLabel => 'スキップ済み';

  @override
  String get activityTrackingSection => 'アクティビティ追跡';

  @override
  String get idleDetectionTitle => 'アイドル検出';

  @override
  String get idleDetectionDescription => '非アクティブ時に追跡を停止';

  @override
  String get keepActiveDuringMediaTitle => 'メディア再生中もアクティブを維持';

  @override
  String get keepActiveDuringMediaDescription =>
      '動画や音声の再生中はアイドル一時停止を無視（YouTube、Netflixなど）';

  @override
  String get pauseOnWindowBlurTitle => 'ウィンドウのフォーカスが外れたら一時停止';

  @override
  String get pauseOnWindowBlurDescription =>
      'ブラウザウィンドウのフォーカスが外れたときにトラッキングを一時停止';

  @override
  String get ignoreWindowBlurOnMediaTitle => 'メディア再生中はウィンドウフォーカス外れを無視';

  @override
  String get ignoreWindowBlurOnMediaDescription =>
      '動画や音声の再生中は画面を切り替えてもトラッキングを継続';

  @override
  String get pauseOnTabUnfocusTitle => 'タブ切り替え・非アクティブ時に一時停止';

  @override
  String get pauseOnTabUnfocusDescription =>
      'タブが非アクティブまたはバックグラウンドにあるときにトラッキングを一時停止';

  @override
  String get idleTimeoutTitle => 'アイドルタイムアウト';

  @override
  String idleTimeoutDescription(String timeout) {
    return 'アイドルと見なすまでの時間（$timeout）';
  }

  @override
  String get advancedWarning => '高度な機能はリソース使用量を増加させる可能性があります。必要な場合のみ有効にしてください。';

  @override
  String get monitorAudioTitle => 'システムオーディオを監視';

  @override
  String get monitorAudioDescription => 'オーディオ再生からアクティビティを検出';

  @override
  String get audioSensitivityTitle => 'オーディオ感度';

  @override
  String audioSensitivityDescription(String value) {
    return '検出しきい値（$value）';
  }

  @override
  String get monitorControllersTitle => 'ゲームコントローラーを監視';

  @override
  String get monitorControllersDescription => 'Xbox/XInputコントローラーを検出';

  @override
  String get monitorHIDTitle => 'HIDデバイスを監視';

  @override
  String get monitorHIDDescription => 'ホイール、タブレット、カスタムデバイスを検出';

  @override
  String get setIdleTimeoutTitle => 'アイドルタイムアウトを設定';

  @override
  String get idleTimeoutDialogDescription => 'アイドルと見なすまでの待機時間を選択してください：';

  @override
  String get seconds30 => '30秒';

  @override
  String get minute1 => '1分';

  @override
  String get minutes2 => '2分';

  @override
  String get minutes5 => '5分';

  @override
  String get minutes10 => '10分';

  @override
  String get customOption => 'カスタム';

  @override
  String get customDurationTitle => 'カスタム期間';

  @override
  String get minutesLabel => '分';

  @override
  String get secondsLabel => '秒';

  @override
  String get minAbbreviation => '分';

  @override
  String get secAbbreviation => '秒';

  @override
  String totalLabel(String duration) {
    return '合計：$duration';
  }

  @override
  String minimumError(String value) {
    return '最小値は$valueです';
  }

  @override
  String maximumError(String value) {
    return '最大値は$valueです';
  }

  @override
  String rangeInfo(String min, String max) {
    return '範囲：$min - $max';
  }

  @override
  String get saveButton => '保存';

  @override
  String timeFormatSeconds(int seconds) {
    return '$seconds秒';
  }

  @override
  String get timeFormatMinute => '1分';

  @override
  String timeFormatMinutes(int minutes) {
    return '$minutes分';
  }

  @override
  String timeFormatMinutesSeconds(int minutes, int seconds) {
    return '$minutes分$seconds秒';
  }

  @override
  String get themeLight => 'ライト';

  @override
  String get themeDark => 'ダーク';

  @override
  String get themeSystem => 'システム';

  @override
  String get themeTitle => 'テーマ';

  @override
  String get themeDescription => 'アプリケーションのカラーテーマ';

  @override
  String get voiceGenderTitle => '音声の性別';

  @override
  String get voiceGenderDescription => 'タイマー通知の音声の性別を選択してください';

  @override
  String get voiceGenderMale => '男性';

  @override
  String get voiceGenderFemale => '女性';

  @override
  String get alertsLimitsSubtitle => 'スクリーンタイムの制限と通知を管理する';

  @override
  String get applicationsSubtitle => '追跡されたアプリケーションを管理する';

  @override
  String applicationCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 個のアプリケーション',
    );
    return '$_temp0';
  }

  @override
  String get noApplicationsFound => 'アプリケーションが見つかりません';

  @override
  String get tryAdjustingFilters => 'フィルターを調整してみてください';

  @override
  String get configureAppSettings => 'アプリケーション設定を構成する';

  @override
  String get behaviorSection => '動作';

  @override
  String helpSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '7つのカテゴリに$count個の質問',
    );
    return '$_temp0';
  }

  @override
  String get searchForHelp => 'ヘルプを検索...';

  @override
  String get quickNavGeneral => '一般';

  @override
  String get quickNavApps => 'アプリ';

  @override
  String get quickNavReports => 'レポート';

  @override
  String get quickNavFocus => 'フォーカス';

  @override
  String get noResultsFound => '結果が見つかりません';

  @override
  String get tryDifferentKeywords => '別のキーワードで検索してみてください';

  @override
  String get clearSearch => '検索をクリア';

  @override
  String get greetingMorning => 'おはようございます！アクティビティの概要をご覧ください。';

  @override
  String get greetingAfternoon => 'こんにちは！アクティビティの概要をご覧ください。';

  @override
  String get greetingEvening => 'こんばんは！アクティビティの概要をご覧ください。';

  @override
  String get screenTimeProgress => 'スクリーン\nタイム';

  @override
  String get productiveScoreProgress => '生産性\nスコア';

  @override
  String get focusModeSubtitle => '集中して、生産的に';

  @override
  String get thisWeek => '今週';

  @override
  String get sessions => 'セッション';

  @override
  String get totalTime => '合計時間';

  @override
  String get avgLength => '平均時間';

  @override
  String get focusTime => '集中時間';

  @override
  String get paused => '一時停止中';

  @override
  String get shortBreakStatus => '短い休憩';

  @override
  String get longBreakStatus => '長い休憩';

  @override
  String get readyToFocus => '集中する準備完了';

  @override
  String get focus => '集中';

  @override
  String get restartSession => 'セッションを再開';

  @override
  String get skipToNext => '次へスキップ';

  @override
  String get settings => '設定';

  @override
  String sessionsCompleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count セッション完了',
    );
    return '$_temp0';
  }

  @override
  String get focusModePreset => '集中モードプリセット';

  @override
  String get focusDuration => '集中時間';

  @override
  String minutesFormat(int minutes) {
    return '$minutes 分';
  }

  @override
  String get shortBreakDuration => '短い休憩';

  @override
  String get longBreakDuration => '長い休憩';

  @override
  String get enableSounds => 'サウンドを有効にする';

  @override
  String get focus_mode_this_week => '今週';

  @override
  String get focus_mode_best_day => 'ベストデー';

  @override
  String focus_mode_sessions_count(int count) {
    return '$countセッション';
  }

  @override
  String get focus_mode_no_data_yet => 'データがまだありません';

  @override
  String get chart_current => '現在';

  @override
  String get chart_previous => '前回';

  @override
  String get permission_error => '許可エラー';

  @override
  String get notification_permission_denied => '通知の許可が拒否されました';

  @override
  String get notification_permission_denied_message =>
      'ScreenTimeはアラートとリマインダーを送信するために通知の許可が必要です。\n\n通知を有効にするためにシステム設定を開きますか？';

  @override
  String get notification_permission_denied_hint =>
      'ScreenTimeの通知を有効にするには、システム設定を開いてください。';

  @override
  String get notification_permission_required => '通知の許可が必要です';

  @override
  String get notification_permission_required_message =>
      'ScreenTimeは通知を送信するために許可が必要です。';

  @override
  String get open_settings => '設定を開く';

  @override
  String get allow_notifications => '通知を許可';

  @override
  String get permission_allowed => '許可済み';

  @override
  String get permission_denied => '拒否';

  @override
  String get permission_not_set => '未設定';

  @override
  String get on => 'オン';

  @override
  String get off => 'オフ';

  @override
  String get enable_notification_permission_hint =>
      'アラートを受信するには通知の許可を有効にしてください';

  @override
  String minutes_format(int minutes) {
    return '$minutes分';
  }

  @override
  String get chart_average => '平均';

  @override
  String get chart_peak => 'ピーク';

  @override
  String get chart_lowest => '最低';

  @override
  String get active => 'アクティブ';

  @override
  String get disabled => '無効';

  @override
  String get advanced_options => '詳細オプション';

  @override
  String get sync_ready => '同期準備完了';

  @override
  String get success => '成功';

  @override
  String get destructive_badge => '破壊的';

  @override
  String get recommended_badge => '推奨';

  @override
  String get safe_badge => '安全';

  @override
  String get overview => '概要';

  @override
  String get patterns => 'パターン';

  @override
  String get apps => 'アプリ';

  @override
  String get sortAscending => '昇順で並べ替え';

  @override
  String get sortDescending => '降順で並べ替え';

  @override
  String applicationsShowing(int count) {
    return '$count個のアプリケーションを表示中';
  }

  @override
  String valueLabel(String value) {
    return '値：$value';
  }

  @override
  String appsCount(int count) {
    return '$count個のアプリ';
  }

  @override
  String categoriesCount(int count) {
    return '$count個のカテゴリ';
  }

  @override
  String get systemNotificationsDisabled =>
      'システム通知が無効になっています。フォーカスアラートのためにシステム設定で有効にしてください。';

  @override
  String get openSystemSettings => 'システム設定を開く';

  @override
  String get appNotificationsDisabled =>
      'アプリ設定で通知が無効になっています。フォーカスアラートを受け取るには有効にしてください。';

  @override
  String get goToSettings => '設定に移動';

  @override
  String get focusModeNotificationsDisabled =>
      'フォーカスモード通知が無効になっています。セッションアラートを受け取るには有効にしてください。';

  @override
  String get notificationsDisabled => '通知が無効';

  @override
  String get dontShowAgain => '今後表示しない';

  @override
  String get systemSettingsRequired => 'システム設定が必要';

  @override
  String get notificationsDisabledSystemLevel =>
      'システムレベルで通知が無効になっています。有効にするには:';

  @override
  String get step1OpenSystemSettings => '1. システム設定（システム環境設定）を開く';

  @override
  String get step2GoToNotifications => '2. 通知に移動';

  @override
  String get step3FindApp => '3. Scolectを見つけて選択';

  @override
  String get step4EnableNotifications => '4. 「通知を許可」を有効にする';

  @override
  String get returnToAppMessage => 'その後、このアプリに戻ると通知が機能します。';

  @override
  String get gotIt => '了解';

  @override
  String get noSessionsYet => 'まだセッションがありません';

  @override
  String applicationsTracked(int count) {
    return '$count個のアプリケーションを追跡中';
  }

  @override
  String get applicationHeader => 'アプリケーション';

  @override
  String get currentUsageHeader => '現在の使用状況';

  @override
  String get dailyLimitHeader => '1日の制限';

  @override
  String get edit => '編集';

  @override
  String get showPopupNotifications => 'ポップアップ通知を表示';

  @override
  String get moreFrequentReminders => 'より頻繁なリマインダー';

  @override
  String get playSoundWithAlerts => 'アラートと一緒に音を再生';

  @override
  String get systemTrayNotifications => 'システムトレイ通知';

  @override
  String screenTimeUsed(String current, String limit) {
    return '$current / $limit 使用済み';
  }

  @override
  String get todaysScreenTime => '今日のスクリーンタイム';

  @override
  String get activeLimits => 'アクティブな制限';

  @override
  String get nearLimit => '制限に近い';

  @override
  String get colorPickerSpectrum => 'スペクトラム';

  @override
  String get colorPickerPresets => 'プリセット';

  @override
  String get colorPickerSliders => 'スライダー';

  @override
  String get colorPickerBasicColors => '基本色';

  @override
  String get colorPickerExtendedPalette => '拡張パレット';

  @override
  String get colorPickerRed => '赤';

  @override
  String get colorPickerGreen => '緑';

  @override
  String get colorPickerBlue => '青';

  @override
  String get colorPickerHue => '色相';

  @override
  String get colorPickerSaturation => '彩度';

  @override
  String get colorPickerBrightness => '明度';

  @override
  String get colorPickerHexColor => '16進数カラー';

  @override
  String get colorPickerHexPlaceholder => 'RRGGBB';

  @override
  String get colorPickerRGB => 'RGB';

  @override
  String get select => '選択';

  @override
  String get themeCustomization => 'テーマのカスタマイズ';

  @override
  String get chooseThemePreset => 'テーマプリセットを選択';

  @override
  String get yourCustomThemes => 'カスタムテーマ';

  @override
  String get createCustomTheme => 'カスタムテーマを作成';

  @override
  String get designOwnColorScheme => '独自のカラースキームをデザイン';

  @override
  String get newTheme => '新しいテーマ';

  @override
  String get editCurrentTheme => '現在のテーマを編集';

  @override
  String customizeColorsFor(String themeName) {
    return '$themeNameの色をカスタマイズ';
  }

  @override
  String customThemeNumber(int number) {
    return 'カスタムテーマ $number';
  }

  @override
  String get deleteCustomTheme => 'カスタムテーマを削除';

  @override
  String confirmDeleteTheme(String themeName) {
    return '本当に「$themeName」を削除しますか？';
  }

  @override
  String get delete => '削除';

  @override
  String get customizeTheme => 'テーマをカスタマイズ';

  @override
  String get preview => 'プレビュー';

  @override
  String get themeName => 'テーマ名';

  @override
  String get brandColors => 'ブランドカラー';

  @override
  String get lightTheme => 'ライトテーマ';

  @override
  String get darkTheme => 'ダークテーマ';

  @override
  String get reset => 'リセット';

  @override
  String get saveTheme => 'テーマを保存';

  @override
  String get customTheme => 'カスタムテーマ';

  @override
  String get primaryColors => 'プライマリカラー';

  @override
  String get primaryColorsDesc => 'アプリ全体で使用される主要なアクセントカラー';

  @override
  String get primaryAccent => 'プライマリアクセント';

  @override
  String get primaryAccentDesc => 'メインブランドカラー、ボタン、リンク';

  @override
  String get secondaryAccent => 'セカンダリアクセント';

  @override
  String get secondaryAccentDesc => 'グラデーション用の補完アクセント';

  @override
  String get semanticColors => 'セマンティックカラー';

  @override
  String get semanticColorsDesc => '意味とステータスを伝える色';

  @override
  String get successColor => '成功カラー';

  @override
  String get successColorDesc => 'ポジティブなアクション、確認';

  @override
  String get warningColor => '警告カラー';

  @override
  String get warningColorDesc => '注意、保留状態';

  @override
  String get errorColor => 'エラーカラー';

  @override
  String get errorColorDesc => 'エラー、破壊的なアクション';

  @override
  String get backgroundColors => '背景色';

  @override
  String get backgroundColorsLightDesc => 'ライトモード用のメイン背景サーフェス';

  @override
  String get backgroundColorsDarkDesc => 'ダークモード用のメイン背景サーフェス';

  @override
  String get background => '背景';

  @override
  String get backgroundDesc => 'メインアプリの背景';

  @override
  String get surface => 'サーフェス';

  @override
  String get surfaceDesc => 'カード、ダイアログ、高さのあるサーフェス';

  @override
  String get surfaceSecondary => 'セカンダリサーフェス';

  @override
  String get surfaceSecondaryDesc => 'セカンダリカード、サイドバー';

  @override
  String get border => 'ボーダー';

  @override
  String get borderDesc => '区切り線、カードのボーダー';

  @override
  String get textColors => 'テキストカラー';

  @override
  String get textColorsLightDesc => 'ライトモード用のタイポグラフィカラー';

  @override
  String get textColorsDarkDesc => 'ダークモード用のタイポグラフィカラー';

  @override
  String get textPrimary => 'プライマリテキスト';

  @override
  String get textPrimaryDesc => '見出し、重要なテキスト';

  @override
  String get textSecondary => 'セカンダリテキスト';

  @override
  String get textSecondaryDesc => '説明、キャプション';

  @override
  String previewMode(String mode) {
    return 'プレビュー：$modeモード';
  }

  @override
  String get dark => 'ダーク';

  @override
  String get light => 'ライト';

  @override
  String get sampleCardTitle => 'サンプルカードタイトル';

  @override
  String get sampleSecondaryText => 'これは下に表示されるセカンダリテキストです。';

  @override
  String get primary => 'プライマリ';

  @override
  String get secondary => 'セカンダリ';

  @override
  String get warning => '警告';

  @override
  String get launchAtStartupTitle => 'スタートアップ時に起動';

  @override
  String get launchAtStartupDescription => 'コンピュータにログインしたときに自動的にScolectを起動します';

  @override
  String get inputMonitoringPermissionTitle => 'キーボード監視は利用できません';

  @override
  String get inputMonitoringPermissionDescription =>
      'キーボードの操作を追跡するには、入力監視の許可を有効にしてください。現在はマウス入力のみが監視されています。';

  @override
  String get openSettings => '設定を開く';

  @override
  String get permissionGrantedTitle => '許可が付与されました';

  @override
  String get permissionGrantedDescription => '入力監視を有効にするには、アプリを再起動する必要があります。';

  @override
  String get continueButton => '続ける';

  @override
  String get restartRequiredTitle => '再起動が必要です';

  @override
  String get restartRequiredDescription =>
      'キーボード監視を有効にするには、アプリを再起動する必要があります。これは macOS の仕様です。';

  @override
  String get restartNote => '再起動後、アプリは自動的に再起動します。';

  @override
  String get restartNow => '今すぐ再起動';

  @override
  String get restartLater => '後で再起動';

  @override
  String get restartFailedTitle => '再起動に失敗しました';

  @override
  String get restartFailedMessage =>
      'アプリを自動的に再起動できませんでした。終了（Cmd+Q）して手動で再起動してください。';

  @override
  String get exportAnalyticsReport => '分析レポートをエクスポート';

  @override
  String get chooseExportFormat => 'エクスポート形式を選択：';

  @override
  String get beautifulExcelReport => '美しいExcelレポート';

  @override
  String get beautifulExcelReportDescription =>
      'チャート、絵文字、インサイト付きの華やかでカラフルなスプレッドシート ✨';

  @override
  String get excelReportIncludes => 'Excelレポートに含まれるもの：';

  @override
  String get summarySheetDescription => '📊 サマリーシート - トレンド付きの主要指標';

  @override
  String get dailyBreakdownDescription => '📅 日別内訳 - 視覚的な使用パターン';

  @override
  String get appsSheetDescription => '📱 アプリシート - 詳細なアプリランキング';

  @override
  String get insightsDescription => '💡 インサイト - スマートな推奨事項';

  @override
  String get beautifulExcelExportSuccess => '美しいExcelレポートが正常にエクスポートされました！🎉';

  @override
  String failedToExportReport(String error) {
    return 'レポートのエクスポートに失敗しました：$error';
  }

  @override
  String get exporting => 'エクスポート中...';

  @override
  String get exportExcel => 'Excelエクスポート';

  @override
  String get saveAnalyticsReport => '分析レポートを保存';

  @override
  String analyticsReportFileName(String timestamp) {
    return '分析レポート_$timestamp.xlsx';
  }

  @override
  String get usageAnalyticsReportTitle => '使用状況分析レポート';

  @override
  String get generated => '作成日時：';

  @override
  String get period => '期間：';

  @override
  String dateRangeValue(String startDate, String endDate) {
    return '$startDate ～ $endDate';
  }

  @override
  String get keyMetrics => '主要指標';

  @override
  String get metric => '指標';

  @override
  String get value => '値';

  @override
  String get change => '変化';

  @override
  String get trend => '傾向';

  @override
  String get productivityRate => '生産性率';

  @override
  String get trendUp => '上昇';

  @override
  String get trendDown => '下降';

  @override
  String get trendExcellent => '優秀';

  @override
  String get trendGood => '良好';

  @override
  String get trendNeedsImprovement => '改善が必要';

  @override
  String get trendActive => 'アクティブ';

  @override
  String get trendNone => 'なし';

  @override
  String get trendTop => 'トップ';

  @override
  String get category => 'カテゴリ';

  @override
  String get percentage => 'パーセント';

  @override
  String get visual => 'ビジュアル';

  @override
  String get statistics => '統計';

  @override
  String get averageDaily => '日平均';

  @override
  String get highestDay => '最高の日';

  @override
  String get lowestDay => '最低の日';

  @override
  String get day => '曜日';

  @override
  String get applicationUsageDetails => 'アプリケーション使用詳細';

  @override
  String get totalApps => 'アプリ合計：';

  @override
  String get productiveApps => '生産的アプリ：';

  @override
  String get rank => '順位';

  @override
  String get application => 'アプリケーション';

  @override
  String get time => '時間';

  @override
  String get percentOfTotal => '合計の%';

  @override
  String get type => 'タイプ';

  @override
  String get usageLevel => '使用レベル';

  @override
  String get leisure => '娯楽';

  @override
  String get usageLevelVeryHigh => '非常に高い ||||||||';

  @override
  String get usageLevelHigh => '高い ||||||';

  @override
  String get usageLevelMedium => '中程度 ||||';

  @override
  String get usageLevelLow => '低い ||';

  @override
  String get keyInsightsTitle => '主要なインサイトと推奨事項';

  @override
  String get personalizedRecommendations => 'パーソナライズされた推奨事項';

  @override
  String insightHighDailyUsage(String hours) {
    return '高い日次使用量：1日平均$hours時間のスクリーン時間を使用しています';
  }

  @override
  String insightLowDailyUsage(String hours) {
    return '低い日次使用量：1日平均$hours時間 - 素晴らしいバランスです！';
  }

  @override
  String insightModerateUsage(String hours) {
    return '適度な使用量：1日平均$hours時間のスクリーン時間';
  }

  @override
  String insightExcellentProductivity(String percentage) {
    return '優れた生産性：スクリーン時間の$percentage%が生産的な作業です！';
  }

  @override
  String insightGoodProductivity(String percentage) {
    return '良好な生産性：スクリーン時間の$percentage%が生産的です';
  }

  @override
  String insightLowProductivity(String percentage) {
    return '低生産性アラート：スクリーン時間のわずか$percentage%が生産的です';
  }

  @override
  String insightFocusSessions(int count, String avgPerDay) {
    return '集中セッション：$countセッション完了（1日平均$avgPerDay）';
  }

  @override
  String insightGreatFocusHabit(int count) {
    return '素晴らしい集中習慣：$count回の完了セッションで素晴らしい集中ルーティンを構築しました！';
  }

  @override
  String get insightNoFocusSessions =>
      '集中セッションなし：生産性を向上させるために集中モードの使用を検討してください';

  @override
  String insightScreenTimeTrend(String direction, String percentage) {
    return 'スクリーン時間の傾向：前期間と比較して使用量が$percentage%$direction';
  }

  @override
  String insightProductiveTimeTrend(String direction, String percentage) {
    return '生産的時間の傾向：前期間と比較して生産的時間が$percentage%$direction';
  }

  @override
  String get directionIncreased => '増加しました';

  @override
  String get directionDecreased => '減少しました';

  @override
  String insightTopCategory(String category, String percentage) {
    return 'トップカテゴリ：$categoryが合計時間の$percentage%を占めています';
  }

  @override
  String insightMostUsedApp(
      String appName, String percentage, String duration) {
    return '最も使用されたアプリ：$appNameが時間の$percentage%（$duration）を占めています';
  }

  @override
  String insightUsageVaries(String highDay, String multiplier, String lowDay) {
    return '使用量に大きな差：$highDayは$lowDayより$multiplier倍多い使用量でした';
  }

  @override
  String get insightNoInsights => '重要なインサイトはありません';

  @override
  String get recScheduleFocusSessions =>
      '生産性を向上させるために、1日を通してより多くの集中セッションをスケジュールしてみてください';

  @override
  String get recSetAppLimits => '娯楽アプリに制限を設定することを検討してください';

  @override
  String get recAimForFocusSessions =>
      '一貫した習慣を構築するために、1日あたり少なくとも1〜2回の集中セッションを目指してください';

  @override
  String get recTakeBreaks =>
      '1日のスクリーン時間がかなり長いです。20-20-20ルールを使用して定期的に休憩を取ってみてください';

  @override
  String get recSetDailyGoals => '使用量を徐々に減らすために、1日のスクリーン時間目標を設定することを検討してください';

  @override
  String get recBalanceEntertainment =>
      '娯楽アプリが時間の大部分を占めています。より生産的な活動とのバランスを検討してください';

  @override
  String get recReviewUsagePatterns =>
      'スクリーン時間が大幅に増加しました。使用パターンを確認し、境界を設定してください';

  @override
  String get recScheduleFocusedWork =>
      '生産的時間が減少しました。カレンダーに集中作業ブロックをスケジュールしてみてください';

  @override
  String get recKeepUpGreatWork => 'その調子です！スクリーン時間の習慣は健康的に見えます';

  @override
  String get recContinueFocusSessions => '生産性を維持するために集中セッションを引き続き使用してください';

  @override
  String get sheetSummary => 'サマリー';

  @override
  String get sheetDailyBreakdown => '日別内訳';

  @override
  String get sheetApps => 'アプリ';

  @override
  String get sheetInsights => 'インサイト';

  @override
  String get statusHeader => 'ステータス';

  @override
  String workSessions(int count) {
    return '$count回の作業セッション';
  }

  @override
  String get complete => '完了';

  @override
  String get inProgress => '進行中';

  @override
  String get workTime => '作業時間';

  @override
  String get breakTime => '休憩時間';

  @override
  String get phasesCompleted => '完了したフェーズ';

  @override
  String hourMinuteFormat(String hours, String minutes) {
    return '$hours時間$minutes分';
  }

  @override
  String hourOnlyFormat(String hours) {
    return '$hours時間';
  }

  @override
  String minuteFormat(String minutes) {
    return '$minutes分';
  }

  @override
  String sessionsCount(int count) {
    return '$countセッション';
  }

  @override
  String get workPhases => '作業フェーズ';

  @override
  String get averageLength => '平均時間';

  @override
  String get mostProductive => '最も生産的';

  @override
  String get work => '作業';

  @override
  String get breaks => '休憩';

  @override
  String get none => 'なし';

  @override
  String minuteShortFormat(String minutes) {
    return '$minutes分';
  }

  @override
  String get importTheme => 'テーマをインポート';

  @override
  String get exportTheme => 'テーマをエクスポート';

  @override
  String get import => 'インポート';

  @override
  String get export => 'エクスポート';

  @override
  String get chooseExportMethod => 'テーマのエクスポート方法を選択してください：';

  @override
  String get saveAsFile => 'ファイルとして保存';

  @override
  String get saveThemeAsJSONFile => 'テーマをJSONファイルとしてデバイスに保存';

  @override
  String get copyToClipboard => 'クリップボードにコピー';

  @override
  String get copyThemeJSONToClipboard => 'テーマデータをクリップボードにコピー';

  @override
  String get share => '共有';

  @override
  String get shareThemeViaSystemSheet => 'システム共有シートを使用してテーマを共有';

  @override
  String get chooseImportMethod => 'テーマのインポート方法を選択してください：';

  @override
  String get loadFromFile => 'ファイルから読み込む';

  @override
  String get selectJSONFileFromDevice => 'デバイスからJSONテーマファイルを選択';

  @override
  String get pasteFromClipboard => 'クリップボードから貼り付け';

  @override
  String get importFromClipboardJSON => 'クリップボードのJSONデータからテーマをインポート';

  @override
  String get importFromFile => 'ファイルからテーマをインポート';

  @override
  String get clipboardImportTitle => 'クリップボードからインポート';

  @override
  String get clipboardImportDescription => '以下にテーマのJSONデータを貼り付けるか編集してください：';

  @override
  String get clipboardImportPlaceholder => 'ここにテーマのJSONを貼り付けてください...';

  @override
  String clipboardImportErrorLoadFailed(String error) {
    return 'クリップボードの読み込みに失敗しました: $error';
  }

  @override
  String get clipboardImportErrorNotJsonObject => 'JSONオブジェクトが必要です';

  @override
  String clipboardImportErrorMissingField(String field) {
    return '必須フィールドがありません: $field';
  }

  @override
  String get clipboardImportErrorInvalidJson => '無効なJSON形式です';

  @override
  String get clipboardImportValidData => '有効なテーマデータです';

  @override
  String get themeCreatedSuccessfully => 'テーマが正常に作成されました！';

  @override
  String get themeUpdatedSuccessfully => 'テーマが正常に更新されました！';

  @override
  String get themeDeletedSuccessfully => 'テーマが正常に削除されました！';

  @override
  String get themeExportedSuccessfully => 'テーマが正常にエクスポートされました！';

  @override
  String get themeCopiedToClipboard => 'テーマがクリップボードにコピーされました！';

  @override
  String themeImportedSuccessfully(String themeName) {
    return 'テーマ「$themeName」が正常にインポートされました！';
  }

  @override
  String get noThemeDataFound => 'テーマデータが見つかりません';

  @override
  String get invalidThemeFormat => 'テーマ形式が無効です。JSONデータを確認してください。';

  @override
  String get trackingModeTitle => 'トラッキングモード';

  @override
  String get trackingModeDescription => 'アプリ使用状況の追跡方法を選択';

  @override
  String get trackingModePolling => '標準（低リソース）';

  @override
  String get trackingModePrecise => '精密（高精度）';

  @override
  String get trackingModePollingHint => '毎分チェック - リソース使用量が少ない';

  @override
  String get trackingModePreciseHint => 'リアルタイム追跡 - 高精度、リソース消費が多い';

  @override
  String get trackingModeChangeError => 'トラッキングモードの変更に失敗しました。もう一度お試しください。';

  @override
  String get errorTitle => 'エラー';

  @override
  String get monitorKeyboardTitle => 'キーボードを監視';

  @override
  String get monitorKeyboardDescription => 'ユーザーの存在を検出するためにキーボードアクティビティを追跡します';

  @override
  String get changelogWhatsNew => '新機能';

  @override
  String changelogReleasedOn(String date) {
    return '$dateにリリース';
  }

  @override
  String get changelogNoContent => 'このバージョンの変更履歴はありません。';

  @override
  String get changelogUnableToLoad => '変更履歴を読み込めません';

  @override
  String get changelogErrorDescription =>
      'このバージョンの変更履歴を取得できませんでした。インターネット接続を確認するか、GitHubのリリースページをご覧ください。';

  @override
  String get allTracking => 'すべてのアプリ';

  @override
  String get notTracking => '未追跡';

  @override
  String get allVisibility => 'すべて';

  @override
  String get visible => '表示';

  @override
  String get hidden => '非表示';

  @override
  String get todaysLimitUsage => '今日の制限使用状況';

  @override
  String get thisWeekAtAGlance => '今週の概要';

  @override
  String get hourlyActivityHeatmap => '時間別アクティビティヒートマップ';

  @override
  String get productivityScore => '生産性スコア';

  @override
  String get streaks => '連続記録';

  @override
  String get weekOverWeek => '前週比';

  @override
  String get sameAsLastWeek => '先週と同じ';

  @override
  String moreUsageThanLastWeek(String percent) {
    return '先週より$percent%多い';
  }

  @override
  String lessUsageThanLastWeek(String percent) {
    return '先週より$percent%少ない';
  }

  @override
  String limitExceededBy(String duration) {
    return '制限を$duration超過';
  }

  @override
  String timeRemaining(String duration) {
    return '残り$duration';
  }

  @override
  String get totalSessions => '合計セッション数';

  @override
  String get avgSession => '平均セッション';

  @override
  String get mostActive => '最もアクティブ';

  @override
  String get peakUsage => 'ピーク使用量';

  @override
  String get dailyAverage => '日次平均';

  @override
  String get daysUsedInARow => '連続使用日数';

  @override
  String get daysSingular => '日';

  @override
  String get daysPlural => '日';

  @override
  String get daysOverLimitInARow => '連続制限超過日数';

  @override
  String get withinLimitAllWeek => '今週はすべて制限内';

  @override
  String get productivityScoreGreat => '素晴らしい';

  @override
  String get productivityScoreModerate => '普通';

  @override
  String get productivityScoreNeedsAttention => '注意が必要';

  @override
  String get productiveAppMotivation => '生産的なアプリ — この調子で';

  @override
  String get nonProductiveAppSuggestion => '非生産的 — 使用を減らすことを検討';

  @override
  String get legendUsage => '使用量';

  @override
  String get legendAverage => '平均';

  @override
  String get legendLimit => '制限';

  @override
  String get chartPeak => 'ピーク';

  @override
  String overLimitBy(String duration) {
    return '+$duration 制限超過';
  }

  @override
  String get noData => 'データなし';

  @override
  String get yesterday => '昨日';

  @override
  String get changelog => '変更履歴';

  @override
  String get exportingLabel => 'エクスポート中...';

  @override
  String get exportExcelLabel => 'Excelをエクスポート';

  @override
  String get dailyResetTimeTitle => 'デイリーリセット時間';

  @override
  String get dailyResetTimeDescription => 'スクリーンタイムカウンターが新しい日にリセットされる時間を設定します。';

  @override
  String narrativeTodaySpent(String timeStr) {
    return '今日はパソコンで$timeStrを過ごしました。';
  }

  @override
  String narrativeMostFocused(String start, String end) {
    return '最も集中した時間は$start – $endでした。';
  }

  @override
  String narrativeFocusSessions(
      int focusSessions, int focusSessionsCount, int fsMinutes) {
    String _temp0 = intl.Intl.pluralLogic(
      focusSessionsCount,
      locale: localeName,
      other: 'セッション',
      one: 'セッション',
    );
    return '合計$fsMinutes分のフォーカス$_temp0を$focusSessions回完了しました。';
  }

  @override
  String narrativeCheckedAppShort(String topAppName, int topAppOpenCount) {
    return '$topAppNameを$topAppOpenCount回チェックしましたが、どれも短時間でした。';
  }

  @override
  String narrativeCheckedAppLong(
      String topAppName, int topAppOpenCount, int topAppOpenCountPlural) {
    String _temp0 = intl.Intl.pluralLogic(
      topAppOpenCountPlural,
      locale: localeName,
      other: 'セッション',
      one: 'セッション',
    );
    return '$topAppNameでの時間のほとんどは、わずか$topAppOpenCount回の$_temp0に費やされました。';
  }

  @override
  String get narrativeToneSolid => '充実した1日でした。';

  @override
  String get narrativeToneDecent => 'まずまずの進歩です。';

  @override
  String get narrativeToneLight => '軽い1日 — それも良いでしょう。';

  @override
  String get narrativeToneImprove => '明日はもっと良くなる余地があります。';

  @override
  String get habitDnaTitle => 'あなたの習慣DNA';

  @override
  String habitDnaAnalyzed(int daysAnalyzed) {
    return '$daysAnalyzed日間分析';
  }

  @override
  String get habitDnaChronotype => 'クロノタイプ';

  @override
  String get habitDnaWorkStyle => 'ワークスタイル';

  @override
  String get habitDnaPeakFocus => 'ピークフォーカス';

  @override
  String get habitDnaAvgSession => '平均セッション';

  @override
  String get habitDnaBestDay => '最高の日';

  @override
  String get habitDnaRoughDay => '大変な日';

  @override
  String habitDnaKryptonite(String appName) {
    return '最大の気晴らし: $appName';
  }

  @override
  String get chronotypeMorning => '朝型';

  @override
  String get chronotypeAfternoon => '午後ピーク';

  @override
  String get chronotypeNight => '夜型';

  @override
  String get chronotypeMixed => '混合型';

  @override
  String get workStyleDeep => '深い集中';

  @override
  String get workStyleSwitcher => 'タスクスイッチャー';

  @override
  String get workStyleBalanced => 'バランス型';

  @override
  String timeFormatAm(int hour) {
    return '午前$hour時';
  }

  @override
  String timeFormatPm(int hour) {
    return '午後$hour時';
  }

  @override
  String get timeFormatMidnight => '深夜';

  @override
  String get timeFormatNoon => '正午';

  @override
  String get weeklyStoryTitle => '今週';

  @override
  String weeklyStoryWeekNumber(int weekNumber) {
    return '第$weekNumber週';
  }

  @override
  String weeklyStoryHeadline(int weekNumber, String timeStr) {
    return '第$weekNumber週 — これまで画面に$timeStr。';
  }

  @override
  String weeklyStoryReclaimed(String diff) {
    return '第1週と比べて$diffを取り戻しました。';
  }

  @override
  String weeklyStoryUp(String diff) {
    return '第1週よりスクリーンタイムが$diff増加しました。';
  }

  @override
  String weeklyStoryImprovementArea(String timeLabel, String worstCat) {
    return 'まだ改善中: $worstCatに$timeLabel。';
  }

  @override
  String get weekdayNameMonday => '月曜日';

  @override
  String get weekdayNameTuesday => '火曜日';

  @override
  String get weekdayNameWednesday => '水曜日';

  @override
  String get weekdayNameThursday => '木曜日';

  @override
  String get weekdayNameFriday => '金曜日';

  @override
  String get weekdayNameSaturday => '土曜日';

  @override
  String get weekdayNameSunday => '日曜日';

  @override
  String get weekdayNameUnknown => 'その日';

  @override
  String get browserTitle => 'ブラウザ';

  @override
  String get browserWebsiteTracking => 'ウェブサイト追跡';

  @override
  String get browserSubtitle => 'ウェブサイトの利用状況を追跡・管理する';

  @override
  String get browserToday => '今日';

  @override
  String get browserSites => 'サイト';

  @override
  String get browserSevenDayActivity => '7日間のアクティビティ';

  @override
  String get browserExtensionSettings => '拡張機能の設定';

  @override
  String get browserSyncing => '同期中';

  @override
  String get browserTabOverview => '概要';

  @override
  String get browserTabWebsites => 'ウェブサイト';

  @override
  String get browserTabCategories => 'カテゴリ';

  @override
  String get browserTabLimits => '制限';

  @override
  String get browserTabHistory => '履歴';

  @override
  String get browserHistoryTitle => '週間概要';

  @override
  String get browserHistorySubtitle => '過去7日間のブラウジング時間';

  @override
  String get browserHistoryNoData => 'ブラウジングデータがありません';

  @override
  String get browserHistoryAvgPerDay => '平均 / 日';

  @override
  String get browserHistoryPeakDay => 'ピーク日';

  @override
  String get browserHistoryTotalWeek => '今週の合計';

  @override
  String get browserHistoryTopSites => '今週のトップサイト';

  @override
  String get browserTodayWebTime => '今日のウェブ時間';

  @override
  String get browserSitesVisited => '訪問サイト数';

  @override
  String get browserPageVisits => 'ページ閲覧数';

  @override
  String get browserTopSitesToday => '今日のトップサイト';

  @override
  String get browserViewAll => 'すべて表示 →';

  @override
  String get browserNoWebActivityTitle => '本日のウェブ活動はまだありません';

  @override
  String get browserNoActivityWebSubtitle => 'ウェブを閲覧して時間の追跡を開始しましょう';

  @override
  String get browserNoActivityDesktopSubtitle => 'ブラウザ拡張機能をインストールして追跡を開始しましょう';

  @override
  String get browserNoCategoriesTitle => 'カテゴリはまだありません';

  @override
  String get browserNoCategoriesSubtitle => 'ウェブサイトが追跡されるとカテゴリが表示されます';

  @override
  String get browserByCategory => 'カテゴリ別';

  @override
  String browserVisitCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 回訪問',
      one: '1 回訪問',
    );
    return '$_temp0';
  }

  @override
  String get browserSearchPlaceholder => 'ウェブサイトまたはドメインを検索…';

  @override
  String get browserFilterAllTracking => 'すべての追跡';

  @override
  String get browserFilterTracked => '追跡中';

  @override
  String get browserFilterUntracked => '未追跡';

  @override
  String get browserFilterAllTypes => 'すべての種類';

  @override
  String get browserFilterUnproductive => '非生産的';

  @override
  String browserWebsiteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 件のウェブサイト',
      one: '1 件のウェブサイト',
    );
    return '$_temp0';
  }

  @override
  String get browserColumnDomain => 'ドメイン';

  @override
  String get browserColumnTimeToday => '本日の時間';

  @override
  String get browserColumnVisits => '訪問回数';

  @override
  String get browserColumnTracking => '追跡';

  @override
  String get browserNoWebsitesTitle => 'ウェブサイトが見つかりません';

  @override
  String get browserNoWebsitesWebSubtitle => 'ウェブを閲覧すると、サイトがここに表示されます。';

  @override
  String get browserNoWebsitesDesktopSubtitle =>
      'フィルターを調整するか、\n拡張機能がデータを同期するまでお待ちください。';

  @override
  String get browserTimeDistribution => '時間の分布';

  @override
  String browserSiteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 件のサイト',
      one: '1 件のサイト',
    );
    return '$_temp0';
  }

  @override
  String get browserActiveLimits => 'アクティブな制限';

  @override
  String browserActiveLimitsSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '1日の制限があるウェブサイト $count 件',
      one: '1日の制限があるウェブサイト 1 件',
    );
    return '$_temp0';
  }

  @override
  String get browserNoLimitsTitle => '制限が設定されていません';

  @override
  String get browserNoLimitsSubtitle => '以下で1日の時間制限を設定してください';

  @override
  String get browserAllWebsites => 'すべてのウェブサイト';

  @override
  String get browserAllWebsitesSubtitle => 'サイトをタップして1日の制限を設定または変更する';

  @override
  String get browserAllSitesHaveLimits => 'すべてのサイトに制限があります';

  @override
  String browserShowMoreSites(int count, int remaining) {
    return 'さらに$count件を表示（残り$remaining件）';
  }

  @override
  String get browserNoWebsitesTrackedTitle => 'まだウェブサイトが追跡されていません';

  @override
  String get browserNoWebsitesTrackedWebSubtitle => 'ウェブを閲覧してサイトをここに表示する';

  @override
  String get browserNoWebsitesTrackedDesktopSubtitle =>
      '拡張機能をインストールしてブラウジングを開始しましょう';

  @override
  String browserDailyLimitDialog(String domain) {
    return '1日の制限 – $domain';
  }

  @override
  String get browserDailyLimitDialogDesc => '1日にこのサイトを訪問できる時間を設定します。';

  @override
  String get browserHours => '時間';

  @override
  String get browserRemoveLimit => '制限を削除';

  @override
  String browserTimeUsed(String time) {
    return '$time 使用済み';
  }

  @override
  String get browserSetLimit => '制限を設定';

  @override
  String get browserExtensionMode => '拡張機能モード';

  @override
  String get browserDesktopAppUrl => 'デスクトップアプリのURL';

  @override
  String get browserDesktopAppUrlDesc => 'Scolectデスクトップアプリがローカルサーバーとして実行中のURL。';

  @override
  String get browserAbout => '情報';

  @override
  String get browserAboutExtension => '拡張機能';

  @override
  String get browserAboutExtensionValue => 'Scolect – Web Time Tracker';

  @override
  String get browserAboutVersion => 'バージョン';

  @override
  String get browserAboutStorage => 'ストレージ';

  @override
  String get browserAboutStorageValue => 'chrome.storage.local';

  @override
  String get browserAboutHistory => '履歴';

  @override
  String get browserAboutHistoryValue => '過去30日間保持';

  @override
  String get browserConnectedBrowsers => '接続済みブラウザ';

  @override
  String get browserConnectedBrowsersDesc =>
      'このデスクトップアプリにウェブサイトデータを同期したブラウザです。わかりやすいように名前を変更したり、使わなくなったものを削除したりできます。';

  @override
  String get browserConnectedBrowsersEmpty => 'まだ接続されたブラウザはありません。';

  @override
  String get browserSourceAllBrowsers => 'すべてのブラウザ';

  @override
  String browserSourceDefaultName(int index) {
    return 'ブラウザ $index';
  }

  @override
  String get browserSourceLastSeen => '最終確認';

  @override
  String browserSourceLastSeenDaysAgo(int days) {
    return '$days日前';
  }

  @override
  String get browserRenameDialogTitle => 'ブラウザ名を変更';

  @override
  String get browserSourcePingTooltip => 'ブラウザを検出 / ping';

  @override
  String browserSourcePingSent(String name) {
    return '$name に ping を送信しました';
  }

  @override
  String get browserSourceRemoveTitle => 'ブラウザを削除しますか？';

  @override
  String browserSourceRemoveConfirm(String name) {
    return '「$name」を接続済みブラウザから削除しますか？ 使用履歴は保持されますが、再度同期するには再接続が必要です。';
  }

  @override
  String get browserLimitsScopeTitle => 'ウェブサイト制限の範囲';

  @override
  String get browserLimitsScopeSubtitle =>
      'ウェブサイトの制限と追跡をブラウザプロファイルごとに適用するか、すべてのブラウザでグローバルに適用するかを選択します。';

  @override
  String get browserLimitsScopeScoped => 'ブラウザプロファイルごと (個別)';

  @override
  String get browserLimitsScopeScopedDesc => '制限は、設定された特定のブラウザプロファイルにのみ適用されます。';

  @override
  String get browserLimitsScopeGlobal => 'グローバル (全ブラウザ共通)';

  @override
  String get browserLimitsScopeGlobalDesc => '制限は接続されているすべてのブラウザの合計に適用されます。';

  @override
  String get browserSourceRemoveAction => '削除';

  @override
  String get browserDangerZone => '危険ゾーン';

  @override
  String get browserClearDataTitle => 'すべてのウェブサイトデータを削除';

  @override
  String get browserClearDataDesc => '追跡されたすべてのウェブサイト履歴を完全に削除します。この操作は元に戻せません。';

  @override
  String get browserClearDataButton => 'データを削除';

  @override
  String get browserAreYouSure => '本当によろしいですか？';

  @override
  String get browserYesDelete => 'はい、削除します';

  @override
  String get browserDesktopUrlSaved => 'デスクトップURLを保存しました';

  @override
  String get browserDataCleared => 'すべてのウェブサイトデータを削除しました';

  @override
  String get browserTrackingActive => '追跡中';

  @override
  String get browserTrackingActiveDesc =>
      'ブラウザの活動が追跡され、\nScolectデスクトップアプリに同期されています。';

  @override
  String get browserConnectedToDesktop => 'Scolectデスクトップに接続済み';

  @override
  String get browserDesktopNotReachable => 'Scolectデスクトップに接続できません';

  @override
  String get browserRefreshSyncStatus => '同期状況を更新';

  @override
  String get browserSwitchToStandalone => 'スタンドアロンモードに切り替え →';

  @override
  String get browserSetupTitle => 'ブラウザ拡張機能を接続';

  @override
  String get browserSetupSubtitle =>
      'ローカルサーバーを有効にして、Scolectブラウザ拡張機能がウェブ活動をデスクトップアプリに同期できるようにします。';

  @override
  String get browserSetupEnableServer => '拡張機能サーバーを有効化';

  @override
  String browserSetupServerRunning(int port) {
    return 'サーバー実行中 · ポート $port';
  }

  @override
  String get browserSetupServerOff => 'サーバー無効';

  @override
  String get browserSetupStep1 => '上のトグルでサーバーを有効にする';

  @override
  String get browserSetupStep2 => 'ブラウザにScolect拡張機能をインストールする';

  @override
  String get browserSetupStep3 => 'ブラウザを開いて任意のサイトにアクセスする';

  @override
  String get browserSetupStep4 => 'ウェブ活動が自動的にここに表示されます';

  @override
  String get browserSetupHowTo => '始め方';

  @override
  String get browserSetupServerActive => 'サーバーアクティブ';

  @override
  String get browserSetupServerActiveDesc => 'ブラウザ拡張機能が接続してデータを同期できるようになりました。';

  @override
  String get browserSyncedJustNow => 'たった今同期完了';

  @override
  String browserSyncedMinutesAgo(int minutes) {
    return '$minutes分前に同期';
  }

  @override
  String browserSyncedHoursAgo(int hours) {
    return '$hours時間前に同期';
  }

  @override
  String get browserNeverSynced => 'まだ同期されていません';

  @override
  String get browserSyncStalled => '同期が停止しました — 拡張機能を確認してください';

  @override
  String get browserServerPort => 'サーバーポート';

  @override
  String get browserServerPortDesc =>
      'ローカルサーバーがリッスンするポート。ポート46000がすでに使用中の場合は変更してください。';

  @override
  String get browserServerPortSaved => 'ポートを更新しました — 拡張機能が再接続中';

  @override
  String get browserServerPortInvalid => '1024〜65535の間のポートを入力してください';

  @override
  String get browserServerBindFailed =>
      'サーバーを起動できませんでした — このポートはすでに使用されている可能性があります';

  @override
  String get browserDisableServer => '拡張機能サーバーを無効化';

  @override
  String get browserDesktopClearDataTitle => 'ブラウザデータを削除';

  @override
  String get browserDesktopClearDataDescription =>
      'ブラウザ拡張機能から同期されたすべてのウェブサイト利用履歴と設定を削除します。ネイティブアプリの追跡データには影響しません。';

  @override
  String get browserDesktopClearDataButtonLabel => 'ブラウザデータを削除';

  @override
  String get browserDesktopClearDataDialogTitle => 'ブラウザデータを削除しますか？';

  @override
  String get browserDesktopClearDataDialogContent =>
      'ブラウザ拡張機能から同期されたすべてのウェブサイト利用履歴とサイト設定が完全に削除されます。ネイティブアプリの追跡データには影響しません。このデータは復元できません。続行しますか？';

  @override
  String get browserEditSiteName => '表示名を編集';

  @override
  String get browserSiteNameHint => '表示名（例: YouTube）';

  @override
  String get browserNoDataYet => 'データはまだありません';

  @override
  String get browserNoProductiveSites => '記録された生産的サイトはありません';

  @override
  String get browserDays => '日';

  @override
  String browserProductivePercent(int percent) {
    return '$percent% 生産的';
  }

  @override
  String browserLimitsBadge(int count) {
    return '$count 件の制限';
  }

  @override
  String get browserTopFocus => '主なフォーカス';

  @override
  String get browserLimitsHealth => '制限ステータス';

  @override
  String get browserAllRespected => 'すべて順守';

  @override
  String browserLimitsExceeded(int count) {
    return '$count 件超過';
  }

  @override
  String browserLimitsActiveCount(int count) {
    return '$count 件の制限が有効';
  }

  @override
  String get browserCategoryShare => 'カテゴリ割合';

  @override
  String get browserProductiveTime => '生産的時間';

  @override
  String get browserColumnDailyLimit => '1日の制限';

  @override
  String get browserDistracting => '気を散らす';

  @override
  String get browserClassification => '分類';

  @override
  String get browserPageSessions => 'ページセッション';

  @override
  String get browserTotalTimeToday => '今日の合計時間';

  @override
  String get browserOpenInBrowser => 'ブラウザで開く';

  @override
  String get browserEditDailyLimit => '制限を編集';

  @override
  String get browserSetDailyLimit => '1日の制限を設定';

  @override
  String get browserRecommendedLimits => 'おすすめの制限';

  @override
  String get browserRecommendedLimitsDesc => '制限のないサイトで長時間の利用が検出されました';

  @override
  String get browserSetOneHourLimit => '1時間制限を設定';

  @override
  String get browserCustom => 'カスタム';

  @override
  String get browserPeriodTotal => '期間合計';

  @override
  String get browserActiveDays => 'アクティブ日数';

  @override
  String get browserDayInspector => 'デイリー詳細';

  @override
  String get browserDayInspectorPrompt =>
      'グラフのバーをクリックして、その日に最も閲覧されたサイトを確認できます。';

  @override
  String browserVsAverage(String percent) {
    return '平均比 $percent%';
  }

  @override
  String browserTopSitesOnDate(String date) {
    return '$date のトップサイト';
  }

  @override
  String get browserLast7Days => '7日間';

  @override
  String get browserLast14Days => '14日間';

  @override
  String get browserLast30Days => '30日間';

  @override
  String get browserLimitsExtensionInfo => 'ブラウザの制限は Chrome 拡張機能によって適用されます';

  @override
  String get browserLimitsExtensionInfoDesc =>
      '1日の制限に達すると、拡張機能がブラウザ上でそのドメインへのアクセスを自動的にブロックします。';

  @override
  String browserSevenDayTotalSummary(String time, int visits) {
    return '7日間合計: $time · $visits 回の訪問';
  }

  @override
  String get browserAllSitesHaveLimitsSubtitle =>
      '追跡されているすべてのサイトに有効な制限が設定されています。';

  @override
  String get browserActiveLimitsHealthSafe => 'すべての制限は安全な基準内に収まっています。';

  @override
  String browserActiveLimitsHealthWarning(int count) {
    return '$count 件のサイトが1日の制限を超過しました！';
  }

  @override
  String browserShareOfWeb(int percent) {
    return 'ウェブ利用の $percent%';
  }

  @override
  String get browserLimitEnforced => '制限適用中';

  @override
  String get browserClickToSetLimitPrompt => 'クリックして制限を設定';

  @override
  String get webExportDataDescription =>
      'すべての拡張機能データを JSON バックアップファイルとしてダウンロードします';

  @override
  String get webImportDataDescription => '以前エクスポートした JSON ファイルから拡張機能データを復元します';

  @override
  String get webExportSuccessTitle => 'エクスポート成功';

  @override
  String get webExportSuccessMessage => 'データが JSON ファイルとしてダウンロードされました。';

  @override
  String get webImportSuccessTitle => 'インポート成功';

  @override
  String webImportSuccessMessage(int count) {
    return '$count 個のストレージキーを復元しました。';
  }

  @override
  String get webImportConfirmTitle => 'バックアップから復元しますか？';

  @override
  String get webImportConfirmMessage =>
      '現在の拡張機能データがバックアップファイルの内容で上書きされます。復元されるキーの既存データは置換されます。';

  @override
  String get webImportConfirmButton => '復元';

  @override
  String get blockOverlayBadge => 'Scolect スクリーンタイム';

  @override
  String get blockOverlayTitle => '1日の制限に達しました';

  @override
  String get blockOverlayTimeSpent => '使用時間';

  @override
  String get blockOverlayDailyLimit => '1日の制限';

  @override
  String get blockOverlayVisitsToday => '本日の訪問数';

  @override
  String get blockOverlayResetsIn => 'リセットまで';

  @override
  String get blockOverlayGoBack => '戻る';

  @override
  String get blockOverlayOpenDashboard => 'ダッシュボードを開く';

  @override
  String get blockOverlayUnblockToday => '今日だけブロック解除';

  @override
  String blockOverlayUnblockConfirmLabel(String siteName) {
    return '今日の残り時間のブロックを解除するには $siteName と入力してください:';
  }

  @override
  String get blockOverlayUnblockButton => 'ブロック解除';

  @override
  String get blockOverlayFooter => 'Scolect · スクリーンタイムトラッカー';

  @override
  String get markAsPrivate => 'プライベート';

  @override
  String get privateModeUnlockTitle => 'プライベートモードのロック解除';

  @override
  String get privateModePasswordPlaceholder => 'パスワード';

  @override
  String get privateModeConfirmPasswordPlaceholder => 'パスワードの確認';

  @override
  String get privateModeIncorrectPassword => 'パスワードが正しくありません';

  @override
  String get privateModeUnlockAction => 'ロック解除';

  @override
  String get privateModeShowAction => '非公開項目を表示';

  @override
  String get privateModeHideAction => '非公開項目を隠す';

  @override
  String get privateModeLockHint => '右クリックで今すぐロック';

  @override
  String get privateModeShowOnlyDescription =>
      '通常の表示の代わりに、プライベートとしてマークされたアプリやウェブサイトのみを表示します。タイトルバーからも利用できます。';

  @override
  String get privateModeSectionTitle => 'プライベートモード';

  @override
  String get privateModeSetPasswordTitle => 'パスワードを設定';

  @override
  String get privateModeChangePasswordTitle => 'パスワードを変更';

  @override
  String get privateModePasswordDescription =>
      'ロックを解除するまで、プライベートに設定されたアプリやウェブサイトを非表示にするパスワードを設定します。';

  @override
  String get privateModeSetPasswordAction => 'パスワードを設定';

  @override
  String get privateModeChangePasswordAction => 'パスワードを変更';

  @override
  String get privateModePasswordEmpty => 'パスワードを入力してください';

  @override
  String get privateModePasswordMismatch => 'パスワードが一致しません';

  @override
  String get privateModeIncludeInTotalsTitle => '合計時間にプライベート項目を含める';

  @override
  String get privateModeIncludeInTotalsDescription =>
      'オンにすると、非表示の間もプライベートなアプリやウェブサイトが毎日の合計利用時間にカウントされます。';

  @override
  String get privateModeSessionTimeoutTitle => '自動ロック時間';

  @override
  String get privateModeSessionTimeoutDescription =>
      '指定した分数が経過すると、プライベートモードが自動的に再ロックされます。';

  @override
  String get privateModeResetPasswordTitle => 'パスワードをリセット';

  @override
  String get privateModeResetPasswordDescription =>
      'プライベートモードのパスワードを消去します。新しいパスワードを設定するまで、すでにプライベートに設定された項目は保護されたままになります（パスワードの復元はできません）。';

  @override
  String get privateModeResetPasswordAction => 'パスワードをリセット';

  @override
  String get privateModeForgotPassword => 'パスワードをお忘れですか？';

  @override
  String get privateModeRecoveryTitle => 'プライベートモードの復元';

  @override
  String get privateModeRecoveryTabBackupCode => 'バックアップコード';

  @override
  String get privateModeRecoveryTabSecurityQuestion => '秘密の質問';

  @override
  String get privateModeBackupCodePlaceholder => 'XXXX-XXXX-XXXX-XXXX';

  @override
  String get privateModeSecurityAnswerPlaceholder => '回答を入力';

  @override
  String get privateModeRecoveryIncorrect => '一致しませんでした。もう一度お試しください。';

  @override
  String get privateModeRecoverySuccessTitle => '本人確認が完了しました';

  @override
  String get privateModeRecoverySuccessDescription =>
      '古いパスワードが消去されました。続行するには新しいパスワードを設定してください — 新しいバックアップコードと秘密の質問も取得できます。';

  @override
  String get privateModeSetupRecoveryTitle => 'リカバリの設定';

  @override
  String get privateModeBackupCodeGeneratedTitle => 'バックアップコード';

  @override
  String get privateModeBackupCodeWarning =>
      'このコードを安全な場所に保存してください。表示されるのは一度だけで、パスワードを忘れた場合に必要になります。';

  @override
  String get privateModeCopyBackupCode => 'コピー';

  @override
  String get privateModeBackupCodeCopied => 'バックアップコードをコピーしました';

  @override
  String get privateModeDownloadBackupCode => 'ダウンロード';

  @override
  String get privateModeSecurityQuestionLabel => '秘密の質問';

  @override
  String get privateModeSecurityAnswerLabel => '回答';

  @override
  String get privateModeSecurityQuestionCustomOption => '独自の質問を作成…';

  @override
  String get privateModeChooseSecurityQuestion => '秘密の質問を選択';

  @override
  String get privateModeSecurityAnswerEmpty => '回答を入力してください';

  @override
  String get privateModeIveSavedThis => 'このバックアップコードを保存しました';

  @override
  String get privateModeRecoveryOptionsTitle => 'リカバリオプション';

  @override
  String get privateModeRecoveryOptionsDescription =>
      'パスワードを変更せずにバックアップコードと秘密の質問を再生成します。';

  @override
  String get privateModeRegenerateRecoveryAction => '再生成';

  @override
  String get privateModeQuestionPetName => '最初に飼ったペットの名前は？';

  @override
  String get privateModeQuestionBirthCity => '生まれ故郷の都市は？';

  @override
  String get privateModeQuestionFirstSchool => '最初に通った学校の名前は？';

  @override
  String get privateModeQuestionMotherMaidenName => '母親の旧姓は？';

  @override
  String get privateModeQuestionFavoriteBook => 'お気に入りの本は？';

  @override
  String get privateModeNotSetUpDescription =>
      '機密性の高いアプリやウェブサイトを普段の表示から隠すには、設定でプライベートモードを設定してください。';

  @override
  String get privateModeGoToSettingsAction => '設定へ移動';

  @override
  String get privateModeLockedDescription =>
      'プライベートなアプリやウェブサイトを表示するにはロックを解除してください。';

  @override
  String get privateModeUnlockedDescription => 'プライベートとしてマークしたアプリやウェブサイト。';

  @override
  String get privateModeNoItemsDescription =>
      'プライベートなアプリやウェブサイトはまだ記録されていません。詳細からアイテムをプライベートに設定するとここに表示されます。';

  @override
  String get privateModeItemsCount => 'プライベートアイテム';

  @override
  String get permissionBannerNotificationsDisabled => '通知が無効です';

  @override
  String get permissionBannerSystemDesc =>
      'フォーカスセッションのアラートを受け取るには、システム設定で通知を有効にしてください。';

  @override
  String get permissionBannerOpenSystemSettings => 'システム設定を開く';

  @override
  String get permissionBannerAppDesc =>
      'フォーカスセッションのアラートを受け取るには、アプリ設定で通知を有効にしてください。';

  @override
  String get permissionBannerFocusDisabled => 'フォーカス通知が無効です';

  @override
  String get permissionBannerFocusDesc =>
      'セッションのアラートを受け取るには、設定でフォーカスモードの通知を有効にしてください。';

  @override
  String get topWebsites => '上位のウェブサイト';

  @override
  String get noWebsitesTrackedYet => 'ウェブサイトはまだ記録されていません';

  @override
  String get browserDetailBlockedTooltip => '1日の制限に達しました – サイトがブロックされています';

  @override
  String get browserDetailTimeToday => '今日の時間';

  @override
  String get browserDetailVisitsToday => '今日のアクセス数';

  @override
  String get browserDetailDailyLimit => '1日の制限';

  @override
  String get browserChartLegendTime => '時間';

  @override
  String get browserChartLegendVisits => 'アクセス数';

  @override
  String get blockingBehaviorTitle => 'ブロック時の動作';

  @override
  String get blockingBehaviorNotificationOnlyTitle => '通知のみ';

  @override
  String get blockingBehaviorNotificationOnlySubtitle =>
      '制限に達したときにアラートを表示し、その他のアクションは行いません。';

  @override
  String get blockingBehaviorSoftBlockTitle => 'ソフトブロック';

  @override
  String get blockingBehaviorSoftBlockSubtitle =>
      'Scolect を最前面に表示し、アプリの最小化、終了、スヌーズ、またはブロック解除のオプションを提供します。';

  @override
  String get blockingBehaviorHardBlockTitle => 'ハードブロック';

  @override
  String get blockingBehaviorHardBlockSubtitle =>
      'ソフトブロックと同様で、さらにアプリを画面から即座に非表示にします。';

  @override
  String get blockingBehaviorNudgeNote =>
      '注: ブロックは注意喚起であり、完全なロックではありません。Dock やタスクバーからアプリを再度開くことができます。';

  @override
  String get aboutUpdateChecking => '確認中...';

  @override
  String get aboutUpdateCheckButton => 'アップデートを確認';

  @override
  String get aboutUpdateCheckingProgress => 'アップデートを確認しています...';

  @override
  String get aboutUpdateUpToDate => '最新の状態です';

  @override
  String get aboutUpdateFailed => 'アップデートを確認できませんでした';

  @override
  String get aboutUpdateRetryPrompt => '再試行するには「アップデートを確認」をタップしてください';

  @override
  String get aboutUpdateScheduled => 'アップデートの確認がスケジュールされました';

  @override
  String get updatePromptTitle => 'アップデートがあります';

  @override
  String updatePromptVersion(String version) {
    return 'Scolect $version をインストールできます。';
  }

  @override
  String get updatePromptWhatsNew => '新機能';

  @override
  String get updatePromptUpdateNow => '今すぐアップデート';

  @override
  String get updatePromptLater => '後で';

  @override
  String get updatePromptDontShowAgain => '次のアップデートまで表示しない';

  @override
  String get aboutOpenSettingsFailed => 'システム設定を開けませんでした';

  @override
  String get onboardingWelcomeTitle => 'Scolect へようこそ';

  @override
  String get onboardingWelcomeDesc =>
      '時間をコントロールしましょう。Scolect はバックグラウンドで静かに動作し、すべてのアプリ、セッション、時間を正確に記録します。';

  @override
  String get onboardingEveryAppTitle => 'すべてのアプリを自動記録';

  @override
  String get onboardingEveryAppDesc =>
      'Scolect は使用中のアプリを検出し、費やした時間を自動的に記録します — タイマーの手動操作は一切不要です。';

  @override
  String get onboardingSeeTimeTitle => '時間の使い方を可視化';

  @override
  String get onboardingSeeTimeDesc =>
      '美しく分かりやすい日次・週次レポートで、最も使ったアプリ、合計スクリーンタイム、利用傾向を一目で把握できます。';

  @override
  String get onboardingSmartLimitsTitle => 'スマートな制限とアラート';

  @override
  String get onboardingSmartLimitsDesc =>
      'アプリごと、または画面全体の毎日の時間制限を設定できます。制限に達する前に事前通知を受け取れます。';

  @override
  String get onboardingDeepFocusTitle => 'ディープフォーカスモード';

  @override
  String get onboardingDeepFocusDesc =>
      'ポモドーロセッション中に気が散るアプリをブロック。作業と休憩のカスタム間隔や環境音で集中をサポートします。';

  @override
  String get onboardingTrackBrowserTitle => 'ブラウザの利用時間も記録';

  @override
  String get onboardingTrackBrowserDesc =>
      '無料のブラウザ拡張機能をインストールすれば、アプリだけでなく閲覧したウェブサイトの時間もすべて1つの画面で確認できます。';

  @override
  String get onboardingAllSetTitle => '準備が完了しました';

  @override
  String get onboardingAllSetDesc =>
      'Scolect の準備が整いました。すべてのデータは完全に端末内にのみ保存され、外部に送信されることは決してありません。';

  @override
  String get onboardingGetStarted => '始める';

  @override
  String get onboardingNext => '次へ';

  @override
  String get onboardingGoToDashboard => 'ダッシュボードへ';

  @override
  String get onboardingWorksInBrowserTitle => 'ブラウザ内でそのまま動作';

  @override
  String get onboardingWorksInBrowserDesc =>
      'ブラウジング中のアクティビティを自動記録。デスクトップアプリがなくてもすぐに始められます。';

  @override
  String get onboardingUsageRightHereTitle => '利用状況をここで確認';

  @override
  String get onboardingUsageRightHereDesc =>
      '各ウェブサイトの利用時間を、分かりやすい日次・週次グラフで詳しく確認できます。';

  @override
  String get onboardingSyncWithDesktopTitle => 'デスクトップアプリと同期';

  @override
  String get onboardingSyncWithDesktopDesc =>
      'Scolect デスクトップアプリとシームレスに連携し、アプリとウェブサイトの統合分析を行えます。';

  @override
  String get onboarding100PrivateTitle => '100% 完全プライベート';

  @override
  String get onboarding100PrivateDesc =>
      'すべての追跡データはブラウザおよび端末内にローカル保存されます。クラウドにデータが送信されることは一切ありません。';

  @override
  String get onboardingBack => '戻る';

  @override
  String get onboardingSkip => 'スキップ';

  @override
  String get extAccessSectionTitle => 'ブラウザ拡張機能のアクセス';

  @override
  String get extAccessRequireTitle => 'ブラウザの承認を必須にする';

  @override
  String get extAccessRequireDescription =>
      '任意。有効にすると、同期する前に各ブラウザ拡張機能をここで承認する必要があるため、このコンピュータ上の他のプログラムがScolectにデータを送信できなくなります。古いバージョンの拡張機能は承認できず、更新するまで同期が停止します。';

  @override
  String get extAccessPendingTitle => '承認待ち';

  @override
  String get extAccessPendingDescription => 'これらのブラウザがScolectとの同期を要求しました。';

  @override
  String get extAccessApprovedTitle => '承認されたブラウザ';

  @override
  String get extAccessNoneApproved => 'まだ承認されたブラウザはありません。拡張機能を開くとここに表示されます。';

  @override
  String get extAccessApprove => '承認';

  @override
  String get extAccessDeny => '拒否';

  @override
  String get extAccessRevoke => '取り消し';

  @override
  String get extAccessUnknownBrowser => '不明なブラウザ';

  @override
  String get extAccessAllowDeniedAgain => '拒否されたブラウザの再要求を許可';

  @override
  String extAccessBlockedNotice(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '起動以降に不正な同期試行を $count 件ブロックしました',
    );
    return '$_temp0';
  }

  @override
  String get extAccessBannerTitle => 'ブラウザがScolectとの同期を求めています';

  @override
  String extAccessBannerBody(String name) {
    return '$name があなたの承認を待っています。';
  }

  @override
  String get pfTitle => 'プライバシーフィルター';

  @override
  String get pfDescription =>
      '選択したアプリやウェブサイトを追跡データから除外します。ルールはアプリ名やウェブサイトのドメインと照合される正規表現です。すでに記録された履歴は変更されません。';

  @override
  String get pfAddRule => 'ルールを追加';

  @override
  String get pfEditRule => 'ルールを編集';

  @override
  String get pfNoRules => 'ルールはまだありません。';

  @override
  String get pfPatternLabel => 'パターン（正規表現）';

  @override
  String get pfPatternHint => '例: bank|vault';

  @override
  String get pfAppliesTo => '適用対象';

  @override
  String get pfTargetApps => 'アプリ';

  @override
  String get pfTargetWebsites => 'ウェブサイト';

  @override
  String get pfTargetBoth => 'アプリとウェブサイト';

  @override
  String get pfActionLabel => 'アクション';

  @override
  String get pfActionExclude => '追跡しない';

  @override
  String get pfActionRedact => '別の名前で追跡';

  @override
  String get pfReplacementLabel => '代わりに記録する名前';

  @override
  String get pfReplacementHint => '墨消し済み';

  @override
  String get pfErrorEmpty => 'パターンを入力してください。';

  @override
  String get pfErrorInvalid => '有効な正規表現ではありません。';

  @override
  String get pfErrorTooLong => 'パターンが長すぎます（最大200文字）。';

  @override
  String get pfRuleSummaryExclude => '追跡対象外';

  @override
  String pfRuleSummaryRedact(String name) {
    return '「$name」として記録';
  }

  @override
  String get crTitle => 'カテゴリのルール';

  @override
  String get crDescription =>
      'アプリを自動的にカテゴリに分類します。最初に一致したルールが優先され、組み込みリストより優先されます。パターンはアプリ名と照合される正規表現です。';

  @override
  String get crCategoryLabel => 'カテゴリ';

  @override
  String get crCategoryHint => '選択するか独自に入力してください';

  @override
  String get crErrorCategory => 'カテゴリを選択してください。';

  @override
  String get crApplyExisting => '既存のアプリに適用';

  @override
  String crApplyResult(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 個のアプリを再分類しました',
      zero: '変更が必要なアプリはありませんでした',
    );
    return '$_temp0';
  }

  @override
  String get crMoveUp => '上へ移動';

  @override
  String get crMoveDown => '下へ移動';

  @override
  String get crHintTitle => '時間の多くが未分類です';

  @override
  String crHintBody(int percent, String apps) {
    return '過去7日間の $percent% がカテゴリのないアプリ（主に $apps）に費やされています。カテゴリのルールを設定すれば自動で分類できます。';
  }

  @override
  String get crHintAction => 'ルールを追加';

  @override
  String get crHintDismiss => '閉じる';

  @override
  String get wtSectionTitle => 'ウィンドウタイトル';

  @override
  String get wtToggleTitle => 'ウィンドウタイトルを記録';

  @override
  String get wtToggleDescription =>
      'ドキュメントやページのタイトルなど、使用したウィンドウを約1分に1回サンプリングして記憶します。タイトルはこのデバイスに留まり、プライバシーフィルターに従い、1アプリあたり1日最長15件のみ保持されます。デフォルトはオフです。';

  @override
  String get wtClearTitle => '保存されたタイトルを削除';

  @override
  String get wtClearDescription => '記録されたすべてのウィンドウタイトルを削除します。利用時間の合計には影響しません。';

  @override
  String get wtClearAction => 'タイトルを削除';

  @override
  String wtCleared(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 件の記録からタイトルを削除しました',
      zero: '保存されたタイトルが見つかりません',
    );
    return '$_temp0';
  }

  @override
  String get wtTopWindows => '上位のウィンドウ（過去7日間）';

  @override
  String get wtOther => '他のウィンドウ';

  @override
  String get insTitle => 'インサイト';

  @override
  String get insTrendsTitle => '今週と先週の比較';

  @override
  String get insThisWeek => '今週';

  @override
  String get insLastWeek => '先週';

  @override
  String get insByCategory => 'カテゴリ別';

  @override
  String get insBiggestChanges => '最大の変化';

  @override
  String get insNoData => '十分なデータがまだありません。';

  @override
  String get insHeatmapTitle => '日ごとのアクティビティ（過去26週間）';

  @override
  String insHeatmapTip(String date, String time) {
    return '$date: $time';
  }

  @override
  String get insLess => '少ない';

  @override
  String get insMore => '多い';

  @override
  String insLastWeekValue(String time) {
    return '先週: $time';
  }

  @override
  String get insConsistency => '継続性';

  @override
  String insDaysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count日',
      one: '1日',
    );
    return '$_temp0';
  }

  @override
  String insAvgPerActiveDay(String time) {
    return '活動日平均 $time';
  }

  @override
  String get insSelectedDay => '選択した日';

  @override
  String insAppsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countアプリ',
      one: '1アプリ',
    );
    return '$_temp0';
  }

  @override
  String get insIdle => 'アイドル';

  @override
  String get insLive => 'ライブ';

  @override
  String insTodayValue(String time) {
    return '今日: $time';
  }

  @override
  String insActiveDaysSummary(int days, String time) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days活動日',
      one: '1活動日',
    );
    return '$_temp0 · $time';
  }

  @override
  String insSelectedSummary(String date, String time) {
    return '$date · $time';
  }

  @override
  String insMatchingWindows(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件の一致するウィンドウ',
      one: '1件の一致するウィンドウ',
    );
    return '$_temp0';
  }

  @override
  String insShowingFirst(int shown, int total) {
    return '$total件中最初の$shown件を表示中';
  }

  @override
  String get insHighlightsTitle => 'ハイライト';

  @override
  String insHlWeekUp(int pct) {
    return 'スクリーンタイムは先週比で$pct%増加しました';
  }

  @override
  String insHlWeekDown(int pct) {
    return 'スクリーンタイムは先週比で$pct%減少しました';
  }

  @override
  String insHlDriver(String app, String delta) {
    return '$appが主な変化の要因です ($delta)';
  }

  @override
  String insHlStreakGoal(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count日連続で1日の目標制限時間以内',
      one: '1日連続で1日の目標制限時間以内',
    );
    return '$_temp0';
  }

  @override
  String insHlStreakActive(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count日連続でアクティビティあり',
      one: '1日連続でアクティビティあり',
    );
    return '$_temp0';
  }

  @override
  String insHlPeak(String hour) {
    return '$hour頃が最もアクティブです';
  }

  @override
  String insHlWeekday(String weekday) {
    return '$weekdayが最も忙しい曜日です';
  }

  @override
  String insHlFocus(int pct) {
    return '今週の時間の$pct%が生産的なアプリで使用されました';
  }

  @override
  String insHlLate(String time) {
    return '今週は深夜に$time使用しました';
  }

  @override
  String get insPatternTitle => '活動パターン';

  @override
  String get insPeakHour => 'ピーク時間帯';

  @override
  String get insBusiestWeekday => '最も忙しい曜日';

  @override
  String insAvgPerDay(String time) {
    return '1日平均 $time';
  }

  @override
  String get insRecordsTitle => '連続記録とベスト記録';

  @override
  String get insCurrentStreak => '現在の連続日数';

  @override
  String get insLongestStreak => '最長連続記録';

  @override
  String get insBusiestDay => '最も忙しかった日';

  @override
  String get insLightestDay => '最も少なかった日';

  @override
  String get insBusiestWeek => '最も忙しかった週';

  @override
  String insStreakGoalNote(String time) {
    return '1日の上限$time未満の日をカウントしています。';
  }

  @override
  String get insStreakActiveNote =>
      '何らかの利用があった日をカウントしています。「通知と制限」で全体の上限を設定すると目標カウントが有効になります。';

  @override
  String insGoalProgress(int hit, int total) {
    return '先週は$total日中$hit日上限以内でした';
  }

  @override
  String get insFocusTitle => '集中 vs その他';

  @override
  String get insProductive => '生産的';

  @override
  String get insOtherApps => 'その他すべて';

  @override
  String insFocusShare(int pct) {
    return '$pct% 生産的';
  }

  @override
  String get insHabitsTitle => '使用習慣';

  @override
  String get insAvgSession => '起動ごとの平均時間';

  @override
  String get insOpensPerHour => 'アクティブ1時間あたりの起動回数';

  @override
  String get insLongestBlock => '最長連続使用';

  @override
  String insLongestBlockValue(String time, String app) {
    return '$appで$time';
  }

  @override
  String get insLateNight => '深夜時間帯 (23時〜5時)';

  @override
  String get insVsLastWeek => '先週比';

  @override
  String get insAppTrendsTitle => '主なアプリ（過去4週間）';

  @override
  String insWeeksAgo(int count) {
    return '$count週間前';
  }

  @override
  String get insTrackedVsLoggedTitle => '自動記録 vs 手動記録';

  @override
  String get insTracked => 'アプリ利用時間';

  @override
  String get insLogged => '手動ログ';

  @override
  String get insNothingLogged => '過去7日間の手動ログはありません。';

  @override
  String get insDevicesTitle => 'デバイス別';

  @override
  String get insTopWindowsTitle => '今週最も使用されたウィンドウ';

  @override
  String get insFirstApp => 'その日の最初のアプリ';

  @override
  String get insLastApp => 'その日の最後のアプリ';

  @override
  String get insNow => '現在';

  @override
  String get insStreakAtRecord => '最長記録に到達しています';

  @override
  String insStreakToRecord(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '新記録達成まであと$count日',
      one: '新記録達成まであと1日',
    );
    return '$_temp0';
  }

  @override
  String get insTimelineTitle => '1日のタイムライン';

  @override
  String get insTimelineOther => '他のアプリ';

  @override
  String get insTimelineEmpty => 'この日のアクティビティは記録されていません。';

  @override
  String get insPrevDay => '前の日';

  @override
  String get insNextDay => '次の日';

  @override
  String get insSearchTitle => 'ウィンドウタイトルを検索';

  @override
  String get insSearchHint => 'ドキュメント、ページ、またはプロジェクト名を検索';

  @override
  String get insSearchDisabled =>
      'ウィンドウタイトルはまだ記録されていません。設定 > ウィンドウタイトル で記録をオンにできます。';

  @override
  String get insSearchNoResults => '過去30日間に一致するウィンドウはありません。';

  @override
  String get tlTitle => 'タイムログ';

  @override
  String get tlHint => '何に取り組んでいますか？';

  @override
  String get tlStart => '開始';

  @override
  String get tlStop => '停止';

  @override
  String get tlDiscard => '破棄';

  @override
  String get tlAddEntry => 'エントリーを追加';

  @override
  String get tlToday => '今日';

  @override
  String get tlThisWeek => '今週';

  @override
  String get tlNothingToday => '今日の記録はありません。';

  @override
  String get tlDescription =>
      '会議や読書など、自動追跡されない時間を記録します。アプリの時間とは別に保持されるため、重複してカウントされることはありません。';

  @override
  String get tlDurationLabel => '時間';

  @override
  String get tlHours => '時間';

  @override
  String get tlMinutes => '分';

  @override
  String get tlDateLabel => '日付';

  @override
  String get tlErrorLabel => '取り組んだ内容を入力してください。';

  @override
  String get tlErrorDuration => '0より大きい時間を入力してください。';

  @override
  String get clTitle => 'カテゴリ制限';

  @override
  String get clDescription =>
      'カテゴリ内の合計時間が1日の制限を超えたときにアラートを受け取ります。これらはアラートのみであり、アプリはブロックされません。';

  @override
  String get clAdd => '制限を追加';

  @override
  String get clEdit => '制限を編集';

  @override
  String get clLimitLabel => '1日の制限';

  @override
  String get clErrorLimit => '0より大きい制限を入力してください。';

  @override
  String get clErrorCategory => 'カテゴリを選択してください。';

  @override
  String get clActionLabel => '上限に達したとき';

  @override
  String get clActionAlert => '通知のみ';

  @override
  String get clActionSoft => 'ソフトブロック（閉じられます）';

  @override
  String get clActionHard => 'ハードブロック';

  @override
  String get clExcludedLabel => '除外するアプリ';

  @override
  String get clExcludedAdd => 'この上限からアプリを除外';

  @override
  String get clExcludedHint => 'これらのアプリはこの上限に含まれず、ブロックもされません。';

  @override
  String get cvTitle => 'カテゴリの表示設定';

  @override
  String get cvDescription =>
      'カテゴリ内のすべてのアプリとサイトを非公開または非表示にします。非公開の項目はプライベートモードのロック解除中のみ表示されます。非表示の項目は表示も記録もされません。項目ごとの設定は保持されるため、「通常」に戻すとすべて元に戻ります。';

  @override
  String get cvNormal => '通常';

  @override
  String get cvPrivate => '非公開';

  @override
  String get cvHidden => '非表示';

  @override
  String get cvAdd => 'カテゴリを追加';

  @override
  String get ddTitle => 'デイリーダイジェスト';

  @override
  String get ddToggleTitle => 'デイリーダイジェスト';

  @override
  String get ddToggleDescription =>
      '指定した時間を過ぎると1日を総括する通知が届きます。プライベートアプリは除外されます。';

  @override
  String get ddHourLabel => '送信時刻';

  @override
  String get dsTitle => 'デバイス同期';

  @override
  String get dsDescription =>
      'Dropbox、iCloud Drive、またはSyncthingですでに同期されているフォルダを通じて、他のコンピュータと利用状況を共有します。各デバイスは自身のファイルのみを書き込み、他のデバイスのデータは自分と混ざることなくインサイトに表示されます。プライベートアプリ、ウェブサイト、ウィンドウタイトルは共有されません。同期をオフにすると、このデバイスのファイルがフォルダから削除されます。';

  @override
  String get dsToggle => 'フォルダ経由で同期';

  @override
  String get dsFolder => '同期フォルダ';

  @override
  String get dsNoFolder => 'フォルダが選択されていません';

  @override
  String get dsChooseFolder => 'フォルダを選択';

  @override
  String get dsDeviceName => 'このデバイスの名前';

  @override
  String get dsSyncNow => '今すぐ同期';

  @override
  String get dsNeverSynced => 'まだ同期されていません';

  @override
  String dsLastSynced(String time) {
    return '最終同期 $time';
  }

  @override
  String get dsOtherDevices => '他のデバイス';

  @override
  String get dsNoOthers =>
      '他のデバイスがまだ見つかりません。もう一方のコンピュータで同期をオンにし、同じフォルダを選択してください。';

  @override
  String dsPeerUpdated(String name, String time) {
    return '$name · 更新 $time';
  }

  @override
  String dsError(String error) {
    return '同期の問題: $error';
  }

  @override
  String get insThisDevice => 'このデバイス';

  @override
  String get insAllDevices => 'すべてのデバイス';

  @override
  String insTimelineUnplaced(String time) {
    return '時間帯が記録されていないため、この日の $time は上に表示されていません。';
  }

  @override
  String get mcpEnableTitle => 'AIアシスタントの接続を許可';

  @override
  String mcpStatusError(String error) {
    return '開始できませんでした: $error';
  }

  @override
  String get mcpPortTitle => 'ポート';

  @override
  String get mcpPortDescription =>
      'アシスタントはこのポートに接続します。他のプログラムが使用中の場合は変更してください。';

  @override
  String get mcpPickFreePort => '空きポートを選ぶ';

  @override
  String get mcpAutoOffTitle => '自動でオフにする';

  @override
  String get mcpAutoOffDescription => '一定時間後にサーバーを停止し、つけっぱなしを防ぎます。';

  @override
  String get mcpAutoOffNever => 'しない';

  @override
  String get mcpAutoOff30m => '30分後';

  @override
  String get mcpAutoOff1h => '1時間後';

  @override
  String get mcpAutoOff8h => '8時間後';

  @override
  String get mcpClientsTitle => 'アシスタント';

  @override
  String get mcpClientsEmpty => 'アシスタントはまだありません。追加して接続トークンを取得してください。';

  @override
  String get mcpAddClient => 'アシスタントを追加';

  @override
  String mcpClientLastUsed(String when) {
    return '最終使用: $when';
  }

  @override
  String get mcpClientNeverUsed => '未使用';

  @override
  String get mcpClientLimitReached => 'アシスタントは最大10件まで追加できます。';

  @override
  String get mcpRevoke => '取り消し';

  @override
  String get mcpNewToken => '新しいトークン';

  @override
  String get mcpCreate => '作成';

  @override
  String get mcpCancel => 'キャンセル';

  @override
  String get mcpDone => '完了';

  @override
  String get mcpCopy => 'コピー';

  @override
  String get mcpCopied => 'コピーしました';

  @override
  String get mcpScopeRangeTitle => '履歴';

  @override
  String get mcpScopeRangeDescription => 'アシスタントがさかのぼれる期間。';

  @override
  String get mcpRange7 => '過去7日間';

  @override
  String get mcpRange30 => '過去30日間';

  @override
  String get mcpRange90 => '過去90日間';

  @override
  String get mcpRange365 => '過去1年';

  @override
  String get mcpRangeAll => 'すべての履歴';

  @override
  String get mcpScopeApps => 'アプリの使用状況';

  @override
  String get mcpScopeWebsites => 'ウェブサイトの使用状況';

  @override
  String get mcpScopeFocus => '集中セッション';

  @override
  String get mcpScopeLimits => '制限';

  @override
  String get mcpScopeTitles => 'ウィンドウタイトル';

  @override
  String get mcpScopeTitlesDescription =>
      'タイトルには個人的な文字列が含まれることがあります。ウィンドウタイトルの記録をオンにする必要があります。';

  @override
  String get mcpScopeHidden => '非表示の項目';

  @override
  String get mcpScopeHiddenDescription => 'リストで非表示にしたアプリやサイトを含めます。';

  @override
  String get mcpPrivateNote => '非公開に設定した項目はアシスタントと共有されません。';

  @override
  String get mcpToolsTitle => 'ツール';

  @override
  String get mcpToolsDescription => 'アシスタントに使わせたくないツールをオフにします。オフのツールは非表示になります。';

  @override
  String get mcpActivityTitle => '最近のアクティビティ';

  @override
  String get mcpActivityEmpty => 'リクエストはまだありません。';

  @override
  String get mcpActivityClear => '消去';

  @override
  String get mcpActivityKeep => 'アクティビティログを保存';

  @override
  String get mcpConnectDescription => 'アシスタントを選び、お使いのツール用の設定をコピーしてください。';

  @override
  String get mcpConnectCodex => 'Codex (config.toml)';

  @override
  String get mcpConnectClaudeCode => 'Claude Code（ターミナル）';

  @override
  String get mcpConnectGeneric => 'その他のクライアント (JSON)';

  @override
  String get mcpConnectDesktopNote =>
      'Claude DesktopはURLでローカルサーバーに接続できないため、小さな拡張機能を使います。保存してファイルを開いてインストールし、求められたらトークンを貼り付けてください。';

  @override
  String get mcpToolStateOff => 'オフ';

  @override
  String get mcpToolStateAsk => '確認する';

  @override
  String get mcpToolStateOn => '許可';

  @override
  String get mcpToolsWriteTitle => '変更を行うツール';

  @override
  String get mcpChangesTitle => 'アシスタントによる変更';

  @override
  String get mcpChangesEmpty => '変更はまだありません。';

  @override
  String get mcpUndo => '元に戻す';

  @override
  String get mcpUndone => '元に戻しました';

  @override
  String get mcpApprovalTitle => 'アシスタントが変更を行おうとしています';

  @override
  String mcpApprovalFrom(String client) {
    return '送信元: $client';
  }

  @override
  String get mcpApprovalAllowOnce => '今回のみ許可';

  @override
  String get mcpApprovalAllowSession => '30分間許可';

  @override
  String get mcpApprovalDeny => '拒否';

  @override
  String get mcpOriginsTitle => '許可するWebオリジン';

  @override
  String get mcpOriginsDescription =>
      '上級者向け。Webページは既定でブロックされます。ブラウザベースのツールを接続する必要がある場合のみ、https://example.com のようなオリジンを追加してください。';

  @override
  String get mcpOriginsInvalid =>
      'https://example.com のようなオリジンをカンマ区切りで入力してください。';

  @override
  String get mcpBundleSave => 'Claude Desktop拡張機能を保存';

  @override
  String mcpBundleSaved(String path) {
    return '$path に保存しました';
  }

  @override
  String mcpBundleFailed(String error) {
    return '拡張機能を保存できませんでした: $error';
  }

  @override
  String mcpChangeLimit(String name, String limit, String previous) {
    return '「$name」の1日の制限を $limit に設定 (現在: $previous)';
  }

  @override
  String mcpChangeOverall(String limit, String previous) {
    return '1日の合計制限を $limit に設定 (現在: $previous)';
  }

  @override
  String mcpChangeCategory(String name, String from, String to) {
    return '「$name」を「$from」から「$to」へ移動';
  }

  @override
  String mcpChangeRule(String text, String category) {
    return 'ルールを追加: 「$text」を含むアプリは「$category」に分類';
  }

  @override
  String get mcpChangeFocusStart => '集中セッションを開始';

  @override
  String get mcpChangeFocusPause => '集中タイマーを一時停止';

  @override
  String get mcpChangeFocusResume => '集中タイマーを再開';

  @override
  String get mcpChangeFocusStop => '集中セッションを停止 (進行状況はリセットされます)';

  @override
  String get mcpUndoStaleLimit => 'その後、制限が再度変更されたため、そのままにしました。';

  @override
  String get mcpUndoStaleCategory => 'その後、カテゴリが再度変更されたため、そのままにしました。';

  @override
  String get mcpUndoRuleGone => 'このルールはすでに削除されています。';

  @override
  String get mcpUndoFailed => 'この変更を元に戻せませんでした。';

  @override
  String get mcpToolGetServerInfo => 'アクセス情報';

  @override
  String get mcpToolGetScreenTimeSummary => 'スクリーンタイムの概要';

  @override
  String get mcpToolGetDailyTotals => '日別の合計';

  @override
  String get mcpToolGetTopApps => 'よく使うアプリ';

  @override
  String get mcpToolGetAppDetails => 'アプリの詳細';

  @override
  String get mcpToolGetTopWebsites => 'よく見るサイト';

  @override
  String get mcpToolGetWebsiteDetails => 'サイトの詳細';

  @override
  String get mcpToolGetCategoryBreakdown => 'カテゴリ別の内訳';

  @override
  String get mcpToolComparePeriods => '前の期間との比較';

  @override
  String get mcpToolGetLimitsStatus => '制限の状況';

  @override
  String get mcpToolGetFocusStats => '集中の統計';

  @override
  String get mcpToolListCategories => 'カテゴリ';

  @override
  String get mcpToolGetWindowTitles => 'ウィンドウタイトル';

  @override
  String get mcpToolSetAppLimit => 'アプリの制限を設定';

  @override
  String get mcpToolSetSiteLimit => 'サイトの制限を設定';

  @override
  String get mcpToolSetOverallLimit => '1日の合計制限を設定';

  @override
  String get mcpToolSetCategory => 'カテゴリを変更';

  @override
  String get mcpToolAddCategoryRule => 'カテゴリルールを追加';

  @override
  String get mcpToolControlFocus => '集中タイマーを操作';

  @override
  String get mcpToolListBrowsers => 'ブラウザ';

  @override
  String get mcpToolGetUsagePatterns => '使用パターン';

  @override
  String get mcpToolGetFocusStatus => '集中タイマーの状態';

  @override
  String get mcpToolListCategoryRules => 'カテゴリルール';

  @override
  String mcpChangeHide(String name) {
    return '「$name」をリストから非表示にする';
  }

  @override
  String get mcpUndoStaleVisibility => 'すでに非表示ではないため、何も変更されませんでした。';

  @override
  String get mcpToolGetStreaks => '連続記録';

  @override
  String get mcpToolHideItem => 'アプリやサイトを非表示にする';

  @override
  String get mcpToolSearchItems => 'アプリとウェブサイトを検索';

  @override
  String get mcpToolGetAlertSettings => 'アラート設定';

  @override
  String get mcpToolExportUsageCsv => '利用状況をCSVで書き出す';

  @override
  String get mcpToolListCategoryLimits => 'カテゴリの上限';

  @override
  String get mcpToolGetCategoryVisibility => 'カテゴリの表示設定';

  @override
  String get mcpToolListPrivacyFilters => 'プライバシーフィルター';

  @override
  String get mcpToolGetTrackingSettings => 'トラッキング設定';

  @override
  String get mcpToolGetFocusSettings => '集中設定';

  @override
  String get mcpToolGetDailyDigest => 'デイリーダイジェスト';

  @override
  String get mcpToolGetInsights => 'インサイト';

  @override
  String get mcpToolGetHabitProfile => '習慣プロフィール';

  @override
  String get mcpToolGetWeeklyStory => '週間ストーリー';

  @override
  String get mcpToolGetManualLog => '手動の時間記録';

  @override
  String get mcpToolListDevices => '他のデバイス';

  @override
  String get mcpToolGetDeviceUsage => '他のデバイスでの利用';

  @override
  String get mcpToolGetExtensionStatus => 'ブラウザ拡張機能の状態';

  @override
  String get mcpToolListBlockedSites => 'ブロックされたサイト';

  @override
  String get mcpToolSetCategoryLimit => 'カテゴリの上限を設定';

  @override
  String get mcpToolDeleteCategoryLimit => 'カテゴリの上限を削除';

  @override
  String get mcpToolExcludeFromCategoryLimit => 'アプリをカテゴリの上限から除外';

  @override
  String get mcpToolAddManualEntry => '時間を手動で記録';

  @override
  String get mcpToolDeleteManualEntry => '手動の時間記録を削除';

  @override
  String get mcpToolStartStopwatch => 'ストップウォッチを開始';

  @override
  String get mcpToolStopStopwatch => 'ストップウォッチを停止';

  @override
  String get mcpToolSetFocusSettings => '集中設定を変更';

  @override
  String get mcpToolSetAlertSettings => 'アラート設定を変更';

  @override
  String get mcpToolSetNotificationTypes => '通知の種類を変更';

  @override
  String get mcpToolSetDailyDigest => 'デイリーダイジェストを変更';

  @override
  String get mcpToolUpdateCategoryRule => 'カテゴリルールを編集';

  @override
  String get mcpToolDeleteCategoryRule => 'カテゴリルールを削除';

  @override
  String get mcpToolMoveCategoryRule => 'カテゴリルールを並べ替え';

  @override
  String get mcpToolCreateCategory => 'カテゴリを作成';

  @override
  String get mcpToolRenameItem => 'アプリまたはサイトの名前を変更';

  @override
  String get mcpToolSetCategoryVisibility => 'カテゴリを非公開または非表示にする';

  @override
  String get mcpToolMarkPrivate => 'アプリまたはサイトを非公開にする';

  @override
  String get mcpToolRenameBrowser => 'ブラウザの名前を変更';

  @override
  String get mcpToolDismissInsight => 'インサイトを閉じる';

  @override
  String get mcpToolSetBlockingBehavior => '上限到達時の動作を設定';

  @override
  String get mcpToolSetIdleTimeout => 'アイドルタイムアウトを設定';

  @override
  String mcpChangeCatLimit(String category, String limit, String previous) {
    return 'カテゴリ「$category」に1日$limitの上限を設定（現在: $previous）';
  }

  @override
  String mcpChangeCatLimitSoft(String category, String limit, String previous) {
    return 'カテゴリ「$category」に1日$limitのソフト上限を設定（閉じられるオーバーレイ。現在: $previous）';
  }

  @override
  String mcpChangeCatLimitDelete(String category) {
    return 'カテゴリ「$category」の1日の上限を削除';
  }

  @override
  String mcpChangeCatLimitExclude(String name, String category) {
    return '「$name」をカテゴリ「$category」の上限から除外';
  }

  @override
  String mcpChangeCatLimitInclude(String name, String category) {
    return '「$name」をカテゴリ「$category」の上限に再び含める';
  }

  @override
  String mcpChangeManualAdd(String minutes, String label) {
    return '手動の時間記録に「$label」として$minutesを追加';
  }

  @override
  String mcpChangeManualDelete(String label) {
    return '手動の時間記録「$label」を削除';
  }

  @override
  String mcpChangeStopwatchStart(String label) {
    return '「$label」のストップウォッチを開始';
  }

  @override
  String mcpChangeStopwatchStop(String label) {
    return 'ストップウォッチ「$label」を停止して時間を記録';
  }

  @override
  String mcpChangeFocusSettings(String details) {
    return '集中設定を変更: $details';
  }

  @override
  String mcpChangeAlertSettings(String details) {
    return 'アラート設定を変更: $details';
  }

  @override
  String mcpChangeNotificationTypes(String details) {
    return '通知を変更: $details';
  }

  @override
  String mcpChangeDigestSet(String hour) {
    return 'デイリーダイジェストを$hourにオンにする';
  }

  @override
  String get mcpChangeDigestOff => 'デイリーダイジェストをオフにする';

  @override
  String mcpChangeIdle(String seconds) {
    return '入力がない状態が$seconds続いたらアイドルとみなす';
  }

  @override
  String get mcpChangeBlockingSoft => '上限に達したら、閉じられるオーバーレイを表示';

  @override
  String get mcpChangeBlockingNone => '上限に達したら、通知のみ行う';

  @override
  String mcpChangeRuleUpdate(String text, String category) {
    return '「$text」のカテゴリルールを変更: 今後は「$category」へ';
  }

  @override
  String mcpChangeRuleEnable(String text) {
    return '「$text」のカテゴリルールをオンにする';
  }

  @override
  String mcpChangeRuleDisable(String text) {
    return '「$text」のカテゴリルールをオフにする';
  }

  @override
  String mcpChangeRuleDelete(String text) {
    return '「$text」のカテゴリルールを削除';
  }

  @override
  String mcpChangeRuleMove(String text, String position) {
    return '「$text」のカテゴリルールを$position番目に移動';
  }

  @override
  String mcpChangeCategoryCreate(String name) {
    return 'カテゴリ「$name」を作成';
  }

  @override
  String mcpChangeItemRename(String name, String newName) {
    return '「$name」の名前を「$newName」に変更';
  }

  @override
  String mcpChangeVisibilityPrivate(String category) {
    return 'カテゴリ「$category」を非公開にする';
  }

  @override
  String mcpChangeVisibilityHidden(String category) {
    return 'カテゴリ「$category」を非表示にする';
  }

  @override
  String mcpChangeMarkPrivate(String name) {
    return '「$name」を非公開にする';
  }

  @override
  String mcpChangeBrowserRename(String oldName, String newName) {
    return 'ブラウザ「$oldName」の名前を「$newName」に変更';
  }

  @override
  String mcpChangeInsightDismiss(String title) {
    return 'インサイト「$title」を閉じる';
  }

  @override
  String get mcpChangeFocusShortBreak => '短い休憩を開始';

  @override
  String get mcpChangeFocusLongBreak => '長い休憩を開始';

  @override
  String get mcpUndoStaleValue => 'その後に変更されたため、何も元に戻していません。';

  @override
  String get mcpScopeManual => '手動の時間記録';

  @override
  String get mcpScopeManualDescription => '自分で記録した時間に付けたラベル。初期設定ではオフ。';

  @override
  String get mcpScopeDevices => '他のデバイス';

  @override
  String get mcpScopeDevicesDescription => 'デバイス同期で他のパソコンが共有する利用状況。初期設定ではオフ。';

  @override
  String get mcpCompactToolsTitle => 'コンパクトなツール一覧';

  @override
  String get mcpCompactToolsDescription =>
      'すべてのツールの代わりに、ツールグループの短い一覧をアシスタントに表示し、コンテキストを大きく節約します。必要なツールはアシスタントが自分で検索します。ツールを見つけられない場合はオフにしてください。';

  @override
  String mcpRevokeConfirmTitle(String client) {
    return '$client を削除しますか？';
  }

  @override
  String mcpRevokeConfirmBody(String client) {
    return '$client は直ちにアクセスできなくなり、トークンも使えなくなります。';
  }

  @override
  String mcpNewTokenConfirmTitle(String client) {
    return '$client の新しいトークンを作成しますか？';
  }

  @override
  String mcpNewTokenConfirmBody(String client) {
    return '現在のトークンは直ちに使えなくなります。新しいトークンを $client に設定してください。';
  }

  @override
  String mcpApprovalCountdown(int seconds) {
    return 'あと $seconds 秒で期限切れ';
  }

  @override
  String mcpApprovalQueue(int current, int total) {
    return 'リクエスト $current/$total';
  }

  @override
  String get mcpApprovalSessionNote => '「30分間許可」は、このアシスタントによるこの種の変更にのみ適用されます。';

  @override
  String get mcpApprovalCareful => '制限、ブロック、トラッキング、プライバシーの動作が変わります。よく確認してください。';

  @override
  String get mcpToolOffByDefault => '制限・トラッキング・プライバシーの動作を変えるため、初期状態ではオフです。';

  @override
  String get mcpToolNeedsScope => '上のデータアクセスがオフの間は利用できません。';

  @override
  String get mcpToolsSearch => 'ツールを検索';

  @override
  String get mcpToolsNoMatch => '一致するツールはありません。';

  @override
  String get mcpPortInvalid => '1024〜65535 のポートを入力してください。';

  @override
  String get mcpPortChangeNote => 'ポートを変更するとアシスタントの接続が切れます。その後、接続設定を更新してください。';

  @override
  String get mcpShowMore => 'もっと見る';

  @override
  String get mcpShowFewer => '表示を減らす';

  @override
  String get mcpChangesDescription => '変更は7日間ここで元に戻せます。';

  @override
  String get mcpCatOverview => '概要とレポート';

  @override
  String get mcpCatApps => 'アプリ';

  @override
  String get mcpCatWebsites => 'ウェブサイトとブラウザ';

  @override
  String get mcpCatLimits => '制限とアラート';

  @override
  String get mcpCatFocus => '集中タイマー';

  @override
  String get mcpCatOrganize => 'カテゴリと名前';

  @override
  String get mcpCatPrivacy => 'プライバシー';

  @override
  String get mcpCatInsights => 'インサイト';

  @override
  String get mcpCatTimeLog => '手動の時間記録';

  @override
  String get mcpCatDevices => '他のデバイス';

  @override
  String get mcpCatTracking => 'トラッキング';

  @override
  String get mcpConnectTokenHint =>
      'アシスタントを選ぶと、下にそのトークンが入力され、そのままコピーできます。この更新より前に作成したアシスタントは、先に新しいトークンが必要です。';

  @override
  String get mcpShowToken => 'トークンを表示';

  @override
  String get mcpConnectChoose => '入力するアシスタント';

  @override
  String get mcpConnectPlaceholder => 'プレースホルダー（トークンなし）';

  @override
  String get aiButtonLabel => 'アシスタント';

  @override
  String get aiButtonTooltip => 'AIアシスタントを開く';

  @override
  String get aiPageTitle => 'アシスタント';

  @override
  String get aiNewChat => '新しいチャット';

  @override
  String get aiHistory => 'チャット';

  @override
  String get aiSettingsButton => 'AI設定';

  @override
  String get aiChangeModel => 'モデルを変更';

  @override
  String get aiGreeting => '何を確認しますか？';

  @override
  String get aiGreetingSub =>
      'スクリーンタイムについて質問できます。アシスタントは利用状況を読み取り、あなたの承認があるときだけ制限や設定を変更します。';

  @override
  String get aiStarterWeekTitle => '今週はどうだった？';

  @override
  String get aiStarterWeekArea => '概要';

  @override
  String get aiStarterWeekPrompt =>
      '今週のスクリーンタイムを簡単にまとめてください。合計時間、よく使ったアプリとウェブサイト、先週との比較を教えてください。';

  @override
  String get aiStarterDistractTitle => '一番気が散るものは？';

  @override
  String get aiStarterDistractArea => 'アプリとウェブサイト';

  @override
  String get aiStarterDistractPrompt =>
      '生産的でないのに時間を取られているアプリやウェブサイトはどれですか？数字を示し、時間帯などのパターンも指摘してください。';

  @override
  String get aiStarterLimitsTitle => '適切な制限を提案';

  @override
  String get aiStarterLimitsArea => '制限';

  @override
  String get aiStarterLimitsPrompt =>
      '最近の利用状況を見て、最も時間を使っているアプリやウェブサイトに無理のない1日の制限を提案してください。それぞれ理由を説明し、設定する前に必ず私に確認してください。';

  @override
  String get aiStarterFocusTitle => '集中時間を計画';

  @override
  String get aiStarterFocusArea => '集中';

  @override
  String get aiStarterFocusPrompt =>
      '私が普段最も活動的な時間帯と気が散る原因をもとに、明日の集中スケジュールを提案してください。';

  @override
  String get aiComposerHint => 'スクリーンタイムについて質問…';

  @override
  String get aiSend => '送信';

  @override
  String get aiStop => '停止';

  @override
  String aiPrivacyRemote(String provider) {
    return '回答は $provider から届きます。アシスタントが読み取ったスクリーンタイムのデータは $provider に送信されます。';
  }

  @override
  String get aiPrivacyLocal => 'このコンピュータ上で動作します。インターネットには何も送信されません。';

  @override
  String get aiSetupTitle => 'モデルを接続';

  @override
  String get aiSetupBody =>
      'ご自身のAPIキーを追加するか、このコンピュータで動くモデルを使ってください。設定するまで何も送信されません。';

  @override
  String get aiSetupAdd => 'プロバイダを追加';

  @override
  String get aiSetupLocal => 'ローカルモデルを使う';

  @override
  String get aiSetupLocalMissing =>
      'localhost:11434 にローカルモデルサーバーが見つかりません。Ollama を起動するか、プロバイダを手動で追加してください。';

  @override
  String aiSetupLocalFound(int count) {
    return 'Ollama が見つかりました（モデル $count 個）。';
  }

  @override
  String get aiNoModelTitle => 'モデルを選択';

  @override
  String get aiNoModelBody =>
      'このプロバイダにはまだモデルが選択されていません。AI設定を開き、モデルを取得または追加してください。';

  @override
  String aiConsentTitle(String provider) {
    return '$provider にデータを送信しますか？';
  }

  @override
  String aiConsentBody(String provider) {
    return '回答するために、アシスタントは読み取った内容（アプリやウェブサイトの名前、利用時間など）を $provider に送信します。非公開や非表示の項目は含まれません。読み取れる内容はAI設定で決められます。';
  }

  @override
  String get aiConsentAllow => '許可';

  @override
  String get aiConsentReview => '読み取れる内容を確認';

  @override
  String aiSteps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ステップ',
    );
    return '$_temp0';
  }

  @override
  String get aiStepDenied => '拒否されました';

  @override
  String get aiStepFailed => '失敗';

  @override
  String aiStepRunning(String tool) {
    return '$tool を実行中…';
  }

  @override
  String get aiThinking => '考え中…';

  @override
  String get aiCopy => 'コピー';

  @override
  String get aiCopied => 'コピーしました';

  @override
  String get aiRegenerate => 'もう一度試す';

  @override
  String get aiEditMessage => '編集';

  @override
  String get aiEditSend => '再送信';

  @override
  String get aiCancel => 'キャンセル';

  @override
  String get aiCutOff => 'この回答は途中で中断されました。';

  @override
  String get aiStoppedNote => '停止しました。';

  @override
  String get aiChangesNotUndone => 'アシスタントがすでに行った変更は元に戻りません。AI設定から元に戻せます。';

  @override
  String get aiRetry => '再試行';

  @override
  String aiRetrying(int seconds) {
    return '$seconds 秒後に再試行します…';
  }

  @override
  String get aiToolsUnsupported =>
      'このモデルはツールを使えないため、会話はできますがデータは読み取れません。読み取るには別のモデルを選んでください。';

  @override
  String get aiErrAuth => 'キーが拒否されました。AI設定でAPIキーを確認してください。';

  @override
  String get aiErrRate => 'リクエストが多すぎるか、残高がありません。後でもう一度お試しください。';

  @override
  String get aiErrNotFound => 'アドレスまたはモデルが見つかりません。AI設定で確認してください。';

  @override
  String get aiErrContext => 'この会話はモデルには長すぎます。新しいチャットを始めてください。';

  @override
  String aiErrBad(String detail) {
    return 'プロバイダがリクエストを拒否しました：$detail';
  }

  @override
  String get aiErrServer => 'プロバイダで問題が発生しました。しばらくしてからもう一度お試しください。';

  @override
  String get aiErrNetwork => 'プロバイダに接続できませんでした。接続とアドレスを確認してください。';

  @override
  String get aiErrMalformed => 'プロバイダから読み取れない応答が返されました。';

  @override
  String get aiErrFiltered => 'モデルがこの質問への回答を拒否しました。';

  @override
  String get aiApprovalTitle => 'アシスタントが変更を行おうとしています';

  @override
  String get aiHistoryEmpty => '保存されたチャットはまだありません。';

  @override
  String get aiHistoryOff => 'チャットは保存されていません。AI設定でオンにできます。';

  @override
  String get aiHistorySearch => 'チャットを検索';

  @override
  String get aiHistoryRename => '名前を変更';

  @override
  String get aiHistoryDelete => '削除';

  @override
  String get aiDeleteChatTitle => 'このチャットを削除しますか？';

  @override
  String get aiDeleteChatBody => 'このデバイスから削除され、復元できません。';

  @override
  String get aiUntitledChat => '新しいチャット';

  @override
  String get aiSettingsTitle => 'AI設定';

  @override
  String get aiSettingsBack => 'チャットに戻る';

  @override
  String get aiTabProviders => 'プロバイダ';

  @override
  String get aiTabAssistant => 'アシスタント';

  @override
  String get aiTabAccess => 'データアクセス';

  @override
  String get aiTabTools => 'ツール';

  @override
  String get aiTabMcp => 'MCPサーバー';

  @override
  String get aiProvidersIntro => 'お好みのプロバイダでご自身のアカウントを使えます。キーはこのデバイスに保存されます。';

  @override
  String get aiProvidersEmpty => 'プロバイダはまだありません。';

  @override
  String get aiAddProvider => 'プロバイダを追加';

  @override
  String get aiEditProvider => '編集';

  @override
  String get aiProviderPreset => 'プロバイダ';

  @override
  String get aiProviderName => '名前';

  @override
  String get aiProviderType => 'APIの種類';

  @override
  String get aiTypeOpenai => 'OpenAI互換';

  @override
  String get aiTypeAnthropic => 'Anthropic';

  @override
  String get aiTypeGoogle => 'Google Gemini';

  @override
  String get aiProviderUrl => 'アドレス';

  @override
  String get aiProviderUrlInvalid =>
      'https://api.example.com/v1 のような完全なアドレスを入力してください';

  @override
  String aiProviderFinalUrl(String url) {
    return 'リクエスト送信先：$url';
  }

  @override
  String get aiProviderPlainHttp =>
      'このアドレスは暗号化されていません。このコンピュータ上のプログラムか、信頼できるネットワークでのみ使ってください。';

  @override
  String get aiProviderKey => 'APIキー';

  @override
  String get aiProviderKeySaved => 'キーが保存されています。置き換えるには新しいキーを入力してください。';

  @override
  String get aiProviderKeyNone => 'このプロバイダにキーは不要です。';

  @override
  String get aiProviderGetKey => 'キーを取得';

  @override
  String get aiProviderKeyChangedNote =>
      'アドレスを変更すると保存済みのキーが削除されるため、別のホストに送信されることはありません。';

  @override
  String get aiProviderKeyFailed => 'このコンピュータはキーを安全に保存できなかったため、何も保存されませんでした。';

  @override
  String get aiProviderTest => '接続をテスト';

  @override
  String get aiProviderTestOk => '接続できました。';

  @override
  String get aiProviderFetchModels => 'モデルを取得';

  @override
  String aiProviderFetched(int count) {
    return '$count 個のモデルが見つかりました。';
  }

  @override
  String get aiProviderModels => 'チャットで使うモデル';

  @override
  String get aiProviderModelsHint => 'チャットで選べるようにしたいモデルにチェックを入れてください。';

  @override
  String get aiProviderNoModelList =>
      'このサービスはモデルの一覧を返しませんでした。下でモデル名を入力して追加してください。';

  @override
  String get aiProviderAddModel => 'モデル名で追加';

  @override
  String get aiProviderAddModelHint => 'モデル名';

  @override
  String get aiProviderDefault => '既定';

  @override
  String get aiProviderLocalBadge => 'このコンピュータ上';

  @override
  String get aiProviderSave => '保存';

  @override
  String get aiProviderRemove => 'プロバイダを削除';

  @override
  String aiProviderRemoveConfirm(String name) {
    return '$name を削除しますか？保存されているキーも削除されます。';
  }

  @override
  String get aiProviderNameRequired => 'プロバイダの名前を入力してください。';

  @override
  String get aiAllowWritesTitle => '変更を許可';

  @override
  String get aiAllowWritesDesc =>
      'アシスタントが制限や設定を変更できるようにします。各変更には引き続きあなたの承認が必要です。';

  @override
  String get aiSaveHistoryTitle => 'このデバイスにチャットを保存';

  @override
  String get aiSaveHistoryDesc => '会話を保存して、後で開き直せるようにします。オフにすると何も保存されません。';

  @override
  String get aiMaxStepsTitle => '1回の回答あたりのステップ数';

  @override
  String get aiMaxStepsDesc => '1つの質問に対してアシスタントが呼び出せるツールの回数です。';

  @override
  String get aiInstructionsTitle => 'あなたの指示';

  @override
  String get aiInstructionsDesc => 'すべてのチャットに追加されます。たとえば回答の書き方の好みなどです。';

  @override
  String get aiInstructionsHint => '例：回答は短く、秒ではなく分で表示する。';

  @override
  String get aiCompactTitle => 'コンパクトなツール一覧';

  @override
  String get aiCompactDesc => '短いツール一覧だけを送り、残りはアシスタントが調べます。トークン使用量が大幅に減ります。';

  @override
  String get aiClearChats => 'すべてのチャットを削除';

  @override
  String get aiClearChatsConfirm => '保存されているすべてのチャットを削除しますか？元に戻せません。';

  @override
  String get aiClearChatsDone => 'すべてのチャットを削除しました。';

  @override
  String get aiAccessIntro => 'アシスタントが読み取れる内容です。MCPサーバー経由で他のアプリが読み取れる内容とは別です。';

  @override
  String get aiConsentedTitle => 'データの受信を許可したプロバイダ';

  @override
  String get aiConsentedNone => 'まだありません。';

  @override
  String get aiConsentRevoke => '再度確認する';

  @override
  String get aiToolsIntro =>
      '個々のツールをオフにしたり、変更を常に確認するようにしたりできます。慎重に扱うべきツールは最初はオフです。';

  @override
  String get aiToolsNone => 'ここで使えるツールはありません。';

  @override
  String get aiWebReadOnly =>
      'ブラウザ拡張機能では、アシスタントはウェブサイトの利用時間を読み取れますが、何も変更できません。';

  @override
  String get aiCardTitle => 'AIアシスタント';

  @override
  String get aiCardDescription =>
      'ご自身のAPIキーでスクリーンタイムについてモデルとチャットし、他のアプリをMCP経由で接続できます。';

  @override
  String get aiCardOpen => 'AI設定を開く';

  @override
  String aiCardStatusProvider(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 件のプロバイダを設定済み',
    );
    return '$_temp0';
  }

  @override
  String get aiCardStatusNone => 'プロバイダはまだ設定されていません';

  @override
  String get aiEffortLabel => '推論';

  @override
  String get aiEffortAuto => '自動';

  @override
  String get aiEffortOff => 'オフ';

  @override
  String get aiEffortLow => '低';

  @override
  String get aiEffortMedium => '中';

  @override
  String get aiEffortHigh => '高';

  @override
  String get aiEffortHint =>
      '回答する前にモデルがどれだけ考えるか。高いほど遅く、トークンも多く使います。すべてのモデルが対応しているわけではありません。';

  @override
  String get aiProfileTitle => 'あなたについて';

  @override
  String get aiProfileDesc => 'すべてのチャットでアシスタントに共有され、あなたに合った呼びかけと答え方になります。';

  @override
  String get aiProfileNameHint => '何と呼べばいいですか？';

  @override
  String get aiProfileAboutHint => '知っておいてほしいこと：目標、スケジュール、減らしたいことなど。';

  @override
  String get aiMemoryTitle => 'メモリ';

  @override
  String get aiMemoryDesc =>
      'アシスタントがすべてのチャットで覚えておく短いメモです。このデバイスに保存され、メッセージのたびにプロバイダに送信されます。';

  @override
  String get aiMemoryEnableTitle => 'メモリを使う';

  @override
  String get aiMemoryAdd => 'メモを追加';

  @override
  String get aiMemoryHint => '例：9時から12時は勉強中なので、その時間帯の制限は提案しないで。';

  @override
  String get aiMemoryEmpty => 'メモはまだありません。';

  @override
  String get aiMemoryRemove => '削除';

  @override
  String get aiMemoryFull => 'メモリがいっぱいです。新しく追加するにはメモを削除してください。';

  @override
  String get aiAutoCompactTitle => '長いチャットを要約';

  @override
  String get aiAutoCompactDesc =>
      'チャットが長くなると、古いメッセージが短い要約に置き換えられ、会話を続けられます。画面には全文が残ります。';

  @override
  String get aiCompacting => 'これまでの会話を要約中…';

  @override
  String get aiRemember => 'これを覚えておく';

  @override
  String get aiRemembered => 'メモリに保存しました';

  @override
  String get aiConnectLink => 'Claude、ChatGPT などの別アプリを使う';

  @override
  String get aiConnectTitle => 'お使いのAIアプリをScolectで使う';

  @override
  String get aiConnectIntro =>
      'Claude、ChatGPT、Cursor などのAIアプリをすでに使っていますか？スクリーンタイムを見せれば、ここではなくそちらで質問できます。約1分で設定できます。';

  @override
  String get aiConnectStep1Title => 'このコンピュータ上の他のアプリを許可';

  @override
  String get aiConnectStep1Body =>
      'これはこのコンピュータ内だけのローカル接続を開き、設定したアプリだけが Scolect に利用状況を問い合わせられます。Scolect 自体はインターネットに何も送信しません。接続したアプリは読み取った内容を独自の AI プロバイダーと共有することがあります。いつでもオフにできます。';

  @override
  String get aiConnectStep2Title => 'アプリを選んで設定をコピー';

  @override
  String get aiConnectStep2Body =>
      '一覧からアプリを選んでください。何をコピーしてどこに貼るかをScolectが正確に表示します。';

  @override
  String get aiConnectStep3Title => '貼り付けてアプリを再起動';

  @override
  String get aiConnectStep3Body => 'その後「今週YouTubeにどれくらい時間を使った？」のように聞いてみてください。';

  @override
  String get aiConnectStep4Title => '主導権はあなたに';

  @override
  String get aiConnectStep4Body =>
      'アプリはあなたが許可したものだけを読み取り、変更の前には必ずScolectが確認します。';

  @override
  String get aiConnectOn => '他のアプリが接続できます';

  @override
  String get aiConnectOff => '他のアプリは接続できません';

  @override
  String get aiConnectOpenSetup => 'アプリを選んで設定をコピー';

  @override
  String get aiConnectClose => '閉じる';

  @override
  String get aiSetupConnectChip => 'モデルを接続';

  @override
  String get aiToolHelp => 'ヘルプガイドを調べました';

  @override
  String get aiToolRemember => 'メモリにメモを保存しました';

  @override
  String get aiToolForget => 'メモリからメモを削除しました';

  @override
  String get aiCodeCopy => 'コードをコピー';

  @override
  String get aiPrivateChat => 'プライベートチャット（保存しない）';

  @override
  String get aiPrivateBanner => 'プライベートチャット：この会話は保存されません。';

  @override
  String get aiMoreMenu => 'その他';

  @override
  String get aiCopyChat => 'チャットをMarkdownでコピー';

  @override
  String get aiChatCopied => 'チャットをコピーしました';

  @override
  String get aiWhatIsSent => '送信される内容';

  @override
  String get aiSentTitle => 'モデルが受け取る内容';

  @override
  String get aiSentBody =>
      'メッセージごとに、選択したプロバイダーが下の指示、ここまでの会話、使用したツールの結果を受け取ります。それ以外はコンピューターから出ません。';

  @override
  String get aiSentNothing => '送信内容を確認するには、まずメッセージを送ってください。';

  @override
  String aiSentTools(int count) {
    return '提供ツール（$count）';
  }

  @override
  String get aiSentSystem => '指示';

  @override
  String aiTokensUsed(String amount) {
    return 'このチャットで使用したトークン：$amount';
  }

  @override
  String get aiAutoDeleteTitle => '古いチャットを削除';

  @override
  String get aiAutoDeleteDesc => 'これより古い保存済みチャットは自動的に削除されます。固定したチャットは残ります。';

  @override
  String get aiAutoDeleteNever => 'しない';

  @override
  String aiAutoDeleteDays(int count) {
    return '$count日後';
  }

  @override
  String get aiWizardStart => 'ガイドに沿って設定';

  @override
  String aiWizardStep(int step, int total) {
    return 'ステップ $step/$total';
  }

  @override
  String get aiWizardPickTitle => 'どのモデルを使いますか？';

  @override
  String get aiWizardPickBody => 'アシスタントには考えるためのモデルが必要です。いつでも変更できます。';

  @override
  String get aiWizardLocalName => 'このコンピューター';

  @override
  String get aiWizardLocalDesc =>
      'Ollama を使ってお使いのコンピューターで実行。プライベートで、アカウントもキーも不要です。';

  @override
  String get aiWizardCloudDesc => '各社のクラウドを利用。アカウントとキーが必要で、料金がかかる場合があります。';

  @override
  String get aiWizardOther => 'その他…';

  @override
  String aiWizardKeyTitle(String name) {
    return '$name のキーを追加';
  }

  @override
  String aiWizardKeyBody(String name) {
    return 'キーは、Scolect があなたの代わりに $name と通信するためのパスワードのようなものです。先方のサイトで作成し、ここに貼り付けてください。';
  }

  @override
  String aiWizardGetKey(String name) {
    return '$name のキーのページを開く';
  }

  @override
  String get aiWizardKeyHint => 'ここにキーを貼り付け';

  @override
  String get aiWizardKeyStays => 'キーはこのコンピューターに安全に保存され、この会社にのみ送信されます。';

  @override
  String get aiWizardLocalBody =>
      '先に Ollama をインストールして起動し、「次へ」を押してください。Scolect がこのコンピューター上で探します。';

  @override
  String get aiWizardNext => '次へ';

  @override
  String get aiWizardBack => '戻る';

  @override
  String get aiWizardModelsTitle => 'モデルを選択';

  @override
  String get aiWizardModelsBody => '1つ以上選択してください。チャットで切り替えられます。';

  @override
  String aiWizardPrivacy(String name) {
    return '質問すると、必要なデータ（アプリ名や時間など）が $name に送信されます。読み取れる範囲はアシスタントの設定で制限できます。';
  }

  @override
  String get aiWizardFinish => 'チャットを始める';

  @override
  String get aiWizardNoModels => '接続しましたが、モデルが一覧にありません。閉じて、設定で手動追加してください。';

  @override
  String get aiWizardKeyMissing => '先にキーを貼り付けてください。';

  @override
  String get aiHistoryPin => '固定';

  @override
  String get aiHistoryUnpin => '固定を解除';

  @override
  String get aiDisclaimerTitle => 'ご自身の AI モデルを使用';

  @override
  String get aiDisclaimerBody =>
      'Scolect はオープンソースであり、AI モデルや推論を提供していません。アシスタントを使うには、ご自身のプロバイダーと API キーを接続してください。使用する内容はすべて選択したプロバイダーに送信されます。メッセージ、プロフィール、メモリ、ツールの結果などが含まれます。当社はデータを収集せず、お使いのデバイスに保持されますが、回答に必要な情報はプロバイダーに送信されます。';

  @override
  String get aiDisclaimerDismiss => '了解';

  @override
  String get aiAgentTitle => 'アシスタントの個性';

  @override
  String get aiAgentDesc => 'アシスタントに名前を付け、話し方や振る舞いを選びます。';

  @override
  String get aiAgentNameHint => '何と名乗るべきですか？';

  @override
  String get aiPersonaLabel => '個性';

  @override
  String get aiPersonaBalanced => 'バランス';

  @override
  String get aiPersonaFriendly => 'フレンドリー';

  @override
  String get aiPersonaConcise => '簡潔';

  @override
  String get aiPersonaCoach => 'コーチ';

  @override
  String get aiPersonaDirect => 'ストレート';

  @override
  String get aiPersonaCustomHint =>
      '話し方や振る舞いを書いてください。例：穏やか、やさしい言葉を使う、一度に一つだけ質問する。';

  @override
  String get aiDisplayTitle => 'チャットの表示';

  @override
  String get aiShowToolsTitle => 'ツール呼び出しを表示';

  @override
  String get aiShowToolsDesc => 'アシスタントが実行した手順と使用したツールを表示します。';

  @override
  String get aiShowThinkingTitle => '進行状況を表示';

  @override
  String get aiShowThinkingDesc => 'アシスタントの回答中に、思考・再試行・ツール実行の状態を表示します。';

  @override
  String get aiShowTokensTitle => 'トークン数を表示';

  @override
  String get aiShowTokensDesc => 'このチャットで使ったトークン数を表示します。';

  @override
  String get aiShowStartersTitle => '新しいチャットで提案を表示';

  @override
  String get aiShowStartersDesc => 'チャットが空のときに例の質問を表示します。';

  @override
  String get aiShowFollowUpsTitle => '関連する質問を表示';

  @override
  String get aiShowFollowUpsDesc => '回答の下に続けて聞ける質問の候補を表示します。';

  @override
  String get aiContextTitle => 'コンテキスト上限';

  @override
  String get aiContextDesc => 'モデルが一度に保持できる会話量です。「自動」はモデルの既知の上限を使います。';

  @override
  String get aiContextAuto => '自動';

  @override
  String get countBackgroundAudioTitle => '他のタブで音を出しているサイトも計測';

  @override
  String get countBackgroundAudioDescription =>
      '見ていないタブで音声や動画を再生しているサイト（作業中に聴く音楽や動画など）の時間も計測します。初期設定ではオフです。';

  @override
  String get guardianSectionTitle => 'ペアレンタルコントロール';

  @override
  String get guardianStatusOff => 'オフ';

  @override
  String get guardianStatusLocked => 'オン（ロック中）';

  @override
  String get guardianStatusUnlocked => 'オン（ロック解除中）';

  @override
  String get guardianIntro =>
      '制限、ブロック、トラッキングを保護者用PINでロックします。PINがなければ、制限の緩和や削除、使用状況の非表示、バックアップの復元、アシスタントによる設定変更はできません。';

  @override
  String get guardianAdminNote =>
      'この機能が有効なのは標準（管理者ではない）アカウントのみです。管理者権限を持つユーザーはScolectを終了または削除できます。その試みは下のログに記録されます。';

  @override
  String get guardianEnableTitle => 'ペアレンタルコントロールをオンにする';

  @override
  String get guardianEnableDescription => 'PINを決め、回復コードはお子様の目に触れない場所に保管してください。';

  @override
  String get guardianEnableAction => '設定する';

  @override
  String get guardianDisableTitle => 'ペアレンタルコントロールをオフにする';

  @override
  String get guardianDisableDescription => 'PINを削除し、すべての設定のロックを解除します。';

  @override
  String get guardianDisableAction => 'オフにする';

  @override
  String get guardianUnlockTitle => '設定のロックを解除';

  @override
  String get guardianUnlockDescription => '制限、ブロック、トラッキング、アシスタントの変更に必要です。';

  @override
  String get guardianUnlockAction => 'ロック解除';

  @override
  String get guardianLockNow => '今すぐロック';

  @override
  String get guardianLockedTitle => '保護者用PINが必要です';

  @override
  String get guardianLockedDescription =>
      'ペアレンタルコントロールがオンです。続行するには保護者用PINを入力してください。';

  @override
  String get guardianPinPlaceholder => '保護者用PIN';

  @override
  String get guardianPinWrong => 'PINが違います。';

  @override
  String guardianPinLockedOut(int minutes) {
    return '試行回数が多すぎます。$minutes分後にもう一度お試しください。';
  }

  @override
  String get guardianForgotPin => 'PINをお忘れですか？';

  @override
  String get guardianNewPinPlaceholder => '新しいPIN（4文字以上）';

  @override
  String get guardianConfirmPinPlaceholder => 'PINをもう一度入力';

  @override
  String get guardianPinTooShort => '4文字以上にしてください。';

  @override
  String get guardianPinMismatch => '2つのPINが一致しません。';

  @override
  String get guardianChangePinTitle => 'PINを変更';

  @override
  String get guardianChangePinDescription => '現在のPINが必要です。';

  @override
  String get guardianCurrentPinPlaceholder => '現在のPIN';

  @override
  String get guardianRecoveryTitle => '回復コードを保存してください';

  @override
  String get guardianRecoveryDescription =>
      'PINを忘れた場合、このコードで再設定できます。表示されるのは一度だけです。PINとコードの両方を失った場合は、Scolectのデータをリセットするしかありません。';

  @override
  String get guardianRecoverySaved => 'コードを保存しました';

  @override
  String get guardianRecoveryEnterCode => '回復コード';

  @override
  String get guardianRecoveryAction => 'PINを再設定';

  @override
  String get guardianRecoveryWrong => 'コードが正しくありません。';

  @override
  String get guardianDoneAction => '完了';

  @override
  String get guardianBlockingNote => '制限が通知だけでなく確実に適用されるよう、ブロックを厳格モードに設定しました。';

  @override
  String get guardianDowntimeTitle => '休止時間';

  @override
  String get guardianDowntimeDescription =>
      '夜間や授業中など、下の時間帯は許可したアプリ以外をすべてブロックします。';

  @override
  String get guardianDowntimeAddWindow => '時間帯を追加';

  @override
  String get guardianDowntimeEditWindow => '時間帯を編集';

  @override
  String get guardianDowntimeName => '名前';

  @override
  String get guardianDowntimeDays => '曜日';

  @override
  String get guardianDowntimeFrom => '開始';

  @override
  String get guardianDowntimeTo => '終了';

  @override
  String get guardianDowntimeNoWindows => '休止時間はまだありません。';

  @override
  String get guardianDowntimeNameDefault => '休止時間';

  @override
  String get guardianAllowedAppsTitle => '常に許可するアプリ';

  @override
  String get guardianAllowedAppsDescription =>
      '休止時間中も使えるアプリの名前またはIDをカンマで区切って入力します。Finder、Explorer、Scolectは常に許可されます。';

  @override
  String get guardianSave => '保存';

  @override
  String get guardianDelete => '削除';

  @override
  String get guardianDayMon => '月';

  @override
  String get guardianDayTue => '火';

  @override
  String get guardianDayWed => '水';

  @override
  String get guardianDayThu => '木';

  @override
  String get guardianDayFri => '金';

  @override
  String get guardianDaySat => '土';

  @override
  String get guardianDaySun => '日';

  @override
  String get guardianRequestsTitle => '追加時間のリクエスト';

  @override
  String get guardianRequestsEmpty => '保留中のリクエストはありません。';

  @override
  String guardianRequestWants(String app) {
    return '$appの追加時間がリクエストされています。';
  }

  @override
  String get guardianGrant15 => '15分';

  @override
  String get guardianGrant60 => '1時間';

  @override
  String get guardianGrantToday => '今日の終わりまで';

  @override
  String get guardianDeny => '拒否';

  @override
  String get guardianRequestSent => '保護者に追加時間をリクエストしました。';

  @override
  String get guardianLogTitle => 'アクティビティログ';

  @override
  String get guardianLogDescription => 'ロックされた設定を変更しようとした記録やその他の出来事です（新しい順）。';

  @override
  String get guardianLogEmpty => 'まだ何もありません。';

  @override
  String get guardianLogClear => 'ログを消去';

  @override
  String get guardianLogWrongPin => '誤ったPINが入力されました';

  @override
  String guardianLogBlocked(String what) {
    return 'ブロックされた変更： $what';
  }

  @override
  String guardianLogClockBack(String amount) {
    return '時計が$amount戻されました';
  }

  @override
  String get guardianLogPolicyEdited => 'ロックされた設定がアプリの外で編集されたため、元に戻しました';

  @override
  String guardianLogGap(String amount) {
    return 'Scolectが$amountのあいだ実行されていませんでした';
  }

  @override
  String get guardianLogPinChanged => 'PINが変更されました';

  @override
  String get guardianLogEnabled => 'ペアレンタルコントロールがオンになりました';

  @override
  String get guardianLogDisabled => 'ペアレンタルコントロールがオフになりました';

  @override
  String get guardianLogRecovered => '回復コードでPINが再設定されました';

  @override
  String guardianLogOverride(String what) {
    return '追加時間が許可されました： $what';
  }

  @override
  String get guardianClockTitle => '時計の補正';

  @override
  String get guardianClockDescription =>
      'システム時計が戻されたことを検出したため、元の時刻から計測を続けています。実際に誤っていた時計を直した場合はリセットしてください。';

  @override
  String get guardianClockReset => 'リセット';

  @override
  String get guardianSessionTitle => 'ロック解除を維持する時間';

  @override
  String get guardianSessionDescription => 'PINを入力した後、設定のロックが解除されたままになる時間です。';

  @override
  String get guardianExitTitle => 'Scolectを終了しますか？';

  @override
  String get guardianExitDescription =>
      'ペアレンタルコントロールがオンです。終了すると制限とブロックが停止します。続行するには保護者用PINを入力してください。';

  @override
  String get guardianAssistantLocked =>
      'ペアレンタルコントロールがオンのため、アシスタントは使用状況を閲覧できますが、変更はできません。';

  @override
  String get guardianLogQuit => 'トレイメニューからScolectが終了されました';

  @override
  String guardianUnlockedRetry(int minutes) {
    return '$minutes分間ロックを解除しました。もう一度変更してください。';
  }

  @override
  String get guardianAskMoreTimeTitle => '追加時間をリクエスト';

  @override
  String get guardianAskMoreTimeDescription =>
      'ブロックされたばかりのアプリについてリクエストを送ります。保護者はPINで追加時間を許可できます。';

  @override
  String get guardianAskMoreTimeAction => 'リクエスト';

  @override
  String get guardianAskMoreTimeNone => '最近ブロックされたものはありません。';

  @override
  String guardianLogClockRestored(String amount) {
    return '時計が正しい時刻に戻されました（$amount）';
  }

  @override
  String guardianLogBlockedSync(String what) {
    return 'ブラウザ拡張機能が制限を緩めようとしました： $what';
  }

  @override
  String get trayClickTitle => 'クリック';

  @override
  String get trayClickDescription => 'トレイアイコンを左クリックしたときの動作です。';

  @override
  String get trayClickQuickView => 'クイックビューを表示';

  @override
  String get trayClickOpenApp => 'Scolect を開く';

  @override
  String get traySectionTitle => 'トレイアイコン';

  @override
  String get trayPopupTitle => 'クイックビューのポップアップ';

  @override
  String get trayPopupDescription => 'トレイアイコンから開く、今日の簡単なまとめです。';

  @override
  String get trayDoubleClickTitle => 'ダブルクリック';

  @override
  String get trayDoubleClickDescription => '左ボタンをすばやく2回クリックしたときの動作です。';

  @override
  String get trayActionMenu => 'メニューを表示';

  @override
  String get trayActionNone => '何もしない';

  @override
  String get trayOptions => 'オプション';

  @override
  String get trayRightClickTitle => '右クリック';

  @override
  String get trayRightClickDescription =>
      'いつでも終了できるように、メニューかクイックビューはどちらかのクリックに残ります。';

  @override
  String get mcpToolGetTraySettings => 'トレイアイコンの設定';

  @override
  String get mcpToolSetTraySettings => 'トレイアイコンの設定を変更';

  @override
  String mcpChangeTraySettings(String details) {
    return 'トレイアイコンの設定を変更: $details';
  }

  @override
  String trayUpdateTo(String version) {
    return '$version にアップデート';
  }

  @override
  String get mcpUxTitle => 'AI アプリにスクリーンタイムを聞く';

  @override
  String get mcpUxIntro =>
      'Claude、Codex、Cursor などを接続して、「今週 YouTube にどれくらい使った？」のように聞いてみましょう。';

  @override
  String get mcpUxEnableDescription =>
      '接続できるのは、このコンピュータで設定したアプリだけです。Scolect はインターネットに何も送信しませんが、接続したアプリは読み取った内容を AI 提供元に送る場合があります。';

  @override
  String get mcpUxOn => 'オンです。AI アプリを使う間は Scolect を開いたままにしてください。';

  @override
  String get mcpUxOff => 'オフです。どのアプリも何も読み取れません。';

  @override
  String get mcpUxStartFailed => '接続を開始できませんでした。別のプログラムが邪魔している可能性があります。';

  @override
  String get mcpUxFix => '修復する';

  @override
  String get mcpUxConnectTitle => '1. AI アプリを接続する';

  @override
  String get mcpUxConnectHint => '使っているアプリを選ぶと、手順を案内します。';

  @override
  String get mcpUxOtherApp => 'その他のアプリ';

  @override
  String get mcpUxAppNameHint => 'アプリ名（例: Cursor）';

  @override
  String get mcpUxNotUsedYet => 'まだ接続されていません';

  @override
  String get mcpUxSetup => '設定手順';

  @override
  String get mcpUxRemove => '削除';

  @override
  String get mcpUxSeeTitle => '2. 見せる内容を選ぶ';

  @override
  String get mcpUxAppsHint => '使ったアプリと時間。';

  @override
  String get mcpUxWebsitesHint => '訪れたサイトと時間。';

  @override
  String get mcpUxFocusHint => '集中タイマーの記録。';

  @override
  String get mcpUxLimitsHint => '設定した1日の上限。';

  @override
  String get mcpUxMorePrivate => 'より個人的な情報です。オンにしない限り共有されません。';

  @override
  String get mcpUxChangeTitle => '3. 変更を許可しますか？';

  @override
  String get mcpUxViewOnly => 'いいえ、見るだけ';

  @override
  String get mcpUxViewOnlyHint => '質問に答えるだけで、何も変更しません。';

  @override
  String get mcpUxAskFirst => 'はい、ただし先に確認する';

  @override
  String get mcpUxAskFirstHint =>
      '上限の設定、カテゴリの整理、集中タイマーの操作ができます。Scolect で承認し、ほとんどは元に戻せます。';

  @override
  String get mcpUxAdvanced => '詳細設定';

  @override
  String get mcpUxAdvancedHint => '通常の利用では変更不要です。';

  @override
  String get mcpUxManual => '手動設定';

  @override
  String mcpUxDialogTitle(String app) {
    return '$app を接続';
  }

  @override
  String get mcpUxDesktop1 => 'Scolect アドオンを保存します。';

  @override
  String get mcpUxSaveAddon => 'アドオンを保存';

  @override
  String get mcpUxDesktop2 => '保存したファイルを開くと、Claude Desktop がインストールを確認します。';

  @override
  String get mcpUxDesktop3 => 'Scolect のトークンを求められたら、アクセスコードを貼り付けます。';

  @override
  String mcpUxDesktopPort(String port) {
    return 'ポートには $port を入力します。';
  }

  @override
  String get mcpUxCopyCode => 'アクセスコードをコピー';

  @override
  String get mcpUxTerm1 => '設定コマンドをコピーします。';

  @override
  String get mcpUxCopyCommand => 'コマンドをコピー';

  @override
  String get mcpUxTerm2 => 'ターミナルを開いて貼り付け、Enter を押します。';

  @override
  String get mcpUxCopyStep => '設定をコピーします。';

  @override
  String get mcpUxCopySettings => '設定をコピー';

  @override
  String get mcpUxCodex2 =>
      '最初の部分をホームフォルダの .codex/config.toml に追加し、最後の行をターミナルで実行します。';

  @override
  String get mcpUxOther2 => 'アプリの MCP サーバー設定でサーバーを追加し、貼り付けます。';

  @override
  String mcpUxRestart(String app) {
    return '$app を一度終了して開き直します。';
  }

  @override
  String get mcpUxTry => 'そして「今日のスクリーンタイムは？」と聞いてみましょう。';

  @override
  String get mcpUxPrivate => 'アクセスコードはパスワードと同じです。共有しないでください。';

  @override
  String get mcpUxShowDetails => 'コピーされる内容を表示';

  @override
  String get mcpUxWaiting => 'アプリの接続を待っています…';

  @override
  String get mcpUxSuccess => '接続できました。アプリからの通信を確認しました。';

  @override
  String get mcpUxNewCode => '新しいコードを作成';

  @override
  String get exportIncludePrivateTitle => 'プライベートなアプリとウェブサイトを含める';

  @override
  String get exportIncludePrivateOffDescription => 'プライベートな項目は一覧と合計から除外されます。';

  @override
  String get exportIncludePrivateWarning =>
      'このファイルはパスワードで保護されていません。開いた人は誰でもプライベートな項目を閲覧できます。';

  @override
  String get exportIncludePrivateSetupHint =>
      'プライベートな項目を含めるには、設定でプライベートモードのパスワードを設定してください。';

  @override
  String get exportPrivateOnlyNote => 'プライベートな項目を表示中のため、このファイルにはその項目のみが含まれます。';
}
