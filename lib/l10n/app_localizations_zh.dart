// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appWindowTitle => 'Scolect - 屏幕时间和应用使用追踪';

  @override
  String get appName => 'Scolect';

  @override
  String get appTitle => '高效屏幕时间';

  @override
  String get sidebarTitle => '屏幕时间';

  @override
  String get sidebarSubtitle => '开源软件';

  @override
  String get startupDataStoreWarningTitle => '无法加载您的使用数据';

  @override
  String startupDataStoreWarningBody(String path) {
    return 'Scolect 无法打开其数据存储，因此未在记录屏幕时间。详情已保存至 $path。';
  }

  @override
  String get trayShowWindow => '显示窗口';

  @override
  String get trayStartFocusMode => '开始专注模式';

  @override
  String get trayStopFocusMode => '停止专注模式';

  @override
  String get trayReports => '报告';

  @override
  String get trayAlertsLimits => '提醒与限制';

  @override
  String get trayApplications => '应用程序';

  @override
  String get trayDisableNotifications => '关闭通知';

  @override
  String get trayEnableNotifications => '开启通知';

  @override
  String get trayVersionPrefix => '版本：';

  @override
  String trayVersion(String version) {
    return '版本：$version';
  }

  @override
  String get trayExit => '退出';

  @override
  String get navOverview => '概览';

  @override
  String get navApplications => '应用程序';

  @override
  String get navAlertsLimits => '提醒与限制';

  @override
  String get navReports => '报告';

  @override
  String get navFocusMode => '专注模式';

  @override
  String get navBrowser => '浏览器';

  @override
  String get navSettings => '设置';

  @override
  String get navHelp => '帮助';

  @override
  String get navPrivate => '隐私';

  @override
  String get helpTitle => '帮助';

  @override
  String get faqCategoryGeneral => '常见问题';

  @override
  String get faqCategoryApplications => '应用程序管理';

  @override
  String get faqCategoryReports => '使用分析与报告';

  @override
  String get faqCategoryAlerts => '提醒与限制';

  @override
  String get faqCategoryFocusMode => '专注模式与番茄钟';

  @override
  String get faqCategorySettings => '设置与个性化';

  @override
  String get faqCategoryBrowser => '浏览器扩展';

  @override
  String get faqCategoryTroubleshooting => '故障排除';

  @override
  String get faqGeneralQ1 => '这个应用如何追踪屏幕时间？';

  @override
  String get faqGeneralA1 =>
      '该应用实时监控您设备的使用情况，追踪在不同应用上花费的时间。它提供关于您数字习惯的全面分析，包括总屏幕时间、高效时间和特定应用的使用情况。';

  @override
  String get faqGeneralQ2 => '什么使应用被认为是\"高效\"的？';

  @override
  String get faqGeneralA2 =>
      '您可以在\"应用程序\"部分手动将应用标记为高效。高效应用会计入您的高效分数，该分数计算花在工作相关或有益应用上的屏幕时间百分比。';

  @override
  String get faqGeneralQ3 => '屏幕时间追踪有多准确？';

  @override
  String get faqGeneralA3 => '该应用使用系统级追踪来精确测量您的设备使用情况。它以最小的电池影响捕获每个应用的前台使用时间。';

  @override
  String get faqGeneralQ4 => '我可以自定义应用分类吗？';

  @override
  String get faqGeneralA4 =>
      '当然可以！您可以创建自定义类别，将应用分配到特定类别，并在\"应用程序\"部分轻松修改这些分配。这有助于创建更有意义的使用分析。';

  @override
  String get faqGeneralQ5 => '我可以从这个应用获得什么洞察？';

  @override
  String get faqGeneralA5 =>
      '该应用提供全面的洞察，包括高效分数、按时间段的使用模式、详细的应用使用情况、专注会话追踪，以及图表和饼图等可视化分析，帮助您了解和改善您的数字习惯。';

  @override
  String get faqGeneralQ6 => '支持哪些语言？如何切换语言？';

  @override
  String get faqGeneralA6 =>
      '可以在“设置”的“常规”部分更改语言，所有可用语言都列在那里。翻译由 AI 根据英文生成，因此部分内容可能不够完美。如果您发现错误，可以通过“设置”中的“报告错误”按钮反馈，或在 GitHub 上提交 issue。欢迎贡献翻译！';

  @override
  String get faqAppsQ1 => '如何隐藏特定应用的追踪？';

  @override
  String get faqAppsA1 => '在\"应用程序\"部分，您可以切换应用的可见性。';

  @override
  String get faqAppsQ2 => '我可以搜索和筛选我的应用吗？';

  @override
  String get faqAppsA2 => '是的，应用程序部分包含搜索功能和筛选选项。您可以按类别、高效状态、追踪状态和可见性筛选应用。';

  @override
  String get faqAppsQ3 => '应用有哪些编辑选项？';

  @override
  String get faqAppsA3 => '对于每个应用，您可以编辑：类别分配、高效状态、使用追踪、报告可见性，以及设置单独的每日时间限制。';

  @override
  String get faqAppsQ4 => '应用类别是如何确定的？';

  @override
  String get faqAppsA4 => '初始类别由系统建议，但您可以完全控制根据您的工作流程和偏好创建、修改和分配自定义类别。';

  @override
  String get faqAppsQ5 => '为什么某个应用显示的时间非常短或为零？';

  @override
  String get faqAppsA5 =>
      '追踪从应用首次被检测到处于前台的那一刻开始。如果您刚刚安装 Scolect，则没有历史使用记录——只会记录此后的时间。时间很短通常意味着您只是短暂切换到该应用，随后又切换走了。';

  @override
  String get faqReportsQ1 => '有哪些类型的报告？';

  @override
  String get faqReportsA1 =>
      '报告包括：总屏幕时间、高效时间、最常用应用、专注会话、每日屏幕时间图表、类别分布饼图、详细应用使用情况、每周使用趋势，以及按时间段的使用模式分析。';

  @override
  String get faqReportsQ2 => '应用使用报告有多详细？';

  @override
  String get faqReportsA2 =>
      '详细的应用使用报告显示：应用名称、类别、总使用时间、高效状态，并提供\"操作\"部分，包含更深入的洞察，如使用摘要、每日限制、使用趋势和高效指标。';

  @override
  String get faqReportsQ3 => '我可以分析我的长期使用趋势吗？';

  @override
  String get faqReportsA3 =>
      '可以！该应用提供周对周比较，显示过去几周的使用图表、平均每日使用量、最长会话和每周总量，帮助您追踪您的数字习惯。';

  @override
  String get faqReportsQ4 => '什么是\"使用模式\"分析？';

  @override
  String get faqReportsA4 =>
      '使用模式将您的屏幕时间分为早晨、下午、傍晚和夜间几个时段。这有助于您了解何时在设备上最活跃，并识别潜在的改进领域。';

  @override
  String get faqAlertsQ1 => '屏幕时间限制有多精细？';

  @override
  String get faqAlertsA1 => '您可以设置整体每日屏幕时间限制和单个应用限制。限制可以按小时和分钟配置，并可根据需要重置或调整。';

  @override
  String get faqAlertsQ2 => '有哪些通知选项？';

  @override
  String get faqAlertsA2 =>
      '该应用提供多种通知类型：超出屏幕时间时的系统提醒、可自定义间隔（1、5、15、30或60分钟）的频繁提醒，以及专注模式、屏幕时间和特定应用通知的开关。';

  @override
  String get faqAlertsQ3 => '我可以自定义限制提醒吗？';

  @override
  String get faqAlertsA3 => '是的，您可以自定义提醒频率、启用/禁用特定类型的提醒，并为整体屏幕时间和单个应用设置不同的限制。';

  @override
  String get faqAlertsQ4 => '可以为不同的应用设置不同的限制吗？';

  @override
  String get faqAlertsA4 =>
      '可以。在“应用程序”部分打开任意应用的编辑面板，即可设置该应用专属的每日限制。您也可以直接在“提醒与限制”部分设置。每个应用都有各自独立的限制和重置周期。';

  @override
  String get faqFocusQ1 => '有哪些类型的专注模式？';

  @override
  String get faqFocusA1 =>
      '可用模式包括深度工作（较长的专注会话）、快速任务（短时间工作）和阅读模式。每种模式都有助于您有效地安排工作和休息时间。';

  @override
  String get faqFocusQ2 => '番茄钟有多灵活？';

  @override
  String get faqFocusA2 =>
      '计时器高度可定制。您可以调整工作时长、短休息时长和长休息时长。其他选项包括自动开始下一个会话和通知设置。';

  @override
  String get faqFocusQ3 => '专注模式历史记录显示什么？';

  @override
  String get faqFocusA3 =>
      '专注模式历史记录追踪每日专注会话，显示每天的会话数量、趋势图表、平均会话时长、总专注时间，以及分解工作会话、短休息和长休息的时间分布饼图。';

  @override
  String get faqFocusQ4 => '我可以追踪专注会话的进度吗？';

  @override
  String get faqFocusA4 =>
      '该应用具有圆形计时器界面，带有播放/暂停、重置和设置按钮。您可以通过直观的控件轻松追踪和管理您的专注会话。';

  @override
  String get faqSettingsQ1 => '有哪些自定义选项？';

  @override
  String get faqSettingsA1 =>
      '自定义选项包括主题选择（系统、浅色、深色）、语言设置、启动行为、全面的通知控制，以及清除数据或重置设置等数据管理选项。';

  @override
  String get faqSettingsQ2 => '如何提供反馈或报告问题？';

  @override
  String get faqSettingsA2 => '在设置部分底部，您会找到报告错误、提交反馈或联系支持的按钮。这些将引导您到相应的支持渠道。';

  @override
  String get faqSettingsQ3 => '清除数据会发生什么？';

  @override
  String get faqSettingsA3 => '清除数据将重置所有使用统计、专注会话历史和自定义设置。这对于重新开始或故障排除很有用。';

  @override
  String get faqSettingsQ4 => '如何报告错误或发送反馈？';

  @override
  String get faqSettingsA4 =>
      '滚动到“设置”部分底部，您会看到“报告错误”“提交反馈”和“联系支持”按钮，它们会在浏览器中打开相应链接。您也可以直接在 Scolect 的 GitHub 仓库中提交 issue。';

  @override
  String get faqBrowserQ1 => '浏览器扩展会追踪什么？';

  @override
  String get faqBrowserA1 =>
      '扩展会追踪您访问的每个网站的域名及停留时间，包括每个域名每天的访问次数。所有数据都本地存储在浏览器的存储空间中——不会离开您的设备。';

  @override
  String get faqBrowserQ2 => '扩展的模式有哪些（独立、仅追踪、混合）？';

  @override
  String get faqBrowserA2 =>
      '独立模式下，扩展使用自己的仪表板独立运行，不与桌面应用连接。仅追踪模式会把浏览器使用数据发送到 Scolect 桌面应用，与原生应用追踪数据合并，但不使用扩展仪表板。混合模式两者兼有——扩展既有自己的仪表板，也会将数据同步到桌面应用。';

  @override
  String get faqBrowserQ3 => '扩展如何连接到桌面应用？';

  @override
  String get faqBrowserA3 =>
      '桌面应用会在 46000 端口运行本地 HTTP 服务器（可在“设置”中配置）。当扩展处于“仅追踪”或“混合”模式时，会定期将您的浏览数据发送到该地址。两个应用必须在同一台机器上运行。如果桌面应用未打开，扩展仍会在本地追踪，并在下次建立连接时同步。';

  @override
  String get faqBrowserQ4 => '为什么某个网站被屏蔽了？';

  @override
  String get faqBrowserA4 =>
      '当网站达到每日时间限制且该限制已启用屏蔽时，该网站就会被屏蔽。您会看到一个屏蔽页面，并显示距离午夜（限制重置时间）的倒计时。若要立即解除屏蔽，请在桌面应用的“提醒与限制”中提高或移除该网站的限制，或关闭屏蔽。';

  @override
  String get faqBrowserQ5 => '扩展会在无痕 / 隐私模式下追踪吗？';

  @override
  String get faqBrowserA5 =>
      '不会。默认情况下，Chrome 扩展无法访问无痕标签页。如果您在 Chrome 的扩展设置中明确授予该扩展无痕模式访问权限，它也会追踪这些标签页——但为了保护您的隐私，此选项默认关闭。';

  @override
  String get faqBrowserQ6 => '在哪里可以查看我的网站使用数据？';

  @override
  String get faqBrowserA6 =>
      '点击浏览器工具栏中的 Scolect 图标并选择“打开仪表板”，或直接访问扩展的首页，即可打开扩展仪表板。“网站”标签页会显示所有被追踪的域名，包括停留时间、访问次数以及每个网站的 7 天历史图表。您也可以将这些数据导出到 Excel。';

  @override
  String get faqTroubleQ1 => '数据不显示，hive无法打开错误';

  @override
  String get faqTroubleA1 =>
      '这是一个已知问题，临时解决方案是通过设置清除数据，如果不起作用，请转到\"文档\"并删除以下文件（如果存在）- harman_screentime_app_usage_box.hive 和 harman_screentime_app_usage.lock，同时建议您将应用更新到最新版本。';

  @override
  String get faqTroubleQ2 => '应用在每次启动时都会打开，该怎么办？';

  @override
  String get faqTroubleA2 =>
      '这是Windows 10上的一个已知问题，临时解决方案是在设置中启用\"启动时最小化\"，这样它将以最小化方式启动。';

  @override
  String get faqTroubleQ3 => '浏览器扩展没有显示任何网站数据';

  @override
  String get faqTroubleA3 =>
      '请确认安装扩展后您至少访问过一个网站——安装之前没有历史数据。检查扩展是否拥有所需权限（它需要访问所有网址才能统计时间）。如果仪表板已打开但内容为空，请尝试关闭后重新打开仪表板标签页。如果问题仍然存在，请尝试卸载并重新安装扩展。';

  @override
  String get faqTroubleQ4 => '扩展与桌面应用无法同步';

  @override
  String get faqTroubleA4 =>
      '请确保桌面应用正在运行，并且扩展模式设置为“仅追踪”或“混合”（而非“独立”）。检查两处的端口号——桌面应用的“设置”和扩展的“设置”应显示相同的端口（默认为 46000）。防火墙或杀毒软件可能会阻止本地连接，可尝试暂时关闭以进行测试。同步处于活动状态时，扩展会显示连接指示器。';

  @override
  String get usageAnalytics => '使用分析';

  @override
  String get last7Days => '最近7天';

  @override
  String get lastMonth => '最近一个月';

  @override
  String get last3Months => '最近3个月';

  @override
  String get lifetime => '全部时间';

  @override
  String get custom => '自定义';

  @override
  String get loadingAnalyticsData => '正在加载分析数据...';

  @override
  String get tryAgain => '重试';

  @override
  String get failedToInitialize => '初始化分析失败。请重新启动应用程序。';

  @override
  String unexpectedError(String error) {
    return '发生意外错误：$error。请稍后再试。';
  }

  @override
  String errorLoadingAnalytics(String error) {
    return '加载分析数据时出错：$error。请检查您的连接并重试。';
  }

  @override
  String get customDialogTitle => '自定义';

  @override
  String get dateRange => '日期范围：';

  @override
  String get specificDate => '特定日期';

  @override
  String get startDate => '开始日期：';

  @override
  String get endDate => '结束日期：';

  @override
  String get date => '日期';

  @override
  String get cancel => '取消';

  @override
  String get apply => '应用';

  @override
  String get ok => '确定';

  @override
  String get invalidDateRange => '无效的日期范围';

  @override
  String get startDateBeforeEndDate => '开始日期必须早于或等于结束日期。';

  @override
  String get totalScreenTime => '总屏幕使用时间';

  @override
  String get productiveTime => '高效时间';

  @override
  String get mostUsedApp => '最常用应用';

  @override
  String get focusSessions => '专注会话';

  @override
  String positiveComparison(String percent) {
    return '+$percent% 相比上一周期';
  }

  @override
  String negativeComparison(String percent) {
    return '$percent% 相比上一周期';
  }

  @override
  String iconLabel(String title) {
    return '$title图标';
  }

  @override
  String get dailyScreenTime => '每日屏幕使用时间';

  @override
  String get categoryBreakdown => '类别分布';

  @override
  String get noDataAvailable => '暂无数据';

  @override
  String sectionLabel(String title) {
    return '$title部分';
  }

  @override
  String get detailedApplicationUsage => '详细应用使用情况';

  @override
  String get searchApplications => '搜索应用';

  @override
  String get nameHeader => '名称';

  @override
  String get categoryHeader => '类别';

  @override
  String get totalTimeHeader => '总时间';

  @override
  String get productivityHeader => '高效性';

  @override
  String get actionsHeader => '操作';

  @override
  String sortByOption(String option) {
    return '排序方式：$option';
  }

  @override
  String get sortByName => '名称';

  @override
  String get sortByCategory => '类别';

  @override
  String get sortByUsage => '使用量';

  @override
  String get productive => '高效';

  @override
  String get nonProductive => '非高效';

  @override
  String get noApplicationsMatch => '没有应用符合您的搜索条件';

  @override
  String get viewDetails => '查看详情';

  @override
  String get usageSummary => '使用摘要';

  @override
  String get usageOverPastWeek => '过去一周的使用情况';

  @override
  String get usagePatternByTimeOfDay => '按时段的使用模式';

  @override
  String get patternAnalysis => '模式分析';

  @override
  String get today => '今天';

  @override
  String get dailyLimit => '每日限制';

  @override
  String get noLimit => '无限制';

  @override
  String get usageTrend => '使用趋势';

  @override
  String get productivity => '高效性';

  @override
  String get increasing => '增加';

  @override
  String get decreasing => '减少';

  @override
  String get stable => '稳定';

  @override
  String get avgDailyUsage => '日均使用';

  @override
  String get longestSession => '最长时段';

  @override
  String get weeklyTotal => '每周总计';

  @override
  String get noHistoricalData => '暂无历史数据';

  @override
  String get morning => '早晨 (6-12)';

  @override
  String get afternoon => '下午 (12-5)';

  @override
  String get evening => '傍晚 (5-9)';

  @override
  String get night => '夜间 (9-6)';

  @override
  String get usageInsights => '使用洞察';

  @override
  String get limitStatus => '限制状态';

  @override
  String get close => '关闭';

  @override
  String primaryUsageTime(String appName, String timeOfDay) {
    return '您主要在$timeOfDay使用$appName。';
  }

  @override
  String significantIncrease(String percentage) {
    return '与上一周期相比，您的使用量显著增加了（$percentage%）。';
  }

  @override
  String get trendingUpward => '与上一周期相比，您的使用量呈上升趋势。';

  @override
  String significantDecrease(String percentage) {
    return '与上一周期相比，您的使用量显著减少了（$percentage%）。';
  }

  @override
  String get trendingDownward => '与上一周期相比，您的使用量呈下降趋势。';

  @override
  String get consistentUsage => '与上一周期相比，您的使用量保持一致。';

  @override
  String get markedAsProductive => '这在您的设置中被标记为高效应用。';

  @override
  String get markedAsNonProductive => '这在您的设置中被标记为非高效应用。';

  @override
  String mostActiveTime(String time) {
    return '您最活跃的时间是$time左右。';
  }

  @override
  String get noLimitSet => '此应用未设置使用限制。';

  @override
  String get limitReached => '您已达到此应用的每日限制。';

  @override
  String aboutToReachLimit(String remainingTime) {
    return '您即将达到每日限制，仅剩$remainingTime。';
  }

  @override
  String percentOfLimitUsed(int percent, String remainingTime) {
    return '您已使用每日限制的$percent%，剩余$remainingTime。';
  }

  @override
  String remainingTime(String time) {
    return '您的每日限制还剩$time。';
  }

  @override
  String get todayChart => '今天';

  @override
  String hourPeriodAM(int hour) {
    return '上午$hour点';
  }

  @override
  String hourPeriodPM(int hour) {
    return '下午$hour点';
  }

  @override
  String durationHoursMinutes(int hours, int minutes) {
    return '$hours小时$minutes分钟';
  }

  @override
  String durationMinutesOnly(int minutes) {
    return '$minutes分钟';
  }

  @override
  String get alertsLimitsTitle => '提醒与限制';

  @override
  String get notificationsSettings => '通知设置';

  @override
  String get overallScreenTimeLimit => '总屏幕时间限制';

  @override
  String get applicationLimits => '应用限制';

  @override
  String get popupAlerts => '弹出提醒';

  @override
  String get frequentAlerts => '频繁提醒';

  @override
  String get soundAlerts => '声音提醒';

  @override
  String get systemAlerts => '系统提醒';

  @override
  String get dailyTotalLimit => '每日总限制：';

  @override
  String get hours => '小时';

  @override
  String get minutes => '分钟';

  @override
  String get currentUsage => '当前使用：';

  @override
  String get tableName => '名称';

  @override
  String get tableCategory => '类别';

  @override
  String get tableDailyLimit => '每日限制';

  @override
  String get tableCurrentUsage => '当前使用';

  @override
  String get tableStatus => '状态';

  @override
  String get tableActions => '操作';

  @override
  String get addLimit => '添加限制';

  @override
  String get noApplicationsToDisplay => '没有可显示的应用';

  @override
  String get statusActive => '活跃';

  @override
  String get statusOff => '关闭';

  @override
  String get durationNone => '无';

  @override
  String get addApplicationLimit => '添加应用限制';

  @override
  String get selectApplication => '选择应用';

  @override
  String get selectApplicationPlaceholder => '选择一个应用';

  @override
  String get enableLimit => '启用限制：';

  @override
  String editLimitTitle(String appName) {
    return '编辑限制：$appName';
  }

  @override
  String failedToLoadData(String error) {
    return '加载数据失败：$error';
  }

  @override
  String get resetSettingsTitle => '重置设置？';

  @override
  String get resetSettingsContent => '如果重置设置，您将无法恢复。确定要重置吗？';

  @override
  String get resetAll => '全部重置';

  @override
  String get refresh => '刷新';

  @override
  String get save => '保存';

  @override
  String get add => '添加';

  @override
  String get error => '错误';

  @override
  String get retry => '重试';

  @override
  String get applicationsTitle => '应用程序';

  @override
  String get searchApplication => '搜索应用';

  @override
  String get tracking => '已跟踪';

  @override
  String get hiddenVisible => '隐藏/可见';

  @override
  String get selectCategory => '选择类别';

  @override
  String get allCategories => '全部';

  @override
  String get tableScreenTime => '屏幕时间';

  @override
  String get tableTracking => '追踪';

  @override
  String get tableHidden => '隐藏';

  @override
  String get tableEdit => '编辑';

  @override
  String editAppTitle(String appName) {
    return '编辑 $appName';
  }

  @override
  String get categorySection => '类别';

  @override
  String get customCategory => '自定义';

  @override
  String get customCategoryPlaceholder => '输入自定义类别名称';

  @override
  String get uncategorized => '未分类';

  @override
  String get isProductive => '是否高效';

  @override
  String get trackUsage => '追踪使用';

  @override
  String get visibleInReports => '在报告中可见';

  @override
  String get timeLimitsSection => '时间限制';

  @override
  String get enableDailyLimit => '启用每日限制';

  @override
  String get setDailyTimeLimit => '设置每日时间限制：';

  @override
  String get saveChanges => '保存更改';

  @override
  String errorLoadingData(String error) {
    return '加载概览数据时出错：$error';
  }

  @override
  String get focusModeTitle => '专注模式';

  @override
  String get historySection => '历史记录';

  @override
  String get trendsSection => '趋势';

  @override
  String get timeDistributionSection => '时间分布';

  @override
  String get sessionHistorySection => '会话历史';

  @override
  String get workSession => '工作会话';

  @override
  String get shortBreak => '短休息';

  @override
  String get longBreak => '长休息';

  @override
  String get dateHeader => '日期';

  @override
  String get durationHeader => '时长';

  @override
  String get monday => '星期一';

  @override
  String get tuesday => '星期二';

  @override
  String get wednesday => '星期三';

  @override
  String get thursday => '星期四';

  @override
  String get friday => '星期五';

  @override
  String get saturday => '星期六';

  @override
  String get sunday => '星期日';

  @override
  String get focusModeSettingsTitle => '专注模式设置';

  @override
  String get modeCustom => '自定义';

  @override
  String get modeDeepWork => '深度工作 (60分钟)';

  @override
  String get modeQuickTasks => '快速任务 (25分钟)';

  @override
  String get modeReading => '阅读 (45分钟)';

  @override
  String workDurationLabel(int minutes) {
    return '工作时长：$minutes分钟';
  }

  @override
  String shortBreakLabel(int minutes) {
    return '短休息';
  }

  @override
  String longBreakLabel(int minutes) {
    return '长休息';
  }

  @override
  String get autoStartNextSession => '自动开始下一个会话';

  @override
  String get blockDistractions => '专注模式期间屏蔽干扰';

  @override
  String get enableNotifications => '启用通知';

  @override
  String get saved => '已保存';

  @override
  String errorLoadingFocusModeData(String error) {
    return '加载专注模式数据时出错：$error';
  }

  @override
  String get overviewTitle => '今日概览';

  @override
  String get startFocusMode => '开始专注模式';

  @override
  String get loadingProductivityData => '正在加载您的生产力数据...';

  @override
  String get noActivityDataAvailable => '暂无活动数据';

  @override
  String get startUsingApplications => '开始使用您的应用程序来追踪屏幕时间和生产力。';

  @override
  String get refreshData => '刷新数据';

  @override
  String get topApplications => '常用应用';

  @override
  String get noAppUsageDataAvailable => '暂无应用使用数据';

  @override
  String get noApplicationDataAvailable => '暂无应用数据';

  @override
  String get noCategoryDataAvailable => '暂无类别数据';

  @override
  String get noApplicationLimitsSet => '未设置应用限制';

  @override
  String get screenLabel => '屏幕';

  @override
  String get timeLabel => '时间';

  @override
  String get productiveLabel => '高效';

  @override
  String get scoreLabel => '分数';

  @override
  String get defaultNone => '无';

  @override
  String get defaultTime => '0小时0分钟';

  @override
  String get defaultCount => '0';

  @override
  String get unknownApp => '未知';

  @override
  String get settingsTitle => '设置';

  @override
  String get generalSection => '通用';

  @override
  String get notificationsSection => '通知';

  @override
  String get dataSection => '数据';

  @override
  String get versionSection => '版本';

  @override
  String get languageTitle => '语言';

  @override
  String get languageDescription => '应用程序的语言';

  @override
  String get startupBehaviourTitle => '启动行为';

  @override
  String get startupBehaviourDescription => '随系统启动';

  @override
  String get launchMinimizedTitle => '启动时最小化';

  @override
  String get launchMinimizedDescription => '在系统托盘中启动应用程序（推荐Windows 10用户使用）';

  @override
  String get browserExtensionTitle => '浏览器扩展';

  @override
  String get browserExtensionDescription => '允许 Scolect 浏览器扩展连接并同步网站使用数据';

  @override
  String get crashReportingTitle => '崩溃报告';

  @override
  String get crashReportingDescription =>
      '发送匿名崩溃报告以帮助改进 Scolect。不包含任何个人数据或使用历史。';

  @override
  String get notificationsTitle => '通知';

  @override
  String get notificationsAllDescription => '应用程序的所有通知';

  @override
  String get focusModeNotificationsTitle => '专注模式';

  @override
  String get focusModeNotificationsDescription => '专注模式的所有通知';

  @override
  String get screenTimeNotificationsTitle => '屏幕时间';

  @override
  String get screenTimeNotificationsDescription => '屏幕时间限制的所有通知';

  @override
  String get appScreenTimeNotificationsTitle => '应用屏幕时间';

  @override
  String get appScreenTimeNotificationsDescription => '应用屏幕时间限制的所有通知';

  @override
  String get frequentAlertsTitle => '频繁提醒间隔';

  @override
  String get frequentAlertsDescription => '设置频繁通知的间隔（分钟）';

  @override
  String get clearDataTitle => '清除数据';

  @override
  String get clearDataDescription => '清除所有历史记录和相关数据';

  @override
  String get resetSettingsTitle2 => '重置设置';

  @override
  String get resetSettingsDescription => '重置所有设置';

  @override
  String get versionTitle => '版本';

  @override
  String get versionDescription => '应用程序的当前版本';

  @override
  String get contactButton => '联系我们';

  @override
  String get reportBugButton => '报告错误';

  @override
  String get submitFeedbackButton => '提交反馈';

  @override
  String get githubButton => 'Github';

  @override
  String get clearDataDialogTitle => '清除数据？';

  @override
  String get clearDataDialogContent => '这将清除所有历史记录和相关数据。您将无法恢复。确定要继续吗？';

  @override
  String get clearDataButtonLabel => '清除数据';

  @override
  String get resetSettingsDialogTitle => '重置设置？';

  @override
  String get resetSettingsDialogContent => '这将把所有设置重置为默认值。确定要继续吗？';

  @override
  String get resetButtonLabel => '重置';

  @override
  String get cancelButton => '取消';

  @override
  String couldNotLaunchUrl(String url) {
    return '无法打开 $url';
  }

  @override
  String errorMessage(String message) {
    return '错误：$message';
  }

  @override
  String get chart_focusTrends => '专注趋势';

  @override
  String get chart_sessionCount => '会话数量';

  @override
  String get chart_avgDuration => '平均时长';

  @override
  String get chart_totalFocus => '总专注时间';

  @override
  String get chart_yAxis_sessions => '会话';

  @override
  String get chart_yAxis_minutes => '分钟';

  @override
  String get chart_yAxis_value => '数值';

  @override
  String get chart_monthOverMonthChange => '月环比变化：';

  @override
  String get chart_customRange => '自定义范围';

  @override
  String get day_monday => '星期一';

  @override
  String get day_mondayShort => '周一';

  @override
  String get day_mondayAbbr => '一';

  @override
  String get day_tuesday => '星期二';

  @override
  String get day_tuesdayShort => '周二';

  @override
  String get day_tuesdayAbbr => '二';

  @override
  String get day_wednesday => '星期三';

  @override
  String get day_wednesdayShort => '周三';

  @override
  String get day_wednesdayAbbr => '三';

  @override
  String get day_thursday => '星期四';

  @override
  String get day_thursdayShort => '周四';

  @override
  String get day_thursdayAbbr => '四';

  @override
  String get day_friday => '星期五';

  @override
  String get day_fridayShort => '周五';

  @override
  String get day_fridayAbbr => '五';

  @override
  String get day_saturday => '星期六';

  @override
  String get day_saturdayShort => '周六';

  @override
  String get day_saturdayAbbr => '六';

  @override
  String get day_sunday => '星期日';

  @override
  String get day_sundayShort => '周日';

  @override
  String get day_sundayAbbr => '日';

  @override
  String time_hours(int count) {
    return '$count小时';
  }

  @override
  String time_hoursMinutes(int hours, int minutes) {
    return '$hours小时$minutes分钟';
  }

  @override
  String time_minutesFormat(String count) {
    return '$count分钟';
  }

  @override
  String tooltip_dateScreenTime(String date, int hours, int minutes) {
    return '$date：$hours小时$minutes分钟';
  }

  @override
  String tooltip_hoursFormat(String count) {
    return '$count小时';
  }

  @override
  String get month_january => '一月';

  @override
  String get month_januaryShort => '1月';

  @override
  String get month_february => '二月';

  @override
  String get month_februaryShort => '2月';

  @override
  String get month_march => '三月';

  @override
  String get month_marchShort => '3月';

  @override
  String get month_april => '四月';

  @override
  String get month_aprilShort => '4月';

  @override
  String get month_may => '五月';

  @override
  String get month_mayShort => '5月';

  @override
  String get month_june => '六月';

  @override
  String get month_juneShort => '6月';

  @override
  String get month_july => '七月';

  @override
  String get month_julyShort => '7月';

  @override
  String get month_august => '八月';

  @override
  String get month_augustShort => '8月';

  @override
  String get month_september => '九月';

  @override
  String get month_septemberShort => '9月';

  @override
  String get month_october => '十月';

  @override
  String get month_octoberShort => '10月';

  @override
  String get month_november => '十一月';

  @override
  String get month_novemberShort => '11月';

  @override
  String get month_december => '十二月';

  @override
  String get month_decemberShort => '12月';

  @override
  String get categoryAll => '全部';

  @override
  String get categoryProductivity => '生产力';

  @override
  String get categoryDevelopment => '开发';

  @override
  String get categorySocialMedia => '社交媒体';

  @override
  String get categoryEntertainment => '娱乐';

  @override
  String get categoryGaming => '游戏';

  @override
  String get categoryCommunication => '通讯';

  @override
  String get categoryWebBrowsing => '网页浏览';

  @override
  String get categoryCreative => '创意';

  @override
  String get categoryEducation => '教育';

  @override
  String get categoryUtility => '实用工具';

  @override
  String get categoryUncategorized => '未分类';

  @override
  String get categoryNews => '新闻';

  @override
  String get categoryShopping => '购物';

  @override
  String get categoryFinance => '金融';

  @override
  String get categoryHealthFitness => '健康与健身';

  @override
  String get categoryTravel => '旅行';

  @override
  String get categoryMusic => '音乐';

  @override
  String get categorySports => '体育';

  @override
  String get categoryFoodDrink => '美食与饮品';

  @override
  String get categoryReference => '参考资料';

  @override
  String get categorySearch => '搜索';

  @override
  String get categorySecurity => '安全';

  @override
  String get categoryAITools => 'AI 工具';

  @override
  String get categoryBusiness => '商务';

  @override
  String get categoryAdult => '成人';

  @override
  String get categoryDating => '交友';

  @override
  String get categoryGambling => '博彩';

  @override
  String get categoryBlogsPublishing => '博客与出版';

  @override
  String get categoryJobsCareers => '求职与职业';

  @override
  String get categoryGovernment => '政务';

  @override
  String get categoryBooksReading => '图书与阅读';

  @override
  String get categorySystem => '系统';

  @override
  String get categoryLifestyle => '生活方式';

  @override
  String get categoryRealEstate => '房地产';

  @override
  String get categoryPhotography => '摄影';

  @override
  String get appMicrosoftWord => 'Microsoft Word';

  @override
  String get appExcel => 'Excel';

  @override
  String get appPowerPoint => 'PowerPoint';

  @override
  String get appGoogleDocs => 'Google 文档';

  @override
  String get appNotion => 'Notion';

  @override
  String get appEvernote => '印象笔记';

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
  String get appGoogleCalendar => 'Google 日历';

  @override
  String get appAppleCalendar => '日历';

  @override
  String get appVisualStudioCode => 'Visual Studio Code';

  @override
  String get appTerminal => '终端';

  @override
  String get appCommandPrompt => '命令提示符';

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
  String get appCalculator => '计算器';

  @override
  String get appNotes => '备忘录';

  @override
  String get appSystemPreferences => '系统偏好设置';

  @override
  String get appTaskManager => '任务管理器';

  @override
  String get appFileExplorer => '文件资源管理器';

  @override
  String get appDropbox => 'Dropbox';

  @override
  String get appGoogleDrive => 'Google 云端硬盘';

  @override
  String get loadingApplication => '正在加载应用...';

  @override
  String get loadingData => '正在加载数据...';

  @override
  String get reportsError => '错误';

  @override
  String get reportsRetry => '重试';

  @override
  String get backupRestoreSection => '备份与恢复';

  @override
  String get backupRestoreTitle => '备份与恢复';

  @override
  String get exportDataTitle => '导出数据';

  @override
  String get exportDataDescription => '创建所有数据的备份';

  @override
  String get importDataTitle => '导入数据';

  @override
  String get importDataDescription => '从备份文件恢复';

  @override
  String get exportButton => '导出';

  @override
  String get importButton => '导入';

  @override
  String get closeButton => '关闭';

  @override
  String get noButton => '否';

  @override
  String get shareButton => '分享';

  @override
  String get exportStarting => '正在开始导出...';

  @override
  String get exportSuccessful => '导出成功';

  @override
  String get exportFailed => '导出失败';

  @override
  String get exportComplete => '导出完成';

  @override
  String get shareFailed => '文件分享失败';

  @override
  String get shareBackupQuestion => '您想分享备份文件吗？';

  @override
  String get importStarting => '正在开始导入...';

  @override
  String get importSuccessful => '导入成功！';

  @override
  String get importFailed => '导入失败';

  @override
  String get importOptionsTitle => '导入选项';

  @override
  String get importOptionsQuestion => '您想如何导入数据？';

  @override
  String get replaceModeTitle => '替换';

  @override
  String get replaceModeDescription => '替换所有现有数据';

  @override
  String get mergeModeTitle => '合并';

  @override
  String get mergeModeDescription => '与现有数据合并';

  @override
  String get appendModeTitle => '追加';

  @override
  String get appendModeDescription => '仅添加新记录';

  @override
  String get warningTitle => '⚠️ 警告';

  @override
  String get replaceWarningMessage => '这将替换您所有的现有数据。您确定要继续吗？';

  @override
  String get replaceAllButton => '全部替换';

  @override
  String get fileLabel => '文件';

  @override
  String get sizeLabel => '大小';

  @override
  String get recordsLabel => '记录';

  @override
  String get usageRecordsLabel => '使用记录';

  @override
  String get focusSessionsLabel => '专注时段';

  @override
  String get appMetadataLabel => '应用元数据';

  @override
  String get updatedLabel => '已更新';

  @override
  String get skippedLabel => '已跳过';

  @override
  String get activityTrackingSection => '活动追踪';

  @override
  String get idleDetectionTitle => '闲置检测';

  @override
  String get idleDetectionDescription => '在不活动时停止追踪';

  @override
  String get keepActiveDuringMediaTitle => '媒体播放期间保持活动';

  @override
  String get keepActiveDuringMediaDescription =>
      '在播放视频或音频时忽略闲置暂停（例如 YouTube、Netflix）';

  @override
  String get pauseOnWindowBlurTitle => '窗口失去焦点时暂停';

  @override
  String get pauseOnWindowBlurDescription => '当浏览器窗口失去焦点时暂停跟踪';

  @override
  String get ignoreWindowBlurOnMediaTitle => '媒体播放时忽略窗口失去焦点';

  @override
  String get ignoreWindowBlurOnMediaDescription => '在播放视频或音频时切换屏幕仍保持跟踪活动';

  @override
  String get pauseOnTabUnfocusTitle => '标签页切换/取消焦点时暂停';

  @override
  String get pauseOnTabUnfocusDescription => '当标签页处于非活动状态或后台时暂停跟踪';

  @override
  String get idleTimeoutTitle => '闲置超时';

  @override
  String idleTimeoutDescription(String timeout) {
    return '视为空闲前的等待时间（$timeout）';
  }

  @override
  String get advancedWarning => '高级功能可能会增加资源使用量。仅在需要时启用。';

  @override
  String get monitorAudioTitle => '监控系统音频';

  @override
  String get monitorAudioDescription => '通过音频播放检测活动';

  @override
  String get audioSensitivityTitle => '音频灵敏度';

  @override
  String audioSensitivityDescription(String value) {
    return '检测阈值（$value）';
  }

  @override
  String get monitorControllersTitle => '监控游戏控制器';

  @override
  String get monitorControllersDescription => '检测Xbox/XInput控制器';

  @override
  String get monitorHIDTitle => '监控HID设备';

  @override
  String get monitorHIDDescription => '检测方向盘、数位板、自定义设备';

  @override
  String get setIdleTimeoutTitle => '设置空闲超时';

  @override
  String get idleTimeoutDialogDescription => '选择在将您视为空闲之前等待多长时间：';

  @override
  String get seconds30 => '30秒';

  @override
  String get minute1 => '1分钟';

  @override
  String get minutes2 => '2分钟';

  @override
  String get minutes5 => '5分钟';

  @override
  String get minutes10 => '10分钟';

  @override
  String get customOption => '自定义';

  @override
  String get customDurationTitle => '自定义时长';

  @override
  String get minutesLabel => '分钟';

  @override
  String get secondsLabel => '秒';

  @override
  String get minAbbreviation => '分';

  @override
  String get secAbbreviation => '秒';

  @override
  String totalLabel(String duration) {
    return '总计：$duration';
  }

  @override
  String minimumError(String value) {
    return '最小值为$value';
  }

  @override
  String maximumError(String value) {
    return '最大值为$value';
  }

  @override
  String rangeInfo(String min, String max) {
    return '范围：$min - $max';
  }

  @override
  String get saveButton => '保存';

  @override
  String timeFormatSeconds(int seconds) {
    return '$seconds秒';
  }

  @override
  String get timeFormatMinute => '1分钟';

  @override
  String timeFormatMinutes(int minutes) {
    return '$minutes分钟';
  }

  @override
  String timeFormatMinutesSeconds(int minutes, int seconds) {
    return '$minutes分$seconds秒';
  }

  @override
  String get themeLight => '浅色';

  @override
  String get themeDark => '深色';

  @override
  String get themeSystem => '系统';

  @override
  String get themeTitle => '主题';

  @override
  String get themeDescription => '应用程序的颜色主题';

  @override
  String get voiceGenderTitle => '语音性别';

  @override
  String get voiceGenderDescription => '选择计时器通知的语音性别';

  @override
  String get voiceGenderMale => '男性';

  @override
  String get voiceGenderFemale => '女性';

  @override
  String get alertsLimitsSubtitle => '管理您的屏幕时间限制和通知';

  @override
  String get applicationsSubtitle => '管理您跟踪的应用程序';

  @override
  String applicationCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个应用程序',
    );
    return '$_temp0';
  }

  @override
  String get noApplicationsFound => '未找到应用程序';

  @override
  String get tryAdjustingFilters => '尝试调整您的筛选条件';

  @override
  String get configureAppSettings => '配置应用程序设置';

  @override
  String get behaviorSection => '行为';

  @override
  String helpSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '跨 7 个类别的 $count 个问题',
    );
    return '$_temp0';
  }

  @override
  String get searchForHelp => '搜索帮助...';

  @override
  String get quickNavGeneral => '常规';

  @override
  String get quickNavApps => '应用';

  @override
  String get quickNavReports => '报告';

  @override
  String get quickNavFocus => '专注';

  @override
  String get noResultsFound => '未找到结果';

  @override
  String get tryDifferentKeywords => '尝试使用不同的关键词搜索';

  @override
  String get clearSearch => '清除搜索';

  @override
  String get greetingMorning => '早上好！这是您的活动摘要。';

  @override
  String get greetingAfternoon => '下午好！这是您的活动摘要。';

  @override
  String get greetingEvening => '晚上好！这是您的活动摘要。';

  @override
  String get screenTimeProgress => '屏幕\n时间';

  @override
  String get productiveScoreProgress => '生产力\n分数';

  @override
  String get focusModeSubtitle => '保持专注，提高效率';

  @override
  String get thisWeek => '本周';

  @override
  String get sessions => '使用时段';

  @override
  String get totalTime => '总时间';

  @override
  String get avgLength => '平均时长';

  @override
  String get focusTime => '专注时间';

  @override
  String get paused => '已暂停';

  @override
  String get shortBreakStatus => '短休息';

  @override
  String get longBreakStatus => '长休息';

  @override
  String get readyToFocus => '准备专注';

  @override
  String get focus => '专注';

  @override
  String get restartSession => '重新开始会话';

  @override
  String get skipToNext => '跳到下一个';

  @override
  String get settings => '设置';

  @override
  String sessionsCompleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已完成 $count 个会话',
    );
    return '$_temp0';
  }

  @override
  String get focusModePreset => '专注模式预设';

  @override
  String get focusDuration => '专注时长';

  @override
  String minutesFormat(int minutes) {
    return '$minutes 分钟';
  }

  @override
  String get shortBreakDuration => '短休息';

  @override
  String get longBreakDuration => '长休息';

  @override
  String get enableSounds => '启用声音';

  @override
  String get focus_mode_this_week => '本周';

  @override
  String get focus_mode_best_day => '最佳日';

  @override
  String focus_mode_sessions_count(int count) {
    return '$count 个会话';
  }

  @override
  String get focus_mode_no_data_yet => '暂无数据';

  @override
  String get chart_current => '当前';

  @override
  String get chart_previous => '之前';

  @override
  String get permission_error => '权限错误';

  @override
  String get notification_permission_denied => '通知权限被拒绝';

  @override
  String get notification_permission_denied_message =>
      'ScreenTime 需要通知权限来向您发送提醒和警报。\n\n您想打开系统设置以启用通知吗？';

  @override
  String get notification_permission_denied_hint => '打开系统设置以启用 ScreenTime 的通知。';

  @override
  String get notification_permission_required => '需要通知权限';

  @override
  String get notification_permission_required_message =>
      'ScreenTime 需要权限才能向您发送通知。';

  @override
  String get open_settings => '打开设置';

  @override
  String get allow_notifications => '允许通知';

  @override
  String get permission_allowed => '已允许';

  @override
  String get permission_denied => '已拒绝';

  @override
  String get permission_not_set => '未设置';

  @override
  String get on => '开';

  @override
  String get off => '关';

  @override
  String get enable_notification_permission_hint => '启用通知权限以接收提醒';

  @override
  String minutes_format(int minutes) {
    return '$minutes 分钟';
  }

  @override
  String get chart_average => '平均';

  @override
  String get chart_peak => '峰值';

  @override
  String get chart_lowest => '最低';

  @override
  String get active => '活跃';

  @override
  String get disabled => '已禁用';

  @override
  String get advanced_options => '高级选项';

  @override
  String get sync_ready => '同步就绪';

  @override
  String get success => '成功';

  @override
  String get destructive_badge => '破坏性';

  @override
  String get recommended_badge => '推荐';

  @override
  String get safe_badge => '安全';

  @override
  String get overview => '概览';

  @override
  String get patterns => '模式';

  @override
  String get apps => '应用';

  @override
  String get sortAscending => '升序排序';

  @override
  String get sortDescending => '降序排序';

  @override
  String applicationsShowing(int count) {
    return '显示 $count 个应用程序';
  }

  @override
  String valueLabel(String value) {
    return '值：$value';
  }

  @override
  String appsCount(int count) {
    return '$count 个应用';
  }

  @override
  String categoriesCount(int count) {
    return '$count 个类别';
  }

  @override
  String get systemNotificationsDisabled => '系统通知已禁用。在系统设置中启用它们以接收专注提醒。';

  @override
  String get openSystemSettings => '打开系统设置';

  @override
  String get appNotificationsDisabled => '应用设置中已禁用通知。启用它们以接收专注提醒。';

  @override
  String get goToSettings => '前往设置';

  @override
  String get focusModeNotificationsDisabled => '专注模式通知已禁用。启用它们以接收会话提醒。';

  @override
  String get notificationsDisabled => '通知已禁用';

  @override
  String get dontShowAgain => '不再显示';

  @override
  String get systemSettingsRequired => '需要系统设置';

  @override
  String get notificationsDisabledSystemLevel => '系统级别已禁用通知。要启用：';

  @override
  String get step1OpenSystemSettings => '1. 打开系统设置（系统偏好设置）';

  @override
  String get step2GoToNotifications => '2. 前往通知';

  @override
  String get step3FindApp => '3. 查找并选择 Scolect';

  @override
  String get step4EnableNotifications => '4. 启用\"允许通知\"';

  @override
  String get returnToAppMessage => '然后返回此应用，通知将正常工作。';

  @override
  String get gotIt => '知道了';

  @override
  String get noSessionsYet => '暂无会话';

  @override
  String applicationsTracked(int count) {
    return '已跟踪 $count 个应用程序';
  }

  @override
  String get applicationHeader => '应用程序';

  @override
  String get currentUsageHeader => '当前使用';

  @override
  String get dailyLimitHeader => '每日限制';

  @override
  String get edit => '编辑';

  @override
  String get showPopupNotifications => '显示弹出通知';

  @override
  String get moreFrequentReminders => '更频繁的提醒';

  @override
  String get playSoundWithAlerts => '播放提醒声音';

  @override
  String get systemTrayNotifications => '系统托盘通知';

  @override
  String screenTimeUsed(String current, String limit) {
    return '已使用 $current / $limit';
  }

  @override
  String get todaysScreenTime => '今日屏幕时间';

  @override
  String get activeLimits => '活跃限制';

  @override
  String get nearLimit => '接近限制';

  @override
  String get colorPickerSpectrum => '色谱';

  @override
  String get colorPickerPresets => '预设';

  @override
  String get colorPickerSliders => '滑块';

  @override
  String get colorPickerBasicColors => '基本颜色';

  @override
  String get colorPickerExtendedPalette => '扩展调色板';

  @override
  String get colorPickerRed => '红色';

  @override
  String get colorPickerGreen => '绿色';

  @override
  String get colorPickerBlue => '蓝色';

  @override
  String get colorPickerHue => '色调';

  @override
  String get colorPickerSaturation => '饱和度';

  @override
  String get colorPickerBrightness => '亮度';

  @override
  String get colorPickerHexColor => '十六进制颜色';

  @override
  String get colorPickerHexPlaceholder => 'RRGGBB';

  @override
  String get colorPickerRGB => 'RGB';

  @override
  String get select => '选择';

  @override
  String get themeCustomization => '主题自定义';

  @override
  String get chooseThemePreset => '选择主题预设';

  @override
  String get yourCustomThemes => '您的自定义主题';

  @override
  String get createCustomTheme => '创建自定义主题';

  @override
  String get designOwnColorScheme => '设计您自己的配色方案';

  @override
  String get newTheme => '新主题';

  @override
  String get editCurrentTheme => '编辑当前主题';

  @override
  String customizeColorsFor(String themeName) {
    return '自定义 $themeName 的颜色';
  }

  @override
  String customThemeNumber(int number) {
    return '自定义主题 $number';
  }

  @override
  String get deleteCustomTheme => '删除自定义主题';

  @override
  String confirmDeleteTheme(String themeName) {
    return '您确定要删除 \"$themeName\" 吗？';
  }

  @override
  String get delete => '删除';

  @override
  String get customizeTheme => '自定义主题';

  @override
  String get preview => '预览';

  @override
  String get themeName => '主题名称';

  @override
  String get brandColors => '品牌颜色';

  @override
  String get lightTheme => '浅色主题';

  @override
  String get darkTheme => '深色主题';

  @override
  String get reset => '重置';

  @override
  String get saveTheme => '保存主题';

  @override
  String get customTheme => '自定义主题';

  @override
  String get primaryColors => '主要颜色';

  @override
  String get primaryColorsDesc => '整个应用中使用的主要强调色';

  @override
  String get primaryAccent => '主要强调色';

  @override
  String get primaryAccentDesc => '主要品牌颜色、按钮、链接';

  @override
  String get secondaryAccent => '次要强调色';

  @override
  String get secondaryAccentDesc => '渐变的补充强调色';

  @override
  String get semanticColors => '语义颜色';

  @override
  String get semanticColorsDesc => '传达含义和状态的颜色';

  @override
  String get successColor => '成功颜色';

  @override
  String get successColorDesc => '积极操作、确认';

  @override
  String get warningColor => '警告颜色';

  @override
  String get warningColorDesc => '注意、待处理状态';

  @override
  String get errorColor => '错误颜色';

  @override
  String get errorColorDesc => '错误、破坏性操作';

  @override
  String get backgroundColors => '背景颜色';

  @override
  String get backgroundColorsLightDesc => '浅色模式的主要背景表面';

  @override
  String get backgroundColorsDarkDesc => '深色模式的主要背景表面';

  @override
  String get background => '背景';

  @override
  String get backgroundDesc => '主应用背景';

  @override
  String get surface => '表面';

  @override
  String get surfaceDesc => '卡片、对话框、升高的表面';

  @override
  String get surfaceSecondary => '次要表面';

  @override
  String get surfaceSecondaryDesc => '次要卡片、侧边栏';

  @override
  String get border => '边框';

  @override
  String get borderDesc => '分隔线、卡片边框';

  @override
  String get textColors => '文本颜色';

  @override
  String get textColorsLightDesc => '浅色模式的排版颜色';

  @override
  String get textColorsDarkDesc => '深色模式的排版颜色';

  @override
  String get textPrimary => '主要文本';

  @override
  String get textPrimaryDesc => '标题、重要文本';

  @override
  String get textSecondary => '次要文本';

  @override
  String get textSecondaryDesc => '描述、说明';

  @override
  String previewMode(String mode) {
    return '预览：$mode模式';
  }

  @override
  String get dark => '深色';

  @override
  String get light => '浅色';

  @override
  String get sampleCardTitle => '示例卡片标题';

  @override
  String get sampleSecondaryText => '这是下方显示的次要文本。';

  @override
  String get primary => '主要';

  @override
  String get secondary => '次要';

  @override
  String get warning => '警告';

  @override
  String get launchAtStartupTitle => '开机启动';

  @override
  String get launchAtStartupDescription => '登录计算机时自动启动 Scolect';

  @override
  String get inputMonitoringPermissionTitle => '键盘监控不可用';

  @override
  String get inputMonitoringPermissionDescription =>
      '请启用“输入监控”权限以跟踪键盘活动。目前仅监控鼠标输入。';

  @override
  String get openSettings => '打开设置';

  @override
  String get permissionGrantedTitle => '权限已授予';

  @override
  String get permissionGrantedDescription => '应用需要重新启动才能使输入监控生效。';

  @override
  String get continueButton => '继续';

  @override
  String get restartRequiredTitle => '需要重新启动';

  @override
  String get restartRequiredDescription => '要启用键盘监控，应用需要重新启动。这是 macOS 的要求。';

  @override
  String get restartNote => '重新启动后，应用将自动重新打开。';

  @override
  String get restartNow => '立即重新启动';

  @override
  String get restartLater => '稍后重新启动';

  @override
  String get restartFailedTitle => '重新启动失败';

  @override
  String get restartFailedMessage => '无法自动重新启动应用。请退出（Cmd+Q）并手动重新打开。';

  @override
  String get exportAnalyticsReport => '导出分析报告';

  @override
  String get chooseExportFormat => '选择导出格式：';

  @override
  String get beautifulExcelReport => '精美Excel报告';

  @override
  String get beautifulExcelReportDescription => '精美多彩的电子表格，包含图表、表情符号和见解 ✨';

  @override
  String get excelReportIncludes => 'Excel报告包含：';

  @override
  String get summarySheetDescription => '📊 摘要表 - 关键指标和趋势';

  @override
  String get dailyBreakdownDescription => '📅 每日明细 - 可视化使用模式';

  @override
  String get appsSheetDescription => '📱 应用表 - 详细应用排名';

  @override
  String get insightsDescription => '💡 洞察 - 智能建议';

  @override
  String get beautifulExcelExportSuccess => '精美Excel报告导出成功！🎉';

  @override
  String failedToExportReport(String error) {
    return '导出报告失败：$error';
  }

  @override
  String get exporting => '导出中...';

  @override
  String get exportExcel => '导出Excel';

  @override
  String get saveAnalyticsReport => '保存分析报告';

  @override
  String analyticsReportFileName(String timestamp) {
    return '分析报告_$timestamp.xlsx';
  }

  @override
  String get usageAnalyticsReportTitle => '使用分析报告';

  @override
  String get generated => '生成时间：';

  @override
  String get period => '周期：';

  @override
  String dateRangeValue(String startDate, String endDate) {
    return '$startDate 至 $endDate';
  }

  @override
  String get keyMetrics => '关键指标';

  @override
  String get metric => '指标';

  @override
  String get value => '数值';

  @override
  String get change => '变化';

  @override
  String get trend => '趋势';

  @override
  String get productivityRate => '生产力比率';

  @override
  String get trendUp => '上升';

  @override
  String get trendDown => '下降';

  @override
  String get trendExcellent => '优秀';

  @override
  String get trendGood => '良好';

  @override
  String get trendNeedsImprovement => '需改进';

  @override
  String get trendActive => '活跃';

  @override
  String get trendNone => '无';

  @override
  String get trendTop => '最高';

  @override
  String get category => '类别';

  @override
  String get percentage => '百分比';

  @override
  String get visual => '可视化';

  @override
  String get statistics => '统计数据';

  @override
  String get averageDaily => '日均';

  @override
  String get highestDay => '最高日';

  @override
  String get lowestDay => '最低日';

  @override
  String get day => '星期';

  @override
  String get applicationUsageDetails => '应用使用详情';

  @override
  String get totalApps => '应用总数：';

  @override
  String get productiveApps => '高效应用：';

  @override
  String get rank => '排名';

  @override
  String get application => '应用程序';

  @override
  String get time => '时间';

  @override
  String get percentOfTotal => '占比';

  @override
  String get type => '类型';

  @override
  String get usageLevel => '使用级别';

  @override
  String get leisure => '休闲';

  @override
  String get usageLevelVeryHigh => '非常高 ||||||||';

  @override
  String get usageLevelHigh => '高 ||||||';

  @override
  String get usageLevelMedium => '中等 ||||';

  @override
  String get usageLevelLow => '低 ||';

  @override
  String get keyInsightsTitle => '关键洞察与建议';

  @override
  String get personalizedRecommendations => '个性化建议';

  @override
  String insightHighDailyUsage(String hours) {
    return '高日使用量：您平均每天屏幕使用时间为$hours小时';
  }

  @override
  String insightLowDailyUsage(String hours) {
    return '低日使用量：您平均每天仅$hours小时 - 保持得很好！';
  }

  @override
  String insightModerateUsage(String hours) {
    return '适度使用：平均每天屏幕使用时间为$hours小时';
  }

  @override
  String insightExcellentProductivity(String percentage) {
    return '出色的生产力：$percentage%的屏幕时间用于高效工作！';
  }

  @override
  String insightGoodProductivity(String percentage) {
    return '良好的生产力：$percentage%的屏幕时间用于高效工作';
  }

  @override
  String insightLowProductivity(String percentage) {
    return '低生产力警告：仅$percentage%的屏幕时间是高效的';
  }

  @override
  String insightFocusSessions(int count, String avgPerDay) {
    return '专注会话：完成$count次会话（平均每天$avgPerDay次）';
  }

  @override
  String insightGreatFocusHabit(int count) {
    return '出色的专注习惯：您已完成$count次专注会话，建立了出色的专注习惯！';
  }

  @override
  String get insightNoFocusSessions => '无专注会话：考虑使用专注模式来提高生产力';

  @override
  String insightScreenTimeTrend(String direction, String percentage) {
    return '屏幕时间趋势：与上一周期相比，您的使用量$direction了$percentage%';
  }

  @override
  String insightProductiveTimeTrend(String direction, String percentage) {
    return '高效时间趋势：与上一周期相比，您的高效时间$direction了$percentage%';
  }

  @override
  String get directionIncreased => '增加';

  @override
  String get directionDecreased => '减少';

  @override
  String insightTopCategory(String category, String percentage) {
    return '热门类别：$category占据了$percentage%的总时间';
  }

  @override
  String insightMostUsedApp(
      String appName, String percentage, String duration) {
    return '最常用应用：$appName占用了$percentage%的时间（$duration）';
  }

  @override
  String insightUsageVaries(String highDay, String multiplier, String lowDay) {
    return '使用量波动显著：$highDay的使用量是$lowDay的$multiplier倍';
  }

  @override
  String get insightNoInsights => '暂无重要洞察';

  @override
  String get recScheduleFocusSessions => '尝试在一天中安排更多专注会话以提高生产力';

  @override
  String get recSetAppLimits => '考虑为休闲应用设置使用限制';

  @override
  String get recAimForFocusSessions => '争取每天至少1-2次专注会话以建立持续的习惯';

  @override
  String get recTakeBreaks => '您的每日屏幕时间较高。尝试使用20-20-20法则定期休息';

  @override
  String get recSetDailyGoals => '考虑设置每日屏幕时间目标以逐渐减少使用';

  @override
  String get recBalanceEntertainment => '娱乐应用占用了大量时间。考虑平衡更多高效活动';

  @override
  String get recReviewUsagePatterns => '您的屏幕时间显著增加。审查您的使用模式并设定界限';

  @override
  String get recScheduleFocusedWork => '您的高效时间有所减少。尝试在日历中安排专注工作时段';

  @override
  String get recKeepUpGreatWork => '继续保持！您的屏幕时间习惯看起来很健康';

  @override
  String get recContinueFocusSessions => '继续使用专注会话以保持生产力';

  @override
  String get sheetSummary => '摘要';

  @override
  String get sheetDailyBreakdown => '每日明细';

  @override
  String get sheetApps => '应用';

  @override
  String get sheetInsights => '洞察';

  @override
  String get statusHeader => '状态';

  @override
  String workSessions(int count) {
    return '$count个工作时段';
  }

  @override
  String get complete => '已完成';

  @override
  String get inProgress => '进行中';

  @override
  String get workTime => '工作时间';

  @override
  String get breakTime => '休息时间';

  @override
  String get phasesCompleted => '已完成阶段';

  @override
  String hourMinuteFormat(String hours, String minutes) {
    return '$hours小时$minutes分钟';
  }

  @override
  String hourOnlyFormat(String hours) {
    return '$hours小时';
  }

  @override
  String minuteFormat(String minutes) {
    return '$minutes分钟';
  }

  @override
  String sessionsCount(int count) {
    return '$count个时段';
  }

  @override
  String get workPhases => '工作阶段';

  @override
  String get averageLength => '平均时长';

  @override
  String get mostProductive => '最高效';

  @override
  String get work => '工作';

  @override
  String get breaks => '休息';

  @override
  String get none => '无';

  @override
  String minuteShortFormat(String minutes) {
    return '$minutes分钟';
  }

  @override
  String get importTheme => '导入主题';

  @override
  String get exportTheme => '导出主题';

  @override
  String get import => '导入';

  @override
  String get export => '导出';

  @override
  String get chooseExportMethod => '选择导出主题的方式：';

  @override
  String get saveAsFile => '保存为文件';

  @override
  String get saveThemeAsJSONFile => '将主题保存为 JSON 文件到您的设备';

  @override
  String get copyToClipboard => '复制到剪贴板';

  @override
  String get copyThemeJSONToClipboard => '将主题数据复制到剪贴板';

  @override
  String get share => '分享';

  @override
  String get shareThemeViaSystemSheet => '使用系统分享功能分享主题';

  @override
  String get chooseImportMethod => '选择导入主题的方式：';

  @override
  String get loadFromFile => '从文件加载';

  @override
  String get selectJSONFileFromDevice => '从您的设备选择 JSON 主题文件';

  @override
  String get pasteFromClipboard => '从剪贴板粘贴';

  @override
  String get importFromClipboardJSON => '从剪贴板 JSON 数据导入主题';

  @override
  String get importFromFile => '从文件导入主题';

  @override
  String get clipboardImportTitle => '从剪贴板导入';

  @override
  String get clipboardImportDescription => '在下方粘贴或编辑主题 JSON 数据：';

  @override
  String get clipboardImportPlaceholder => '在此粘贴主题 JSON...';

  @override
  String clipboardImportErrorLoadFailed(String error) {
    return '读取剪贴板失败：$error';
  }

  @override
  String get clipboardImportErrorNotJsonObject => '需要一个 JSON 对象';

  @override
  String clipboardImportErrorMissingField(String field) {
    return '缺少必需字段：$field';
  }

  @override
  String get clipboardImportErrorInvalidJson => 'JSON 格式无效';

  @override
  String get clipboardImportValidData => '主题数据有效';

  @override
  String get themeCreatedSuccessfully => '主题创建成功！';

  @override
  String get themeUpdatedSuccessfully => '主题更新成功！';

  @override
  String get themeDeletedSuccessfully => '主题删除成功！';

  @override
  String get themeExportedSuccessfully => '主题导出成功！';

  @override
  String get themeCopiedToClipboard => '主题已复制到剪贴板！';

  @override
  String themeImportedSuccessfully(String themeName) {
    return '主题“$themeName”导入成功！';
  }

  @override
  String get noThemeDataFound => '未找到主题数据';

  @override
  String get invalidThemeFormat => '主题格式无效。请检查 JSON 数据。';

  @override
  String get trackingModeTitle => '追踪模式';

  @override
  String get trackingModeDescription => '选择应用使用情况的追踪方式';

  @override
  String get trackingModePolling => '标准（低资源占用）';

  @override
  String get trackingModePrecise => '精确（高准确度）';

  @override
  String get trackingModePollingHint => '每分钟检查一次 - 较低资源占用';

  @override
  String get trackingModePreciseHint => '实时追踪 - 更高准确度，更多资源占用';

  @override
  String get trackingModeChangeError => '更改追踪模式失败，请重试。';

  @override
  String get errorTitle => '错误';

  @override
  String get monitorKeyboardTitle => '监控键盘';

  @override
  String get monitorKeyboardDescription => '跟踪键盘活动以检测用户存在';

  @override
  String get changelogWhatsNew => '更新内容';

  @override
  String changelogReleasedOn(String date) {
    return '发布于 $date';
  }

  @override
  String get changelogNoContent => '此版本暂无更新日志。';

  @override
  String get changelogUnableToLoad => '无法加载更新日志';

  @override
  String get changelogErrorDescription =>
      '无法检索此版本的更新日志。请检查您的网络连接或访问 GitHub 发布页面。';

  @override
  String get allTracking => '所有应用';

  @override
  String get notTracking => '未跟踪';

  @override
  String get allVisibility => '全部';

  @override
  String get visible => '可见';

  @override
  String get hidden => '隐藏';

  @override
  String get todaysLimitUsage => '今日限额使用情况';

  @override
  String get thisWeekAtAGlance => '本周概览';

  @override
  String get hourlyActivityHeatmap => '每小时活动热力图';

  @override
  String get productivityScore => '效率评分';

  @override
  String get streaks => '连续记录';

  @override
  String get weekOverWeek => '周环比';

  @override
  String get sameAsLastWeek => '与上周相同';

  @override
  String moreUsageThanLastWeek(String percent) {
    return '比上周多 $percent%';
  }

  @override
  String lessUsageThanLastWeek(String percent) {
    return '比上周少 $percent%';
  }

  @override
  String limitExceededBy(String duration) {
    return '超出限额 $duration';
  }

  @override
  String timeRemaining(String duration) {
    return '剩余 $duration';
  }

  @override
  String get totalSessions => '总使用次数';

  @override
  String get avgSession => '平均时长';

  @override
  String get mostActive => '最活跃时段';

  @override
  String get peakUsage => '峰值使用';

  @override
  String get dailyAverage => '每日平均';

  @override
  String get daysUsedInARow => '连续使用天数';

  @override
  String get daysSingular => '天';

  @override
  String get daysPlural => '天';

  @override
  String get daysOverLimitInARow => '连续超出限额天数';

  @override
  String get withinLimitAllWeek => '整周均未超出限额';

  @override
  String get productivityScoreGreat => '优秀';

  @override
  String get productivityScoreModerate => '一般';

  @override
  String get productivityScoreNeedsAttention => '需要关注';

  @override
  String get productiveAppMotivation => '高效应用——继续保持';

  @override
  String get nonProductiveAppSuggestion => '低效应用——建议减少使用';

  @override
  String get legendUsage => '使用量';

  @override
  String get legendAverage => '平均值';

  @override
  String get legendLimit => '限额';

  @override
  String get chartPeak => '峰值';

  @override
  String overLimitBy(String duration) {
    return '超出限额 +$duration';
  }

  @override
  String get noData => '暂无数据';

  @override
  String get yesterday => '昨天';

  @override
  String get changelog => '更新日志';

  @override
  String get exportingLabel => '正在导出...';

  @override
  String get exportExcelLabel => '导出 Excel';

  @override
  String get dailyResetTimeTitle => '每日重置时间';

  @override
  String get dailyResetTimeDescription => '设置屏幕时间计数器在新的一天重置的时间。';

  @override
  String narrativeTodaySpent(String timeStr) {
    return '今天您在电脑前度过了$timeStr。';
  }

  @override
  String narrativeMostFocused(String start, String end) {
    return '您最专注的时间段是 $start – $end。';
  }

  @override
  String narrativeFocusSessions(
      int focusSessions, int focusSessionsCount, int fsMinutes) {
    String _temp0 = intl.Intl.pluralLogic(
      focusSessionsCount,
      locale: localeName,
      other: '会话',
      one: '会话',
    );
    return '您完成了 $focusSessions 次专注$_temp0，共计 $fsMinutes 分钟。';
  }

  @override
  String narrativeCheckedAppShort(String topAppName, int topAppOpenCount) {
    return '您查看了 $topAppName $topAppOpenCount 次，但每次停留都很短。';
  }

  @override
  String narrativeCheckedAppLong(
      String topAppName, int topAppOpenCount, int topAppOpenCountPlural) {
    String _temp0 = intl.Intl.pluralLogic(
      topAppOpenCountPlural,
      locale: localeName,
      other: '会话',
      one: '会话',
    );
    return '您在 $topAppName 上的大部分时间都花在了短短 $topAppOpenCount 次$_temp0上。';
  }

  @override
  String get narrativeToneSolid => '充实的一天。';

  @override
  String get narrativeToneDecent => '不错的进展。';

  @override
  String get narrativeToneLight => '轻松的一天 — 这也没什么不好。';

  @override
  String get narrativeToneImprove => '明天还有提升空间。';

  @override
  String get habitDnaTitle => '您的习惯基因';

  @override
  String habitDnaAnalyzed(int daysAnalyzed) {
    return '已分析 $daysAnalyzed 天';
  }

  @override
  String get habitDnaChronotype => '生物钟类型';

  @override
  String get habitDnaWorkStyle => '工作方式';

  @override
  String get habitDnaPeakFocus => '巅峰专注';

  @override
  String get habitDnaAvgSession => '平均会话';

  @override
  String get habitDnaBestDay => '最佳表现日';

  @override
  String get habitDnaRoughDay => '状态不佳日';

  @override
  String habitDnaKryptonite(String appName) {
    return '最大干扰: $appName';
  }

  @override
  String get chronotypeMorning => '早起鸟';

  @override
  String get chronotypeAfternoon => '午后高峰';

  @override
  String get chronotypeNight => '夜猫子';

  @override
  String get chronotypeMixed => '混合型';

  @override
  String get workStyleDeep => '深度专注';

  @override
  String get workStyleSwitcher => '任务切换';

  @override
  String get workStyleBalanced => '平衡型';

  @override
  String timeFormatAm(int hour) {
    return '上午 $hour';
  }

  @override
  String timeFormatPm(int hour) {
    return '下午 $hour';
  }

  @override
  String get timeFormatMidnight => '午夜';

  @override
  String get timeFormatNoon => '正午';

  @override
  String get weeklyStoryTitle => '本周';

  @override
  String weeklyStoryWeekNumber(int weekNumber) {
    return '第 $weekNumber 周';
  }

  @override
  String weeklyStoryHeadline(int weekNumber, String timeStr) {
    return '第 $weekNumber 周 — 至今屏幕时间为 $timeStr。';
  }

  @override
  String weeklyStoryReclaimed(String diff) {
    return '与第1周相比，您节省了 $diff。';
  }

  @override
  String weeklyStoryUp(String diff) {
    return '与第1周相比，屏幕时间增加了 $diff。';
  }

  @override
  String weeklyStoryImprovementArea(String timeLabel, String worstCat) {
    return '仍需改进：在 $worstCat 上花费了 $timeLabel。';
  }

  @override
  String get weekdayNameMonday => '星期一';

  @override
  String get weekdayNameTuesday => '星期二';

  @override
  String get weekdayNameWednesday => '星期三';

  @override
  String get weekdayNameThursday => '星期四';

  @override
  String get weekdayNameFriday => '星期五';

  @override
  String get weekdayNameSaturday => '星期六';

  @override
  String get weekdayNameSunday => '星期日';

  @override
  String get weekdayNameUnknown => '那天';

  @override
  String get browserTitle => '浏览器';

  @override
  String get browserWebsiteTracking => '网站追踪';

  @override
  String get browserSubtitle => '追踪并管理您的网站使用情况';

  @override
  String get browserToday => '今天';

  @override
  String get browserSites => '网站';

  @override
  String get browserSevenDayActivity => '7天活动';

  @override
  String get browserExtensionSettings => '扩展设置';

  @override
  String get browserSyncing => '同步中';

  @override
  String get browserTabOverview => '概览';

  @override
  String get browserTabWebsites => '网站';

  @override
  String get browserTabCategories => '分类';

  @override
  String get browserTabLimits => '限制';

  @override
  String get browserTabHistory => '历史';

  @override
  String get browserHistoryTitle => '每周概览';

  @override
  String get browserHistorySubtitle => '过去7天的浏览时间';

  @override
  String get browserHistoryNoData => '暂无浏览数据';

  @override
  String get browserHistoryAvgPerDay => '平均 / 天';

  @override
  String get browserHistoryPeakDay => '峰值日';

  @override
  String get browserHistoryTotalWeek => '本周总计';

  @override
  String get browserHistoryTopSites => '本周热门网站';

  @override
  String get browserTodayWebTime => '今日网络时间';

  @override
  String get browserSitesVisited => '访问网站数';

  @override
  String get browserPageVisits => '页面访问量';

  @override
  String get browserTopSitesToday => '今日热门网站';

  @override
  String get browserViewAll => '查看全部 →';

  @override
  String get browserNoWebActivityTitle => '今天暂无网络活动';

  @override
  String get browserNoActivityWebSubtitle => '浏览网页以开始追踪您的时间';

  @override
  String get browserNoActivityDesktopSubtitle => '安装浏览器扩展以开始追踪';

  @override
  String get browserNoCategoriesTitle => '暂无分类';

  @override
  String get browserNoCategoriesSubtitle => '追踪网站后分类将在此显示';

  @override
  String get browserByCategory => '按分类';

  @override
  String browserVisitCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 次访问',
      one: '1 次访问',
    );
    return '$_temp0';
  }

  @override
  String get browserSearchPlaceholder => '搜索网站或域名…';

  @override
  String get browserFilterAllTracking => '全部追踪';

  @override
  String get browserFilterTracked => '已追踪';

  @override
  String get browserFilterUntracked => '未追踪';

  @override
  String get browserFilterAllTypes => '全部类型';

  @override
  String get browserFilterUnproductive => '非生产性';

  @override
  String browserWebsiteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个网站',
      one: '1 个网站',
    );
    return '$_temp0';
  }

  @override
  String get browserColumnDomain => '域名';

  @override
  String get browserColumnTimeToday => '今日时间';

  @override
  String get browserColumnVisits => '访问次数';

  @override
  String get browserColumnTracking => '追踪';

  @override
  String get browserNoWebsitesTitle => '未找到网站';

  @override
  String get browserNoWebsitesWebSubtitle => '浏览网页 — 您的网站将在此显示。';

  @override
  String get browserNoWebsitesDesktopSubtitle => '尝试调整筛选条件或等待\n扩展同步一些数据。';

  @override
  String get browserTimeDistribution => '时间分布';

  @override
  String browserSiteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个网站',
      one: '1 个网站',
    );
    return '$_temp0';
  }

  @override
  String get browserActiveLimits => '活跃限制';

  @override
  String browserActiveLimitsSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个设有每日限制的网站',
      one: '1 个设有每日限制的网站',
    );
    return '$_temp0';
  }

  @override
  String get browserNoLimitsTitle => '未设置限制';

  @override
  String get browserNoLimitsSubtitle => '在下方设置每日时间限制';

  @override
  String get browserAllWebsites => '全部网站';

  @override
  String get browserAllWebsitesSubtitle => '点击网站以设置或更改每日限制';

  @override
  String get browserAllSitesHaveLimits => '所有网站均已设置限制';

  @override
  String browserShowMoreSites(int count, int remaining) {
    return '再显示 $count 个（剩余 $remaining 个）';
  }

  @override
  String get browserNoWebsitesTrackedTitle => '暂无已追踪网站';

  @override
  String get browserNoWebsitesTrackedWebSubtitle => '浏览网页即可在此查看您的网站';

  @override
  String get browserNoWebsitesTrackedDesktopSubtitle => '安装扩展并开始浏览以入门';

  @override
  String browserDailyLimitDialog(String domain) {
    return '每日限制 – $domain';
  }

  @override
  String get browserDailyLimitDialogDesc => '设置每天可访问此网站的时长。';

  @override
  String get browserHours => '小时';

  @override
  String get browserRemoveLimit => '移除限制';

  @override
  String browserTimeUsed(String time) {
    return '已使用 $time';
  }

  @override
  String get browserSetLimit => '设置限制';

  @override
  String get browserExtensionMode => '扩展模式';

  @override
  String get browserDesktopAppUrl => '桌面应用 URL';

  @override
  String get browserDesktopAppUrlDesc => 'Scolect 桌面应用运行本地服务器的 URL。';

  @override
  String get browserAbout => '关于';

  @override
  String get browserAboutExtension => '扩展';

  @override
  String get browserAboutExtensionValue => 'Scolect – Web Time Tracker';

  @override
  String get browserAboutVersion => '版本';

  @override
  String get browserAboutStorage => '存储';

  @override
  String get browserAboutStorageValue => 'chrome.storage.local';

  @override
  String get browserAboutHistory => '历史';

  @override
  String get browserAboutHistoryValue => '保留最近30天';

  @override
  String get browserConnectedBrowsers => '已连接的浏览器';

  @override
  String get browserConnectedBrowsersDesc =>
      '已将网站数据同步到此桌面应用的浏览器。可为其重命名以便识别，或移除不再使用的浏览器。';

  @override
  String get browserConnectedBrowsersEmpty => '尚未有浏览器连接。';

  @override
  String get browserSourceAllBrowsers => '所有浏览器';

  @override
  String browserSourceDefaultName(int index) {
    return '浏览器 $index';
  }

  @override
  String get browserSourceLastSeen => '最近活跃';

  @override
  String browserSourceLastSeenDaysAgo(int days) {
    return '$days天前';
  }

  @override
  String get browserRenameDialogTitle => '重命名浏览器';

  @override
  String get browserSourcePingTooltip => '定位 / Ping 浏览器';

  @override
  String browserSourcePingSent(String name) {
    return '已向 $name 发送 Ping';
  }

  @override
  String get browserSourceRemoveTitle => '移除该浏览器？';

  @override
  String browserSourceRemoveConfirm(String name) {
    return '要将“$name”从已连接的浏览器中移除吗？其使用记录会保留，但需要重新连接才能再次同步。';
  }

  @override
  String get browserLimitsScopeTitle => '网站限制生效范围';

  @override
  String get browserLimitsScopeSubtitle =>
      '选择网站限制和跟踪是按浏览器配置文件生效，还是在所有浏览器中全局生效。';

  @override
  String get browserLimitsScopeScoped => '按浏览器配置文件 (独立)';

  @override
  String get browserLimitsScopeScopedDesc => '限制仅适用于配置该限制的特定浏览器配置文件。';

  @override
  String get browserLimitsScopeGlobal => '全局 (跨所有浏览器)';

  @override
  String get browserLimitsScopeGlobalDesc => '限制适用于所有已连接浏览器的总计使用量。';

  @override
  String get browserSourceRemoveAction => '移除';

  @override
  String get browserDangerZone => '危险区域';

  @override
  String get browserClearDataTitle => '清除所有网站数据';

  @override
  String get browserClearDataDesc => '永久删除所有已追踪网站的历史记录。此操作无法撤销。';

  @override
  String get browserClearDataButton => '清除数据';

  @override
  String get browserAreYouSure => '您确定吗？';

  @override
  String get browserYesDelete => '是的，删除';

  @override
  String get browserDesktopUrlSaved => '桌面 URL 已保存';

  @override
  String get browserDataCleared => '所有网站数据已清除';

  @override
  String get browserTrackingActive => '追踪进行中';

  @override
  String get browserTrackingActiveDesc => '您的浏览器活动正在被追踪并\n同步到 Scolect 桌面应用。';

  @override
  String get browserConnectedToDesktop => '已连接到 Scolect 桌面版';

  @override
  String get browserDesktopNotReachable => 'Scolect 桌面版不可达';

  @override
  String get browserRefreshSyncStatus => '刷新同步状态';

  @override
  String get browserSwitchToStandalone => '切换到独立模式 →';

  @override
  String get browserSetupTitle => '连接浏览器扩展';

  @override
  String get browserSetupSubtitle =>
      '启用本地服务器，以便 Scolect 浏览器扩展可以将您的网络活动同步到桌面应用。';

  @override
  String get browserSetupEnableServer => '启用扩展服务器';

  @override
  String browserSetupServerRunning(int port) {
    return '服务器运行中 · 端口 $port';
  }

  @override
  String get browserSetupServerOff => '服务器已禁用';

  @override
  String get browserSetupStep1 => '使用上方的开关启用服务器';

  @override
  String get browserSetupStep2 => '在浏览器中安装 Scolect 扩展';

  @override
  String get browserSetupStep3 => '打开浏览器并访问任意网站';

  @override
  String get browserSetupStep4 => '网络活动将自动显示在此处';

  @override
  String get browserSetupHowTo => '如何开始';

  @override
  String get browserSetupServerActive => '服务器已激活';

  @override
  String get browserSetupServerActiveDesc => '您的浏览器扩展现在可以连接并同步数据。';

  @override
  String get browserSyncedJustNow => '刚刚同步';

  @override
  String browserSyncedMinutesAgo(int minutes) {
    return '$minutes 分钟前同步';
  }

  @override
  String browserSyncedHoursAgo(int hours) {
    return '$hours 小时前同步';
  }

  @override
  String get browserNeverSynced => '尚未同步';

  @override
  String get browserSyncStalled => '同步已中断 — 请检查扩展程序';

  @override
  String get browserServerPort => '服务器端口';

  @override
  String get browserServerPortDesc => '本地服务器监听的端口。如果端口 46000 已被占用，请更改此项。';

  @override
  String get browserServerPortSaved => '端口已更新 — 扩展正在重新连接';

  @override
  String get browserServerPortInvalid => '请输入 1024 到 65535 之间的端口';

  @override
  String get browserServerBindFailed => '无法启动服务器 — 该端口可能已被占用';

  @override
  String get browserDisableServer => '禁用扩展服务器';

  @override
  String get browserDesktopClearDataTitle => '删除浏览器数据';

  @override
  String get browserDesktopClearDataDescription =>
      '删除从浏览器扩展同步的所有网站使用记录和设置。不会影响您的原生应用跟踪数据。';

  @override
  String get browserDesktopClearDataButtonLabel => '删除浏览器数据';

  @override
  String get browserDesktopClearDataDialogTitle => '删除浏览器数据？';

  @override
  String get browserDesktopClearDataDialogContent =>
      '此操作将永久删除从浏览器扩展同步的所有网站使用记录和网站设置，不会影响您的原生应用跟踪数据。删除后将无法恢复。是否继续？';

  @override
  String get browserEditSiteName => '编辑显示名称';

  @override
  String get browserSiteNameHint => '显示名称（例如 YouTube）';

  @override
  String get browserNoDataYet => '暂无数据';

  @override
  String get browserNoProductiveSites => '暂无记录的高效网站';

  @override
  String get browserDays => '天';

  @override
  String browserProductivePercent(int percent) {
    return '$percent% 高效';
  }

  @override
  String browserLimitsBadge(int count) {
    return '$count 个限制';
  }

  @override
  String get browserTopFocus => '主要专注';

  @override
  String get browserLimitsHealth => '限额健康度';

  @override
  String get browserAllRespected => '全部达标';

  @override
  String browserLimitsExceeded(int count) {
    return '$count 个超额';
  }

  @override
  String browserLimitsActiveCount(int count) {
    return '$count 个活跃限制';
  }

  @override
  String get browserCategoryShare => '分类占比';

  @override
  String get browserProductiveTime => '高效时间';

  @override
  String get browserColumnDailyLimit => '每日限额';

  @override
  String get browserDistracting => '易分心';

  @override
  String get browserClassification => '分类属性';

  @override
  String get browserPageSessions => '访问次数';

  @override
  String get browserTotalTimeToday => '今日总时长';

  @override
  String get browserOpenInBrowser => '在浏览器中打开';

  @override
  String get browserEditDailyLimit => '编辑限制';

  @override
  String get browserSetDailyLimit => '设置每日限额';

  @override
  String get browserRecommendedLimits => '推荐限制';

  @override
  String get browserRecommendedLimitsDesc => '检测到今日在以下未限制网站上停留时间较长';

  @override
  String get browserSetOneHourLimit => '设为 1 小时';

  @override
  String get browserCustom => '自定义';

  @override
  String get browserPeriodTotal => '统计周期总计';

  @override
  String get browserActiveDays => '活跃天数';

  @override
  String get browserDayInspector => '日期详情';

  @override
  String get browserDayInspectorPrompt => '点击图表中的柱状图可查看该日访问量最多的网站。';

  @override
  String browserVsAverage(String percent) {
    return '相比平均 $percent%';
  }

  @override
  String browserTopSitesOnDate(String date) {
    return '$date 热门网站';
  }

  @override
  String get browserLast7Days => '7 天';

  @override
  String get browserLast14Days => '14 天';

  @override
  String get browserLast30Days => '30 天';

  @override
  String get browserLimitsExtensionInfo => '浏览器限额由 Chrome 扩展程序强制执行';

  @override
  String get browserLimitsExtensionInfoDesc => '达到每日限额时，扩展程序会自动在浏览器中阻止访问该域名。';

  @override
  String browserSevenDayTotalSummary(String time, int visits) {
    return '7日总计：$time · $visits 次访问';
  }

  @override
  String get browserAllSitesHaveLimitsSubtitle => '所有跟踪的网站目前都已配置活跃限额。';

  @override
  String get browserActiveLimitsHealthSafe => '当前所有限制均处于安全范围内。';

  @override
  String browserActiveLimitsHealthWarning(int count) {
    return '$count 个网站已超出每日限额！';
  }

  @override
  String browserShareOfWeb(int percent) {
    return '占网页浏览 $percent%';
  }

  @override
  String get browserLimitEnforced => '限额已生效';

  @override
  String get browserClickToSetLimitPrompt => '点击设置限额';

  @override
  String get webExportDataDescription => '将所有扩展程序数据下载为 JSON 备份文件';

  @override
  String get webImportDataDescription => '从先前导出的 JSON 文件恢复扩展程序数据';

  @override
  String get webExportSuccessTitle => '导出成功';

  @override
  String get webExportSuccessMessage => '您的数据已下载为 JSON 文件。';

  @override
  String get webImportSuccessTitle => '导入成功';

  @override
  String webImportSuccessMessage(int count) {
    return '已恢复 $count 个存储键。';
  }

  @override
  String get webImportConfirmTitle => '从备份恢复？';

  @override
  String get webImportConfirmMessage =>
      '这将使用备份文件的内容覆盖您当前的扩展程序数据。已恢复键的现有数据将被替换。';

  @override
  String get webImportConfirmButton => '恢复';

  @override
  String get blockOverlayBadge => 'Scolect 屏幕时间';

  @override
  String get blockOverlayTitle => '已达到每日限制';

  @override
  String get blockOverlayTimeSpent => '已用时间';

  @override
  String get blockOverlayDailyLimit => '每日限制';

  @override
  String get blockOverlayVisitsToday => '今日访问次数';

  @override
  String get blockOverlayResetsIn => '重置于';

  @override
  String get blockOverlayGoBack => '返回';

  @override
  String get blockOverlayOpenDashboard => '打开仪表板';

  @override
  String get blockOverlayUnblockToday => '今日解除限制';

  @override
  String blockOverlayUnblockConfirmLabel(String siteName) {
    return '输入 $siteName 以解除今日剩余时间的限制：';
  }

  @override
  String get blockOverlayUnblockButton => '解除限制';

  @override
  String get blockOverlayFooter => 'Scolect · 屏幕时间追踪器';

  @override
  String get markAsPrivate => '私密';

  @override
  String get privateModeUnlockTitle => '解锁私密模式';

  @override
  String get privateModePasswordPlaceholder => '密码';

  @override
  String get privateModeConfirmPasswordPlaceholder => '确认密码';

  @override
  String get privateModeIncorrectPassword => '密码错误';

  @override
  String get privateModeUnlockAction => '解锁';

  @override
  String get privateModeShowAction => '显示私密内容';

  @override
  String get privateModeHideAction => '隐藏私密内容';

  @override
  String get privateModeLockHint => '右键单击可立即锁定';

  @override
  String get privateModeShowOnlyDescription =>
      '仅显示标记为隐私的应用和网站，以替代日常视图。也可从标题栏快捷访问。';

  @override
  String get privateModeSectionTitle => '私密模式';

  @override
  String get privateModeSetPasswordTitle => '设置密码';

  @override
  String get privateModeChangePasswordTitle => '更改密码';

  @override
  String get privateModePasswordDescription => '设置密码以隐藏标记为私密的应用和网站，直至解锁。';

  @override
  String get privateModeSetPasswordAction => '设置密码';

  @override
  String get privateModeChangePasswordAction => '更改密码';

  @override
  String get privateModePasswordEmpty => '密码不能为空';

  @override
  String get privateModePasswordMismatch => '密码不匹配';

  @override
  String get privateModeIncludeInTotalsTitle => '在总计中包含私密项目';

  @override
  String get privateModeIncludeInTotalsDescription =>
      '开启后，隐藏的私密应用和网站仍会计入每日总计中。';

  @override
  String get privateModeSessionTimeoutTitle => '自动锁定时间';

  @override
  String get privateModeSessionTimeoutDescription => '私密模式将在指定分钟数后自动重新锁定。';

  @override
  String get privateModeResetPasswordTitle => '重置密码';

  @override
  String get privateModeResetPasswordDescription =>
      '清除您的私密模式密码。已标记为私密的项目在设置新密码前仍保持私密状态——无法找回密码。';

  @override
  String get privateModeResetPasswordAction => '重置密码';

  @override
  String get privateModeForgotPassword => '忘记密码？';

  @override
  String get privateModeRecoveryTitle => '恢复隐私模式';

  @override
  String get privateModeRecoveryTabBackupCode => '备用代码';

  @override
  String get privateModeRecoveryTabSecurityQuestion => '安全提示问题';

  @override
  String get privateModeBackupCodePlaceholder => 'XXXX-XXXX-XXXX-XXXX';

  @override
  String get privateModeSecurityAnswerPlaceholder => '您的回答';

  @override
  String get privateModeRecoveryIncorrect => '验证不匹配，请重试。';

  @override
  String get privateModeRecoverySuccessTitle => '身份已验证';

  @override
  String get privateModeRecoverySuccessDescription =>
      '旧密码已清除。请设置新密码以继续 — 您还将获得新的备用代码和安全提示问题。';

  @override
  String get privateModeSetupRecoveryTitle => '设置恢复方式';

  @override
  String get privateModeBackupCodeGeneratedTitle => '您的备用代码';

  @override
  String get privateModeBackupCodeWarning =>
      '请将此代码保存在安全的地方。它只会显示一次，如果您忘记密码，将需要使用它。';

  @override
  String get privateModeCopyBackupCode => '复制';

  @override
  String get privateModeBackupCodeCopied => '备用代码已复制';

  @override
  String get privateModeDownloadBackupCode => '下载';

  @override
  String get privateModeSecurityQuestionLabel => '安全提示问题';

  @override
  String get privateModeSecurityAnswerLabel => '您的回答';

  @override
  String get privateModeSecurityQuestionCustomOption => '自定义问题…';

  @override
  String get privateModeChooseSecurityQuestion => '选择安全提示问题';

  @override
  String get privateModeSecurityAnswerEmpty => '回答不能为空';

  @override
  String get privateModeIveSavedThis => '我已保存此备用代码';

  @override
  String get privateModeRecoveryOptionsTitle => '恢复选项';

  @override
  String get privateModeRecoveryOptionsDescription => '重新生成备用代码和安全提示问题，无需更改密码。';

  @override
  String get privateModeRegenerateRecoveryAction => '重新生成';

  @override
  String get privateModeQuestionPetName => '您的第一只宠物的名字是什么？';

  @override
  String get privateModeQuestionBirthCity => '您出生的城市是哪里？';

  @override
  String get privateModeQuestionFirstSchool => '您的第一所学校的名称是什么？';

  @override
  String get privateModeQuestionMotherMaidenName => '您母亲婚前的姓氏是什么？';

  @override
  String get privateModeQuestionFavoriteBook => '您最喜欢的书是什么？';

  @override
  String get privateModeNotSetUpDescription => '在设置中设置隐私模式，将敏感应用和网站从日常视图中隐藏。';

  @override
  String get privateModeGoToSettingsAction => '前往设置';

  @override
  String get privateModeLockedDescription => '解锁以查看您的隐私应用和网站。';

  @override
  String get privateModeUnlockedDescription => '已标记为隐私的应用和网站。';

  @override
  String get privateModeNoItemsDescription =>
      '尚未跟踪到隐私应用或网站。在其详情中将项目标记为隐私即可在此处查看。';

  @override
  String get privateModeItemsCount => '隐私项目';

  @override
  String get permissionBannerNotificationsDisabled => '通知已禁用';

  @override
  String get permissionBannerSystemDesc => '在系统设置中启用通知以接收专注时段提醒。';

  @override
  String get permissionBannerOpenSystemSettings => '打开系统设置';

  @override
  String get permissionBannerAppDesc => '在应用设置中启用通知以接收专注时段提醒。';

  @override
  String get permissionBannerFocusDisabled => '专注通知已禁用';

  @override
  String get permissionBannerFocusDesc => '在设置中启用专注模式通知以接收会话提醒。';

  @override
  String get topWebsites => '热门网站';

  @override
  String get noWebsitesTrackedYet => '尚未跟踪到网站';

  @override
  String get browserDetailBlockedTooltip => '已达到每日限额 – 网站已被拦截';

  @override
  String get browserDetailTimeToday => '今日用时';

  @override
  String get browserDetailVisitsToday => '今日访问次数';

  @override
  String get browserDetailDailyLimit => '每日限额';

  @override
  String get browserChartLegendTime => '用时';

  @override
  String get browserChartLegendVisits => '访问次数';

  @override
  String get blockingBehaviorTitle => '拦截行为';

  @override
  String get blockingBehaviorNotificationOnlyTitle => '仅发送通知';

  @override
  String get blockingBehaviorNotificationOnlySubtitle => '在达到限额时发出提醒，不执行其他操作。';

  @override
  String get blockingBehaviorSoftBlockTitle => '温和拦截';

  @override
  String get blockingBehaviorSoftBlockSubtitle =>
      '将 Scolect 移至前台，并提供最小化、退出、稍后提醒或解除拦截该应用的选项。';

  @override
  String get blockingBehaviorHardBlockTitle => '严格拦截';

  @override
  String get blockingBehaviorHardBlockSubtitle => '与温和拦截相同，并立即从屏幕上隐藏该应用。';

  @override
  String get blockingBehaviorNudgeNote =>
      '提示：拦截是一种督促提示，而非强制锁定。您仍可从程序坞或任务栏重新打开该应用。';

  @override
  String get aboutUpdateChecking => '正在检查...';

  @override
  String get aboutUpdateCheckButton => '检查更新';

  @override
  String get aboutUpdateCheckingProgress => '正在检查更新...';

  @override
  String get aboutUpdateUpToDate => '已是最新版本';

  @override
  String get aboutUpdateFailed => '无法检查更新';

  @override
  String get aboutUpdateRetryPrompt => '点击“检查更新”以重试';

  @override
  String get aboutUpdateScheduled => '已计划更新检查';

  @override
  String get updatePromptTitle => '有可用更新';

  @override
  String updatePromptVersion(String version) {
    return 'Scolect $version 已可安装。';
  }

  @override
  String get updatePromptWhatsNew => '更新内容';

  @override
  String get updatePromptUpdateNow => '立即更新';

  @override
  String get updatePromptLater => '稍后';

  @override
  String get updatePromptDontShowAgain => '在下次更新前不再显示';

  @override
  String get aboutOpenSettingsFailed => '打开系统设置失败';

  @override
  String get onboardingWelcomeTitle => '欢迎使用 Scolect';

  @override
  String get onboardingWelcomeDesc =>
      '掌控您的宝贵时间。Scolect 在后台静默运行 — 自动跟踪每个应用、每次会话和每分每秒。';

  @override
  String get onboardingEveryAppTitle => '所有应用，全自动记录';

  @override
  String get onboardingEveryAppDesc =>
      'Scolect 监测当前前台应用并自动记录在各应用中的时长 — 无需手动启动计时器，省心无忧。';

  @override
  String get onboardingSeeTimeTitle => '清晰洞察时间去向';

  @override
  String get onboardingSeeTimeDesc => '精美的日度与周度报表，让常用应用、总屏幕时长与使用趋势一览无余。';

  @override
  String get onboardingSmartLimitsTitle => '智能限制与提醒';

  @override
  String get onboardingSmartLimitsDesc => '为每个应用或总屏幕时间设定每日限制。在超额之前即时收到预警提醒。';

  @override
  String get onboardingDeepFocusTitle => '深度专注模式';

  @override
  String get onboardingDeepFocusDesc =>
      '在番茄钟工作时段自动屏蔽干扰应用。自定义工作与休息间隔，搭配舒缓白噪音助您保持专注心流。';

  @override
  String get onboardingTrackBrowserTitle => '同步记录浏览器时长';

  @override
  String get onboardingTrackBrowserDesc =>
      '安装免费浏览器扩展程序，不仅记录本地应用，还能捕捉各网站的浏览用时。全局视图，一览无余。';

  @override
  String get onboardingAllSetTitle => '一切准备就绪';

  @override
  String get onboardingAllSetDesc =>
      'Scolect 已准备就绪。您的所有数据均保留在本地设备上 — 绝对隐私安全，绝不上传云端。';

  @override
  String get onboardingGetStarted => '立即开始';

  @override
  String get onboardingNext => '下一步';

  @override
  String get onboardingGoToDashboard => '进入仪表盘';

  @override
  String get onboardingWorksInBrowserTitle => '直接在浏览器中运行';

  @override
  String get onboardingWorksInBrowserDesc => '在浏览网页时自动跟踪网络活动，无需桌面端应用即可轻松起步。';

  @override
  String get onboardingUsageRightHereTitle => '使用统计，触手可及';

  @override
  String get onboardingUsageRightHereDesc =>
      '通过清晰直观的图表，查看在每个网站上花费时长的详细日度和周度报表。';

  @override
  String get onboardingSyncWithDesktopTitle => '与桌面端无缝同步';

  @override
  String get onboardingSyncWithDesktopDesc =>
      '与 Scolect 桌面端顺畅联动，实现本地应用与网页浏览的综合分析。';

  @override
  String get onboarding100PrivateTitle => '100% 本地隐私';

  @override
  String get onboarding100PrivateDesc => '所有记录数据均保存在本地浏览器和您的电脑中，绝不向任何云端上传数据。';

  @override
  String get onboardingBack => '返回';

  @override
  String get onboardingSkip => '跳过';

  @override
  String get extAccessSectionTitle => '浏览器扩展访问';

  @override
  String get extAccessRequireTitle => '需要浏览器审批';

  @override
  String get extAccessRequireDescription =>
      '可选。启用后，每个浏览器扩展在同步之前必须在此处获得批准，以防止此计算机上的其他程序向 Scolect 发送数据。较早的扩展版本无法批准，需要更新后才能恢复同步。';

  @override
  String get extAccessPendingTitle => '等待批准';

  @override
  String get extAccessPendingDescription => '这些浏览器请求与 Scolect 同步。';

  @override
  String get extAccessApprovedTitle => '已批准的浏览器';

  @override
  String get extAccessNoneApproved => '尚未批准任何浏览器。打开扩展后它将显示在此处。';

  @override
  String get extAccessApprove => '批准';

  @override
  String get extAccessDeny => '拒绝';

  @override
  String get extAccessRevoke => '撤销';

  @override
  String get extAccessUnknownBrowser => '未知浏览器';

  @override
  String get extAccessAllowDeniedAgain => '允许被拒绝的浏览器再次请求';

  @override
  String extAccessBlockedNotice(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '自启动以来已拦截 $count 次未授权的同步尝试',
    );
    return '$_temp0';
  }

  @override
  String get extAccessBannerTitle => '有浏览器想要与 Scolect 同步';

  @override
  String extAccessBannerBody(String name) {
    return '$name 正在等待您的批准。';
  }

  @override
  String get pfTitle => '隐私过滤器';

  @override
  String get pfDescription =>
      '将选定的应用程序和网站排除在跟踪数据之外。规则是与应用程序名称和网站域名匹配的正则表达式。已记录的历史记录不会更改。';

  @override
  String get pfAddRule => '添加规则';

  @override
  String get pfEditRule => '编辑规则';

  @override
  String get pfNoRules => '暂无规则。';

  @override
  String get pfPatternLabel => '模式（正则表达式）';

  @override
  String get pfPatternHint => '例如 bank|vault';

  @override
  String get pfAppliesTo => '适用于';

  @override
  String get pfTargetApps => '应用程序';

  @override
  String get pfTargetWebsites => '网站';

  @override
  String get pfTargetBoth => '应用程序和网站';

  @override
  String get pfActionLabel => '操作';

  @override
  String get pfActionExclude => '不跟踪';

  @override
  String get pfActionRedact => '使用其他名称跟踪';

  @override
  String get pfReplacementLabel => '要记录的替代名称';

  @override
  String get pfReplacementHint => '已隐去';

  @override
  String get pfErrorEmpty => '请输入模式。';

  @override
  String get pfErrorInvalid => '这不是有效的正则表达式。';

  @override
  String get pfErrorTooLong => '模式过长（最多 200 个字符）。';

  @override
  String get pfRuleSummaryExclude => '不跟踪';

  @override
  String pfRuleSummaryRedact(String name) {
    return '记录为 \"$name\"';
  }

  @override
  String get crTitle => '类别规则';

  @override
  String get crDescription => '自动将应用程序分类。第一个匹配的规则优先于内置列表。模式是与应用程序名称匹配的正则表达式。';

  @override
  String get crCategoryLabel => '类别';

  @override
  String get crCategoryHint => '选择一个或输入您自己的类别';

  @override
  String get crErrorCategory => '请选择一个类别。';

  @override
  String get crApplyExisting => '应用到现有应用程序';

  @override
  String crApplyResult(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已重新分类 $count 个应用程序',
      zero: '没有应用程序需要更改',
    );
    return '$_temp0';
  }

  @override
  String get crMoveUp => '上移';

  @override
  String get crMoveDown => '下移';

  @override
  String get crHintTitle => '您的大部分时间未分类';

  @override
  String crHintBody(int percent, String apps) {
    return '过去 7 天中有 $percent% 的时间用于未分类的应用程序，主要是 $apps。类别规则可以帮您自动分类。';
  }

  @override
  String get crHintAction => '添加规则';

  @override
  String get crHintDismiss => '忽略';

  @override
  String get wtSectionTitle => '窗口标题';

  @override
  String get wtToggleTitle => '记录窗口标题';

  @override
  String get wtToggleDescription =>
      '记住您在哪些窗口中花费了时间（例如文档或页面标题），大约每分钟采样一次。标题保留在此设备上，遵循您的隐私过滤器，并且每个应用程序每天仅保留停留时间最长的 15 个。默认关闭。';

  @override
  String get wtClearTitle => '删除已存储的标题';

  @override
  String get wtClearDescription => '删除所有已记录的窗口标题。您的使用总量不受影响。';

  @override
  String get wtClearAction => '删除标题';

  @override
  String wtCleared(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已从 $count 条记录中删除标题',
      zero: '未找到已存储的标题',
    );
    return '$_temp0';
  }

  @override
  String get wtTopWindows => '热门窗口（过去 7 天）';

  @override
  String get wtOther => '其他窗口';

  @override
  String get insTitle => '洞察';

  @override
  String get insTrendsTitle => '本周与上周对比';

  @override
  String get insThisWeek => '本周';

  @override
  String get insLastWeek => '上周';

  @override
  String get insByCategory => '按类别';

  @override
  String get insBiggestChanges => '最大变化';

  @override
  String get insNoData => '数据尚不足。';

  @override
  String get insHeatmapTitle => '每日活动（过去 26 周）';

  @override
  String insHeatmapTip(String date, String time) {
    return '$date：$time';
  }

  @override
  String get insLess => '较少';

  @override
  String get insMore => '较多';

  @override
  String insLastWeekValue(String time) {
    return '上周：$time';
  }

  @override
  String get insConsistency => '持续性';

  @override
  String insDaysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count天',
      one: '1天',
    );
    return '$_temp0';
  }

  @override
  String insAvgPerActiveDay(String time) {
    return '活跃日均 $time';
  }

  @override
  String get insSelectedDay => '所选日期';

  @override
  String insAppsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count个应用',
      one: '1个应用',
    );
    return '$_temp0';
  }

  @override
  String get insIdle => '空闲';

  @override
  String get insLive => '实时';

  @override
  String insTodayValue(String time) {
    return '今天：$time';
  }

  @override
  String insActiveDaysSummary(int days, String time) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days个活跃日',
      one: '1个活跃日',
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
      other: '$count个匹配窗口',
      one: '1个匹配窗口',
    );
    return '$_temp0';
  }

  @override
  String insShowingFirst(int shown, int total) {
    return '显示前 $shown 项（共 $total 项）';
  }

  @override
  String get insHighlightsTitle => '亮点概览';

  @override
  String insHlWeekUp(int pct) {
    return '屏幕使用时间比上周增加 $pct%';
  }

  @override
  String insHlWeekDown(int pct) {
    return '屏幕使用时间比上周减少 $pct%';
  }

  @override
  String insHlDriver(String app, String delta) {
    return '$app 是主要变化来源（$delta）';
  }

  @override
  String insHlStreakGoal(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '连续 $count 天未超过每日限额',
      one: '连续 1 天未超过每日限额',
    );
    return '$_temp0';
  }

  @override
  String insHlStreakActive(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '连续 $count 天有活动记录',
      one: '连续 1 天有活动记录',
    );
    return '$_temp0';
  }

  @override
  String insHlPeak(String hour) {
    return '你在 $hour 左右最为活跃';
  }

  @override
  String insHlWeekday(String weekday) {
    return '$weekday 是你最忙碌的一天';
  }

  @override
  String insHlFocus(int pct) {
    return '本周 $pct% 的时间用于高效应用';
  }

  @override
  String insHlLate(String time) {
    return '本周深夜时间共计 $time';
  }

  @override
  String get insPatternTitle => '活跃时段分布';

  @override
  String get insPeakHour => '高峰时段';

  @override
  String get insBusiestWeekday => '最忙碌工作日';

  @override
  String insAvgPerDay(String time) {
    return '日均 $time';
  }

  @override
  String get insRecordsTitle => '连续与纪录';

  @override
  String get insCurrentStreak => '当前连续天数';

  @override
  String get insLongestStreak => '最长连续天数';

  @override
  String get insBusiestDay => '最忙碌日';

  @override
  String get insLightestDay => '最轻松日';

  @override
  String get insBusiestWeek => '最忙碌周';

  @override
  String insStreakGoalNote(String time) {
    return '计算低于每日 $time 限额的天数。';
  }

  @override
  String get insStreakActiveNote => '计算有任何活动的天数。在“提醒与限制”中启用整体限额以按目标统计。';

  @override
  String insGoalProgress(int hit, int total) {
    return '上周有 $hit/$total 天未超过限额';
  }

  @override
  String get insFocusTitle => '专注与其他';

  @override
  String get insProductive => '高效';

  @override
  String get insOtherApps => '其他全部';

  @override
  String insFocusShare(int pct) {
    return '高效占比 $pct%';
  }

  @override
  String get insHabitsTitle => '使用习惯';

  @override
  String get insAvgSession => '每次打开平均时长';

  @override
  String get insOpensPerHour => '每活跃小时打开次数';

  @override
  String get insLongestBlock => '最长连续使用';

  @override
  String insLongestBlockValue(String time, String app) {
    return '$app 中使用 $time';
  }

  @override
  String get insLateNight => '深夜时段（晚上 11 点至凌晨 5 点）';

  @override
  String get insVsLastWeek => '对比上周';

  @override
  String get insAppTrendsTitle => '常用应用（过去 4 周）';

  @override
  String insWeeksAgo(int count) {
    return '$count 周前';
  }

  @override
  String get insTrackedVsLoggedTitle => '自动跟踪与手动记录';

  @override
  String get insTracked => '应用时长';

  @override
  String get insLogged => '手动记录';

  @override
  String get insNothingLogged => '过去 7 天内无手动记录。';

  @override
  String get insDevicesTitle => '按设备';

  @override
  String get insTopWindowsTitle => '本周使用最多的窗口';

  @override
  String get insFirstApp => '当天首个应用';

  @override
  String get insLastApp => '当天最后应用';

  @override
  String get insNow => '现在';

  @override
  String get insStreakAtRecord => '已达到最长连续纪录';

  @override
  String insStreakToRecord(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '再保持 $count 天即可打破纪录',
      one: '再保持 1 天即可打破纪录',
    );
    return '$_temp0';
  }

  @override
  String get insTimelineTitle => '日时间线';

  @override
  String get insTimelineOther => '其他应用程序';

  @override
  String get insTimelineEmpty => '当天未记录任何活动。';

  @override
  String get insPrevDay => '前一天';

  @override
  String get insNextDay => '后一天';

  @override
  String get insSearchTitle => '搜索窗口标题';

  @override
  String get insSearchHint => '搜索文档、页面或项目名称';

  @override
  String get insSearchDisabled => '尚未记录任何窗口标题。您可以在“设置 > 窗口标题”中开启记录。';

  @override
  String get insSearchNoResults => '过去 30 天内没有匹配的窗口。';

  @override
  String get tlTitle => '时间日志';

  @override
  String get tlHint => '您正在忙什么？';

  @override
  String get tlStart => '开始';

  @override
  String get tlStop => '停止';

  @override
  String get tlDiscard => '放弃';

  @override
  String get tlAddEntry => '添加条目';

  @override
  String get tlToday => '今天';

  @override
  String get tlThisWeek => '本周';

  @override
  String get tlNothingToday => '今天没有任何记录。';

  @override
  String get tlDescription => '记录未自动跟踪的时间，例如会议或阅读。它与应用程序时间分开保存，因此不会重复计算。';

  @override
  String get tlDurationLabel => '时长';

  @override
  String get tlHours => '小时';

  @override
  String get tlMinutes => '分钟';

  @override
  String get tlDateLabel => '日期';

  @override
  String get tlErrorLabel => '请输入您的工作内容。';

  @override
  String get tlErrorDuration => '请输入大于零的时长。';

  @override
  String get clTitle => '类别限制';

  @override
  String get clDescription => '当某个类别中的合并时间超过每日限额时接收提醒。这些仅是提醒；不会阻止应用程序使用。';

  @override
  String get clAdd => '添加限制';

  @override
  String get clEdit => '编辑限制';

  @override
  String get clLimitLabel => '每日限额';

  @override
  String get clErrorLimit => '请输入大于零的限额。';

  @override
  String get clErrorCategory => '请选择一个类别。';

  @override
  String get clActionLabel => '达到限额时';

  @override
  String get clActionAlert => '仅提醒';

  @override
  String get clActionSoft => '软拦截（可关闭）';

  @override
  String get clActionHard => '硬拦截';

  @override
  String get clExcludedLabel => '已排除的应用';

  @override
  String get clExcludedAdd => '从此限额中排除应用';

  @override
  String get clExcludedHint => '这些应用不计入此限额，也不会被它拦截。';

  @override
  String get cvTitle => '分类可见性';

  @override
  String get cvDescription =>
      '将某个分类下的所有应用和网站设为私密或隐藏。私密项目仅在私密模式解锁时显示。隐藏项目不显示也不记录。各项自身的设置会保留，因此改回“正常”即可恢复全部。';

  @override
  String get cvNormal => '正常';

  @override
  String get cvPrivate => '私密';

  @override
  String get cvHidden => '隐藏';

  @override
  String get cvAdd => '添加分类';

  @override
  String get ddTitle => '每日摘要';

  @override
  String get ddToggleTitle => '每日摘要';

  @override
  String get ddToggleDescription => '超过选定时间后发送总结您一天情况的通知。隐私应用程序会被排除。';

  @override
  String get ddHourLabel => '发送时间晚于';

  @override
  String get dsTitle => '设备同步';

  @override
  String get dsDescription =>
      '通过 Dropbox、iCloud Drive 或 Syncthing 保持同步的文件夹与其他计算机共享您的使用情况。每台设备仅写入自己的文件，其他设备的数据会显示在“洞察”中，而不会与您的数据混淆。私密应用、网站和窗口标题绝不会共享。关闭同步将从文件夹中删除此设备的文件。';

  @override
  String get dsToggle => '通过文件夹同步';

  @override
  String get dsFolder => '同步文件夹';

  @override
  String get dsNoFolder => '未选择文件夹';

  @override
  String get dsChooseFolder => '选择文件夹';

  @override
  String get dsDeviceName => '此设备名称';

  @override
  String get dsSyncNow => '立即同步';

  @override
  String get dsNeverSynced => '尚未同步';

  @override
  String dsLastSynced(String time) {
    return '上次同步时间：$time';
  }

  @override
  String get dsOtherDevices => '其他设备';

  @override
  String get dsNoOthers => '尚未找到其他设备。请在另一台计算机上开启同步并选择相同的文件夹。';

  @override
  String dsPeerUpdated(String name, String time) {
    return '$name · 更新于 $time';
  }

  @override
  String dsError(String error) {
    return '同步问题：$error';
  }

  @override
  String get insThisDevice => '此设备';

  @override
  String get insAllDevices => '所有设备';

  @override
  String insTimelineUnplaced(String time) {
    return '当天的 $time 未在上方显示，因为未记录其具体时段。';
  }

  @override
  String get mcpEnableTitle => '允许 AI 助手连接';

  @override
  String mcpStatusError(String error) {
    return '无法启动：$error';
  }

  @override
  String get mcpPortTitle => '端口';

  @override
  String get mcpPortDescription => '助手会连接到此端口。如果其他程序已占用，请更改。';

  @override
  String get mcpPickFreePort => '选择空闲端口';

  @override
  String get mcpAutoOffTitle => '自动关闭';

  @override
  String get mcpAutoOffDescription => '一段时间后关闭服务器，避免忘记关闭。';

  @override
  String get mcpAutoOffNever => '从不';

  @override
  String get mcpAutoOff30m => '30 分钟后';

  @override
  String get mcpAutoOff1h => '1 小时后';

  @override
  String get mcpAutoOff8h => '8 小时后';

  @override
  String get mcpClientsTitle => '助手';

  @override
  String get mcpClientsEmpty => '还没有助手。添加一个以获取连接令牌。';

  @override
  String get mcpAddClient => '添加助手';

  @override
  String mcpClientLastUsed(String when) {
    return '上次使用：$when';
  }

  @override
  String get mcpClientNeverUsed => '从未使用';

  @override
  String get mcpClientLimitReached => '最多可添加 10 个助手。';

  @override
  String get mcpRevoke => '撤销';

  @override
  String get mcpNewToken => '新令牌';

  @override
  String get mcpCreate => '创建';

  @override
  String get mcpCancel => '取消';

  @override
  String get mcpDone => '完成';

  @override
  String get mcpCopy => '复制';

  @override
  String get mcpCopied => '已复制';

  @override
  String get mcpScopeRangeTitle => '历史记录';

  @override
  String get mcpScopeRangeDescription => '助手可以回溯多久。';

  @override
  String get mcpRange7 => '最近 7 天';

  @override
  String get mcpRange30 => '最近 30 天';

  @override
  String get mcpRange90 => '最近 90 天';

  @override
  String get mcpRange365 => '最近一年';

  @override
  String get mcpRangeAll => '全部历史';

  @override
  String get mcpScopeApps => '应用使用情况';

  @override
  String get mcpScopeWebsites => '网站使用情况';

  @override
  String get mcpScopeFocus => '专注时段';

  @override
  String get mcpScopeLimits => '限额';

  @override
  String get mcpScopeTitles => '窗口标题';

  @override
  String get mcpScopeTitlesDescription => '标题可能包含私人文字。需要开启窗口标题跟踪。';

  @override
  String get mcpScopeHidden => '隐藏项目';

  @override
  String get mcpScopeHiddenDescription => '包含您在列表中隐藏的应用和网站。';

  @override
  String get mcpPrivateNote => '您标记为私密的项目永远不会与助手共享。';

  @override
  String get mcpToolsTitle => '工具';

  @override
  String get mcpToolsDescription => '关闭您不希望助手使用的工具。已关闭的工具对助手不可见。';

  @override
  String get mcpActivityTitle => '最近活动';

  @override
  String get mcpActivityEmpty => '还没有请求。';

  @override
  String get mcpActivityClear => '清除';

  @override
  String get mcpActivityKeep => '保留活动日志';

  @override
  String get mcpConnectDescription => '选择一个助手，然后复制适用于您工具的设置。';

  @override
  String get mcpConnectCodex => 'Codex (config.toml)';

  @override
  String get mcpConnectClaudeCode => 'Claude Code（终端）';

  @override
  String get mcpConnectGeneric => '其他客户端 (JSON)';

  @override
  String get mcpConnectDesktopNote =>
      'Claude Desktop 无法通过 URL 访问本地服务器，因此使用一个小型扩展。保存后打开文件进行安装，并在提示时粘贴令牌。';

  @override
  String get mcpToolStateOff => '关闭';

  @override
  String get mcpToolStateAsk => '询问我';

  @override
  String get mcpToolStateOn => '允许';

  @override
  String get mcpToolsWriteTitle => '会进行更改的工具';

  @override
  String get mcpChangesTitle => '助手所做的更改';

  @override
  String get mcpChangesEmpty => '还没有更改。';

  @override
  String get mcpUndo => '撤销';

  @override
  String get mcpUndone => '已撤销';

  @override
  String get mcpApprovalTitle => '助手想要进行更改';

  @override
  String mcpApprovalFrom(String client) {
    return '来自 $client';
  }

  @override
  String get mcpApprovalAllowOnce => '允许一次';

  @override
  String get mcpApprovalAllowSession => '允许 30 分钟';

  @override
  String get mcpApprovalDeny => '拒绝';

  @override
  String get mcpOriginsTitle => '允许的网页来源';

  @override
  String get mcpOriginsDescription =>
      '高级。网页默认被阻止。仅当基于浏览器的工具必须连接时，才添加如 https://example.com 的来源。';

  @override
  String get mcpOriginsInvalid => '请使用 https://example.com 这样的来源，并用逗号分隔。';

  @override
  String get mcpBundleSave => '保存 Claude Desktop 扩展';

  @override
  String mcpBundleSaved(String path) {
    return '已保存到 $path';
  }

  @override
  String mcpBundleFailed(String error) {
    return '无法保存扩展：$error';
  }

  @override
  String mcpChangeLimit(String name, String limit, String previous) {
    return '将“$name”的每日限额设为 $limit（当前：$previous）';
  }

  @override
  String mcpChangeOverall(String limit, String previous) {
    return '将总每日限额设为 $limit（当前：$previous）';
  }

  @override
  String mcpChangeCategory(String name, String from, String to) {
    return '将“$name”从“$from”移到“$to”';
  }

  @override
  String mcpChangeRule(String text, String category) {
    return '添加规则：名称包含“$text”的应用归入“$category”';
  }

  @override
  String get mcpChangeFocusStart => '开始专注时段';

  @override
  String get mcpChangeFocusPause => '暂停专注计时器';

  @override
  String get mcpChangeFocusResume => '继续专注计时器';

  @override
  String get mcpChangeFocusStop => '停止专注时段（进度将重置）';

  @override
  String get mcpUndoStaleLimit => '此后限额又被修改过，因此保持原样。';

  @override
  String get mcpUndoStaleCategory => '此后类别又被修改过，因此保持原样。';

  @override
  String get mcpUndoRuleGone => '该规则已被移除。';

  @override
  String get mcpUndoFailed => '无法撤销此更改。';

  @override
  String get mcpToolGetServerInfo => '访问信息';

  @override
  String get mcpToolGetScreenTimeSummary => '屏幕使用时间摘要';

  @override
  String get mcpToolGetDailyTotals => '每日总计';

  @override
  String get mcpToolGetTopApps => '最常用的应用';

  @override
  String get mcpToolGetAppDetails => '应用详情';

  @override
  String get mcpToolGetTopWebsites => '最常访问的网站';

  @override
  String get mcpToolGetWebsiteDetails => '网站详情';

  @override
  String get mcpToolGetCategoryBreakdown => '类别明细';

  @override
  String get mcpToolComparePeriods => '与上一周期比较';

  @override
  String get mcpToolGetLimitsStatus => '限额状态';

  @override
  String get mcpToolGetFocusStats => '专注统计';

  @override
  String get mcpToolListCategories => '类别';

  @override
  String get mcpToolGetWindowTitles => '窗口标题';

  @override
  String get mcpToolSetAppLimit => '设置应用限额';

  @override
  String get mcpToolSetSiteLimit => '设置网站限额';

  @override
  String get mcpToolSetOverallLimit => '设置总每日限额';

  @override
  String get mcpToolSetCategory => '更改类别';

  @override
  String get mcpToolAddCategoryRule => '添加类别规则';

  @override
  String get mcpToolControlFocus => '控制专注计时器';

  @override
  String get mcpToolListBrowsers => '浏览器';

  @override
  String get mcpToolGetUsagePatterns => '使用规律';

  @override
  String get mcpToolGetFocusStatus => '专注计时器状态';

  @override
  String get mcpToolListCategoryRules => '类别规则';

  @override
  String mcpChangeHide(String name) {
    return '将“$name”从您的列表中隐藏';
  }

  @override
  String get mcpUndoStaleVisibility => '它已不再是隐藏状态，因此未作任何更改。';

  @override
  String get mcpToolGetStreaks => '连续天数';

  @override
  String get mcpToolHideItem => '隐藏应用或网站';

  @override
  String get mcpToolSearchItems => '搜索应用和网站';

  @override
  String get mcpToolGetAlertSettings => '提醒设置';

  @override
  String get mcpToolExportUsageCsv => '将使用情况导出为 CSV';

  @override
  String get mcpToolListCategoryLimits => '类别限制';

  @override
  String get mcpToolGetCategoryVisibility => '类别可见性';

  @override
  String get mcpToolListPrivacyFilters => '隐私过滤器';

  @override
  String get mcpToolGetTrackingSettings => '跟踪设置';

  @override
  String get mcpToolGetFocusSettings => '专注设置';

  @override
  String get mcpToolGetDailyDigest => '每日摘要';

  @override
  String get mcpToolGetInsights => '洞察';

  @override
  String get mcpToolGetHabitProfile => '习惯画像';

  @override
  String get mcpToolGetWeeklyStory => '每周故事';

  @override
  String get mcpToolGetManualLog => '手动时间记录';

  @override
  String get mcpToolListDevices => '其他设备';

  @override
  String get mcpToolGetDeviceUsage => '其他设备上的使用情况';

  @override
  String get mcpToolGetExtensionStatus => '浏览器扩展状态';

  @override
  String get mcpToolListBlockedSites => '已屏蔽的网站';

  @override
  String get mcpToolSetCategoryLimit => '设置类别限制';

  @override
  String get mcpToolDeleteCategoryLimit => '移除类别限制';

  @override
  String get mcpToolExcludeFromCategoryLimit => '将应用排除在类别限制之外';

  @override
  String get mcpToolAddManualEntry => '手动记录时间';

  @override
  String get mcpToolDeleteManualEntry => '删除手动时间记录';

  @override
  String get mcpToolStartStopwatch => '启动秒表';

  @override
  String get mcpToolStopStopwatch => '停止秒表';

  @override
  String get mcpToolSetFocusSettings => '更改专注设置';

  @override
  String get mcpToolSetAlertSettings => '更改提醒设置';

  @override
  String get mcpToolSetNotificationTypes => '更改通知类型';

  @override
  String get mcpToolSetDailyDigest => '更改每日摘要';

  @override
  String get mcpToolUpdateCategoryRule => '编辑类别规则';

  @override
  String get mcpToolDeleteCategoryRule => '删除类别规则';

  @override
  String get mcpToolMoveCategoryRule => '调整类别规则顺序';

  @override
  String get mcpToolCreateCategory => '创建类别';

  @override
  String get mcpToolRenameItem => '重命名应用或网站';

  @override
  String get mcpToolSetCategoryVisibility => '将类别设为私密或隐藏';

  @override
  String get mcpToolMarkPrivate => '将应用或网站标记为私密';

  @override
  String get mcpToolRenameBrowser => '重命名浏览器';

  @override
  String get mcpToolDismissInsight => '忽略洞察';

  @override
  String get mcpToolSetBlockingBehavior => '设置达到限制时的行为';

  @override
  String get mcpToolSetIdleTimeout => '设置空闲超时';

  @override
  String mcpChangeCatLimit(String category, String limit, String previous) {
    return '为类别“$category”设置每天 $limit 的限制（当前：$previous）';
  }

  @override
  String mcpChangeCatLimitSoft(String category, String limit, String previous) {
    return '为类别“$category”设置每天 $limit 的软限制（可关闭的浮层；当前：$previous）';
  }

  @override
  String mcpChangeCatLimitDelete(String category) {
    return '移除类别“$category”的每日限制';
  }

  @override
  String mcpChangeCatLimitExclude(String name, String category) {
    return '将“$name”排除在类别“$category”的限制之外';
  }

  @override
  String mcpChangeCatLimitInclude(String name, String category) {
    return '将“$name”重新计入类别“$category”的限制';
  }

  @override
  String mcpChangeManualAdd(String minutes, String label) {
    return '在手动时间记录中以“$label”记录 $minutes';
  }

  @override
  String mcpChangeManualDelete(String label) {
    return '删除手动时间记录“$label”';
  }

  @override
  String mcpChangeStopwatchStart(String label) {
    return '为“$label”启动秒表';
  }

  @override
  String mcpChangeStopwatchStop(String label) {
    return '停止秒表“$label”并记录时间';
  }

  @override
  String mcpChangeFocusSettings(String details) {
    return '更改专注设置：$details';
  }

  @override
  String mcpChangeAlertSettings(String details) {
    return '更改提醒设置：$details';
  }

  @override
  String mcpChangeNotificationTypes(String details) {
    return '更改通知：$details';
  }

  @override
  String mcpChangeDigestSet(String hour) {
    return '在 $hour 开启每日摘要';
  }

  @override
  String get mcpChangeDigestOff => '关闭每日摘要';

  @override
  String mcpChangeIdle(String seconds) {
    return '在 $seconds 无输入后视为空闲';
  }

  @override
  String get mcpChangeBlockingSoft => '达到限制时显示可关闭的浮层';

  @override
  String get mcpChangeBlockingNone => '达到限制时仅提醒我';

  @override
  String mcpChangeRuleUpdate(String text, String category) {
    return '更改“$text”的类别规则：现在归入“$category”';
  }

  @override
  String mcpChangeRuleEnable(String text) {
    return '开启“$text”的类别规则';
  }

  @override
  String mcpChangeRuleDisable(String text) {
    return '关闭“$text”的类别规则';
  }

  @override
  String mcpChangeRuleDelete(String text) {
    return '删除“$text”的类别规则';
  }

  @override
  String mcpChangeRuleMove(String text, String position) {
    return '将“$text”的类别规则移到第 $position 位';
  }

  @override
  String mcpChangeCategoryCreate(String name) {
    return '创建类别“$name”';
  }

  @override
  String mcpChangeItemRename(String name, String newName) {
    return '将“$name”重命名为“$newName”';
  }

  @override
  String mcpChangeVisibilityPrivate(String category) {
    return '将类别“$category”设为私密';
  }

  @override
  String mcpChangeVisibilityHidden(String category) {
    return '隐藏类别“$category”';
  }

  @override
  String mcpChangeMarkPrivate(String name) {
    return '将“$name”标记为私密';
  }

  @override
  String mcpChangeBrowserRename(String oldName, String newName) {
    return '将浏览器“$oldName”重命名为“$newName”';
  }

  @override
  String mcpChangeInsightDismiss(String title) {
    return '忽略洞察“$title”';
  }

  @override
  String get mcpChangeFocusShortBreak => '开始短休息';

  @override
  String get mcpChangeFocusLongBreak => '开始长休息';

  @override
  String get mcpUndoStaleValue => '此后已被更改，因此未撤销任何内容。';

  @override
  String get mcpScopeManual => '手动时间记录';

  @override
  String get mcpScopeManualDescription => '你为自己记录的时间输入的标签。默认关闭。';

  @override
  String get mcpScopeDevices => '其他设备';

  @override
  String get mcpScopeDevicesDescription => '你的其他电脑通过设备同步共享的使用情况。默认关闭。';

  @override
  String get mcpCompactToolsTitle => '精简工具列表';

  @override
  String get mcpCompactToolsDescription =>
      '向助手显示简短的工具分组列表，而不是全部工具，可大幅节省上下文。助手会自行查找所需工具。如果助手找不到工具，请关闭此项。';

  @override
  String mcpRevokeConfirmTitle(String client) {
    return '移除 $client？';
  }

  @override
  String mcpRevokeConfirmBody(String client) {
    return '$client 将立即失去访问权限，其令牌也将失效。';
  }

  @override
  String mcpNewTokenConfirmTitle(String client) {
    return '为 $client 创建新令牌？';
  }

  @override
  String mcpNewTokenConfirmBody(String client) {
    return '当前令牌将立即失效，您需要把新令牌提供给 $client。';
  }

  @override
  String mcpApprovalCountdown(int seconds) {
    return '$seconds 秒后过期';
  }

  @override
  String mcpApprovalQueue(int current, int total) {
    return '请求 $current/$total';
  }

  @override
  String get mcpApprovalSessionNote => '“允许 30 分钟”仅适用于该助手的此类更改。';

  @override
  String get mcpApprovalCareful => '这会改变限额、拦截、追踪或隐私的工作方式，请仔细检查。';

  @override
  String get mcpToolOffByDefault => '默认关闭，因为它会改变限额、追踪或隐私的工作方式。';

  @override
  String get mcpToolNeedsScope => '上方对应的数据访问关闭时不可用。';

  @override
  String get mcpToolsSearch => '搜索工具';

  @override
  String get mcpToolsNoMatch => '没有匹配的工具。';

  @override
  String get mcpPortInvalid => '请输入 1024 到 65535 之间的端口。';

  @override
  String get mcpPortChangeNote => '更改端口会使助手断开连接，之后请更新它们的连接设置。';

  @override
  String get mcpShowMore => '显示更多';

  @override
  String get mcpShowFewer => '显示更少';

  @override
  String get mcpChangesDescription => '更改可在此处撤销，有效期 7 天。';

  @override
  String get mcpCatOverview => '概览与报告';

  @override
  String get mcpCatApps => '应用';

  @override
  String get mcpCatWebsites => '网站与浏览器';

  @override
  String get mcpCatLimits => '限额与提醒';

  @override
  String get mcpCatFocus => '专注计时器';

  @override
  String get mcpCatOrganize => '类别与名称';

  @override
  String get mcpCatPrivacy => '隐私';

  @override
  String get mcpCatInsights => '洞察';

  @override
  String get mcpCatTimeLog => '手动时间记录';

  @override
  String get mcpCatDevices => '其他设备';

  @override
  String get mcpCatTracking => '追踪';

  @override
  String get mcpConnectTokenHint =>
      '选择一个助手，其令牌会填入下方，可直接复制。在此更新之前创建的助手需要先生成新令牌。';

  @override
  String get mcpShowToken => '显示令牌';

  @override
  String get mcpConnectChoose => '要填入的助手';

  @override
  String get mcpConnectPlaceholder => '占位符（无令牌）';

  @override
  String get aiButtonLabel => '助手';

  @override
  String get aiButtonTooltip => '打开 AI 助手';

  @override
  String get aiPageTitle => '助手';

  @override
  String get aiNewChat => '新对话';

  @override
  String get aiHistory => '对话';

  @override
  String get aiSettingsButton => 'AI 设置';

  @override
  String get aiChangeModel => '更换模型';

  @override
  String get aiGreeting => '想看看什么？';

  @override
  String get aiGreetingSub => '询问你的屏幕使用时间。助手会读取你的使用情况，只有在你批准后才会更改限额和设置。';

  @override
  String get aiStarterWeekTitle => '我这周过得怎么样？';

  @override
  String get aiStarterWeekArea => '概览';

  @override
  String get aiStarterWeekPrompt => '简要回顾一下我这周的屏幕使用时间：总时长、使用最多的应用和网站，以及与上周的对比。';

  @override
  String get aiStarterDistractTitle => '什么最让我分心？';

  @override
  String get aiStarterDistractArea => '应用和网站';

  @override
  String get aiStarterDistractPrompt =>
      '哪些应用和网站占用了我最多的时间却没什么成效？请给出数据，并指出规律，比如一天中的时段。';

  @override
  String get aiStarterLimitsTitle => '建议合理的限额';

  @override
  String get aiStarterLimitsArea => '限额';

  @override
  String get aiStarterLimitsPrompt =>
      '查看我最近的使用情况，为我花时间最多的应用和网站建议合理的每日限额。逐个说明理由，并在设置任何内容之前先问我。';

  @override
  String get aiStarterFocusTitle => '规划专注时间';

  @override
  String get aiStarterFocusArea => '专注';

  @override
  String get aiStarterFocusPrompt => '根据我通常最活跃的时间和让我分心的事情，为明天建议一个专注日程。';

  @override
  String get aiComposerHint => '询问你的屏幕使用时间…';

  @override
  String get aiSend => '发送';

  @override
  String get aiStop => '停止';

  @override
  String aiPrivacyRemote(String provider) {
    return '回答来自 $provider。助手读取的屏幕使用数据会发送给它。';
  }

  @override
  String get aiPrivacyLocal => '在这台电脑上运行。不会通过互联网发送任何内容。';

  @override
  String get aiSetupTitle => '连接模型';

  @override
  String get aiSetupBody => '添加你自己的 API 密钥，或使用在这台电脑上运行的模型。在你操作之前不会发送任何内容。';

  @override
  String get aiSetupAdd => '添加服务商';

  @override
  String get aiSetupLocal => '使用本地模型';

  @override
  String get aiSetupLocalMissing =>
      '在 localhost:11434 未找到本地模型服务器。请启动 Ollama，或手动添加服务商。';

  @override
  String aiSetupLocalFound(int count) {
    return '已找到 Ollama，共 $count 个模型。';
  }

  @override
  String get aiNoModelTitle => '选择模型';

  @override
  String get aiNoModelBody => '此服务商尚未选择模型。请打开 AI 设置，获取或添加模型。';

  @override
  String aiConsentTitle(String provider) {
    return '将你的数据发送给 $provider？';
  }

  @override
  String aiConsentBody(String provider) {
    return '为了回答，助手会把读取到的内容（例如应用和网站名称以及使用时长）发送给 $provider。私密和隐藏的项目绝不会包含在内。你可以在 AI 设置中决定它能读取什么。';
  }

  @override
  String get aiConsentAllow => '允许';

  @override
  String get aiConsentReview => '查看它能读取的内容';

  @override
  String aiSteps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个步骤',
    );
    return '$_temp0';
  }

  @override
  String get aiStepDenied => '已拒绝';

  @override
  String get aiStepFailed => '失败';

  @override
  String aiStepRunning(String tool) {
    return '正在运行 $tool…';
  }

  @override
  String get aiThinking => '思考中…';

  @override
  String get aiCopy => '复制';

  @override
  String get aiCopied => '已复制';

  @override
  String get aiRegenerate => '重试';

  @override
  String get aiEditMessage => '编辑';

  @override
  String get aiEditSend => '重新发送';

  @override
  String get aiCancel => '取消';

  @override
  String get aiCutOff => '此回答被中断。';

  @override
  String get aiStoppedNote => '已停止。';

  @override
  String get aiChangesNotUndone => '助手已经做出的更改不会被撤销。你可以在 AI 设置中撤销它们。';

  @override
  String get aiRetry => '重试';

  @override
  String aiRetrying(int seconds) {
    return '$seconds 秒后重试…';
  }

  @override
  String get aiToolsUnsupported => '此模型无法使用工具，所以只能聊天，无法读取你的数据。如需读取，请选择其他模型。';

  @override
  String get aiErrAuth => '密钥被拒绝。请在 AI 设置中检查 API 密钥。';

  @override
  String get aiErrRate => '请求过多或额度已用完。请稍后再试。';

  @override
  String get aiErrNotFound => '未找到该地址或模型。请在 AI 设置中检查。';

  @override
  String get aiErrContext => '此对话对模型来说太长了。请开始新的对话。';

  @override
  String aiErrBad(String detail) {
    return '服务商拒绝了请求：$detail';
  }

  @override
  String get aiErrServer => '服务商出现问题。请稍后再试。';

  @override
  String get aiErrNetwork => '无法连接到服务商。请检查网络连接和地址。';

  @override
  String get aiErrMalformed => '服务商返回了无法读取的回答。';

  @override
  String get aiErrFiltered => '模型拒绝回答此问题。';

  @override
  String get aiApprovalTitle => '助手想要做出更改';

  @override
  String get aiHistoryEmpty => '还没有保存的对话。';

  @override
  String get aiHistoryOff => '对话未被保存。你可以在 AI 设置中开启。';

  @override
  String get aiHistorySearch => '搜索对话';

  @override
  String get aiHistoryRename => '重命名';

  @override
  String get aiHistoryDelete => '删除';

  @override
  String get aiDeleteChatTitle => '删除此对话？';

  @override
  String get aiDeleteChatBody => '它将从此设备中移除，且无法恢复。';

  @override
  String get aiUntitledChat => '新对话';

  @override
  String get aiSettingsTitle => 'AI 设置';

  @override
  String get aiSettingsBack => '返回对话';

  @override
  String get aiTabProviders => '服务商';

  @override
  String get aiTabAssistant => '助手';

  @override
  String get aiTabAccess => '数据访问';

  @override
  String get aiTabTools => '工具';

  @override
  String get aiTabMcp => 'MCP 服务器';

  @override
  String get aiProvidersIntro => '在任何服务商使用你自己的账户。密钥保存在此设备上。';

  @override
  String get aiProvidersEmpty => '还没有服务商。';

  @override
  String get aiAddProvider => '添加服务商';

  @override
  String get aiEditProvider => '编辑';

  @override
  String get aiProviderPreset => '服务商';

  @override
  String get aiProviderName => '名称';

  @override
  String get aiProviderType => 'API 类型';

  @override
  String get aiTypeOpenai => '兼容 OpenAI';

  @override
  String get aiTypeAnthropic => 'Anthropic';

  @override
  String get aiTypeGoogle => 'Google Gemini';

  @override
  String get aiProviderUrl => '地址';

  @override
  String get aiProviderUrlInvalid => '请输入完整地址，例如 https://api.example.com/v1';

  @override
  String aiProviderFinalUrl(String url) {
    return '请求将发送到：$url';
  }

  @override
  String get aiProviderPlainHttp => '此地址未加密。仅用于这台电脑上的程序或你信任的网络。';

  @override
  String get aiProviderKey => 'API 密钥';

  @override
  String get aiProviderKeySaved => '已保存密钥。输入新密钥即可替换。';

  @override
  String get aiProviderKeyNone => '此服务商不需要密钥。';

  @override
  String get aiProviderGetKey => '获取密钥';

  @override
  String get aiProviderKeyChangedNote => '更改地址会删除已保存的密钥，因此它绝不会被发送到其他主机。';

  @override
  String get aiProviderKeyFailed => '这台电脑无法安全地保存密钥，因此没有保存任何内容。';

  @override
  String get aiProviderTest => '测试连接';

  @override
  String get aiProviderTestOk => '已连接。';

  @override
  String get aiProviderFetchModels => '获取模型';

  @override
  String aiProviderFetched(int count) {
    return '找到 $count 个模型。';
  }

  @override
  String get aiProviderModels => '对话中的模型';

  @override
  String get aiProviderModelsHint => '勾选你想在对话中选择的模型。';

  @override
  String get aiProviderNoModelList => '此服务没有列出其模型。请在下方按名称添加。';

  @override
  String get aiProviderAddModel => '按名称添加模型';

  @override
  String get aiProviderAddModelHint => '模型名称';

  @override
  String get aiProviderDefault => '默认';

  @override
  String get aiProviderLocalBadge => '在这台电脑上';

  @override
  String get aiProviderSave => '保存';

  @override
  String get aiProviderRemove => '移除服务商';

  @override
  String aiProviderRemoveConfirm(String name) {
    return '移除 $name？其已保存的密钥将被删除。';
  }

  @override
  String get aiProviderNameRequired => '请为服务商命名。';

  @override
  String get aiAllowWritesTitle => '允许更改';

  @override
  String get aiAllowWritesDesc => '允许助手更改限额和设置。每项更改仍需要你的批准。';

  @override
  String get aiSaveHistoryTitle => '在此设备上保存对话';

  @override
  String get aiSaveHistoryDesc => '保留对话以便再次打开。关闭后不会保存任何内容。';

  @override
  String get aiMaxStepsTitle => '每次回答的步骤数';

  @override
  String get aiMaxStepsDesc => '助手针对一个问题最多可以调用多少次工具。';

  @override
  String get aiInstructionsTitle => '你的指令';

  @override
  String get aiInstructionsDesc => '会添加到每个对话中，例如你希望回答的写法。';

  @override
  String get aiInstructionsHint => '例如：回答简短，用分钟而不是秒。';

  @override
  String get aiCompactTitle => '精简工具列表';

  @override
  String get aiCompactDesc => '只发送简短的工具列表，其余由助手自行查找。可大幅减少令牌用量。';

  @override
  String get aiClearChats => '删除所有对话';

  @override
  String get aiClearChatsConfirm => '删除所有已保存的对话？此操作无法撤销。';

  @override
  String get aiClearChatsDone => '已删除所有对话。';

  @override
  String get aiAccessIntro => '助手可以读取的内容。这与其他应用通过 MCP 服务器可以读取的内容是分开的。';

  @override
  String get aiConsentedTitle => '已允许接收数据的服务商';

  @override
  String get aiConsentedNone => '暂无。';

  @override
  String get aiConsentRevoke => '重新询问';

  @override
  String get aiToolsIntro => '可以关闭单个工具，或让更改始终先询问。需谨慎的工具默认关闭。';

  @override
  String get aiToolsNone => '这里没有可用的工具。';

  @override
  String get aiWebReadOnly => '在浏览器扩展中，助手可以读取网站使用时间，但不能更改任何内容。';

  @override
  String get aiCardTitle => 'AI 助手';

  @override
  String get aiCardDescription => '使用你自己的 API 密钥与模型聊聊你的屏幕使用时间，并让其他应用通过 MCP 连接。';

  @override
  String get aiCardOpen => '打开 AI 设置';

  @override
  String aiCardStatusProvider(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已设置 $count 个服务商',
    );
    return '$_temp0';
  }

  @override
  String get aiCardStatusNone => '尚未设置服务商';

  @override
  String get aiEffortLabel => '推理';

  @override
  String get aiEffortAuto => '自动';

  @override
  String get aiEffortOff => '关闭';

  @override
  String get aiEffortLow => '低';

  @override
  String get aiEffortMedium => '中';

  @override
  String get aiEffortHigh => '高';

  @override
  String get aiEffortHint => '模型在回答前思考的程度。越高越慢，也越耗费令牌。并非所有模型都支持。';

  @override
  String get aiProfileTitle => '关于你';

  @override
  String get aiProfileDesc => '会在每次对话中分享给助手，让它按你的习惯称呼和回答。';

  @override
  String get aiProfileNameHint => '它应该怎么称呼你？';

  @override
  String get aiProfileAboutHint => '它需要了解的内容：你的目标、日程、想减少的事情。';

  @override
  String get aiMemoryTitle => '记忆';

  @override
  String get aiMemoryDesc => '助手在每次对话中记住的简短笔记。它们保存在此设备上，并随每条消息发送给你的服务商。';

  @override
  String get aiMemoryEnableTitle => '使用记忆';

  @override
  String get aiMemoryAdd => '添加笔记';

  @override
  String get aiMemoryHint => '例如：我 9 点到 12 点学习，这段时间不要建议限额。';

  @override
  String get aiMemoryEmpty => '还没有笔记。';

  @override
  String get aiMemoryRemove => '移除';

  @override
  String get aiMemoryFull => '记忆已满。请移除一条笔记再添加。';

  @override
  String get aiAutoCompactTitle => '总结较长的对话';

  @override
  String get aiAutoCompactDesc => '对话变长时，较早的消息会被简短摘要取代，以便继续聊下去。完整对话仍显示在屏幕上。';

  @override
  String get aiCompacting => '正在总结之前的对话…';

  @override
  String get aiRemember => '记住这个';

  @override
  String get aiRemembered => '已保存到记忆';

  @override
  String get aiConnectLink => '使用 Claude、ChatGPT 或其他应用';

  @override
  String get aiConnectTitle => '在 Scolect 中使用你自己的 AI 应用';

  @override
  String get aiConnectIntro =>
      '已经在用 Claude、ChatGPT 或 Cursor 这样的 AI 应用？你可以让它查看你的屏幕使用时间，在那边直接提问。大约只需一分钟。';

  @override
  String get aiConnectStep1Title => '允许这台电脑上的其他应用';

  @override
  String get aiConnectStep1Body =>
      '这只会在本机打开一个本地连接，因此只有你设置的应用才能向 Scolect 请求你的使用数据。Scolect 本身不会向互联网发送任何内容；你连接的应用可能会把它读取到的内容发送给其自己的 AI 服务商。你可以随时关闭此功能。';

  @override
  String get aiConnectStep2Title => '选择你的应用并复制设置';

  @override
  String get aiConnectStep2Body => '从列表中选择你的应用。Scolect 会准确显示要复制什么、粘贴到哪里。';

  @override
  String get aiConnectStep3Title => '粘贴并重启你的应用';

  @override
  String get aiConnectStep3Body => '然后问它类似“我这周在 YouTube 上花了多少时间？”的问题。';

  @override
  String get aiConnectStep4Title => '一切由你掌控';

  @override
  String get aiConnectStep4Body =>
      '应用只能读取你允许的内容，而且在做出任何更改之前 Scolect 都会先征求你的同意。';

  @override
  String get aiConnectOn => '其他应用可以连接';

  @override
  String get aiConnectOff => '其他应用无法连接';

  @override
  String get aiConnectOpenSetup => '选择我的应用并复制设置';

  @override
  String get aiConnectClose => '关闭';

  @override
  String get aiSetupConnectChip => '连接模型';

  @override
  String get aiToolHelp => '查阅了帮助指南';

  @override
  String get aiToolRemember => '已将一条笔记保存到记忆';

  @override
  String get aiToolForget => '已从记忆中移除一条笔记';

  @override
  String get aiCodeCopy => '复制代码';

  @override
  String get aiPrivateChat => '私密聊天（不保存）';

  @override
  String get aiPrivateBanner => '私密聊天：此对话不会被保存。';

  @override
  String get aiMoreMenu => '更多';

  @override
  String get aiCopyChat => '将聊天复制为 Markdown';

  @override
  String get aiChatCopied => '聊天已复制';

  @override
  String get aiWhatIsSent => '发送的内容';

  @override
  String get aiSentTitle => '模型收到的内容';

  @override
  String get aiSentBody =>
      '每发送一条消息，你选择的提供商会收到下面的指令、到目前为止的对话以及所用工具的结果。其他内容都不会离开你的电脑。';

  @override
  String get aiSentNothing => '先发送一条消息，即可查看发送的内容。';

  @override
  String aiSentTools(int count) {
    return '提供的工具（$count）';
  }

  @override
  String get aiSentSystem => '指令';

  @override
  String aiTokensUsed(String amount) {
    return '此聊天已使用 $amount 个令牌';
  }

  @override
  String get aiAutoDeleteTitle => '删除旧聊天';

  @override
  String get aiAutoDeleteDesc => '早于此时间的已保存聊天会被自动删除。已置顶的聊天会保留。';

  @override
  String get aiAutoDeleteNever => '从不';

  @override
  String aiAutoDeleteDays(int count) {
    return '$count 天后';
  }

  @override
  String get aiWizardStart => '按向导设置';

  @override
  String aiWizardStep(int step, int total) {
    return '第 $step 步，共 $total 步';
  }

  @override
  String get aiWizardPickTitle => '你想使用哪个模型？';

  @override
  String get aiWizardPickBody => '助手需要一个模型来思考。选择一个即可，之后可随时更改。';

  @override
  String get aiWizardLocalName => '在这台电脑上';

  @override
  String get aiWizardLocalDesc => '通过 Ollama 在你的电脑上运行。私密，无需账号和密钥。';

  @override
  String get aiWizardCloudDesc => '使用公司的云服务。需要账号和密钥，可能收费。';

  @override
  String get aiWizardOther => '其他…';

  @override
  String aiWizardKeyTitle(String name) {
    return '添加你的 $name 密钥';
  }

  @override
  String aiWizardKeyBody(String name) {
    return '密钥就像一个密码，让 Scolect 代你与 $name 通信。请在其网站创建后粘贴到这里。';
  }

  @override
  String aiWizardGetKey(String name) {
    return '打开 $name 的密钥页面';
  }

  @override
  String get aiWizardKeyHint => '在此粘贴密钥';

  @override
  String get aiWizardKeyStays => '密钥会安全保存在这台电脑上，只会发送给这家公司。';

  @override
  String get aiWizardLocalBody =>
      '请先安装并启动 Ollama，然后点击“下一步”。Scolect 会在这台电脑上查找它。';

  @override
  String get aiWizardNext => '下一步';

  @override
  String get aiWizardBack => '返回';

  @override
  String get aiWizardModelsTitle => '选择模型';

  @override
  String get aiWizardModelsBody => '勾选一个或多个，可在聊天中切换。';

  @override
  String aiWizardPrivacy(String name) {
    return '当你提问时，所需数据（如应用名称和时间）会发送给 $name。你可以在助手设置中限制它能读取的内容。';
  }

  @override
  String get aiWizardFinish => '开始聊天';

  @override
  String get aiWizardNoModels => '已连接，但没有列出模型。请关闭此窗口，在设置中手动添加。';

  @override
  String get aiWizardKeyMissing => '请先粘贴密钥。';

  @override
  String get aiHistoryPin => '置顶';

  @override
  String get aiHistoryUnpin => '取消置顶';

  @override
  String get aiDisclaimerTitle => '使用你自己的 AI 模型';

  @override
  String get aiDisclaimerBody =>
      'Scolect 是开源软件，不提供 AI 模型或推理服务。要使用助手，请连接你自己的服务商和 API 密钥。你使用的一切都会发送给你选择的服务商，包括你的消息、个人资料、记忆和工具结果。我们不会收集你的数据，数据保留在你的设备上，但服务商会收到回答所需的信息。';

  @override
  String get aiDisclaimerDismiss => '知道了';

  @override
  String get aiAgentTitle => '助手角色';

  @override
  String get aiAgentDesc => '给助手起个名字，并选择它的说话方式和行为风格。';

  @override
  String get aiAgentNameHint => '它应该叫什么名字？';

  @override
  String get aiPersonaLabel => '性格';

  @override
  String get aiPersonaBalanced => '均衡';

  @override
  String get aiPersonaFriendly => '友善';

  @override
  String get aiPersonaConcise => '简洁';

  @override
  String get aiPersonaCoach => '教练';

  @override
  String get aiPersonaDirect => '直接';

  @override
  String get aiPersonaCustomHint => '描述你希望它如何说话和行事。例如：有耐心、用词简单、一次只问一个问题。';

  @override
  String get aiDisplayTitle => '聊天显示';

  @override
  String get aiShowToolsTitle => '显示工具调用';

  @override
  String get aiShowToolsDesc => '显示助手执行的步骤，包括使用了哪些工具。';

  @override
  String get aiShowThinkingTitle => '显示进度';

  @override
  String get aiShowThinkingDesc => '在助手回答时显示思考、重试和运行工具的状态。';

  @override
  String get aiShowTokensTitle => '显示 token 数量';

  @override
  String get aiShowTokensDesc => '显示此聊天已使用的 token 数量。';

  @override
  String get aiShowStartersTitle => '在新聊天中显示建议';

  @override
  String get aiShowStartersDesc => '聊天为空时显示示例问题。';

  @override
  String get aiShowFollowUpsTitle => '显示后续问题';

  @override
  String get aiShowFollowUpsDesc => '在回答下方显示建议的下一个问题。';

  @override
  String get aiContextTitle => '上下文上限';

  @override
  String get aiContextDesc => '模型一次能容纳多少对话内容。“自动”会使用模型的已知上限。';

  @override
  String get aiContextAuto => '自动';

  @override
  String get countBackgroundAudioTitle => '统计在其他标签页播放声音的网站';

  @override
  String get countBackgroundAudioDescription =>
      '同时统计你没有查看的标签页中正在播放音频或视频的网站的时间，例如工作时听的音乐或视频。默认关闭。';

  @override
  String get guardianSectionTitle => '家长控制';

  @override
  String get guardianStatusOff => '已关闭';

  @override
  String get guardianStatusLocked => '已开启，已锁定';

  @override
  String get guardianStatusUnlocked => '已开启，已解锁';

  @override
  String get guardianIntro =>
      '用监护人 PIN 锁定限额、拦截和跟踪。没有 PIN，任何人都无法提高或取消限额、隐藏使用记录、恢复备份，或让助手更改设置。';

  @override
  String get guardianAdminNote =>
      '此功能仅在标准（非管理员）账户上有效。拥有管理员权限的人仍可退出或删除 Scolect;相关尝试会记录在下方日志中。';

  @override
  String get guardianEnableTitle => '开启家长控制';

  @override
  String get guardianEnableDescription => '设置一个 PIN，并将恢复码放在孩子看不到的地方。';

  @override
  String get guardianEnableAction => '设置';

  @override
  String get guardianDisableTitle => '关闭家长控制';

  @override
  String get guardianDisableDescription => '移除 PIN 并解锁所有设置。';

  @override
  String get guardianDisableAction => '关闭';

  @override
  String get guardianUnlockTitle => '解锁设置';

  @override
  String get guardianUnlockDescription => '更改限额、拦截、跟踪和助手时需要。';

  @override
  String get guardianUnlockAction => '解锁';

  @override
  String get guardianLockNow => '立即锁定';

  @override
  String get guardianLockedTitle => '需要监护人 PIN';

  @override
  String get guardianLockedDescription => '家长控制已开启。请输入监护人 PIN 以继续。';

  @override
  String get guardianPinPlaceholder => '监护人 PIN';

  @override
  String get guardianPinWrong => 'PIN 错误。';

  @override
  String guardianPinLockedOut(int minutes) {
    return '尝试次数过多。请在 $minutes 分钟后重试。';
  }

  @override
  String get guardianForgotPin => '忘记 PIN？';

  @override
  String get guardianNewPinPlaceholder => '新 PIN（至少 4 个字符）';

  @override
  String get guardianConfirmPinPlaceholder => '再次输入 PIN';

  @override
  String get guardianPinTooShort => '请至少使用 4 个字符。';

  @override
  String get guardianPinMismatch => '两次输入的 PIN 不一致。';

  @override
  String get guardianChangePinTitle => '更改 PIN';

  @override
  String get guardianChangePinDescription => '需要当前 PIN。';

  @override
  String get guardianCurrentPinPlaceholder => '当前 PIN';

  @override
  String get guardianRecoveryTitle => '保存您的恢复码';

  @override
  String get guardianRecoveryDescription =>
      '忘记 PIN 时可用此码重置。它只显示一次。如果 PIN 和恢复码都丢失，只能重置 Scolect 的数据。';

  @override
  String get guardianRecoverySaved => '我已保存恢复码';

  @override
  String get guardianRecoveryEnterCode => '恢复码';

  @override
  String get guardianRecoveryAction => '重置 PIN';

  @override
  String get guardianRecoveryWrong => '恢复码不正确。';

  @override
  String get guardianDoneAction => '完成';

  @override
  String get guardianBlockingNote => '拦截已设为严格模式，限额将被强制执行，而不仅仅是提醒。';

  @override
  String get guardianDowntimeTitle => '停用时间';

  @override
  String get guardianDowntimeDescription => '在下列时段内拦截除允许应用外的所有应用，例如夜间或上课时间。';

  @override
  String get guardianDowntimeAddWindow => '添加时段';

  @override
  String get guardianDowntimeEditWindow => '编辑时段';

  @override
  String get guardianDowntimeName => '名称';

  @override
  String get guardianDowntimeDays => '日期';

  @override
  String get guardianDowntimeFrom => '从';

  @override
  String get guardianDowntimeTo => '到';

  @override
  String get guardianDowntimeNoWindows => '尚无停用时段。';

  @override
  String get guardianDowntimeNameDefault => '停用时间';

  @override
  String get guardianAllowedAppsTitle => '始终允许的应用';

  @override
  String get guardianAllowedAppsDescription =>
      '停用时间内仍可使用的应用名称或 ID，用逗号分隔。Finder、Explorer 和 Scolect 始终允许。';

  @override
  String get guardianSave => '保存';

  @override
  String get guardianDelete => '删除';

  @override
  String get guardianDayMon => '周一';

  @override
  String get guardianDayTue => '周二';

  @override
  String get guardianDayWed => '周三';

  @override
  String get guardianDayThu => '周四';

  @override
  String get guardianDayFri => '周五';

  @override
  String get guardianDaySat => '周六';

  @override
  String get guardianDaySun => '周日';

  @override
  String get guardianRequestsTitle => '延时请求';

  @override
  String get guardianRequestsEmpty => '没有待处理的请求。';

  @override
  String guardianRequestWants(String app) {
    return '$app 请求更多时间。';
  }

  @override
  String get guardianGrant15 => '15 分钟';

  @override
  String get guardianGrant60 => '1 小时';

  @override
  String get guardianGrantToday => '今天剩余时间';

  @override
  String get guardianDeny => '拒绝';

  @override
  String get guardianRequestSent => '已向监护人请求更多时间。';

  @override
  String get guardianLogTitle => '活动日志';

  @override
  String get guardianLogDescription => '更改已锁定设置的尝试及其他事件，最新的排在前面。';

  @override
  String get guardianLogEmpty => '暂无记录。';

  @override
  String get guardianLogClear => '清除日志';

  @override
  String get guardianLogWrongPin => '输入了错误的 PIN';

  @override
  String guardianLogBlocked(String what) {
    return '已阻止更改：$what';
  }

  @override
  String guardianLogClockBack(String amount) {
    return '时钟被回拨了 $amount';
  }

  @override
  String get guardianLogPolicyEdited => '已锁定的设置在应用外被修改，现已恢复';

  @override
  String guardianLogGap(String amount) {
    return 'Scolect 有 $amount 未运行';
  }

  @override
  String get guardianLogPinChanged => 'PIN 已更改';

  @override
  String get guardianLogEnabled => '家长控制已开启';

  @override
  String get guardianLogDisabled => '家长控制已关闭';

  @override
  String get guardianLogRecovered => '已使用恢复码重置 PIN';

  @override
  String guardianLogOverride(String what) {
    return '已批准额外时间：$what';
  }

  @override
  String get guardianClockTitle => '时钟校正';

  @override
  String get guardianClockDescription =>
      'Scolect 发现系统时钟被回拨，仍从原来的时间继续计时。修正确实错误的时钟后，请重置。';

  @override
  String get guardianClockReset => '重置';

  @override
  String get guardianSessionTitle => '保持解锁时长';

  @override
  String get guardianSessionDescription => '输入 PIN 后设置保持解锁的时间。';

  @override
  String get guardianExitTitle => '退出 Scolect？';

  @override
  String get guardianExitDescription => '家长控制已开启。退出后限额和拦截将停止;请输入监护人 PIN 以继续。';

  @override
  String get guardianAssistantLocked => '家长控制已开启，助手可以读取您的使用情况，但不能做任何更改。';

  @override
  String get guardianLogQuit => 'Scolect 已从托盘菜单退出';

  @override
  String guardianUnlockedRetry(int minutes) {
    return '已解锁 $minutes 分钟。请重新进行更改。';
  }

  @override
  String get guardianAskMoreTimeTitle => '请求更多时间';

  @override
  String get guardianAskMoreTimeDescription =>
      '为刚被拦截的应用发送请求。监护人可使用 PIN 批准额外时间。';

  @override
  String get guardianAskMoreTimeAction => '请求';

  @override
  String get guardianAskMoreTimeNone => '最近没有拦截任何内容。';

  @override
  String guardianLogClockRestored(String amount) {
    return '时钟已调回正确时间（$amount）';
  }

  @override
  String guardianLogBlockedSync(String what) {
    return '某个浏览器扩展试图放宽限额：$what';
  }

  @override
  String get trayClickTitle => '单击';

  @override
  String get trayClickDescription => '左键单击托盘图标时执行的操作。';

  @override
  String get trayClickQuickView => '显示快速视图';

  @override
  String get trayClickOpenApp => '打开 Scolect';

  @override
  String get traySectionTitle => '托盘图标';

  @override
  String get trayPopupTitle => '快速视图弹窗';

  @override
  String get trayPopupDescription => '从托盘图标打开的今日简要摘要。';

  @override
  String get trayDoubleClickTitle => '双击';

  @override
  String get trayDoubleClickDescription => '快速左键单击两次时执行的操作。';

  @override
  String get trayActionMenu => '显示菜单';

  @override
  String get trayActionNone => '不执行任何操作';

  @override
  String get trayOptions => '选项';

  @override
  String get trayRightClickTitle => '右键单击';

  @override
  String get trayRightClickDescription => '菜单或快速视图会保留在某一种单击上，以便随时退出。';

  @override
  String get mcpToolGetTraySettings => '托盘图标设置';

  @override
  String get mcpToolSetTraySettings => '更改托盘图标设置';

  @override
  String mcpChangeTraySettings(String details) {
    return '更改托盘图标设置：$details';
  }

  @override
  String trayUpdateTo(String version) {
    return '更新到 $version';
  }

  @override
  String get mcpUxTitle => '向你的 AI 应用询问屏幕使用时间';

  @override
  String get mcpUxIntro =>
      '连接 Claude、Codex 或 Cursor 等应用，然后问它“我这周在 YouTube 上花了多少时间？”';

  @override
  String get mcpUxEnableDescription =>
      '只有你在本机设置过的应用才能连接。Scolect 不会通过互联网发送任何内容，但已连接的应用可能会把读取的内容分享给它的 AI 公司。';

  @override
  String get mcpUxOn => '已开启。使用 AI 应用时请保持 Scolect 运行。';

  @override
  String get mcpUxOff => '已关闭。任何应用都无法读取数据。';

  @override
  String get mcpUxStartFailed => 'Scolect 无法启动连接，可能被其他程序占用。';

  @override
  String get mcpUxFix => '修复';

  @override
  String get mcpUxConnectTitle => '1. 连接你的 AI 应用';

  @override
  String get mcpUxConnectHint => '选择你使用的应用，Scolect 会一步步引导你。';

  @override
  String get mcpUxOtherApp => '其他应用';

  @override
  String get mcpUxAppNameHint => '应用名称，例如 Cursor';

  @override
  String get mcpUxNotUsedYet => '尚未连接';

  @override
  String get mcpUxSetup => '设置步骤';

  @override
  String get mcpUxRemove => '移除';

  @override
  String get mcpUxSeeTitle => '2. 选择它能看到什么';

  @override
  String get mcpUxAppsHint => '你使用哪些应用以及使用时长。';

  @override
  String get mcpUxWebsitesHint => '你访问哪些网站以及停留时长。';

  @override
  String get mcpUxFocusHint => '你的专注计时记录。';

  @override
  String get mcpUxLimitsHint => '你设置的每日限额。';

  @override
  String get mcpUxMorePrivate => '更私密的信息。默认关闭，需你手动开启。';

  @override
  String get mcpUxChangeTitle => '3. 它能修改设置吗？';

  @override
  String get mcpUxViewOnly => '不能，只能查看';

  @override
  String get mcpUxViewOnlyHint => '可以回答问题，但不能做任何修改。';

  @override
  String get mcpUxAskFirst => '可以，但先问我';

  @override
  String get mcpUxAskFirstHint =>
      '可以设置限额、整理分类或控制专注计时器。修改需在 Scolect 中批准，且大多可以撤销。';

  @override
  String get mcpUxAdvanced => '高级设置';

  @override
  String get mcpUxAdvancedHint => '日常使用无需更改。';

  @override
  String get mcpUxManual => '手动设置';

  @override
  String mcpUxDialogTitle(String app) {
    return '连接 $app';
  }

  @override
  String get mcpUxDesktop1 => '保存 Scolect 扩展。';

  @override
  String get mcpUxSaveAddon => '保存扩展';

  @override
  String get mcpUxDesktop2 => '打开保存的文件，Claude Desktop 会提示安装。';

  @override
  String get mcpUxDesktop3 => '当它要求输入 Scolect 令牌时，粘贴你的访问码。';

  @override
  String mcpUxDesktopPort(String port) {
    return '端口请填写 $port。';
  }

  @override
  String get mcpUxCopyCode => '复制访问码';

  @override
  String get mcpUxTerm1 => '复制设置命令。';

  @override
  String get mcpUxCopyCommand => '复制命令';

  @override
  String get mcpUxTerm2 => '打开终端，粘贴后按回车。';

  @override
  String get mcpUxCopyStep => '复制设置内容。';

  @override
  String get mcpUxCopySettings => '复制设置';

  @override
  String get mcpUxCodex2 => '将第一部分添加到用户主目录下的 .codex/config.toml 文件，并在终端运行最后一行。';

  @override
  String get mcpUxOther2 => '在你的应用中找到 MCP 服务器设置，添加服务器并粘贴。';

  @override
  String mcpUxRestart(String app) {
    return '关闭 $app 后重新打开。';
  }

  @override
  String get mcpUxTry => '然后问它：“我今天的屏幕使用时间是多少？”';

  @override
  String get mcpUxPrivate => '访问码相当于密码，请勿分享。';

  @override
  String get mcpUxShowDetails => '查看复制内容';

  @override
  String get mcpUxWaiting => '正在等待你的应用连接…';

  @override
  String get mcpUxSuccess => '已连接！Scolect 收到了你的应用的请求。';

  @override
  String get mcpUxNewCode => '生成新访问码';

  @override
  String get exportIncludePrivateTitle => '包含私密应用和网站';

  @override
  String get exportIncludePrivateOffDescription => '私密项目不会出现在列表和总计中。';

  @override
  String get exportIncludePrivateWarning => '该文件没有密码保护。任何打开它的人都能看到你的私密项目。';

  @override
  String get exportIncludePrivateSetupHint => '请在设置中设置隐私模式密码，以便包含私密项目。';

  @override
  String get exportPrivateOnlyNote => '你正在查看私密项目，因此该文件只包含这些项目。';
}
