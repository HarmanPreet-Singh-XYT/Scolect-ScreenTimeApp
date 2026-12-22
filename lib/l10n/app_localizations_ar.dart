// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appWindowTitle => 'Scolect - تتبع وقت الشاشة واستخدام التطبيقات';

  @override
  String get appName => 'Scolect';

  @override
  String get appTitle => 'وقت شاشة منتج';

  @override
  String get sidebarTitle => 'وقت الشاشة';

  @override
  String get sidebarSubtitle => 'مفتوح المصدر';

  @override
  String get startupDataStoreWarningTitle =>
      'تعذر تحميل بيانات الاستخدام الخاصة بك';

  @override
  String startupDataStoreWarningBody(String path) {
    return 'تعذر على Scolect فتح وحدة تخزين البيانات الخاصة به، لذلك لا يتم تسجيل وقت الشاشة. تم حفظ التفاصيل في $path.';
  }

  @override
  String get trayShowWindow => 'إظهار النافذة';

  @override
  String get trayStartFocusMode => 'بدء وضع التركيز';

  @override
  String get trayStopFocusMode => 'إيقاف وضع التركيز';

  @override
  String get trayReports => 'التقارير';

  @override
  String get trayAlertsLimits => 'التنبيهات والحدود';

  @override
  String get trayApplications => 'التطبيقات';

  @override
  String get trayDisableNotifications => 'تعطيل الإشعارات';

  @override
  String get trayEnableNotifications => 'تفعيل الإشعارات';

  @override
  String get trayVersionPrefix => 'الإصدار: ';

  @override
  String trayVersion(String version) {
    return 'الإصدار: $version';
  }

  @override
  String get trayExit => 'خروج';

  @override
  String get navOverview => 'نظرة عامة';

  @override
  String get navApplications => 'التطبيقات';

  @override
  String get navAlertsLimits => 'التنبيهات والحدود';

  @override
  String get navReports => 'التقارير';

  @override
  String get navFocusMode => 'وضع التركيز';

  @override
  String get navBrowser => 'المتصفح';

  @override
  String get navSettings => 'الإعدادات';

  @override
  String get navHelp => 'المساعدة';

  @override
  String get navPrivate => 'خاص';

  @override
  String get helpTitle => 'المساعدة';

  @override
  String get faqCategoryGeneral => 'أسئلة عامة';

  @override
  String get faqCategoryApplications => 'إدارة التطبيقات';

  @override
  String get faqCategoryReports => 'تحليلات الاستخدام والتقارير';

  @override
  String get faqCategoryAlerts => 'التنبيهات والحدود';

  @override
  String get faqCategoryFocusMode => 'وضع التركيز ومؤقت بومودورو';

  @override
  String get faqCategorySettings => 'الإعدادات والتخصيص';

  @override
  String get faqCategoryBrowser => 'إضافة المتصفح';

  @override
  String get faqCategoryTroubleshooting => 'استكشاف الأخطاء وإصلاحها';

  @override
  String get faqGeneralQ1 => 'كيف يتتبع هذا التطبيق وقت الشاشة؟';

  @override
  String get faqGeneralA1 =>
      'يراقب التطبيق استخدام جهازك في الوقت الفعلي، ويتتبع الوقت المستغرق في التطبيقات المختلفة. يوفر رؤى شاملة حول عاداتك الرقمية، بما في ذلك إجمالي وقت الشاشة والوقت المنتج واستخدام كل تطبيق.';

  @override
  String get faqGeneralQ2 => 'ما الذي يجعل التطبيق \'منتجاً\'؟';

  @override
  String get faqGeneralA2 =>
      'يمكنك تحديد التطبيقات كمنتجة يدوياً في قسم \'التطبيقات\'. تساهم التطبيقات المنتجة في نقاط الإنتاجية الخاصة بك، والتي تحسب نسبة وقت الشاشة المستغرق في التطبيقات المتعلقة بالعمل أو المفيدة.';

  @override
  String get faqGeneralQ3 => 'ما مدى دقة تتبع وقت الشاشة؟';

  @override
  String get faqGeneralA3 =>
      'يستخدم التطبيق التتبع على مستوى النظام لتوفير قياس دقيق لاستخدام جهازك. يلتقط وقت المقدمة لكل تطبيق مع تأثير ضئيل على البطارية.';

  @override
  String get faqGeneralQ4 => 'هل يمكنني تخصيص تصنيف التطبيقات؟';

  @override
  String get faqGeneralA4 =>
      'بالتأكيد! يمكنك إنشاء فئات مخصصة وتعيين التطبيقات لفئات محددة وتعديل هذه التعيينات بسهولة في قسم \'التطبيقات\'. يساعد هذا في إنشاء تحليلات استخدام أكثر فائدة.';

  @override
  String get faqGeneralQ5 =>
      'ما الرؤى التي يمكنني الحصول عليها من هذا التطبيق؟';

  @override
  String get faqGeneralA5 =>
      'يقدم التطبيق رؤى شاملة تشمل نقاط الإنتاجية وأنماط الاستخدام حسب الوقت من اليوم واستخدام التطبيقات التفصيلي وتتبع جلسات التركيز والتحليلات المرئية مثل الرسوم البيانية والمخططات الدائرية لمساعدتك على فهم وتحسين عاداتك الرقمية.';

  @override
  String get faqGeneralQ6 => 'ما اللغات المدعومة وكيف أغيّر اللغة؟';

  @override
  String get faqGeneralA6 =>
      'يمكن تغيير اللغة من الإعدادات ضمن قسم عام، وتجد هناك جميع اللغات المتاحة. الترجمات مولَّدة بالذكاء الاصطناعي من الإنجليزية، لذا قد تكون بعضها غير دقيقة تمامًا. إذا لاحظت خطأً فيمكنك الإبلاغ عنه عبر زر الإبلاغ عن خطأ في الإعدادات، أو فتح issue على GitHub. نرحّب بمساهمات الترجمة!';

  @override
  String get faqAppsQ1 => 'كيف أخفي تطبيقات معينة من التتبع؟';

  @override
  String get faqAppsA1 => 'في قسم \'التطبيقات\'، يمكنك تبديل رؤية التطبيقات.';

  @override
  String get faqAppsQ2 => 'هل يمكنني البحث وتصفية التطبيقات؟';

  @override
  String get faqAppsA2 =>
      'نعم، يتضمن قسم التطبيقات وظيفة البحث وخيارات التصفية. يمكنك تصفية التطبيقات حسب الفئة وحالة الإنتاجية وحالة التتبع والرؤية.';

  @override
  String get faqAppsQ3 => 'ما خيارات التحرير المتاحة للتطبيقات؟';

  @override
  String get faqAppsA3 =>
      'لكل تطبيق، يمكنك تحرير: تعيين الفئة وحالة الإنتاجية وتتبع الاستخدام والرؤية في التقارير وتعيين حدود زمنية يومية فردية.';

  @override
  String get faqAppsQ4 => 'كيف يتم تحديد فئات التطبيقات؟';

  @override
  String get faqAppsA4 =>
      'الفئات الأولية مقترحة من النظام، لكن لديك السيطرة الكاملة لإنشاء وتعديل وتعيين فئات مخصصة بناءً على سير عملك وتفضيلاتك.';

  @override
  String get faqAppsQ5 =>
      'لماذا يعرض أحد التطبيقات وقتًا قصيرًا جدًا أو صفرًا؟';

  @override
  String get faqAppsA5 =>
      'يبدأ التتبع من اللحظة التي يُكتشف فيها التطبيق لأول مرة في المقدمة. إذا كنت قد ثبّتّ Scolect للتو فلن يتوفر سجل الاستخدام السابق، إذ يُسجَّل الوقت من الآن فصاعدًا فقط. وغالبًا ما تعني المدة القصيرة جدًا أنك انتقلت إلى ذلك التطبيق لوقت وجيز ثم غادرته.';

  @override
  String get faqReportsQ1 => 'ما أنواع التقارير المتاحة؟';

  @override
  String get faqReportsA1 =>
      'تشمل التقارير: إجمالي وقت الشاشة، الوقت المنتج، التطبيقات الأكثر استخداماً، جلسات التركيز، رسم بياني لوقت الشاشة اليومي، مخطط دائري لتوزيع الفئات، استخدام التطبيقات التفصيلي، اتجاهات الاستخدام الأسبوعية، وتحليل أنماط الاستخدام حسب الوقت من اليوم.';

  @override
  String get faqReportsQ2 => 'ما مدى تفصيل تقارير استخدام التطبيقات؟';

  @override
  String get faqReportsA2 =>
      'تعرض تقارير استخدام التطبيقات التفصيلية: اسم التطبيق والفئة وإجمالي الوقت المستغرق وحالة الإنتاجية، وتوفر قسم \'الإجراءات\' مع رؤى أعمق مثل ملخص الاستخدام والحدود اليومية واتجاهات الاستخدام ومقاييس الإنتاجية.';

  @override
  String get faqReportsQ3 => 'هل يمكنني تحليل اتجاهات الاستخدام بمرور الوقت؟';

  @override
  String get faqReportsA3 =>
      'نعم! يوفر التطبيق مقارنات أسبوعية، تعرض رسوماً بيانية للاستخدام على مدى الأسابيع الماضية ومتوسط الاستخدام اليومي وأطول الجلسات والإجماليات الأسبوعية لمساعدتك على تتبع عاداتك الرقمية.';

  @override
  String get faqReportsQ4 => 'ما هو تحليل \'نمط الاستخدام\'؟';

  @override
  String get faqReportsA4 =>
      'يقسم نمط الاستخدام وقت الشاشة إلى فترات الصباح والظهر والمساء والليل. يساعدك هذا على فهم متى تكون أكثر نشاطاً على جهازك وتحديد المجالات المحتملة للتحسين.';

  @override
  String get faqAlertsQ1 => 'ما مدى دقة حدود وقت الشاشة؟';

  @override
  String get faqAlertsA1 =>
      'يمكنك تعيين حدود يومية إجمالية لوقت الشاشة وحدود فردية للتطبيقات. يمكن تكوين الحدود بالساعات والدقائق، مع خيارات لإعادة التعيين أو التعديل حسب الحاجة.';

  @override
  String get faqAlertsQ2 => 'ما خيارات الإشعارات المتاحة؟';

  @override
  String get faqAlertsA2 =>
      'يقدم التطبيق أنواعاً متعددة من الإشعارات: تنبيهات النظام عند تجاوز وقت الشاشة، تنبيهات متكررة بفترات قابلة للتخصيص (1 أو 5 أو 15 أو 30 أو 60 دقيقة)، ومفاتيح تبديل لوضع التركيز ووقت الشاشة والإشعارات الخاصة بالتطبيقات.';

  @override
  String get faqAlertsQ3 => 'هل يمكنني تخصيص تنبيهات الحدود؟';

  @override
  String get faqAlertsA3 =>
      'نعم، يمكنك تخصيص تردد التنبيهات وتمكين/تعطيل أنواع محددة من التنبيهات وتعيين حدود مختلفة لوقت الشاشة الإجمالي والتطبيقات الفردية.';

  @override
  String get faqAlertsQ4 => 'هل يمكنني تعيين حدود مختلفة لتطبيقات مختلفة؟';

  @override
  String get faqAlertsA4 =>
      'نعم. في قسم التطبيقات، افتح لوحة تعديل أي تطبيق وعيّن له حدًا يوميًا خاصًا. يمكنك أيضًا تعيين الحدود مباشرة من قسم التنبيهات والحدود. لكل تطبيق حد مستقل ودورة إعادة تعيين خاصة به.';

  @override
  String get faqFocusQ1 => 'ما أنواع أوضاع التركيز المتاحة؟';

  @override
  String get faqFocusA1 =>
      'تشمل الأوضاع المتاحة العمل العميق (جلسات تركيز أطول) والمهام السريعة (فترات عمل قصيرة) ووضع القراءة. يساعدك كل وضع على هيكلة عملك وأوقات الراحة بفعالية.';

  @override
  String get faqFocusQ2 => 'ما مدى مرونة مؤقت بومودورو؟';

  @override
  String get faqFocusA2 =>
      'المؤقت قابل للتخصيص بدرجة عالية. يمكنك ضبط مدة العمل وطول الاستراحة القصيرة ومدة الاستراحة الطويلة. تشمل الخيارات الإضافية البدء التلقائي للجلسات التالية وإعدادات الإشعارات.';

  @override
  String get faqFocusQ3 => 'ماذا يظهر سجل وضع التركيز؟';

  @override
  String get faqFocusA3 =>
      'يتتبع سجل وضع التركيز جلسات التركيز اليومية، ويعرض عدد الجلسات في اليوم ورسم بياني للاتجاهات ومتوسط مدة الجلسة وإجمالي وقت التركيز ومخطط دائري لتوزيع الوقت يقسم جلسات العمل والاستراحات القصيرة والاستراحات الطويلة.';

  @override
  String get faqFocusQ4 => 'هل يمكنني تتبع تقدم جلسة التركيز؟';

  @override
  String get faqFocusA4 =>
      'يتميز التطبيق بواجهة مؤقت دائرية مع أزرار التشغيل/الإيقاف وإعادة التحميل والإعدادات. يمكنك بسهولة تتبع وإدارة جلسات التركيز بعناصر تحكم بديهية.';

  @override
  String get faqSettingsQ1 => 'ما خيارات التخصيص المتاحة؟';

  @override
  String get faqSettingsA1 =>
      'يشمل التخصيص اختيار السمة (النظام، فاتح، داكن) وإعدادات اللغة وسلوك بدء التشغيل وعناصر تحكم شاملة في الإشعارات وخيارات إدارة البيانات مثل مسح البيانات أو إعادة تعيين الإعدادات.';

  @override
  String get faqSettingsQ2 => 'كيف أقدم ملاحظات أو أبلغ عن مشاكل؟';

  @override
  String get faqSettingsA2 =>
      'في أسفل قسم الإعدادات، ستجد أزراراً للإبلاغ عن خطأ أو إرسال ملاحظات أو الاتصال بالدعم. ستوجهك هذه إلى قنوات الدعم المناسبة.';

  @override
  String get faqSettingsQ3 => 'ماذا يحدث عند مسح البيانات؟';

  @override
  String get faqSettingsA3 =>
      'سيؤدي مسح البيانات إلى إعادة تعيين جميع إحصائيات الاستخدام وسجل جلسات التركيز والإعدادات المخصصة. هذا مفيد للبدء من جديد أو استكشاف الأخطاء وإصلاحها.';

  @override
  String get faqSettingsQ4 => 'كيف أبلغ عن خطأ أو أرسل ملاحظات؟';

  @override
  String get faqSettingsA4 =>
      'مرّر إلى أسفل قسم الإعدادات، وستجد أزرار الإبلاغ عن خطأ وإرسال ملاحظات والتواصل مع الدعم. تفتح هذه الأزرار الروابط المناسبة في متصفحك. ويمكنك أيضًا فتح issue مباشرة في مستودع Scolect على GitHub.';

  @override
  String get faqBrowserQ1 => 'ماذا تتتبع إضافة المتصفح؟';

  @override
  String get faqBrowserA1 =>
      'تتتبع الإضافة نطاق كل موقع ويب تزوره والمدة التي تقضيها فيه، بما في ذلك عدد الزيارات لكل نطاق في اليوم. تُخزَّن جميع البيانات محليًا في تخزين متصفحك، ولا يغادر شيء منها جهازك.';

  @override
  String get faqBrowserQ2 => 'ما أوضاع الإضافة (مستقل، تتبّع فقط، هجين)؟';

  @override
  String get faqBrowserA2 =>
      'في الوضع المستقل تعمل الإضافة بمفردها بلوحة تحكم خاصة بها ودون اتصال بتطبيق سطح المكتب. يرسل وضع التتبع فقط بيانات استخدام المتصفح إلى تطبيق Scolect لسطح المكتب لدمجها مع تتبع التطبيقات الأصلية، دون استخدام لوحة تحكم الإضافة. أما الوضع الهجين فيجمع بين الأمرين: للإضافة لوحة تحكم خاصة بها، كما تزامن البيانات مع تطبيق سطح المكتب.';

  @override
  String get faqBrowserQ3 => 'كيف تتصل الإضافة بتطبيق سطح المكتب؟';

  @override
  String get faqBrowserA3 =>
      'يشغّل تطبيق سطح المكتب خادم HTTP محليًا على المنفذ 46000 (قابل للتغيير في الإعدادات). عندما تكون الإضافة في وضع التتبع فقط أو الوضع الهجين، ترسل بيانات التصفح إلى هذا العنوان بشكل دوري. يجب أن يكون كلا التطبيقين قيد التشغيل على الجهاز نفسه. وإذا لم يكن تطبيق سطح المكتب مفتوحًا، تواصل الإضافة التتبع محليًا وتزامن البيانات عند إنشاء الاتصال في المرة التالية.';

  @override
  String get faqBrowserQ4 => 'لماذا يتم حظر موقع ويب؟';

  @override
  String get faqBrowserA4 =>
      'يُحظر الموقع عندما يصل إلى حده الزمني اليومي ويكون الحظر مفعّلًا لذلك الحد. ستظهر لك صفحة حظر مع عدّ تنازلي حتى منتصف الليل عندما يُعاد تعيين الحد. لإلغاء الحظر فورًا، انتقل إلى التنبيهات والحدود في تطبيق سطح المكتب وارفع الحد لذلك الموقع أو احذفه، أو عطّل الحظر.';

  @override
  String get faqBrowserQ5 => 'هل تتتبع الإضافة في وضع التصفح المتخفي / الخاص؟';

  @override
  String get faqBrowserA5 =>
      'لا. افتراضيًا لا يمكن لإضافات Chrome الوصول إلى علامات التبويب المتخفية. وإذا منحت الإضافة صراحةً إذن الوصول إلى وضع التصفح المتخفي في إعدادات إضافات Chrome، فستتتبع تلك العلامات أيضًا، لكن هذا الخيار معطّل افتراضيًا احترامًا لخصوصيتك.';

  @override
  String get faqBrowserQ6 => 'أين يمكنني رؤية بيانات استخدام مواقع الويب؟';

  @override
  String get faqBrowserA6 =>
      'افتح لوحة تحكم الإضافة بالنقر على أيقونة Scolect في شريط أدوات المتصفح واختيار فتح لوحة التحكم، أو بالانتقال إلى الصفحة الرئيسية للإضافة. يعرض تبويب المواقع جميع النطاقات المتتبَّعة مع الوقت المستغرق وعدد الزيارات ومخطط سجل لمدة 7 أيام لكل موقع. يمكنك أيضًا تصدير هذه البيانات إلى Excel.';

  @override
  String get faqTroubleQ1 => 'البيانات لا تظهر، خطأ عدم فتح hive';

  @override
  String get faqTroubleA1 =>
      'المشكلة معروفة، الحل المؤقت هو مسح البيانات من خلال الإعدادات وإذا لم ينجح ذلك فانتقل إلى المستندات واحذف الملفات التالية إذا كانت موجودة - harman_screentime_app_usage_box.hive و harman_screentime_app_usage.lock، يُنصح أيضاً بتحديث التطبيق إلى أحدث إصدار.';

  @override
  String get faqTroubleQ2 => 'التطبيق يفتح عند كل بدء تشغيل، ماذا أفعل؟';

  @override
  String get faqTroubleA2 =>
      'هذه مشكلة معروفة تحدث في ويندوز 10، الحل المؤقت هو تمكين التشغيل كمصغر في الإعدادات حتى يتم تشغيله كمصغر.';

  @override
  String get faqTroubleQ3 => 'إضافة المتصفح لا تعرض أي بيانات للمواقع';

  @override
  String get faqTroubleA3 =>
      'تأكد من أنك زرت موقع ويب واحدًا على الأقل منذ تثبيت الإضافة، فلا توجد بيانات سابقة قبل التثبيت. تحقق من أن الإضافة تملك الأذونات المطلوبة (تحتاج إلى الوصول إلى جميع عناوين URL لتتبع الوقت). إذا كانت لوحة التحكم مفتوحة لكنها فارغة، فجرّب إغلاق علامة تبويب لوحة التحكم وإعادة فتحها. وإذا استمرت المشكلة، فجرّب إزالة الإضافة وإعادة تثبيتها.';

  @override
  String get faqTroubleQ4 => 'الإضافة وتطبيق سطح المكتب لا يتزامنان';

  @override
  String get faqTroubleA4 =>
      'تأكد من أن تطبيق سطح المكتب قيد التشغيل وأن وضع الإضافة هو التتبع فقط أو الهجين (وليس المستقل). تحقق من رقم المنفذ في الموضعين: يجب أن تعرض إعدادات تطبيق سطح المكتب وإعدادات الإضافة المنفذ نفسه (الافتراضي 46000). قد تحظر جدران الحماية أو برامج مكافحة الفيروسات الاتصالات المحلية، فجرّب تعطيلها مؤقتًا للاختبار. ستعرض الإضافة مؤشر اتصال عندما تكون المزامنة نشطة.';

  @override
  String get usageAnalytics => 'تحليلات الاستخدام';

  @override
  String get last7Days => 'آخر 7 أيام';

  @override
  String get lastMonth => 'الشهر الماضي';

  @override
  String get last3Months => 'آخر 3 أشهر';

  @override
  String get lifetime => 'كل الوقت';

  @override
  String get custom => 'مخصص';

  @override
  String get loadingAnalyticsData => 'جارٍ تحميل بيانات التحليلات...';

  @override
  String get tryAgain => 'حاول مرة أخرى';

  @override
  String get failedToInitialize =>
      'فشل في تهيئة التحليلات. يرجى إعادة تشغيل التطبيق.';

  @override
  String unexpectedError(String error) {
    return 'حدث خطأ غير متوقع: $error. يرجى المحاولة لاحقاً.';
  }

  @override
  String errorLoadingAnalytics(String error) {
    return 'خطأ في تحميل بيانات التحليلات: $error. يرجى التحقق من اتصالك والمحاولة مرة أخرى.';
  }

  @override
  String get customDialogTitle => 'مخصص';

  @override
  String get dateRange => 'نطاق التاريخ:';

  @override
  String get specificDate => 'تاريخ محدد';

  @override
  String get startDate => 'تاريخ البداية: ';

  @override
  String get endDate => 'تاريخ النهاية: ';

  @override
  String get date => 'التاريخ';

  @override
  String get cancel => 'إلغاء';

  @override
  String get apply => 'تطبيق';

  @override
  String get ok => 'حسناً';

  @override
  String get invalidDateRange => 'نطاق تاريخ غير صالح';

  @override
  String get startDateBeforeEndDate =>
      'يجب أن يكون تاريخ البداية قبل أو يساوي تاريخ النهاية.';

  @override
  String get totalScreenTime => 'إجمالي وقت الشاشة';

  @override
  String get productiveTime => 'الوقت المنتج';

  @override
  String get mostUsedApp => 'التطبيق الأكثر استخداماً';

  @override
  String get focusSessions => 'جلسات التركيز';

  @override
  String positiveComparison(String percent) {
    return '+$percent% مقارنة بالفترة السابقة';
  }

  @override
  String negativeComparison(String percent) {
    return '$percent% مقارنة بالفترة السابقة';
  }

  @override
  String iconLabel(String title) {
    return 'أيقونة $title';
  }

  @override
  String get dailyScreenTime => 'وقت الشاشة اليومي';

  @override
  String get categoryBreakdown => 'توزيع الفئات';

  @override
  String get noDataAvailable => 'لا توجد بيانات متاحة';

  @override
  String sectionLabel(String title) {
    return 'قسم $title';
  }

  @override
  String get detailedApplicationUsage => 'استخدام التطبيقات التفصيلي';

  @override
  String get searchApplications => 'البحث عن تطبيقات';

  @override
  String get nameHeader => 'الاسم';

  @override
  String get categoryHeader => 'الفئة';

  @override
  String get totalTimeHeader => 'إجمالي الوقت';

  @override
  String get productivityHeader => 'الإنتاجية';

  @override
  String get actionsHeader => 'الإجراءات';

  @override
  String sortByOption(String option) {
    return 'ترتيب حسب: $option';
  }

  @override
  String get sortByName => 'الاسم';

  @override
  String get sortByCategory => 'الفئة';

  @override
  String get sortByUsage => 'الاستخدام';

  @override
  String get productive => 'منتج';

  @override
  String get nonProductive => 'غير منتج';

  @override
  String get noApplicationsMatch => 'لا توجد تطبيقات تطابق معايير البحث';

  @override
  String get viewDetails => 'عرض التفاصيل';

  @override
  String get usageSummary => 'ملخص الاستخدام';

  @override
  String get usageOverPastWeek => 'الاستخدام خلال الأسبوع الماضي';

  @override
  String get usagePatternByTimeOfDay => 'نمط الاستخدام حسب الوقت من اليوم';

  @override
  String get patternAnalysis => 'تحليل الأنماط';

  @override
  String get today => 'اليوم';

  @override
  String get dailyLimit => 'الحد اليومي';

  @override
  String get noLimit => 'بدون حد';

  @override
  String get usageTrend => 'اتجاه الاستخدام';

  @override
  String get productivity => 'الإنتاجية';

  @override
  String get increasing => 'متزايد';

  @override
  String get decreasing => 'متناقص';

  @override
  String get stable => 'مستقر';

  @override
  String get avgDailyUsage => 'متوسط الاستخدام اليومي';

  @override
  String get longestSession => 'أطول جلسة';

  @override
  String get weeklyTotal => 'الإجمالي الأسبوعي';

  @override
  String get noHistoricalData => 'لا توجد بيانات تاريخية متاحة';

  @override
  String get morning => 'الصباح (6-12)';

  @override
  String get afternoon => 'الظهر (12-5)';

  @override
  String get evening => 'المساء (5-9)';

  @override
  String get night => 'الليل (9-6)';

  @override
  String get usageInsights => 'رؤى الاستخدام';

  @override
  String get limitStatus => 'حالة الحد';

  @override
  String get close => 'إغلاق';

  @override
  String primaryUsageTime(String appName, String timeOfDay) {
    return 'تستخدم $appName بشكل أساسي خلال $timeOfDay.';
  }

  @override
  String significantIncrease(String percentage) {
    return 'زاد استخدامك بشكل ملحوظ ($percentage%) مقارنة بالفترة السابقة.';
  }

  @override
  String get trendingUpward =>
      'استخدامك يتجه نحو الارتفاع مقارنة بالفترة السابقة.';

  @override
  String significantDecrease(String percentage) {
    return 'انخفض استخدامك بشكل ملحوظ ($percentage%) مقارنة بالفترة السابقة.';
  }

  @override
  String get trendingDownward =>
      'استخدامك يتجه نحو الانخفاض مقارنة بالفترة السابقة.';

  @override
  String get consistentUsage => 'كان استخدامك متسقاً مقارنة بالفترة السابقة.';

  @override
  String get markedAsProductive => 'هذا مُعلَّم كتطبيق منتج في إعداداتك.';

  @override
  String get markedAsNonProductive =>
      'هذا مُعلَّم كتطبيق غير منتج في إعداداتك.';

  @override
  String mostActiveTime(String time) {
    return 'وقتك الأكثر نشاطاً هو حوالي الساعة $time.';
  }

  @override
  String get noLimitSet => 'لم يتم تعيين حد استخدام لهذا التطبيق.';

  @override
  String get limitReached => 'لقد وصلت إلى الحد اليومي لهذا التطبيق.';

  @override
  String aboutToReachLimit(String remainingTime) {
    return 'أنت على وشك الوصول إلى الحد اليومي مع بقاء $remainingTime فقط.';
  }

  @override
  String percentOfLimitUsed(int percent, String remainingTime) {
    return 'لقد استخدمت $percent% من الحد اليومي مع بقاء $remainingTime.';
  }

  @override
  String remainingTime(String time) {
    return 'لديك $time متبقٍ من الحد اليومي.';
  }

  @override
  String get todayChart => 'اليوم';

  @override
  String hourPeriodAM(int hour) {
    return '$hour صباحاً';
  }

  @override
  String hourPeriodPM(int hour) {
    return '$hour مساءً';
  }

  @override
  String durationHoursMinutes(int hours, int minutes) {
    return '$hoursس $minutesد';
  }

  @override
  String durationMinutesOnly(int minutes) {
    return '$minutesد';
  }

  @override
  String get alertsLimitsTitle => 'التنبيهات والحدود';

  @override
  String get notificationsSettings => 'إعدادات الإشعارات';

  @override
  String get overallScreenTimeLimit => 'الحد الإجمالي لوقت الشاشة';

  @override
  String get applicationLimits => 'حدود التطبيقات';

  @override
  String get popupAlerts => 'التنبيهات المنبثقة';

  @override
  String get frequentAlerts => 'التنبيهات المتكررة';

  @override
  String get soundAlerts => 'التنبيهات الصوتية';

  @override
  String get systemAlerts => 'تنبيهات النظام';

  @override
  String get dailyTotalLimit => 'الحد اليومي الإجمالي: ';

  @override
  String get hours => 'ساعات';

  @override
  String get minutes => 'دقائق';

  @override
  String get currentUsage => 'الاستخدام الحالي: ';

  @override
  String get tableName => 'الاسم';

  @override
  String get tableCategory => 'الفئة';

  @override
  String get tableDailyLimit => 'الحد اليومي';

  @override
  String get tableCurrentUsage => 'الاستخدام الحالي';

  @override
  String get tableStatus => 'الحالة';

  @override
  String get tableActions => 'الإجراءات';

  @override
  String get addLimit => 'إضافة حد';

  @override
  String get noApplicationsToDisplay => 'لا توجد تطبيقات للعرض';

  @override
  String get statusActive => 'نشط';

  @override
  String get statusOff => 'متوقف';

  @override
  String get durationNone => 'لا يوجد';

  @override
  String get addApplicationLimit => 'إضافة حد للتطبيق';

  @override
  String get selectApplication => 'اختر تطبيقاً';

  @override
  String get selectApplicationPlaceholder => 'اختر تطبيقاً';

  @override
  String get enableLimit => 'تفعيل الحد: ';

  @override
  String editLimitTitle(String appName) {
    return 'تعديل الحد: $appName';
  }

  @override
  String failedToLoadData(String error) {
    return 'فشل في تحميل البيانات: $error';
  }

  @override
  String get resetSettingsTitle => 'إعادة تعيين الإعدادات؟';

  @override
  String get resetSettingsContent =>
      'إذا قمت بإعادة تعيين الإعدادات، لن تتمكن من استعادتها. هل تريد إعادة التعيين؟';

  @override
  String get resetAll => 'إعادة تعيين الكل';

  @override
  String get refresh => 'تحديث';

  @override
  String get save => 'حفظ';

  @override
  String get add => 'إضافة';

  @override
  String get error => 'خطأ';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get applicationsTitle => 'التطبيقات';

  @override
  String get searchApplication => 'البحث عن تطبيق';

  @override
  String get tracking => 'قيد التتبع';

  @override
  String get hiddenVisible => 'مخفي/مرئي';

  @override
  String get selectCategory => 'اختر فئة';

  @override
  String get allCategories => 'الكل';

  @override
  String get tableScreenTime => 'وقت الشاشة';

  @override
  String get tableTracking => 'التتبع';

  @override
  String get tableHidden => 'مخفي';

  @override
  String get tableEdit => 'تعديل';

  @override
  String editAppTitle(String appName) {
    return 'تعديل $appName';
  }

  @override
  String get categorySection => 'الفئة';

  @override
  String get customCategory => 'مخصص';

  @override
  String get customCategoryPlaceholder => 'أدخل اسم الفئة المخصصة';

  @override
  String get uncategorized => 'غير مصنف';

  @override
  String get isProductive => 'منتج';

  @override
  String get trackUsage => 'تتبع الاستخدام';

  @override
  String get visibleInReports => 'مرئي في التقارير';

  @override
  String get timeLimitsSection => 'حدود الوقت';

  @override
  String get enableDailyLimit => 'تفعيل الحد اليومي';

  @override
  String get setDailyTimeLimit => 'تعيين الحد الزمني اليومي:';

  @override
  String get saveChanges => 'حفظ التغييرات';

  @override
  String errorLoadingData(String error) {
    return 'خطأ في تحميل بيانات النظرة العامة: $error';
  }

  @override
  String get focusModeTitle => 'وضع التركيز';

  @override
  String get historySection => 'السجل';

  @override
  String get trendsSection => 'الاتجاهات';

  @override
  String get timeDistributionSection => 'توزيع الوقت';

  @override
  String get sessionHistorySection => 'سجل الجلسات';

  @override
  String get workSession => 'جلسة عمل';

  @override
  String get shortBreak => 'استراحة قصيرة';

  @override
  String get longBreak => 'استراحة طويلة';

  @override
  String get dateHeader => 'التاريخ';

  @override
  String get durationHeader => 'المدة';

  @override
  String get monday => 'الإثنين';

  @override
  String get tuesday => 'الثلاثاء';

  @override
  String get wednesday => 'الأربعاء';

  @override
  String get thursday => 'الخميس';

  @override
  String get friday => 'الجمعة';

  @override
  String get saturday => 'السبت';

  @override
  String get sunday => 'الأحد';

  @override
  String get focusModeSettingsTitle => 'إعدادات وضع التركيز';

  @override
  String get modeCustom => 'مخصص';

  @override
  String get modeDeepWork => 'عمل عميق (60 دقيقة)';

  @override
  String get modeQuickTasks => 'مهام سريعة (25 دقيقة)';

  @override
  String get modeReading => 'قراءة (45 دقيقة)';

  @override
  String workDurationLabel(int minutes) {
    return 'مدة العمل: $minutes دقيقة';
  }

  @override
  String shortBreakLabel(int minutes) {
    return 'استراحة قصيرة';
  }

  @override
  String longBreakLabel(int minutes) {
    return 'استراحة طويلة';
  }

  @override
  String get autoStartNextSession => 'البدء التلقائي للجلسة التالية';

  @override
  String get blockDistractions => 'حظر المشتتات أثناء وضع التركيز';

  @override
  String get enableNotifications => 'تفعيل الإشعارات';

  @override
  String get saved => 'تم الحفظ';

  @override
  String errorLoadingFocusModeData(String error) {
    return 'خطأ في تحميل بيانات وضع التركيز: $error';
  }

  @override
  String get overviewTitle => 'نظرة عامة على اليوم';

  @override
  String get startFocusMode => 'بدء وضع التركيز';

  @override
  String get loadingProductivityData => 'جارٍ تحميل بيانات الإنتاجية...';

  @override
  String get noActivityDataAvailable => 'لا توجد بيانات نشاط متاحة بعد';

  @override
  String get startUsingApplications =>
      'ابدأ باستخدام تطبيقاتك لتتبع وقت الشاشة والإنتاجية.';

  @override
  String get refreshData => 'تحديث البيانات';

  @override
  String get topApplications => 'أكثر التطبيقات استخداماً';

  @override
  String get noAppUsageDataAvailable =>
      'لا توجد بيانات استخدام التطبيقات متاحة بعد';

  @override
  String get noApplicationDataAvailable => 'لا توجد بيانات تطبيقات متاحة';

  @override
  String get noCategoryDataAvailable => 'لا توجد بيانات فئات متاحة';

  @override
  String get noApplicationLimitsSet => 'لم يتم تعيين حدود للتطبيقات';

  @override
  String get screenLabel => 'الشاشة';

  @override
  String get timeLabel => 'الوقت';

  @override
  String get productiveLabel => 'منتج';

  @override
  String get scoreLabel => 'النتيجة';

  @override
  String get defaultNone => 'لا يوجد';

  @override
  String get defaultTime => '0س 0د';

  @override
  String get defaultCount => '0';

  @override
  String get unknownApp => 'غير معروف';

  @override
  String get settingsTitle => 'الإعدادات';

  @override
  String get generalSection => 'عام';

  @override
  String get notificationsSection => 'الإشعارات';

  @override
  String get dataSection => 'البيانات';

  @override
  String get versionSection => 'الإصدار';

  @override
  String get languageTitle => 'اللغة';

  @override
  String get languageDescription => 'لغة التطبيق';

  @override
  String get startupBehaviourTitle => 'سلوك بدء التشغيل';

  @override
  String get startupBehaviourDescription => 'التشغيل عند بدء نظام التشغيل';

  @override
  String get launchMinimizedTitle => 'التشغيل كمصغر';

  @override
  String get launchMinimizedDescription =>
      'بدء التطبيق في شريط النظام (موصى به لويندوز 10)';

  @override
  String get browserExtensionTitle => 'امتداد المتصفح';

  @override
  String get browserExtensionDescription =>
      'السماح لامتداد متصفح Scolect بالاتصال ومزامنة بيانات استخدام المواقع';

  @override
  String get crashReportingTitle => 'الإبلاغ عن الأعطال';

  @override
  String get crashReportingDescription =>
      'أرسل تقارير الأعطال المجهولة للمساعدة في تحسين Scolect. لا يتضمن أي بيانات شخصية أو سجل استخدام.';

  @override
  String get notificationsTitle => 'الإشعارات';

  @override
  String get notificationsAllDescription => 'جميع إشعارات التطبيق';

  @override
  String get focusModeNotificationsTitle => 'وضع التركيز';

  @override
  String get focusModeNotificationsDescription => 'جميع إشعارات وضع التركيز';

  @override
  String get screenTimeNotificationsTitle => 'وقت الشاشة';

  @override
  String get screenTimeNotificationsDescription =>
      'جميع إشعارات تقييد وقت الشاشة';

  @override
  String get appScreenTimeNotificationsTitle => 'وقت شاشة التطبيق';

  @override
  String get appScreenTimeNotificationsDescription =>
      'جميع إشعارات تقييد وقت شاشة التطبيق';

  @override
  String get frequentAlertsTitle => 'فترة التنبيهات المتكررة';

  @override
  String get frequentAlertsDescription =>
      'تعيين فترة الإشعارات المتكررة (بالدقائق)';

  @override
  String get clearDataTitle => 'مسح البيانات';

  @override
  String get clearDataDescription => 'مسح جميع السجلات والبيانات ذات الصلة';

  @override
  String get resetSettingsTitle2 => 'إعادة تعيين الإعدادات';

  @override
  String get resetSettingsDescription => 'إعادة تعيين جميع الإعدادات';

  @override
  String get versionTitle => 'الإصدار';

  @override
  String get versionDescription => 'الإصدار الحالي للتطبيق';

  @override
  String get contactButton => 'اتصل بنا';

  @override
  String get reportBugButton => 'الإبلاغ عن خطأ';

  @override
  String get submitFeedbackButton => 'إرسال ملاحظات';

  @override
  String get githubButton => 'جيت هب';

  @override
  String get clearDataDialogTitle => 'مسح البيانات؟';

  @override
  String get clearDataDialogContent =>
      'سيؤدي هذا إلى مسح جميع السجلات والبيانات ذات الصلة. لن تتمكن من استعادتها. هل تريد المتابعة؟';

  @override
  String get clearDataButtonLabel => 'مسح البيانات';

  @override
  String get resetSettingsDialogTitle => 'إعادة تعيين الإعدادات؟';

  @override
  String get resetSettingsDialogContent =>
      'سيؤدي هذا إلى إعادة تعيين جميع الإعدادات إلى قيمها الافتراضية. هل تريد المتابعة؟';

  @override
  String get resetButtonLabel => 'إعادة تعيين';

  @override
  String get cancelButton => 'إلغاء';

  @override
  String couldNotLaunchUrl(String url) {
    return 'تعذر فتح $url';
  }

  @override
  String errorMessage(String message) {
    return 'خطأ: $message';
  }

  @override
  String get chart_focusTrends => 'اتجاهات التركيز';

  @override
  String get chart_sessionCount => 'عدد الجلسات';

  @override
  String get chart_avgDuration => 'متوسط المدة';

  @override
  String get chart_totalFocus => 'إجمالي التركيز';

  @override
  String get chart_yAxis_sessions => 'الجلسات';

  @override
  String get chart_yAxis_minutes => 'الدقائق';

  @override
  String get chart_yAxis_value => 'القيمة';

  @override
  String get chart_monthOverMonthChange => 'التغيير من شهر لآخر: ';

  @override
  String get chart_customRange => 'نطاق مخصص';

  @override
  String get day_monday => 'الإثنين';

  @override
  String get day_mondayShort => 'إثن';

  @override
  String get day_mondayAbbr => 'ن';

  @override
  String get day_tuesday => 'الثلاثاء';

  @override
  String get day_tuesdayShort => 'ثلا';

  @override
  String get day_tuesdayAbbr => 'ث';

  @override
  String get day_wednesday => 'الأربعاء';

  @override
  String get day_wednesdayShort => 'أرب';

  @override
  String get day_wednesdayAbbr => 'ر';

  @override
  String get day_thursday => 'الخميس';

  @override
  String get day_thursdayShort => 'خمي';

  @override
  String get day_thursdayAbbr => 'خ';

  @override
  String get day_friday => 'الجمعة';

  @override
  String get day_fridayShort => 'جمع';

  @override
  String get day_fridayAbbr => 'ج';

  @override
  String get day_saturday => 'السبت';

  @override
  String get day_saturdayShort => 'سبت';

  @override
  String get day_saturdayAbbr => 'س';

  @override
  String get day_sunday => 'الأحد';

  @override
  String get day_sundayShort => 'أحد';

  @override
  String get day_sundayAbbr => 'ح';

  @override
  String time_hours(int count) {
    return '$countس';
  }

  @override
  String time_hoursMinutes(int hours, int minutes) {
    return '$hoursس $minutesد';
  }

  @override
  String time_minutesFormat(String count) {
    return '$count دقيقة';
  }

  @override
  String tooltip_dateScreenTime(String date, int hours, int minutes) {
    return '$date: $hoursس $minutesد';
  }

  @override
  String tooltip_hoursFormat(String count) {
    return '$count ساعة';
  }

  @override
  String get month_january => 'يناير';

  @override
  String get month_januaryShort => 'ينا';

  @override
  String get month_february => 'فبراير';

  @override
  String get month_februaryShort => 'فبر';

  @override
  String get month_march => 'مارس';

  @override
  String get month_marchShort => 'مار';

  @override
  String get month_april => 'أبريل';

  @override
  String get month_aprilShort => 'أبر';

  @override
  String get month_may => 'مايو';

  @override
  String get month_mayShort => 'ماي';

  @override
  String get month_june => 'يونيو';

  @override
  String get month_juneShort => 'يون';

  @override
  String get month_july => 'يوليو';

  @override
  String get month_julyShort => 'يول';

  @override
  String get month_august => 'أغسطس';

  @override
  String get month_augustShort => 'أغس';

  @override
  String get month_september => 'سبتمبر';

  @override
  String get month_septemberShort => 'سبت';

  @override
  String get month_october => 'أكتوبر';

  @override
  String get month_octoberShort => 'أكت';

  @override
  String get month_november => 'نوفمبر';

  @override
  String get month_novemberShort => 'نوف';

  @override
  String get month_december => 'ديسمبر';

  @override
  String get month_decemberShort => 'ديس';

  @override
  String get categoryAll => 'الكل';

  @override
  String get categoryProductivity => 'الإنتاجية';

  @override
  String get categoryDevelopment => 'التطوير';

  @override
  String get categorySocialMedia => 'وسائل التواصل الاجتماعي';

  @override
  String get categoryEntertainment => 'الترفيه';

  @override
  String get categoryGaming => 'الألعاب';

  @override
  String get categoryCommunication => 'التواصل';

  @override
  String get categoryWebBrowsing => 'تصفح الويب';

  @override
  String get categoryCreative => 'الإبداع';

  @override
  String get categoryEducation => 'التعليم';

  @override
  String get categoryUtility => 'الأدوات المساعدة';

  @override
  String get categoryUncategorized => 'غير مصنف';

  @override
  String get categoryNews => 'الأخبار';

  @override
  String get categoryShopping => 'التسوق';

  @override
  String get categoryFinance => 'المالية';

  @override
  String get categoryHealthFitness => 'الصحة واللياقة';

  @override
  String get categoryTravel => 'السفر';

  @override
  String get categoryMusic => 'الموسيقى';

  @override
  String get categorySports => 'الرياضة';

  @override
  String get categoryFoodDrink => 'الطعام والشراب';

  @override
  String get categoryReference => 'المراجع';

  @override
  String get categorySearch => 'البحث';

  @override
  String get categorySecurity => 'الأمان';

  @override
  String get categoryAITools => 'أدوات الذكاء الاصطناعي';

  @override
  String get categoryBusiness => 'الأعمال';

  @override
  String get categoryAdult => 'للبالغين';

  @override
  String get categoryDating => 'المواعدة';

  @override
  String get categoryGambling => 'المقامرة';

  @override
  String get categoryBlogsPublishing => 'المدونات والنشر';

  @override
  String get categoryJobsCareers => 'الوظائف والمسارات المهنية';

  @override
  String get categoryGovernment => 'الحكومة';

  @override
  String get categoryBooksReading => 'الكتب والقراءة';

  @override
  String get categorySystem => 'النظام';

  @override
  String get categoryLifestyle => 'نمط الحياة';

  @override
  String get categoryRealEstate => 'العقارات';

  @override
  String get categoryPhotography => 'التصوير';

  @override
  String get appMicrosoftWord => 'مايكروسوفت وورد';

  @override
  String get appExcel => 'إكسل';

  @override
  String get appPowerPoint => 'باوربوينت';

  @override
  String get appGoogleDocs => 'مستندات جوجل';

  @override
  String get appNotion => 'نوشن';

  @override
  String get appEvernote => 'إيفرنوت';

  @override
  String get appTrello => 'تريلو';

  @override
  String get appAsana => 'أسانا';

  @override
  String get appSlack => 'سلاك';

  @override
  String get appMicrosoftTeams => 'مايكروسوفت تيمز';

  @override
  String get appZoom => 'زووم';

  @override
  String get appGoogleCalendar => 'تقويم جوجل';

  @override
  String get appAppleCalendar => 'التقويم';

  @override
  String get appVisualStudioCode => 'فيجوال ستوديو كود';

  @override
  String get appTerminal => 'الطرفية';

  @override
  String get appCommandPrompt => 'موجه الأوامر';

  @override
  String get appChrome => 'كروم';

  @override
  String get appFirefox => 'فايرفوكس';

  @override
  String get appSafari => 'سفاري';

  @override
  String get appEdge => 'إيدج';

  @override
  String get appOpera => 'أوبرا';

  @override
  String get appBrave => 'بريف';

  @override
  String get appNetflix => 'نتفليكس';

  @override
  String get appYouTube => 'يوتيوب';

  @override
  String get appSpotify => 'سبوتيفاي';

  @override
  String get appAppleMusic => 'آبل ميوزك';

  @override
  String get appCalculator => 'الآلة الحاسبة';

  @override
  String get appNotes => 'الملاحظات';

  @override
  String get appSystemPreferences => 'تفضيلات النظام';

  @override
  String get appTaskManager => 'إدارة المهام';

  @override
  String get appFileExplorer => 'مستكشف الملفات';

  @override
  String get appDropbox => 'دروب بوكس';

  @override
  String get appGoogleDrive => 'جوجل درايف';

  @override
  String get loadingApplication => 'جارٍ تحميل التطبيق...';

  @override
  String get loadingData => 'جارٍ تحميل البيانات...';

  @override
  String get reportsError => 'خطأ';

  @override
  String get reportsRetry => 'إعادة المحاولة';

  @override
  String get backupRestoreSection => 'النسخ الاحتياطي والاستعادة';

  @override
  String get backupRestoreTitle => 'النسخ الاحتياطي والاستعادة';

  @override
  String get exportDataTitle => 'تصدير البيانات';

  @override
  String get exportDataDescription => 'إنشاء نسخة احتياطية من جميع بياناتك';

  @override
  String get importDataTitle => 'استيراد البيانات';

  @override
  String get importDataDescription => 'الاستعادة من ملف النسخ الاحتياطي';

  @override
  String get exportButton => 'تصدير';

  @override
  String get importButton => 'استيراد';

  @override
  String get closeButton => 'إغلاق';

  @override
  String get noButton => 'لا';

  @override
  String get shareButton => 'مشاركة';

  @override
  String get exportStarting => 'جارٍ بدء التصدير...';

  @override
  String get exportSuccessful => 'تم التصدير بنجاح';

  @override
  String get exportFailed => 'فشل التصدير';

  @override
  String get exportComplete => 'اكتمل التصدير';

  @override
  String get shareFailed => 'فشلت مشاركة الملف';

  @override
  String get shareBackupQuestion => 'هل تريد مشاركة ملف النسخ الاحتياطي؟';

  @override
  String get importStarting => 'جارٍ بدء الاستيراد...';

  @override
  String get importSuccessful => 'تم الاستيراد بنجاح!';

  @override
  String get importFailed => 'فشل الاستيراد';

  @override
  String get importOptionsTitle => 'خيارات الاستيراد';

  @override
  String get importOptionsQuestion => 'كيف تريد استيراد البيانات؟';

  @override
  String get replaceModeTitle => 'استبدال';

  @override
  String get replaceModeDescription => 'استبدال جميع البيانات الموجودة';

  @override
  String get mergeModeTitle => 'دمج';

  @override
  String get mergeModeDescription => 'الدمج مع البيانات الموجودة';

  @override
  String get appendModeTitle => 'إلحاق';

  @override
  String get appendModeDescription => 'إضافة السجلات الجديدة فقط';

  @override
  String get warningTitle => '⚠️ تحذير';

  @override
  String get replaceWarningMessage =>
      'سيؤدي هذا إلى استبدال جميع بياناتك الموجودة. هل أنت متأكد أنك تريد المتابعة؟';

  @override
  String get replaceAllButton => 'استبدال الكل';

  @override
  String get fileLabel => 'الملف';

  @override
  String get sizeLabel => 'الحجم';

  @override
  String get recordsLabel => 'السجلات';

  @override
  String get usageRecordsLabel => 'سجلات الاستخدام';

  @override
  String get focusSessionsLabel => 'جلسات التركيز';

  @override
  String get appMetadataLabel => 'بيانات التطبيق الوصفية';

  @override
  String get updatedLabel => 'تم التحديث';

  @override
  String get skippedLabel => 'تم التخطي';

  @override
  String get activityTrackingSection => 'تتبع النشاط';

  @override
  String get idleDetectionTitle => 'اكتشاف الخمول';

  @override
  String get idleDetectionDescription => 'إيقاف التتبع عند عدم النشاط';

  @override
  String get keepActiveDuringMediaTitle => 'الإبقاء نشطًا أثناء تشغيل الوسائط';

  @override
  String get keepActiveDuringMediaDescription =>
      'تجاهل إيقاف الخمول أثناء تشغيل الفيديو أو الصوت (مثل يوتيوب ونتفليكس)';

  @override
  String get pauseOnWindowBlurTitle =>
      'إيقاف مؤقت عند فقدان التركيز عن النافذة';

  @override
  String get pauseOnWindowBlurDescription =>
      'إيقاف التتبع مؤقتًا عندما تفقد نافذة المتصفح التركيز';

  @override
  String get ignoreWindowBlurOnMediaTitle =>
      'تجاهل فقدان التركيز عن النافذة أثناء تشغيل الوسائط';

  @override
  String get ignoreWindowBlurOnMediaDescription =>
      'الإبقاء على التتبع نشطًا عند التبديل بين الشاشات أثناء تشغيل الفيديو أو الصوت';

  @override
  String get pauseOnTabUnfocusTitle =>
      'إيقاف مؤقت عند تبديل أو فقدان التركيز عن التبويب';

  @override
  String get pauseOnTabUnfocusDescription =>
      'إيقاف التتبع مؤقتًا عندما يكون التبويب غير نشط أو في الخلفية';

  @override
  String get idleTimeoutTitle => 'مهلة الخمول';

  @override
  String idleTimeoutDescription(String timeout) {
    return 'الوقت قبل اعتبارك خاملاً ($timeout)';
  }

  @override
  String get advancedWarning =>
      'قد تزيد الميزات المتقدمة من استخدام الموارد. قم بالتمكين فقط إذا لزم الأمر.';

  @override
  String get monitorAudioTitle => 'مراقبة صوت النظام';

  @override
  String get monitorAudioDescription => 'اكتشاف النشاط من تشغيل الصوت';

  @override
  String get audioSensitivityTitle => 'حساسية الصوت';

  @override
  String audioSensitivityDescription(String value) {
    return 'عتبة الاكتشاف ($value)';
  }

  @override
  String get monitorControllersTitle => 'مراقبة أذرع التحكم';

  @override
  String get monitorControllersDescription => 'اكتشاف أذرع تحكم Xbox/XInput';

  @override
  String get monitorHIDTitle => 'مراقبة أجهزة HID';

  @override
  String get monitorHIDDescription =>
      'اكتشاف عجلات القيادة والأجهزة اللوحية والأجهزة المخصصة';

  @override
  String get setIdleTimeoutTitle => 'تعيين مهلة الخمول';

  @override
  String get idleTimeoutDialogDescription =>
      'اختر المدة التي يجب الانتظار قبل اعتبارك خاملاً:';

  @override
  String get seconds30 => '30 ثانية';

  @override
  String get minute1 => 'دقيقة واحدة';

  @override
  String get minutes2 => 'دقيقتان';

  @override
  String get minutes5 => '5 دقائق';

  @override
  String get minutes10 => '10 دقائق';

  @override
  String get customOption => 'مخصص';

  @override
  String get customDurationTitle => 'مدة مخصصة';

  @override
  String get minutesLabel => 'الدقائق';

  @override
  String get secondsLabel => 'الثواني';

  @override
  String get minAbbreviation => 'د';

  @override
  String get secAbbreviation => 'ث';

  @override
  String totalLabel(String duration) {
    return 'الإجمالي: $duration';
  }

  @override
  String minimumError(String value) {
    return 'الحد الأدنى هو $value';
  }

  @override
  String maximumError(String value) {
    return 'الحد الأقصى هو $value';
  }

  @override
  String rangeInfo(String min, String max) {
    return 'النطاق: $min - $max';
  }

  @override
  String get saveButton => 'حفظ';

  @override
  String timeFormatSeconds(int seconds) {
    return '$secondsث';
  }

  @override
  String get timeFormatMinute => '1 د';

  @override
  String timeFormatMinutes(int minutes) {
    return '$minutes د';
  }

  @override
  String timeFormatMinutesSeconds(int minutes, int seconds) {
    return '$minutes د $secondsث';
  }

  @override
  String get themeLight => 'فاتح';

  @override
  String get themeDark => 'داكن';

  @override
  String get themeSystem => 'النظام';

  @override
  String get themeTitle => 'المظهر';

  @override
  String get themeDescription => 'نمط ألوان التطبيق';

  @override
  String get voiceGenderTitle => 'جنس الصوت';

  @override
  String get voiceGenderDescription => 'اختر جنس الصوت لإشعارات المؤقت';

  @override
  String get voiceGenderMale => 'ذكر';

  @override
  String get voiceGenderFemale => 'أنثى';

  @override
  String get alertsLimitsSubtitle =>
      'إدارة حدود وقت الشاشة والإشعارات الخاصة بك';

  @override
  String get applicationsSubtitle => 'إدارة التطبيقات المتتبعة الخاصة بك';

  @override
  String applicationCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تطبيق',
    );
    return '$_temp0';
  }

  @override
  String get noApplicationsFound => 'لم يتم العثور على تطبيقات';

  @override
  String get tryAdjustingFilters => 'حاول ضبط المرشحات الخاصة بك';

  @override
  String get configureAppSettings => 'تكوين إعدادات التطبيق';

  @override
  String get behaviorSection => 'السلوك';

  @override
  String helpSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count سؤال عبر 7 فئات',
    );
    return '$_temp0';
  }

  @override
  String get searchForHelp => 'البحث عن المساعدة...';

  @override
  String get quickNavGeneral => 'عام';

  @override
  String get quickNavApps => 'التطبيقات';

  @override
  String get quickNavReports => 'التقارير';

  @override
  String get quickNavFocus => 'التركيز';

  @override
  String get noResultsFound => 'لم يتم العثور على نتائج';

  @override
  String get tryDifferentKeywords => 'حاول البحث بكلمات مفتاحية مختلفة';

  @override
  String get clearSearch => 'مسح البحث';

  @override
  String get greetingMorning => 'صباح الخير! هذا ملخص نشاطك.';

  @override
  String get greetingAfternoon => 'مساء الخير! هذا ملخص نشاطك.';

  @override
  String get greetingEvening => 'مساء الخير! هذا ملخص نشاطك.';

  @override
  String get screenTimeProgress => 'وقت\nالشاشة';

  @override
  String get productiveScoreProgress => 'نقاط\nالإنتاجية';

  @override
  String get focusModeSubtitle => 'ابق مركزًا، كن منتجًا';

  @override
  String get thisWeek => 'هذا الأسبوع';

  @override
  String get sessions => 'الجلسات';

  @override
  String get totalTime => 'الوقت الإجمالي';

  @override
  String get avgLength => 'متوسط المدة';

  @override
  String get focusTime => 'وقت التركيز';

  @override
  String get paused => 'متوقف مؤقتًا';

  @override
  String get shortBreakStatus => 'استراحة قصيرة';

  @override
  String get longBreakStatus => 'استراحة طويلة';

  @override
  String get readyToFocus => 'جاهز للتركيز';

  @override
  String get focus => 'تركيز';

  @override
  String get restartSession => 'إعادة تشغيل الجلسة';

  @override
  String get skipToNext => 'الانتقال إلى التالي';

  @override
  String get settings => 'الإعدادات';

  @override
  String sessionsCompleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count جلسة مكتملة',
    );
    return '$_temp0';
  }

  @override
  String get focusModePreset => 'إعداد مسبق لوضع التركيز';

  @override
  String get focusDuration => 'مدة التركيز';

  @override
  String minutesFormat(int minutes) {
    return '$minutes دقيقة';
  }

  @override
  String get shortBreakDuration => 'استراحة قصيرة';

  @override
  String get longBreakDuration => 'استراحة طويلة';

  @override
  String get enableSounds => 'تفعيل الأصوات';

  @override
  String get focus_mode_this_week => 'هذا الأسبوع';

  @override
  String get focus_mode_best_day => 'أفضل يوم';

  @override
  String focus_mode_sessions_count(int count) {
    return '$count جلسة';
  }

  @override
  String get focus_mode_no_data_yet => 'لا توجد بيانات حتى الآن';

  @override
  String get chart_current => 'الحالي';

  @override
  String get chart_previous => 'السابق';

  @override
  String get permission_error => 'خطأ في الإذن';

  @override
  String get notification_permission_denied => 'تم رفض إذن الإشعار';

  @override
  String get notification_permission_denied_message =>
      'يحتاج ScreenTime إلى إذن الإشعار لإرسال التنبيهات والتذكيرات.\n\nهل تريد فتح إعدادات النظام لتمكين الإشعارات؟';

  @override
  String get notification_permission_denied_hint =>
      'افتح إعدادات النظام لتمكين إشعارات ScreenTime.';

  @override
  String get notification_permission_required => 'مطلوب إذن الإشعار';

  @override
  String get notification_permission_required_message =>
      'يحتاج ScreenTime إلى إذن لإرسال الإشعارات إليك.';

  @override
  String get open_settings => 'فتح الإعدادات';

  @override
  String get allow_notifications => 'السماح بالإشعارات';

  @override
  String get permission_allowed => 'مسموح';

  @override
  String get permission_denied => 'مرفوض';

  @override
  String get permission_not_set => 'غير محدد';

  @override
  String get on => 'تشغيل';

  @override
  String get off => 'إيقاف';

  @override
  String get enable_notification_permission_hint =>
      'قم بتمكين إذن الإشعار لتلقي التنبيهات';

  @override
  String minutes_format(int minutes) {
    return '$minutes دقيقة';
  }

  @override
  String get chart_average => 'المتوسط';

  @override
  String get chart_peak => 'الذروة';

  @override
  String get chart_lowest => 'الأدنى';

  @override
  String get active => 'نشط';

  @override
  String get disabled => 'معطل';

  @override
  String get advanced_options => 'خيارات متقدمة';

  @override
  String get sync_ready => 'المزامنة جاهزة';

  @override
  String get success => 'نجاح';

  @override
  String get destructive_badge => 'مدمر';

  @override
  String get recommended_badge => 'موصى به';

  @override
  String get safe_badge => 'آمن';

  @override
  String get overview => 'نظرة عامة';

  @override
  String get patterns => 'الأنماط';

  @override
  String get apps => 'التطبيقات';

  @override
  String get sortAscending => 'ترتيب تصاعدي';

  @override
  String get sortDescending => 'ترتيب تنازلي';

  @override
  String applicationsShowing(int count) {
    return 'عرض $count تطبيق';
  }

  @override
  String valueLabel(String value) {
    return 'القيمة: $value';
  }

  @override
  String appsCount(int count) {
    return '$count تطبيق';
  }

  @override
  String categoriesCount(int count) {
    return '$count فئة';
  }

  @override
  String get systemNotificationsDisabled =>
      'تم تعطيل إشعارات النظام. قم بتمكينها في إعدادات النظام لتنبيهات التركيز.';

  @override
  String get openSystemSettings => 'فتح إعدادات النظام';

  @override
  String get appNotificationsDisabled =>
      'تم تعطيل الإشعارات في إعدادات التطبيق. قم بتمكينها لتلقي تنبيهات التركيز.';

  @override
  String get goToSettings => 'الانتقال إلى الإعدادات';

  @override
  String get focusModeNotificationsDisabled =>
      'تم تعطيل إشعارات وضع التركيز. قم بتمكينها لتلقي تنبيهات الجلسة.';

  @override
  String get notificationsDisabled => 'الإشعارات معطلة';

  @override
  String get dontShowAgain => 'لا تظهر مرة أخرى';

  @override
  String get systemSettingsRequired => 'مطلوب إعدادات النظام';

  @override
  String get notificationsDisabledSystemLevel =>
      'تم تعطيل الإشعارات على مستوى النظام. للتمكين:';

  @override
  String get step1OpenSystemSettings =>
      '1. افتح إعدادات النظام (تفضيلات النظام)';

  @override
  String get step2GoToNotifications => '2. انتقل إلى الإشعارات';

  @override
  String get step3FindApp => '3. ابحث عن Scolect وحدده';

  @override
  String get step4EnableNotifications => '4. قم بتمكين \"السماح بالإشعارات\"';

  @override
  String get returnToAppMessage => 'ثم عد إلى هذا التطبيق وستعمل الإشعارات.';

  @override
  String get gotIt => 'فهمت';

  @override
  String get noSessionsYet => 'لا توجد جلسات حتى الآن';

  @override
  String applicationsTracked(int count) {
    return 'تم تتبع $count تطبيق';
  }

  @override
  String get applicationHeader => 'التطبيق';

  @override
  String get currentUsageHeader => 'الاستخدام الحالي';

  @override
  String get dailyLimitHeader => 'الحد اليومي';

  @override
  String get edit => 'تحرير';

  @override
  String get showPopupNotifications => 'عرض الإشعارات المنبثقة';

  @override
  String get moreFrequentReminders => 'تذكيرات أكثر تكرارًا';

  @override
  String get playSoundWithAlerts => 'تشغيل الصوت مع التنبيهات';

  @override
  String get systemTrayNotifications => 'إشعارات علبة النظام';

  @override
  String screenTimeUsed(String current, String limit) {
    return 'تم استخدام $current / $limit';
  }

  @override
  String get todaysScreenTime => 'وقت الشاشة اليوم';

  @override
  String get activeLimits => 'الحدود النشطة';

  @override
  String get nearLimit => 'قريب من الحد';

  @override
  String get colorPickerSpectrum => 'الطيف';

  @override
  String get colorPickerPresets => 'الإعدادات المسبقة';

  @override
  String get colorPickerSliders => 'أشرطة التمرير';

  @override
  String get colorPickerBasicColors => 'الألوان الأساسية';

  @override
  String get colorPickerExtendedPalette => 'لوحة الألوان الموسعة';

  @override
  String get colorPickerRed => 'أحمر';

  @override
  String get colorPickerGreen => 'أخضر';

  @override
  String get colorPickerBlue => 'أزرق';

  @override
  String get colorPickerHue => 'درجة اللون';

  @override
  String get colorPickerSaturation => 'التشبع';

  @override
  String get colorPickerBrightness => 'السطوع';

  @override
  String get colorPickerHexColor => 'اللون السداسي عشري';

  @override
  String get colorPickerHexPlaceholder => 'RRGGBB';

  @override
  String get colorPickerRGB => 'RGB';

  @override
  String get select => 'تحديد';

  @override
  String get themeCustomization => 'تخصيص السمة';

  @override
  String get chooseThemePreset => 'اختر إعداداً مسبقاً للسمة';

  @override
  String get yourCustomThemes => 'السمات المخصصة الخاصة بك';

  @override
  String get createCustomTheme => 'إنشاء سمة مخصصة';

  @override
  String get designOwnColorScheme => 'صمم نظام الألوان الخاص بك';

  @override
  String get newTheme => 'سمة جديدة';

  @override
  String get editCurrentTheme => 'تحرير السمة الحالية';

  @override
  String customizeColorsFor(String themeName) {
    return 'تخصيص الألوان لـ $themeName';
  }

  @override
  String customThemeNumber(int number) {
    return 'السمة المخصصة $number';
  }

  @override
  String get deleteCustomTheme => 'حذف السمة المخصصة';

  @override
  String confirmDeleteTheme(String themeName) {
    return 'هل أنت متأكد من أنك تريد حذف \"$themeName\"؟';
  }

  @override
  String get delete => 'حذف';

  @override
  String get customizeTheme => 'تخصيص السمة';

  @override
  String get preview => 'معاينة';

  @override
  String get themeName => 'اسم السمة';

  @override
  String get brandColors => 'ألوان العلامة التجارية';

  @override
  String get lightTheme => 'السمة الفاتحة';

  @override
  String get darkTheme => 'السمة الداكنة';

  @override
  String get reset => 'إعادة تعيين';

  @override
  String get saveTheme => 'حفظ السمة';

  @override
  String get customTheme => 'سمة مخصصة';

  @override
  String get primaryColors => 'الألوان الأساسية';

  @override
  String get primaryColorsDesc =>
      'ألوان التمييز الرئيسية المستخدمة في جميع أنحاء التطبيق';

  @override
  String get primaryAccent => 'التمييز الأساسي';

  @override
  String get primaryAccentDesc =>
      'لون العلامة التجارية الرئيسي، الأزرار، الروابط';

  @override
  String get secondaryAccent => 'التمييز الثانوي';

  @override
  String get secondaryAccentDesc => 'تمييز تكميلي للتدرجات';

  @override
  String get semanticColors => 'الألوان الدلالية';

  @override
  String get semanticColorsDesc => 'الألوان التي تنقل المعنى والحالة';

  @override
  String get successColor => 'لون النجاح';

  @override
  String get successColorDesc => 'الإجراءات الإيجابية، التأكيدات';

  @override
  String get warningColor => 'لون التحذير';

  @override
  String get warningColorDesc => 'التحذير، الحالات المعلقة';

  @override
  String get errorColor => 'لون الخطأ';

  @override
  String get errorColorDesc => 'الأخطاء، الإجراءات المدمرة';

  @override
  String get backgroundColors => 'ألوان الخلفية';

  @override
  String get backgroundColorsLightDesc => 'أسطح الخلفية الرئيسية للوضع الفاتح';

  @override
  String get backgroundColorsDarkDesc => 'أسطح الخلفية الرئيسية للوضع الداكن';

  @override
  String get background => 'الخلفية';

  @override
  String get backgroundDesc => 'خلفية التطبيق الرئيسية';

  @override
  String get surface => 'السطح';

  @override
  String get surfaceDesc => 'البطاقات، مربعات الحوار، الأسطح المرتفعة';

  @override
  String get surfaceSecondary => 'السطح الثانوي';

  @override
  String get surfaceSecondaryDesc => 'البطاقات الثانوية، الأشرطة الجانبية';

  @override
  String get border => 'الحدود';

  @override
  String get borderDesc => 'الفواصل، حدود البطاقات';

  @override
  String get textColors => 'ألوان النص';

  @override
  String get textColorsLightDesc => 'ألوان الطباعة للوضع الفاتح';

  @override
  String get textColorsDarkDesc => 'ألوان الطباعة للوضع الداكن';

  @override
  String get textPrimary => 'النص الأساسي';

  @override
  String get textPrimaryDesc => 'العناوين، النص المهم';

  @override
  String get textSecondary => 'النص الثانوي';

  @override
  String get textSecondaryDesc => 'الأوصاف، التسميات التوضيحية';

  @override
  String previewMode(String mode) {
    return 'المعاينة: وضع $mode';
  }

  @override
  String get dark => 'داكن';

  @override
  String get light => 'فاتح';

  @override
  String get sampleCardTitle => 'عنوان البطاقة النموذجية';

  @override
  String get sampleSecondaryText => 'هذا نص ثانوي يظهر أدناه.';

  @override
  String get primary => 'أساسي';

  @override
  String get secondary => 'ثانوي';

  @override
  String get warning => 'تحذير';

  @override
  String get launchAtStartupTitle => 'التشغيل عند بدء التشغيل';

  @override
  String get launchAtStartupDescription =>
      'بدء Scolect تلقائيًا عند تسجيل الدخول إلى جهاز الكمبيوتر الخاص بك';

  @override
  String get inputMonitoringPermissionTitle => 'مراقبة لوحة المفاتيح غير متاحة';

  @override
  String get inputMonitoringPermissionDescription =>
      'يرجى تمكين إذن مراقبة الإدخال لتتبع نشاط لوحة المفاتيح. يتم حاليًا مراقبة إدخال الماوس فقط.';

  @override
  String get openSettings => 'فتح الإعدادات';

  @override
  String get permissionGrantedTitle => 'تم منح الإذن';

  @override
  String get permissionGrantedDescription =>
      'يجب إعادة تشغيل التطبيق لتفعيل مراقبة الإدخال.';

  @override
  String get continueButton => 'متابعة';

  @override
  String get restartRequiredTitle => 'إعادة التشغيل مطلوبة';

  @override
  String get restartRequiredDescription =>
      'لتفعيل مراقبة لوحة المفاتيح، يجب إعادة تشغيل التطبيق. هذا مطلوب من قبل macOS.';

  @override
  String get restartNote =>
      'سيتم إعادة تشغيل التطبيق تلقائيًا بعد إعادة التشغيل.';

  @override
  String get restartNow => 'إعادة التشغيل الآن';

  @override
  String get restartLater => 'إعادة التشغيل لاحقًا';

  @override
  String get restartFailedTitle => 'فشل إعادة التشغيل';

  @override
  String get restartFailedMessage =>
      'تعذر إعادة تشغيل التطبيق تلقائيًا. يرجى الخروج (Cmd+Q) وإعادة تشغيله يدويًا.';

  @override
  String get exportAnalyticsReport => 'تصدير تقرير التحليلات';

  @override
  String get chooseExportFormat => 'اختر صيغة التصدير:';

  @override
  String get beautifulExcelReport => 'تقرير إكسل جميل';

  @override
  String get beautifulExcelReportDescription =>
      'جدول بيانات ملون وجميل مع رسوم بيانية ورموز تعبيرية ورؤى ✨';

  @override
  String get excelReportIncludes => 'يتضمن تقرير الإكسل:';

  @override
  String get summarySheetDescription =>
      '📊 ورقة الملخص - المقاييس الرئيسية مع الاتجاهات';

  @override
  String get dailyBreakdownDescription =>
      '📅 التفصيل اليومي - أنماط الاستخدام المرئية';

  @override
  String get appsSheetDescription =>
      '📱 ورقة التطبيقات - تصنيفات التطبيقات التفصيلية';

  @override
  String get insightsDescription => '💡 رؤى - توصيات ذكية';

  @override
  String get beautifulExcelExportSuccess =>
      'تم تصدير تقرير الإكسل الجميل بنجاح! 🎉';

  @override
  String failedToExportReport(String error) {
    return 'فشل في تصدير التقرير: $error';
  }

  @override
  String get exporting => 'جاري التصدير...';

  @override
  String get exportExcel => 'تصدير إكسل';

  @override
  String get saveAnalyticsReport => 'حفظ تقرير التحليلات';

  @override
  String analyticsReportFileName(String timestamp) {
    return 'تقرير_التحليلات_$timestamp.xlsx';
  }

  @override
  String get usageAnalyticsReportTitle => 'تقرير تحليل الاستخدام';

  @override
  String get generated => 'تم الإنشاء:';

  @override
  String get period => 'الفترة:';

  @override
  String dateRangeValue(String startDate, String endDate) {
    return '$startDate إلى $endDate';
  }

  @override
  String get keyMetrics => 'المقاييس الرئيسية';

  @override
  String get metric => 'المقياس';

  @override
  String get value => 'القيمة';

  @override
  String get change => 'التغيير';

  @override
  String get trend => 'الاتجاه';

  @override
  String get productivityRate => 'معدل الإنتاجية';

  @override
  String get trendUp => 'ارتفاع';

  @override
  String get trendDown => 'انخفاض';

  @override
  String get trendExcellent => 'ممتاز';

  @override
  String get trendGood => 'جيد';

  @override
  String get trendNeedsImprovement => 'يحتاج تحسين';

  @override
  String get trendActive => 'نشط';

  @override
  String get trendNone => 'لا يوجد';

  @override
  String get trendTop => 'الأعلى';

  @override
  String get category => 'الفئة';

  @override
  String get percentage => 'النسبة المئوية';

  @override
  String get visual => 'مرئي';

  @override
  String get statistics => 'الإحصائيات';

  @override
  String get averageDaily => 'المعدل اليومي';

  @override
  String get highestDay => 'أعلى يوم';

  @override
  String get lowestDay => 'أدنى يوم';

  @override
  String get day => 'اليوم';

  @override
  String get applicationUsageDetails => 'تفاصيل استخدام التطبيقات';

  @override
  String get totalApps => 'إجمالي التطبيقات:';

  @override
  String get productiveApps => 'التطبيقات المنتجة:';

  @override
  String get rank => 'الترتيب';

  @override
  String get application => 'التطبيق';

  @override
  String get time => 'الوقت';

  @override
  String get percentOfTotal => '% من الإجمالي';

  @override
  String get type => 'النوع';

  @override
  String get usageLevel => 'مستوى الاستخدام';

  @override
  String get leisure => 'ترفيه';

  @override
  String get usageLevelVeryHigh => 'عالي جداً ||||||||';

  @override
  String get usageLevelHigh => 'عالي ||||||';

  @override
  String get usageLevelMedium => 'متوسط ||||';

  @override
  String get usageLevelLow => 'منخفض ||';

  @override
  String get keyInsightsTitle => 'الرؤى والتوصيات الرئيسية';

  @override
  String get personalizedRecommendations => 'توصيات مخصصة';

  @override
  String insightHighDailyUsage(String hours) {
    return 'استخدام يومي مرتفع: أنت تستخدم في المتوسط $hours ساعات يومياً من وقت الشاشة';
  }

  @override
  String insightLowDailyUsage(String hours) {
    return 'استخدام يومي منخفض: أنت تستخدم في المتوسط $hours ساعات يومياً - توازن رائع!';
  }

  @override
  String insightModerateUsage(String hours) {
    return 'استخدام معتدل: في المتوسط $hours ساعات يومياً من وقت الشاشة';
  }

  @override
  String insightExcellentProductivity(String percentage) {
    return 'إنتاجية ممتازة: $percentage% من وقت شاشتك هو عمل منتج!';
  }

  @override
  String insightGoodProductivity(String percentage) {
    return 'إنتاجية جيدة: $percentage% من وقت شاشتك منتج';
  }

  @override
  String insightLowProductivity(String percentage) {
    return 'تنبيه إنتاجية منخفضة: فقط $percentage% من وقت الشاشة منتج';
  }

  @override
  String insightFocusSessions(int count, String avgPerDay) {
    return 'جلسات التركيز: أكملت $count جلسة ($avgPerDay في اليوم في المتوسط)';
  }

  @override
  String insightGreatFocusHabit(int count) {
    return 'عادة تركيز رائعة: لقد بنيت روتين تركيز مذهل مع $count جلسة مكتملة!';
  }

  @override
  String get insightNoFocusSessions =>
      'لا توجد جلسات تركيز: فكر في استخدام وضع التركيز لتعزيز إنتاجيتك';

  @override
  String insightScreenTimeTrend(String direction, String percentage) {
    return 'اتجاه وقت الشاشة: استخدامك $direction بنسبة $percentage% مقارنة بالفترة السابقة';
  }

  @override
  String insightProductiveTimeTrend(String direction, String percentage) {
    return 'اتجاه الوقت المنتج: وقتك المنتج $direction بنسبة $percentage% مقارنة بالفترة السابقة';
  }

  @override
  String get directionIncreased => 'زاد';

  @override
  String get directionDecreased => 'انخفض';

  @override
  String insightTopCategory(String category, String percentage) {
    return 'الفئة الأعلى: $category تهيمن بنسبة $percentage% من إجمالي وقتك';
  }

  @override
  String insightMostUsedApp(
      String appName, String percentage, String duration) {
    return 'التطبيق الأكثر استخداماً: $appName يمثل $percentage% من وقتك ($duration)';
  }

  @override
  String insightUsageVaries(String highDay, String multiplier, String lowDay) {
    return 'الاستخدام يختلف بشكل كبير: $highDay كان لديه استخدام أكثر بـ$multiplier مرة من $lowDay';
  }

  @override
  String get insightNoInsights => 'لا تتوفر رؤى مهمة';

  @override
  String get recScheduleFocusSessions =>
      'حاول جدولة المزيد من جلسات التركيز طوال يومك لتعزيز الإنتاجية';

  @override
  String get recSetAppLimits => 'فكر في وضع حدود على تطبيقات الترفيه';

  @override
  String get recAimForFocusSessions =>
      'اهدف إلى 1-2 جلسة تركيز على الأقل يومياً لبناء عادة ثابتة';

  @override
  String get recTakeBreaks =>
      'وقت شاشتك اليومي مرتفع جداً. حاول أخذ فترات راحة منتظمة باستخدام قاعدة 20-20-20';

  @override
  String get recSetDailyGoals =>
      'فكر في تحديد أهداف يومية لوقت الشاشة لتقليل الاستخدام تدريجياً';

  @override
  String get recBalanceEntertainment =>
      'تطبيقات الترفيه تستهلك جزءاً كبيراً من وقتك. فكر في التوازن مع أنشطة أكثر إنتاجية';

  @override
  String get recReviewUsagePatterns =>
      'زاد وقت شاشتك بشكل كبير. راجع أنماط استخدامك وضع حدوداً';

  @override
  String get recScheduleFocusedWork =>
      'انخفض وقتك المنتج. حاول جدولة فترات عمل مركزة في تقويمك';

  @override
  String get recKeepUpGreatWork =>
      'واصل العمل الرائع! عادات وقت الشاشة لديك تبدو صحية';

  @override
  String get recContinueFocusSessions =>
      'استمر في استخدام جلسات التركيز للحفاظ على الإنتاجية';

  @override
  String get sheetSummary => 'الملخص';

  @override
  String get sheetDailyBreakdown => 'التفصيل اليومي';

  @override
  String get sheetApps => 'التطبيقات';

  @override
  String get sheetInsights => 'الرؤى';

  @override
  String get statusHeader => 'الحالة';

  @override
  String workSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count جلسات عمل',
      one: 'جلسة عمل واحدة',
    );
    return '$_temp0';
  }

  @override
  String get complete => 'مكتمل';

  @override
  String get inProgress => 'قيد التقدم';

  @override
  String get workTime => 'وقت العمل';

  @override
  String get breakTime => 'وقت الاستراحة';

  @override
  String get phasesCompleted => 'المراحل المكتملة';

  @override
  String hourMinuteFormat(String hours, String minutes) {
    return '$hours ساعة $minutes دقيقة';
  }

  @override
  String hourOnlyFormat(String hours) {
    return '$hours ساعة';
  }

  @override
  String minuteFormat(String minutes) {
    return '$minutes دقيقة';
  }

  @override
  String sessionsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count جلسات',
      one: 'جلسة واحدة',
    );
    return '$_temp0';
  }

  @override
  String get workPhases => 'مراحل العمل';

  @override
  String get averageLength => 'متوسط المدة';

  @override
  String get mostProductive => 'الأكثر إنتاجية';

  @override
  String get work => 'عمل';

  @override
  String get breaks => 'استراحات';

  @override
  String get none => 'لا يوجد';

  @override
  String minuteShortFormat(String minutes) {
    return '$minutesد';
  }

  @override
  String get importTheme => 'استيراد السمة';

  @override
  String get exportTheme => 'تصدير السمة';

  @override
  String get import => 'استيراد';

  @override
  String get export => 'تصدير';

  @override
  String get chooseExportMethod => 'اختر طريقة تصدير السمة:';

  @override
  String get saveAsFile => 'حفظ كملف';

  @override
  String get saveThemeAsJSONFile => 'حفظ السمة كملف JSON على جهازك';

  @override
  String get copyToClipboard => 'نسخ إلى الحافظة';

  @override
  String get copyThemeJSONToClipboard => 'نسخ بيانات السمة إلى الحافظة';

  @override
  String get share => 'مشاركة';

  @override
  String get shareThemeViaSystemSheet =>
      'مشاركة السمة باستخدام ورقة المشاركة للنظام';

  @override
  String get chooseImportMethod => 'اختر طريقة استيراد السمة:';

  @override
  String get loadFromFile => 'تحميل من ملف';

  @override
  String get selectJSONFileFromDevice => 'اختر ملف JSON للسمة من جهازك';

  @override
  String get pasteFromClipboard => 'لصق من الحافظة';

  @override
  String get importFromClipboardJSON =>
      'استيراد السمة من بيانات JSON في الحافظة';

  @override
  String get importFromFile => 'استيراد السمة من ملف';

  @override
  String get clipboardImportTitle => 'الاستيراد من الحافظة';

  @override
  String get clipboardImportDescription =>
      'الصق أو عدّل بيانات JSON الخاصة بالسمة أدناه:';

  @override
  String get clipboardImportPlaceholder => 'الصق JSON الخاص بالسمة هنا...';

  @override
  String clipboardImportErrorLoadFailed(String error) {
    return 'فشل تحميل الحافظة: $error';
  }

  @override
  String get clipboardImportErrorNotJsonObject => 'المتوقع كائن JSON';

  @override
  String clipboardImportErrorMissingField(String field) {
    return 'الحقل المطلوب مفقود: $field';
  }

  @override
  String get clipboardImportErrorInvalidJson => 'تنسيق JSON غير صالح';

  @override
  String get clipboardImportValidData => 'بيانات السمة صالحة';

  @override
  String get themeCreatedSuccessfully => 'تم إنشاء السمة بنجاح!';

  @override
  String get themeUpdatedSuccessfully => 'تم تحديث السمة بنجاح!';

  @override
  String get themeDeletedSuccessfully => 'تم حذف السمة بنجاح!';

  @override
  String get themeExportedSuccessfully => 'تم تصدير السمة بنجاح!';

  @override
  String get themeCopiedToClipboard => 'تم نسخ السمة إلى الحافظة!';

  @override
  String themeImportedSuccessfully(String themeName) {
    return 'تم استيراد السمة \"$themeName\" بنجاح!';
  }

  @override
  String get noThemeDataFound => 'لم يتم العثور على بيانات السمة';

  @override
  String get invalidThemeFormat =>
      'تنسيق السمة غير صالح. يرجى التحقق من بيانات JSON.';

  @override
  String get trackingModeTitle => 'وضع التتبع';

  @override
  String get trackingModeDescription => 'اختر كيفية تتبع استخدام التطبيق';

  @override
  String get trackingModePolling => 'قياسي (موارد منخفضة)';

  @override
  String get trackingModePrecise => 'دقيق (دقة عالية)';

  @override
  String get trackingModePollingHint => 'يتحقق كل دقيقة - استخدام أقل للموارد';

  @override
  String get trackingModePreciseHint =>
      'تتبع في الوقت الفعلي - دقة أعلى، موارد أكثر';

  @override
  String get trackingModeChangeError =>
      'فشل في تغيير وضع التتبع. يرجى المحاولة مرة أخرى.';

  @override
  String get errorTitle => 'خطأ';

  @override
  String get monitorKeyboardTitle => 'مراقبة لوحة المفاتيح';

  @override
  String get monitorKeyboardDescription =>
      'تتبع نشاط لوحة المفاتيح لاكتشاف وجود المستخدم';

  @override
  String get changelogWhatsNew => 'ما الجديد';

  @override
  String changelogReleasedOn(String date) {
    return 'صدر في $date';
  }

  @override
  String get changelogNoContent => 'لا يتوفر سجل تغييرات لهذا الإصدار.';

  @override
  String get changelogUnableToLoad => 'تعذر تحميل سجل التغييرات';

  @override
  String get changelogErrorDescription =>
      'تعذر استرداد سجل التغييرات لهذا الإصدار. يرجى التحقق من اتصالك بالإنترنت أو زيارة صفحة الإصدارات على GitHub.';

  @override
  String get allTracking => 'كل التطبيقات';

  @override
  String get notTracking => 'غير متتبعة';

  @override
  String get allVisibility => 'الكل';

  @override
  String get visible => 'مرئية';

  @override
  String get hidden => 'مخفية';

  @override
  String get todaysLimitUsage => 'استخدام الحد اليومي';

  @override
  String get thisWeekAtAGlance => 'نظرة على هذا الأسبوع';

  @override
  String get hourlyActivityHeatmap => 'خريطة النشاط بالساعة';

  @override
  String get productivityScore => 'درجة الإنتاجية';

  @override
  String get streaks => 'الأيام المتتالية';

  @override
  String get weekOverWeek => 'مقارنة أسبوعية';

  @override
  String get sameAsLastWeek => 'مثل الأسبوع الماضي';

  @override
  String moreUsageThanLastWeek(String percent) {
    return 'أكثر بنسبة $percent% من الأسبوع الماضي';
  }

  @override
  String lessUsageThanLastWeek(String percent) {
    return 'أقل بنسبة $percent% من الأسبوع الماضي';
  }

  @override
  String limitExceededBy(String duration) {
    return 'تم تجاوز الحد بمقدار $duration';
  }

  @override
  String timeRemaining(String duration) {
    return 'متبقي $duration';
  }

  @override
  String get totalSessions => 'إجمالي الجلسات';

  @override
  String get avgSession => 'متوسط الجلسة';

  @override
  String get mostActive => 'الأكثر نشاطًا';

  @override
  String get peakUsage => 'ذروة الاستخدام';

  @override
  String get dailyAverage => 'المتوسط اليومي';

  @override
  String get daysUsedInARow => 'أيام استخدام متتالية';

  @override
  String get daysSingular => 'يوم';

  @override
  String get daysPlural => 'أيام';

  @override
  String get daysOverLimitInARow => 'أيام متتالية فوق الحد';

  @override
  String get withinLimitAllWeek => 'ضمن الحد طوال الأسبوع';

  @override
  String get productivityScoreGreat => 'ممتاز';

  @override
  String get productivityScoreModerate => 'متوسط';

  @override
  String get productivityScoreNeedsAttention => 'يحتاج انتباه';

  @override
  String get productiveAppMotivation => 'تطبيق منتج — استمر';

  @override
  String get nonProductiveAppSuggestion => 'غير منتج — فكّر في تقليل الاستخدام';

  @override
  String get legendUsage => 'الاستخدام';

  @override
  String get legendAverage => 'المتوسط';

  @override
  String get legendLimit => 'الحد';

  @override
  String get chartPeak => 'الذروة';

  @override
  String overLimitBy(String duration) {
    return '+$duration فوق الحد';
  }

  @override
  String get noData => 'لا توجد بيانات';

  @override
  String get yesterday => 'أمس';

  @override
  String get changelog => 'سجل التغييرات';

  @override
  String get exportingLabel => 'جارٍ التصدير...';

  @override
  String get exportExcelLabel => 'تصدير Excel';

  @override
  String get dailyResetTimeTitle => 'وقت إعادة الضبط اليومي';

  @override
  String get dailyResetTimeDescription =>
      'اضبط الوقت الذي تتم فيه إعادة ضبط عداد وقت الشاشة ليوم جديد.';

  @override
  String narrativeTodaySpent(String timeStr) {
    return 'قضيت اليوم $timeStr على حاسوبك.';
  }

  @override
  String narrativeMostFocused(String start, String end) {
    return 'فترة تركيزك القصوى كانت من $start – $end.';
  }

  @override
  String narrativeFocusSessions(
      int focusSessions, int focusSessionsCount, int fsMinutes) {
    String _temp0 = intl.Intl.pluralLogic(
      focusSessionsCount,
      locale: localeName,
      other: 'جلسات',
      one: 'جلسة',
    );
    return 'أكملت $focusSessions $_temp0 تركيز بإجمالي ${fsMinutes}m.';
  }

  @override
  String narrativeCheckedAppShort(String topAppName, int topAppOpenCount) {
    return 'تفقدت $topAppName $topAppOpenCount مرات ولكنك أبقيت كل زيارة قصيرة.';
  }

  @override
  String narrativeCheckedAppLong(
      String topAppName, int topAppOpenCount, int topAppOpenCountPlural) {
    String _temp0 = intl.Intl.pluralLogic(
      topAppOpenCountPlural,
      locale: localeName,
      other: 'جلسات',
      one: 'جلسة',
    );
    return 'معظم وقتك على $topAppName كان في $topAppOpenCount $_temp0 فقط.';
  }

  @override
  String get narrativeToneSolid => 'يوم ممتاز.';

  @override
  String get narrativeToneDecent => 'تقدم جيد.';

  @override
  String get narrativeToneLight => 'يوم خفيف — لا بأس بذلك.';

  @override
  String get narrativeToneImprove => 'هناك مجال للتحسن غدًا.';

  @override
  String get habitDnaTitle => 'الحمض النووي لعاداتك';

  @override
  String habitDnaAnalyzed(int daysAnalyzed) {
    return 'تم تحليل $daysAnalyzed يوماً';
  }

  @override
  String get habitDnaChronotype => 'النمط الزمني';

  @override
  String get habitDnaWorkStyle => 'أسلوب العمل';

  @override
  String get habitDnaPeakFocus => 'ذروة التركيز';

  @override
  String get habitDnaAvgSession => 'متوسط الجلسة';

  @override
  String get habitDnaBestDay => 'أفضل يوم';

  @override
  String get habitDnaRoughDay => 'يوم صعب';

  @override
  String habitDnaKryptonite(String appName) {
    return 'أكبر مصدر تشتيت: $appName';
  }

  @override
  String get chronotypeMorning => 'شخص صباحي';

  @override
  String get chronotypeAfternoon => 'نشاط مسائي';

  @override
  String get chronotypeNight => 'بومة الليل';

  @override
  String get chronotypeMixed => 'مختلط';

  @override
  String get workStyleDeep => 'تركيز عميق';

  @override
  String get workStyleSwitcher => 'متنقل بين المهام';

  @override
  String get workStyleBalanced => 'متوازن';

  @override
  String timeFormatAm(int hour) {
    return '$hour ص';
  }

  @override
  String timeFormatPm(int hour) {
    return '$hour م';
  }

  @override
  String get timeFormatMidnight => 'منتصف الليل';

  @override
  String get timeFormatNoon => 'الظهر';

  @override
  String get weeklyStoryTitle => 'هذا الأسبوع';

  @override
  String weeklyStoryWeekNumber(int weekNumber) {
    return 'الأسبوع $weekNumber';
  }

  @override
  String weeklyStoryHeadline(int weekNumber, String timeStr) {
    return 'الأسبوع $weekNumber — $timeStr على الشاشة حتى الآن.';
  }

  @override
  String weeklyStoryReclaimed(String diff) {
    return 'لقد استعدت $diff مقارنة بالأسبوع 1.';
  }

  @override
  String weeklyStoryUp(String diff) {
    return 'وقت الشاشة زاد بمقدار $diff مقارنة بالأسبوع 1.';
  }

  @override
  String weeklyStoryImprovementArea(String timeLabel, String worstCat) {
    return 'لا يزال العمل جارياً على: $timeLabel في $worstCat.';
  }

  @override
  String get weekdayNameMonday => 'الاثنين';

  @override
  String get weekdayNameTuesday => 'الثلاثاء';

  @override
  String get weekdayNameWednesday => 'الأربعاء';

  @override
  String get weekdayNameThursday => 'الخميس';

  @override
  String get weekdayNameFriday => 'الجمعة';

  @override
  String get weekdayNameSaturday => 'السبت';

  @override
  String get weekdayNameSunday => 'الأحد';

  @override
  String get weekdayNameUnknown => 'ذلك اليوم';

  @override
  String get browserTitle => 'المتصفح';

  @override
  String get browserWebsiteTracking => 'تتبع المواقع';

  @override
  String get browserSubtitle => 'تتبع استخدامك للمواقع وإدارته';

  @override
  String get browserToday => 'اليوم';

  @override
  String get browserSites => 'المواقع';

  @override
  String get browserSevenDayActivity => 'نشاط 7 أيام';

  @override
  String get browserExtensionSettings => 'إعدادات الامتداد';

  @override
  String get browserSyncing => 'جارٍ المزامنة';

  @override
  String get browserTabOverview => 'نظرة عامة';

  @override
  String get browserTabWebsites => 'المواقع';

  @override
  String get browserTabCategories => 'الفئات';

  @override
  String get browserTabLimits => 'الحدود';

  @override
  String get browserTabHistory => 'السجل';

  @override
  String get browserHistoryTitle => 'نظرة أسبوعية';

  @override
  String get browserHistorySubtitle => 'وقت تصفحك خلال الأيام السبعة الماضية';

  @override
  String get browserHistoryNoData => 'لا توجد بيانات تصفح بعد';

  @override
  String get browserHistoryAvgPerDay => 'المتوسط / يوم';

  @override
  String get browserHistoryPeakDay => 'ذروة اليوم';

  @override
  String get browserHistoryTotalWeek => 'إجمالي هذا الأسبوع';

  @override
  String get browserHistoryTopSites => 'أكثر المواقع زيارةً هذا الأسبوع';

  @override
  String get browserTodayWebTime => 'وقت الويب اليوم';

  @override
  String get browserSitesVisited => 'المواقع المُزارة';

  @override
  String get browserPageVisits => 'زيارات الصفحات';

  @override
  String get browserTopSitesToday => 'أكثر المواقع زيارةً اليوم';

  @override
  String get browserViewAll => 'عرض الكل →';

  @override
  String get browserNoWebActivityTitle => 'لا نشاط على الويب اليوم بعد';

  @override
  String get browserNoActivityWebSubtitle => 'تصفح الويب لبدء تتبع وقتك';

  @override
  String get browserNoActivityDesktopSubtitle =>
      'ثبّت امتداد المتصفح لبدء التتبع';

  @override
  String get browserNoCategoriesTitle => 'لا توجد فئات بعد';

  @override
  String get browserNoCategoriesSubtitle => 'تظهر الفئات بعد تتبع المواقع';

  @override
  String get browserByCategory => 'حسب الفئة';

  @override
  String browserVisitCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count زيارة',
      one: 'زيارة واحدة',
    );
    return '$_temp0';
  }

  @override
  String get browserSearchPlaceholder => 'ابحث عن موقع أو نطاق…';

  @override
  String get browserFilterAllTracking => 'جميع التتبع';

  @override
  String get browserFilterTracked => 'مُتتبَّع';

  @override
  String get browserFilterUntracked => 'غير مُتتبَّع';

  @override
  String get browserFilterAllTypes => 'جميع الأنواع';

  @override
  String get browserFilterUnproductive => 'غير منتج';

  @override
  String browserWebsiteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count موقع',
      one: 'موقع واحد',
    );
    return '$_temp0';
  }

  @override
  String get browserColumnDomain => 'النطاق';

  @override
  String get browserColumnTimeToday => 'الوقت اليوم';

  @override
  String get browserColumnVisits => 'الزيارات';

  @override
  String get browserColumnTracking => 'التتبع';

  @override
  String get browserNoWebsitesTitle => 'لا توجد مواقع';

  @override
  String get browserNoWebsitesWebSubtitle => 'تصفح الويب — ستظهر مواقعك هنا.';

  @override
  String get browserNoWebsitesDesktopSubtitle =>
      'حاول تعديل الفلاتر أو انتظر حتى\nتزامن الامتداد بعض البيانات.';

  @override
  String get browserTimeDistribution => 'توزيع الوقت';

  @override
  String browserSiteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مواقع',
      one: 'موقع واحد',
    );
    return '$_temp0';
  }

  @override
  String get browserActiveLimits => 'الحدود النشطة';

  @override
  String browserActiveLimitsSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count موقع بحدود يومية',
      one: 'موقع واحد بحدود يومية',
    );
    return '$_temp0';
  }

  @override
  String get browserNoLimitsTitle => 'لم يتم تعيين حدود';

  @override
  String get browserNoLimitsSubtitle => 'اضبط الحدود اليومية للوقت أدناه';

  @override
  String get browserAllWebsites => 'جميع المواقع';

  @override
  String get browserAllWebsitesSubtitle =>
      'اضغط على موقع لتعيين حده اليومي أو تغييره';

  @override
  String get browserAllSitesHaveLimits => 'جميع المواقع لديها حدود';

  @override
  String browserShowMoreSites(int count, int remaining) {
    return 'عرض $count أخرى ($remaining متبقية)';
  }

  @override
  String get browserNoWebsitesTrackedTitle => 'لا توجد مواقع مُتتبَّعة بعد';

  @override
  String get browserNoWebsitesTrackedWebSubtitle =>
      'تصفح الويب لرؤية مواقعك هنا';

  @override
  String get browserNoWebsitesTrackedDesktopSubtitle =>
      'ثبّت الامتداد وابدأ التصفح للبدء';

  @override
  String browserDailyLimitDialog(String domain) {
    return 'الحد اليومي – $domain';
  }

  @override
  String get browserDailyLimitDialogDesc =>
      'اضبط المدة التي يمكنك فيها زيارة هذا الموقع يومياً.';

  @override
  String get browserHours => 'ساعات';

  @override
  String get browserRemoveLimit => 'إزالة الحد';

  @override
  String browserTimeUsed(String time) {
    return '$time مستخدم';
  }

  @override
  String get browserSetLimit => 'تعيين الحد';

  @override
  String get browserExtensionMode => 'وضع الامتداد';

  @override
  String get browserDesktopAppUrl => 'عنوان URL لتطبيق سطح المكتب';

  @override
  String get browserDesktopAppUrlDesc =>
      'عنوان URL حيث يعمل تطبيق Scolect لسطح المكتب على خادمه المحلي.';

  @override
  String get browserAbout => 'حول';

  @override
  String get browserAboutExtension => 'الامتداد';

  @override
  String get browserAboutExtensionValue => 'Scolect – Web Time Tracker';

  @override
  String get browserAboutVersion => 'الإصدار';

  @override
  String get browserAboutStorage => 'التخزين';

  @override
  String get browserAboutStorageValue => 'chrome.storage.local';

  @override
  String get browserAboutHistory => 'السجل';

  @override
  String get browserAboutHistoryValue => 'الاحتفاظ بآخر 30 يوماً';

  @override
  String get browserConnectedBrowsers => 'المتصفحات المتصلة';

  @override
  String get browserConnectedBrowsersDesc =>
      'المتصفحات التي زامنت بيانات المواقع مع تطبيق سطح المكتب هذا. أعد تسميتها للرجوع إليها، أو أزل ما لم تعد تستخدمه.';

  @override
  String get browserConnectedBrowsersEmpty => 'لم يتصل أي متصفح بعد.';

  @override
  String get browserSourceAllBrowsers => 'كل المتصفحات';

  @override
  String browserSourceDefaultName(int index) {
    return 'المتصفح $index';
  }

  @override
  String get browserSourceLastSeen => 'آخر ظهور';

  @override
  String browserSourceLastSeenDaysAgo(int days) {
    return 'قبل $days يوم';
  }

  @override
  String get browserRenameDialogTitle => 'إعادة تسمية المتصفح';

  @override
  String get browserSourcePingTooltip => 'تحديد موقع / إرسال إشعار للمتصفح';

  @override
  String browserSourcePingSent(String name) {
    return 'تم إرسال الإشعار إلى $name';
  }

  @override
  String get browserSourceRemoveTitle => 'إزالة المتصفح؟';

  @override
  String browserSourceRemoveConfirm(String name) {
    return 'هل تريد إزالة \"$name\" من متصفحاتك المتصلة؟ سيتم الاحتفاظ بسجل استخدامه، لكنه سيحتاج إلى إعادة الاتصال للمزامنة مرة أخرى.';
  }

  @override
  String get browserLimitsScopeTitle => 'نطاق حدود المواقع';

  @override
  String get browserLimitsScopeSubtitle =>
      'اختر ما إذا كانت حدود المواقع والتتبع تنطبق على كل ملف تعريف متصفح أو عالميًا عبر جميع المتصفحات.';

  @override
  String get browserLimitsScopeScoped => 'لكل ملف تعريف متصفح (مخصص)';

  @override
  String get browserLimitsScopeScopedDesc =>
      'تنطبق الحدود فقط على ملف تعريف المتصفح المحدد الذي تم تكوينه فيه.';

  @override
  String get browserLimitsScopeGlobal => 'شامل (عبر جميع المتصفحات)';

  @override
  String get browserLimitsScopeGlobalDesc =>
      'تنطبق الحدود على جميع المتصفحات المتصلة مجتمعة.';

  @override
  String get browserSourceRemoveAction => 'إزالة';

  @override
  String get browserDangerZone => 'منطقة الخطر';

  @override
  String get browserClearDataTitle => 'مسح جميع بيانات المواقع';

  @override
  String get browserClearDataDesc =>
      'يحذف نهائياً جميع سجلات المواقع المُتتبَّعة. لا يمكن التراجع عن هذا.';

  @override
  String get browserClearDataButton => 'مسح البيانات';

  @override
  String get browserAreYouSure => 'هل أنت متأكد؟';

  @override
  String get browserYesDelete => 'نعم، احذف';

  @override
  String get browserDesktopUrlSaved => 'تم حفظ عنوان URL لسطح المكتب';

  @override
  String get browserDataCleared => 'تم مسح جميع بيانات المواقع';

  @override
  String get browserTrackingActive => 'التتبع نشط';

  @override
  String get browserTrackingActiveDesc =>
      'يتم تتبع نشاط متصفحك ومزامنته\nمع تطبيق Scolect لسطح المكتب.';

  @override
  String get browserConnectedToDesktop => 'متصل بـ Scolect Desktop';

  @override
  String get browserDesktopNotReachable => 'Scolect Desktop غير متاح';

  @override
  String get browserRefreshSyncStatus => 'تحديث حالة المزامنة';

  @override
  String get browserSwitchToStandalone => 'التبديل إلى وضع مستقل →';

  @override
  String get browserSetupTitle => 'ربط امتداد المتصفح';

  @override
  String get browserSetupSubtitle =>
      'فعّل الخادم المحلي حتى يتمكن امتداد متصفح Scolect من مزامنة نشاطك على الويب مع تطبيق سطح المكتب.';

  @override
  String get browserSetupEnableServer => 'تفعيل خادم الامتداد';

  @override
  String browserSetupServerRunning(int port) {
    return 'الخادم يعمل · المنفذ $port';
  }

  @override
  String get browserSetupServerOff => 'الخادم معطّل';

  @override
  String get browserSetupStep1 => 'فعّل الخادم باستخدام الزر أعلاه';

  @override
  String get browserSetupStep2 => 'ثبّت امتداد Scolect في متصفحك';

  @override
  String get browserSetupStep3 => 'افتح متصفحك وزر أي موقع';

  @override
  String get browserSetupStep4 => 'سيظهر نشاط الويب هنا تلقائياً';

  @override
  String get browserSetupHowTo => 'كيفية البدء';

  @override
  String get browserSetupServerActive => 'الخادم نشط';

  @override
  String get browserSetupServerActiveDesc =>
      'يمكن لامتداد المتصفح الآن الاتصال ومزامنة البيانات.';

  @override
  String get browserSyncedJustNow => 'تمت المزامنة للتو';

  @override
  String browserSyncedMinutesAgo(int minutes) {
    return 'تمت المزامنة منذ $minutes دقيقة';
  }

  @override
  String browserSyncedHoursAgo(int hours) {
    return 'تمت المزامنة منذ $hours ساعة';
  }

  @override
  String get browserNeverSynced => 'لم تتم المزامنة بعد';

  @override
  String get browserSyncStalled => 'توقفت المزامنة — تحقق من الإضافة';

  @override
  String get browserServerPort => 'منفذ الخادم';

  @override
  String get browserServerPortDesc =>
      'المنفذ الذي يستمع إليه الخادم المحلي. غيّره إذا كان المنفذ 46000 قيد الاستخدام بالفعل.';

  @override
  String get browserServerPortSaved =>
      'تم تحديث المنفذ — جارٍ إعادة اتصال الامتداد';

  @override
  String get browserServerPortInvalid => 'أدخل منفذاً بين 1024 و 65535';

  @override
  String get browserServerBindFailed =>
      'تعذر بدء الخادم — قد يكون هذا المنفذ قيد الاستخدام بالفعل';

  @override
  String get browserDisableServer => 'تعطيل خادم الامتداد';

  @override
  String get browserDesktopClearDataTitle => 'حذف بيانات المتصفح';

  @override
  String get browserDesktopClearDataDescription =>
      'حذف كل سجل استخدام المواقع والإعدادات المتزامنة من امتداد المتصفح. لن تتأثر بيانات تتبع التطبيقات الأصلية.';

  @override
  String get browserDesktopClearDataButtonLabel => 'حذف بيانات المتصفح';

  @override
  String get browserDesktopClearDataDialogTitle => 'حذف بيانات المتصفح؟';

  @override
  String get browserDesktopClearDataDialogContent =>
      'سيؤدي هذا إلى حذف كل سجل استخدام المواقع وإعدادات المواقع المتزامنة من امتداد المتصفح بشكل دائم. لن تتأثر بيانات تتبع التطبيقات الأصلية. لن تتمكن من استعادة هذه البيانات. هل تريد المتابعة؟';

  @override
  String get browserEditSiteName => 'تعديل اسم العرض';

  @override
  String get browserSiteNameHint => 'اسم العرض (مثال: YouTube)';

  @override
  String get browserNoDataYet => 'لا توجد بيانات بعد';

  @override
  String get browserNoProductiveSites => 'لا توجد مواقع إنتاجية مسجلة';

  @override
  String get browserDays => 'أيام';

  @override
  String browserProductivePercent(int percent) {
    return '$percent% إنتاجي';
  }

  @override
  String browserLimitsBadge(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count حد',
      many: '$count حداً',
      few: '$count حدود',
      two: 'حدان',
      one: 'حد واحد',
    );
    return '$_temp0';
  }

  @override
  String get browserTopFocus => 'التركيز الرئيسي';

  @override
  String get browserLimitsHealth => 'حالة الحدود';

  @override
  String get browserAllRespected => 'الكل ملتزم';

  @override
  String browserLimitsExceeded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تم تجاوز $count حد',
      many: 'تم تجاوز $count حداً',
      few: 'تم تجاوز $count حدود',
      two: 'تم تجاوز حدين',
      one: 'تم تجاوز حد واحد',
    );
    return '$_temp0';
  }

  @override
  String browserLimitsActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count حد نشط',
      many: '$count حداً نشطاً',
      few: '$count حدود نشطة',
      two: 'حدان نشطان',
      one: 'حد نشط واحد',
    );
    return '$_temp0';
  }

  @override
  String get browserCategoryShare => 'حصة الفئات';

  @override
  String get browserProductiveTime => 'الوقت الإنتاجي';

  @override
  String get browserColumnDailyLimit => 'الحد اليومي';

  @override
  String get browserDistracting => 'مشتت للانتباه';

  @override
  String get browserClassification => 'التصنيف';

  @override
  String get browserPageSessions => 'جلسات الصفحات';

  @override
  String get browserTotalTimeToday => 'إجمالي الوقت اليوم';

  @override
  String get browserOpenInBrowser => 'فتح في المتصفح';

  @override
  String get browserEditDailyLimit => 'تعديل الحد';

  @override
  String get browserSetDailyLimit => 'تعيين حد يومي';

  @override
  String get browserRecommendedLimits => 'حدود موصى بها';

  @override
  String get browserRecommendedLimitsDesc =>
      'تم اكتشاف استخدام مرتفع اليوم على هذه المواقع غير المقيدة';

  @override
  String get browserSetOneHourLimit => 'تعيين حد ساعة واحدة';

  @override
  String get browserCustom => 'مخصص';

  @override
  String get browserPeriodTotal => 'إجمالي الفترة';

  @override
  String get browserActiveDays => 'الأيام النشطة';

  @override
  String get browserDayInspector => 'فاحص اليوم';

  @override
  String get browserDayInspectorPrompt =>
      'انقر على أي شريط في المخطط لفحص المواقع الأكثر زيارة في ذلك اليوم.';

  @override
  String browserVsAverage(String percent) {
    return '$percent% مقارنة بالمتوسط';
  }

  @override
  String browserTopSitesOnDate(String date) {
    return 'أهم المواقع في $date';
  }

  @override
  String get browserLast7Days => '7 أيام';

  @override
  String get browserLast14Days => '14 يوماً';

  @override
  String get browserLast30Days => '30 يوماً';

  @override
  String get browserLimitsExtensionInfo =>
      'يتم فرض حدود المتصفح بواسطة إضافة Chrome';

  @override
  String get browserLimitsExtensionInfoDesc =>
      'عند الوصول إلى الحد اليومي، تقوم الإضافة تلقائياً بحظر الوصول إلى ذلك النطاق في المتصفح.';

  @override
  String browserSevenDayTotalSummary(String time, int visits) {
    return 'إجمالي 7 أيام: $time · $visits زيارة';
  }

  @override
  String get browserAllSitesHaveLimitsSubtitle =>
      'جميع المواقع التي يتم تتبعها تحتوي حالياً على حدود نشطة تم ضبطها.';

  @override
  String get browserActiveLimitsHealthSafe =>
      'جميع الحدود حالياً ضمن النطاقات الآمنة.';

  @override
  String browserActiveLimitsHealthWarning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count موقع تجاوز حده اليومي!',
      many: '$count موقعاً تجاوز حده اليومي!',
      few: '$count مواقع تجاوزت حدها اليومي!',
      two: 'موقعان تجاوزا حدهما اليومي!',
      one: 'موقع واحد تجاوز حده اليومي!',
    );
    return '$_temp0';
  }

  @override
  String browserShareOfWeb(int percent) {
    return '$percent% من الويب';
  }

  @override
  String get browserLimitEnforced => 'الحد مطبق';

  @override
  String get browserClickToSetLimitPrompt => 'انقر لتعيين حد';

  @override
  String get webExportDataDescription =>
      'تنزيل جميع بيانات الإضافة كملف نسخ احتياطي بصيغة JSON';

  @override
  String get webImportDataDescription =>
      'استعادة بيانات الإضافة من ملف JSON تم تصديره سابقًا';

  @override
  String get webExportSuccessTitle => 'تم التصدير بنجاح';

  @override
  String get webExportSuccessMessage => 'تم تنزيل بياناتك كملف JSON.';

  @override
  String get webImportSuccessTitle => 'تم الاستيراد بنجاح';

  @override
  String webImportSuccessMessage(int count) {
    return 'تمت استعادة $count من مفاتيح التخزين.';
  }

  @override
  String get webImportConfirmTitle => 'هل تريد الاستعادة من النسخة الاحتياطية؟';

  @override
  String get webImportConfirmMessage =>
      'سيؤدي هذا إلى الكتابة فوق بيانات الإضافة الحالية بمحتويات ملف النسخ الاحتياطي. سيتم استبدال البيانات الحالية للمفاتيح المستعادة.';

  @override
  String get webImportConfirmButton => 'استعادة';

  @override
  String get blockOverlayBadge => 'Scolect لتتبع وقت الشاشة';

  @override
  String get blockOverlayTitle => 'تم الوصول إلى الحد اليومي';

  @override
  String get blockOverlayTimeSpent => 'الوقت المُستخدم';

  @override
  String get blockOverlayDailyLimit => 'الحد اليومي';

  @override
  String get blockOverlayVisitsToday => 'الزيارات اليوم';

  @override
  String get blockOverlayResetsIn => 'يُعاد تعيينه خلال';

  @override
  String get blockOverlayGoBack => 'رجوع';

  @override
  String get blockOverlayOpenDashboard => 'فتح لوحة التحكم';

  @override
  String get blockOverlayUnblockToday => 'إلغاء الحظر لهذا اليوم';

  @override
  String blockOverlayUnblockConfirmLabel(String siteName) {
    return 'اكتب $siteName لإلغاء الحظر لبقية اليوم:';
  }

  @override
  String get blockOverlayUnblockButton => 'إلغاء الحظر';

  @override
  String get blockOverlayFooter => 'Scolect · تتبع وقت الشاشة';

  @override
  String get markAsPrivate => 'خاص';

  @override
  String get privateModeUnlockTitle => 'إلغاء قفل الوضع الخاص';

  @override
  String get privateModePasswordPlaceholder => 'كلمة المرور';

  @override
  String get privateModeConfirmPasswordPlaceholder => 'تأكيد كلمة المرور';

  @override
  String get privateModeIncorrectPassword => 'كلمة المرور غير صحيحة';

  @override
  String get privateModeUnlockAction => 'إلغاء القفل';

  @override
  String get privateModeShowAction => 'إظهار العناصر الخاصة';

  @override
  String get privateModeHideAction => 'إخفاء العناصر الخاصة';

  @override
  String get privateModeLockHint => 'انقر بزر الماوس الأيمن للقفل الآن';

  @override
  String get privateModeShowOnlyDescription =>
      'إظهار التطبيقات والمواقع المحددة كخاصة فقط، بدلاً من العرض اليومي. متاح أيضًا من شريط العناوين.';

  @override
  String get privateModeSectionTitle => 'الوضع الخاص';

  @override
  String get privateModeSetPasswordTitle => 'تعيين كلمة المرور';

  @override
  String get privateModeChangePasswordTitle => 'تغيير كلمة المرور';

  @override
  String get privateModePasswordDescription =>
      'عيّن كلمة مرور لإخفاء التطبيقات والمواقع المميزة كخاصة حتى يتم إلغاء القفل.';

  @override
  String get privateModeSetPasswordAction => 'تعيين كلمة المرور';

  @override
  String get privateModeChangePasswordAction => 'تغيير كلمة المرور';

  @override
  String get privateModePasswordEmpty => 'لا يمكن أن تكون كلمة المرور فارغة';

  @override
  String get privateModePasswordMismatch => 'كلمتا المرور غير متطابقتين';

  @override
  String get privateModeIncludeInTotalsTitle =>
      'تضمين العناصر الخاصة في الإجماليات';

  @override
  String get privateModeIncludeInTotalsDescription =>
      'عند التفعيل، يستمر احتساب التطبيقات والمواقع الخاصة ضمن الإجماليات اليومية حتى أثناء إخفائها.';

  @override
  String get privateModeSessionTimeoutTitle => 'قفل تلقائي بعد';

  @override
  String get privateModeSessionTimeoutDescription =>
      'يُعاد قفل الوضع الخاص تلقائيًا بعد انقضاء هذه الدقائق.';

  @override
  String get privateModeResetPasswordTitle => 'إعادة تعيين كلمة المرور';

  @override
  String get privateModeResetPasswordDescription =>
      'يؤدي هذا إلى مسح كلمة مرور الوضع الخاص. تظل العناصر المميزة كخاصة محمية حتى تعيين كلمة مرور جديدة — لا يتوفر خيار لاستعادة كلمة المرور.';

  @override
  String get privateModeResetPasswordAction => 'إعادة تعيين كلمة المرور';

  @override
  String get privateModeForgotPassword => 'هل نسيت كلمة المرور؟';

  @override
  String get privateModeRecoveryTitle => 'استعادة الوضع الخاص';

  @override
  String get privateModeRecoveryTabBackupCode => 'رمز النسخ الاحتياطي';

  @override
  String get privateModeRecoveryTabSecurityQuestion => 'سؤال الأمان';

  @override
  String get privateModeBackupCodePlaceholder => 'XXXX-XXXX-XXXX-XXXX';

  @override
  String get privateModeSecurityAnswerPlaceholder => 'إجابتك';

  @override
  String get privateModeRecoveryIncorrect =>
      'لم يتطابق ذلك. يرجى المحاولة مرة أخرى.';

  @override
  String get privateModeRecoverySuccessTitle => 'تم التحقق من الهوية';

  @override
  String get privateModeRecoverySuccessDescription =>
      'تم مسح كلمة المرور القديمة. قم بتعيين كلمة مرور جديدة للمتابعة — ستحصل أيضًا على رمز نسخ احتياطي وسؤال أمان جديدين.';

  @override
  String get privateModeSetupRecoveryTitle => 'إعداد الاسترداد';

  @override
  String get privateModeBackupCodeGeneratedTitle =>
      'رمز النسخ الاحتياطي الخاص بك';

  @override
  String get privateModeBackupCodeWarning =>
      'احفظ هذا الرمز في مكان آمن. سيتم عرضه مرة واحدة فقط، وستحتاجه إذا نسيت كلمة المرور الخاصة بك.';

  @override
  String get privateModeCopyBackupCode => 'نسخ';

  @override
  String get privateModeBackupCodeCopied => 'تم نسخ رمز النسخ الاحتياطي';

  @override
  String get privateModeDownloadBackupCode => 'تنزيل';

  @override
  String get privateModeSecurityQuestionLabel => 'سؤال الأمان';

  @override
  String get privateModeSecurityAnswerLabel => 'إجابتك';

  @override
  String get privateModeSecurityQuestionCustomOption => 'كتابة سؤالي الخاص…';

  @override
  String get privateModeChooseSecurityQuestion => 'اختر سؤال أمان';

  @override
  String get privateModeSecurityAnswerEmpty => 'لا يمكن أن تكون الإجابة فارغة';

  @override
  String get privateModeIveSavedThis => 'لقد حفظت رمز النسخ الاحتياطي هذا';

  @override
  String get privateModeRecoveryOptionsTitle => 'خيارات الاسترداد';

  @override
  String get privateModeRecoveryOptionsDescription =>
      'إعادة إنشاء رمز النسخ الاحتياطي وسؤال الأمان دون تغيير كلمة المرور الخاصة بك.';

  @override
  String get privateModeRegenerateRecoveryAction => 'إعادة إنشاء';

  @override
  String get privateModeQuestionPetName => 'ما هو اسم حيوانك الأليف الأول؟';

  @override
  String get privateModeQuestionBirthCity => 'في أي مدينة ولدت؟';

  @override
  String get privateModeQuestionFirstSchool => 'ما هو اسم مدرستك الأولى؟';

  @override
  String get privateModeQuestionMotherMaidenName =>
      'ما هو اسم والدتك قبل الزواج؟';

  @override
  String get privateModeQuestionFavoriteBook => 'ما هو كتابك المفضل؟';

  @override
  String get privateModeNotSetUpDescription =>
      'قم بإعداد الوضع الخاص في الإعدادات لإبعاد التطبيقات والمواقع الحساسة عن العرض اليومي.';

  @override
  String get privateModeGoToSettingsAction => 'الانتقال إلى الإعدادات';

  @override
  String get privateModeLockedDescription =>
      'قم بإلغاء القفل لعرض تطبيقاتك ومواقعك الخاصة.';

  @override
  String get privateModeUnlockedDescription =>
      'التطبيقات والمواقع التي حددتها كخاصة.';

  @override
  String get privateModeNoItemsDescription =>
      'لم يتم تتبع أي تطبيقات أو مواقع خاصة بعد. حدد عنصرًا كخاص من تفاصيله لرؤيته هنا.';

  @override
  String get privateModeItemsCount => 'العناصر الخاصة';

  @override
  String get permissionBannerNotificationsDisabled => 'الإشعارات معطلة';

  @override
  String get permissionBannerSystemDesc =>
      'قم بتمكين الإشعارات في إعدادات النظام لتلقي تنبيهات جلسة التركيز.';

  @override
  String get permissionBannerOpenSystemSettings => 'فتح إعدادات النظام';

  @override
  String get permissionBannerAppDesc =>
      'قم بتمكين الإشعارات في إعدادات التطبيق لتلقي تنبيهات جلسة التركيز.';

  @override
  String get permissionBannerFocusDisabled => 'إشعارات التركيز معطلة';

  @override
  String get permissionBannerFocusDesc =>
      'قم بتمكين إشعارات وضع التركيز في الإعدادات لتلقي تنبيهات الجلسة.';

  @override
  String get topWebsites => 'أهم المواقع';

  @override
  String get noWebsitesTrackedYet => 'لم يتم تتبع أي مواقع بعد';

  @override
  String get browserDetailBlockedTooltip =>
      'تم الوصول إلى الحد اليومي – الموقع محظور';

  @override
  String get browserDetailTimeToday => 'الوقت اليوم';

  @override
  String get browserDetailVisitsToday => 'الزيارات اليوم';

  @override
  String get browserDetailDailyLimit => 'الحد اليومي';

  @override
  String get browserChartLegendTime => 'الوقت';

  @override
  String get browserChartLegendVisits => 'الزيارات';

  @override
  String get blockingBehaviorTitle => 'سلوك الحظر';

  @override
  String get blockingBehaviorNotificationOnlyTitle => 'إشعار فقط';

  @override
  String get blockingBehaviorNotificationOnlySubtitle =>
      'تنبيهك عند الوصول إلى الحد، دون أي إجراء آخر.';

  @override
  String get blockingBehaviorSoftBlockTitle => 'حظر مرن';

  @override
  String get blockingBehaviorSoftBlockSubtitle =>
      'إحضار Scolect إلى الواجهة مع خيارات للتصغير أو الإغلاق أو الغفوة أو إلغاء حظر التطبيق.';

  @override
  String get blockingBehaviorHardBlockTitle => 'حظر صارم';

  @override
  String get blockingBehaviorHardBlockSubtitle =>
      'مثل الحظر المرن، ويخفي التطبيق أيضًا فورًا من شاشتك.';

  @override
  String get blockingBehaviorNudgeNote =>
      'ملاحظة: الحظر هو تذكير لطيف، وليس قفلًا دائمًا. لا يزال بإمكانك إعادة فتح التطبيق من شريط المهام.';

  @override
  String get aboutUpdateChecking => 'جارٍ الفحص...';

  @override
  String get aboutUpdateCheckButton => 'التحقق من التحديثات';

  @override
  String get aboutUpdateCheckingProgress => 'جارٍ البحث عن تحديثات...';

  @override
  String get aboutUpdateUpToDate => 'أنت تستخدم أحدث إصدار';

  @override
  String get aboutUpdateFailed => 'تعذر التحقق من وجود تحديثات';

  @override
  String get aboutUpdateRetryPrompt =>
      'اضغط على \"التحقق من التحديثات\" للمحاولة مرة أخرى';

  @override
  String get aboutUpdateScheduled => 'تمت جدولة فحص التحديثات';

  @override
  String get updatePromptTitle => 'تحديث متاح';

  @override
  String updatePromptVersion(String version) {
    return 'Scolect $version جاهز للتثبيت.';
  }

  @override
  String get updatePromptWhatsNew => 'ما الجديد';

  @override
  String get updatePromptUpdateNow => 'التحديث الآن';

  @override
  String get updatePromptLater => 'لاحقًا';

  @override
  String get updatePromptDontShowAgain =>
      'عدم الإظهار مرة أخرى حتى التحديث التالي';

  @override
  String get aboutOpenSettingsFailed => 'فشل في فتح إعدادات النظام';

  @override
  String get onboardingWelcomeTitle => 'مرحبًا بك في Scolect';

  @override
  String get onboardingWelcomeDesc =>
      'تحكم في وقتك. يعمل Scolect بصمت في الخلفية — يتتبع كل تطبيق، وكل جلسة، وكل دقيقة.';

  @override
  String get onboardingEveryAppTitle => 'كل تطبيق، تلقائيًا';

  @override
  String get onboardingEveryAppDesc =>
      'يراقب Scolect التطبيق النشط ويسجل بهدوء المدة التي تقضيها في كل تطبيق — دون الحاجة لتشغيل مؤقتات أو تذكر أي شيء.';

  @override
  String get onboardingSeeTimeTitle => 'شاهد أين يذهب وقتك';

  @override
  String get onboardingSeeTimeDesc =>
      'تقارير يومية وأسبوعية رائعة توضح التطبيقات الأكثر استخدامًا، وإجمالي وقت الشاشة، واتجاهات الاستخدام بنظرة سريعة.';

  @override
  String get onboardingSmartLimitsTitle => 'حدود وتنبيهات ذكية';

  @override
  String get onboardingSmartLimitsDesc =>
      'عيّن حدودًا زمنية يومية لكل تطبيق أو لإجمالي وقت الشاشة. احصل على إشعار قبل الوصول إلى حدودك — وليس بعدها.';

  @override
  String get onboardingDeepFocusTitle => 'وضع التركيز العميق';

  @override
  String get onboardingDeepFocusDesc =>
      'احظر التطبيقات المشتتة للانتباه أثناء جلسات بومودورو. فترات عمل واستراحة مخصصة مع أصوات محيطية اختيارية تبقيك في حالة تركيز.';

  @override
  String get onboardingTrackBrowserTitle => 'تتبع وقت التصفح أيضًا';

  @override
  String get onboardingTrackBrowserDesc =>
      'قم بتثبيت إضافة المتصفح المجانية لتتبع الوقت المستغرق في المواقع — وليس التطبيقات فقط. صورة متكاملة في لوحة تحكم واحدة.';

  @override
  String get onboardingAllSetTitle => 'أنت جاهز تمامًا';

  @override
  String get onboardingAllSetDesc =>
      'Scolect جاهز للبدء. تبقى بياناتك بالكامل على جهازك — خاصة تمامًا، ولا يتم رفعها إلى أي مكان.';

  @override
  String get onboardingGetStarted => 'ابدأ الآن';

  @override
  String get onboardingNext => 'التالي';

  @override
  String get onboardingGoToDashboard => 'الذهاب إلى لوحة التحكم';

  @override
  String get onboardingWorksInBrowserTitle => 'يعمل مباشرة في متصفحك';

  @override
  String get onboardingWorksInBrowserDesc =>
      'تتبع نشاط الويب تلقائيًا أثناء التصفح. لا يتطلب تشغيل تطبيق سطح المكتب للبدء.';

  @override
  String get onboardingUsageRightHereTitle => 'استخدامك، هنا مباشرة';

  @override
  String get onboardingUsageRightHereDesc =>
      'عرض تقارير يومية وأسبوعية مفصلة عن الوقت المستغرق في كل موقع من خلال مخططات بيانية نظيفة وسهلة الفهم.';

  @override
  String get onboardingSyncWithDesktopTitle => 'المزامنة مع تطبيق سطح المكتب';

  @override
  String get onboardingSyncWithDesktopDesc =>
      'اتصل بسلاسة مع تطبيق Scolect لسطح المكتب للحصول على تحليلات مجمعة للتطبيقات الأصلية ومواقع الويب.';

  @override
  String get onboarding100PrivateTitle => 'خصوصية 100%';

  @override
  String get onboarding100PrivateDesc =>
      'يتم تخزين جميع بيانات التتبع محليًا في متصفحك وعلى جهازك. لا يتم إرسال أي شيء إلى السحابة مطلقًا.';

  @override
  String get onboardingBack => 'رجوع';

  @override
  String get onboardingSkip => 'تخطي';

  @override
  String get extAccessSectionTitle => 'الوصول إلى ملحقات المتصفح';

  @override
  String get extAccessRequireTitle => 'طلب الموافقة للمتصفحات';

  @override
  String get extAccessRequireDescription =>
      'اختياري. عند التفعيل، يجب الموافقة على كل ملحق متصفح هنا قبل المزامنة، حتى لا تتمكن البرامج الأخرى على هذا الكمبيوتر من إرسال البيانات إلى Scolect. لا يمكن الموافقة على إصدارات الملحقات القديمة وستتوقف عن المزامنة حتى يتم تحديثها.';

  @override
  String get extAccessPendingTitle => 'في انتظار الموافقة';

  @override
  String get extAccessPendingDescription =>
      'طلبت هذه المتصفحات المزامنة مع Scolect.';

  @override
  String get extAccessApprovedTitle => 'المتصفحات المعتمدة';

  @override
  String get extAccessNoneApproved =>
      'لم تتم الموافقة على أي متصفح بعد. افتح الملحق وسيظهر هنا.';

  @override
  String get extAccessApprove => 'موافقة';

  @override
  String get extAccessDeny => 'رفض';

  @override
  String get extAccessRevoke => 'إلغاء الصلاحية';

  @override
  String get extAccessUnknownBrowser => 'متصفح غير معروف';

  @override
  String get extAccessAllowDeniedAgain =>
      'السماح للمتصفحات المرفوضة بالسؤال مرة أخرى';

  @override
  String extAccessBlockedNotice(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تم حظر $count محاولة مزامنة غير مصرح بها منذ التشغيل',
    );
    return '$_temp0';
  }

  @override
  String get extAccessBannerTitle => 'يريد أحد المتصفحات المزامنة مع Scolect';

  @override
  String extAccessBannerBody(String name) {
    return '$name في انتظار موافقتك.';
  }

  @override
  String get pfTitle => 'عوامل تصفية الخصوصية';

  @override
  String get pfDescription =>
      'استبعد التطبيقات والمواقع المحددة من بيانات التتبع الخاصة بك. القواعد عبارة عن تعبيرات نمطية متطابقة مع أسماء التطبيقات ونطاقات المواقع. السجل المسجل مسبقاً لا يتغير.';

  @override
  String get pfAddRule => 'إضافة قاعدة';

  @override
  String get pfEditRule => 'تعديل القاعدة';

  @override
  String get pfNoRules => 'لا توجد قواعد بعد.';

  @override
  String get pfPatternLabel => 'النمط (تعبير نمطي)';

  @override
  String get pfPatternHint => 'مثال: bank|vault';

  @override
  String get pfAppliesTo => 'ينطبق على';

  @override
  String get pfTargetApps => 'التطبيقات';

  @override
  String get pfTargetWebsites => 'المواقع الإلكترونية';

  @override
  String get pfTargetBoth => 'التطبيقات والمواقع الإلكترونية';

  @override
  String get pfActionLabel => 'الإجراء';

  @override
  String get pfActionExclude => 'عدم التتبع';

  @override
  String get pfActionRedact => 'التتبع باسم آخر';

  @override
  String get pfReplacementLabel => 'الاسم للتسجيل بدلاً منه';

  @override
  String get pfReplacementHint => 'مُنقح';

  @override
  String get pfErrorEmpty => 'أدخل نمطاً.';

  @override
  String get pfErrorInvalid => 'هذا ليس تعبيراً نمطياً صالحاً.';

  @override
  String get pfErrorTooLong => 'النمط طويل جداً (الحد الأقصى 200 حرف).';

  @override
  String get pfRuleSummaryExclude => 'غير متبع';

  @override
  String pfRuleSummaryRedact(String name) {
    return 'مسجل باسم \"$name\"';
  }

  @override
  String get crTitle => 'قواعد الفئات';

  @override
  String get crDescription =>
      'فرز التطبيقات في فئات تلقائياً. القاعدة الأولى المتطابقة هي التي تفوز وتتجاوز القائمة المضمنة. الأنماط عبارة عن تعبيرات نمطية متطابقة مع اسم التطبيق.';

  @override
  String get crCategoryLabel => 'الفئة';

  @override
  String get crCategoryHint => 'اختر واحدة أو اكتب فئتك الخاصة';

  @override
  String get crErrorCategory => 'اختر فئة.';

  @override
  String get crApplyExisting => 'تطبيق على التطبيقات الحالية';

  @override
  String crApplyResult(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تمت إعادة تصنيف $count تطبيق',
      zero: 'لم تتطلب أي تطبيقات تغييراً',
    );
    return '$_temp0';
  }

  @override
  String get crMoveUp => 'تحريك لأعلى';

  @override
  String get crMoveDown => 'تحريك لأسفل';

  @override
  String get crHintTitle => 'جزء كبير من وقتك غير مصنف';

  @override
  String crHintBody(int percent, String apps) {
    return '$percent% من آخر 7 أيام في تطبيقات بدون فئة، معظمها $apps. يمكن لقاعدة الفئة فرزها لك.';
  }

  @override
  String get crHintAction => 'إضافة قاعدة';

  @override
  String get crHintDismiss => 'تجاهل';

  @override
  String get wtSectionTitle => 'عناوين النوافذ';

  @override
  String get wtToggleTitle => 'تسجيل عناوين النوافذ';

  @override
  String get wtToggleDescription =>
      'تذكر النوافذ التي تقضي وقتاً فيها، مثل عنوان مستند أو صفحة، يتم أخذ عينات منها مرة واحدة تقريباً في الدقيقة. تبقى العناوين على هذا الجهاز، وتتبع عوامل تصفية الخصوصية، ويتم الاحتفاظ بأطول 15 عنواناً فقط لكل تطبيق في اليوم. معطل افتراضياً.';

  @override
  String get wtClearTitle => 'حذف العناوين المخزنة';

  @override
  String get wtClearDescription =>
      'يحذف كل عنوان نافذة مسجل. لن تتأثر إجماليات الاستخدام الخاصة بك.';

  @override
  String get wtClearAction => 'حذف العناوين';

  @override
  String wtCleared(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تمت إزالة العناوين من $count سجل',
      zero: 'لم يتم العثور على عناوين مخزنة',
    );
    return '$_temp0';
  }

  @override
  String get wtTopWindows => 'أهم النوافذ (آخر 7 أيام)';

  @override
  String get wtOther => 'نوافذ أخرى';

  @override
  String get insTitle => 'الرؤى';

  @override
  String get insTrendsTitle => 'هذا الأسبوع مقابل الأسبوع الماضي';

  @override
  String get insThisWeek => 'هذا الأسبوع';

  @override
  String get insLastWeek => 'الأسبوع الماضي';

  @override
  String get insByCategory => 'حسب الفئة';

  @override
  String get insBiggestChanges => 'أكبر التغييرات';

  @override
  String get insNoData => 'لا توجد بيانات كافية بعد.';

  @override
  String get insHeatmapTitle => 'النشاط اليومي، آخر 26 أسبوعاً';

  @override
  String insHeatmapTip(String date, String time) {
    return '$date: $time';
  }

  @override
  String get insLess => 'أقل';

  @override
  String get insMore => 'أكثر';

  @override
  String insLastWeekValue(String time) {
    return 'السابق: $time';
  }

  @override
  String get insConsistency => 'الاستمرارية';

  @override
  String insDaysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count أيام',
      one: 'يوم واحد',
    );
    return '$_temp0';
  }

  @override
  String insAvgPerActiveDay(String time) {
    return 'المعدل $time / يوم نشط';
  }

  @override
  String get insSelectedDay => 'اليوم المحدد';

  @override
  String insAppsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تطبيقات',
      one: 'تطبيق واحد',
    );
    return '$_temp0';
  }

  @override
  String get insIdle => 'خامل';

  @override
  String get insLive => 'مباشر';

  @override
  String insTodayValue(String time) {
    return 'اليوم: $time';
  }

  @override
  String insActiveDaysSummary(int days, String time) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days أيام نشطة',
      one: 'يوم نشط واحد',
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
      other: '$count نوافذ مطابقة',
      one: 'نافذة مطابقة واحدة',
    );
    return '$_temp0';
  }

  @override
  String insShowingFirst(int shown, int total) {
    return 'عرض أول $shown من أصل $total';
  }

  @override
  String get insHighlightsTitle => 'أبرز الإحصاءات';

  @override
  String insHlWeekUp(int pct) {
    return 'زاد وقت الشاشة بنسبة $pct% مقارنة بالأسبوع الماضي';
  }

  @override
  String insHlWeekDown(int pct) {
    return 'انخفض وقت الشاشة بنسبة $pct% مقارنة بالأسبوع الماضي';
  }

  @override
  String insHlDriver(String app, String delta) {
    return 'تسبب $app في الجزء الأكبر من التغيير ($delta)';
  }

  @override
  String insHlStreakGoal(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count أيام متتالية تحت حدك اليومي',
      one: 'يوم واحد متتالٍ تحت حدك اليومي',
    );
    return '$_temp0';
  }

  @override
  String insHlStreakActive(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count أيام متتالية مع نشاط',
      one: 'يوم واحد متتالٍ مع نشاط',
    );
    return '$_temp0';
  }

  @override
  String insHlPeak(String hour) {
    return 'تكون أكثر نشاطًا حوالي الساعة $hour';
  }

  @override
  String insHlWeekday(String weekday) {
    return 'يوم $weekday هو أكثر أيامك انشغالاً';
  }

  @override
  String insHlFocus(int pct) {
    return 'قضيت $pct% من وقتك هذا الأسبوع في تطبيقات إنتاجية';
  }

  @override
  String insHlLate(String time) {
    return 'قضيت $time في وقت متأخر من الليل هذا الأسبوع';
  }

  @override
  String get insPatternTitle => 'أوقات ذروة النشاط';

  @override
  String get insPeakHour => 'ساعة الذروة';

  @override
  String get insBusiestWeekday => 'أكثر أيام الأسبوع انشغالاً';

  @override
  String insAvgPerDay(String time) {
    return 'المعدل $time يوميًا';
  }

  @override
  String get insRecordsTitle => 'التتابعات والأرقام القياسية';

  @override
  String get insCurrentStreak => 'التتابع الحالي';

  @override
  String get insLongestStreak => 'أطول تتابع';

  @override
  String get insBusiestDay => 'اليوم الأكثر نشاطًا';

  @override
  String get insLightestDay => 'اليوم الأقل نشاطًا';

  @override
  String get insBusiestWeek => 'الأسبوع الأكثر نشاطًا';

  @override
  String insStreakGoalNote(String time) {
    return 'حساب الأيام التي تقل عن حدك اليومي البالغ $time.';
  }

  @override
  String get insStreakActiveNote =>
      'حساب الأيام مع أي نشاط. فعّل حدًا عامًا في التنبيهات والحدود لتتبع الأيام وفقًا لهدف.';

  @override
  String insGoalProgress(int hit, int total) {
    return 'تحت حدك في $hit من أصل $total أيام في الأسبوع الماضي';
  }

  @override
  String get insFocusTitle => 'التركيز مقابل باقي التطبيقات';

  @override
  String get insProductive => 'إنتاجي';

  @override
  String get insOtherApps => 'كل ما تبقى';

  @override
  String insFocusShare(int pct) {
    return '$pct% إنتاجي';
  }

  @override
  String get insHabitsTitle => 'عادات الاستخدام';

  @override
  String get insAvgSession => 'متوسط الوقت لكل فتح';

  @override
  String get insOpensPerHour => 'مرات الفتح لكل ساعة نشطة';

  @override
  String get insLongestBlock => 'أطول فترة متواصلة';

  @override
  String insLongestBlockValue(String time, String app) {
    return '$time في $app';
  }

  @override
  String get insLateNight => 'وقت متأخر من الليل (11 م إلى 5 ص)';

  @override
  String get insVsLastWeek => 'مقارنة بالأسبوع الماضي';

  @override
  String get insAppTrendsTitle => 'أبرز التطبيقات خلال آخر 4 أسابيع';

  @override
  String insWeeksAgo(int count) {
    return 'منذ $count أسبوع';
  }

  @override
  String get insTrackedVsLoggedTitle => 'المتتبع مقابل المسجل يدويًا';

  @override
  String get insTracked => 'وقت التطبيقات';

  @override
  String get insLogged => 'مسجل يدويًا';

  @override
  String get insNothingLogged => 'لم يتم تسجيل أي شيء خلال آخر 7 أيام.';

  @override
  String get insDevicesTitle => 'حسب الجهاز';

  @override
  String get insTopWindowsTitle => 'النوافذ الأكثر استخدامًا هذا الأسبوع';

  @override
  String get insFirstApp => 'أول تطبيق في اليوم';

  @override
  String get insLastApp => 'آخر تطبيق في اليوم';

  @override
  String get insNow => 'الآن';

  @override
  String get insStreakAtRecord => 'أنت في أطول سلسلة متتالية لك';

  @override
  String insStreakToRecord(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'بقي $count أيام لتحطيم رقمك القياسي',
      one: 'بقي يوم واحد لتحطيم رقمك القياسي',
    );
    return '$_temp0';
  }

  @override
  String get insTimelineTitle => 'الجدول الزمني لليوم';

  @override
  String get insTimelineOther => 'تطبيقات أخرى';

  @override
  String get insTimelineEmpty => 'لم يتم تسجيل أي نشاط لهذا اليوم.';

  @override
  String get insPrevDay => 'اليوم السابق';

  @override
  String get insNextDay => 'اليوم التالي';

  @override
  String get insSearchTitle => 'البحث في عناوين النوافذ';

  @override
  String get insSearchHint => 'ابحث عن أسماء المستندات أو الصفحات أو المشاريع';

  @override
  String get insSearchDisabled =>
      'لم يتم تسجيل أي عناوين نوافذ بعد. يمكنك تشغيل التسجيل في الإعدادات > عناوين النوافذ.';

  @override
  String get insSearchNoResults => 'لا توجد نوافذ متطابقة في آخر 30 يوماً.';

  @override
  String get tlTitle => 'سجل الوقت';

  @override
  String get tlHint => 'على ماذا تعمل؟';

  @override
  String get tlStart => 'بدء';

  @override
  String get tlStop => 'إيقاف';

  @override
  String get tlDiscard => 'تجاهل';

  @override
  String get tlAddEntry => 'إضافة إدخال';

  @override
  String get tlToday => 'اليوم';

  @override
  String get tlThisWeek => 'هذا الأسبوع';

  @override
  String get tlNothingToday => 'لم يتم تسجيل أي شيء اليوم.';

  @override
  String get tlDescription =>
      'سجل الوقت الذي لا يتم تتبعه تلقائياً، مثل الاجتماعات أو القراءة. يتم الاحتفاظ به منفصلاً عن وقت التطبيقات، حتى لا يتم حساب أي شيء مرتين.';

  @override
  String get tlDurationLabel => 'المدة';

  @override
  String get tlHours => 'ساعات';

  @override
  String get tlMinutes => 'دقائق';

  @override
  String get tlDateLabel => 'التاريخ';

  @override
  String get tlErrorLabel => 'أدخل ما عملت عليه.';

  @override
  String get tlErrorDuration => 'أدخل مدة أكبر من الصفر.';

  @override
  String get clTitle => 'حدود الفئات';

  @override
  String get clDescription =>
      'احصل على تنبيه عندما يتجاوز الوقت الإجمالي في فئة حداً يومياً. هذه تنبيهات فقط؛ لا يتم حظر التطبيقات.';

  @override
  String get clAdd => 'إضافة حد';

  @override
  String get clEdit => 'تعديل الحد';

  @override
  String get clLimitLabel => 'الحد اليومي';

  @override
  String get clErrorLimit => 'أدخل حداً أكبر من الصفر.';

  @override
  String get clErrorCategory => 'اختر فئة.';

  @override
  String get clActionLabel => 'عند الوصول إلى الحد';

  @override
  String get clActionAlert => 'تنبيه فقط';

  @override
  String get clActionSoft => 'حظر مرن (يمكن تجاهله)';

  @override
  String get clActionHard => 'حظر صارم';

  @override
  String get clExcludedLabel => 'التطبيقات المستثناة';

  @override
  String get clExcludedAdd => 'استثناء تطبيق من هذا الحد';

  @override
  String get clExcludedHint =>
      'لا تُحتسب هذه التطبيقات ضمن هذا الحد ولا يتم حظرها بسببه أبدًا.';

  @override
  String get cvTitle => 'ظهور الفئات';

  @override
  String get cvDescription =>
      'اجعل كل التطبيقات والمواقع في فئة ما خاصة أو مخفية. العناصر الخاصة تظهر فقط عند فتح الوضع الخاص. العناصر المخفية لا تُعرض ولا تُتتبع. تُحفظ إعدادات كل عنصر، لذا فإن إعادة الفئة إلى عادي تستعيد كل شيء.';

  @override
  String get cvNormal => 'عادي';

  @override
  String get cvPrivate => 'خاص';

  @override
  String get cvHidden => 'مخفي';

  @override
  String get cvAdd => 'إضافة فئة';

  @override
  String get ddTitle => 'الموجز اليومي';

  @override
  String get ddToggleTitle => 'الموجز اليومي';

  @override
  String get ddToggleDescription =>
      'إشعار يلخص يومك بمجرد مرور الساعة المحددة. يتم استبعاد التطبيقات الخاصة.';

  @override
  String get ddHourLabel => 'إرسال بعد';

  @override
  String get dsTitle => 'مزامنة الأجهزة';

  @override
  String get dsDescription =>
      'شارك استخدامك مع أجهزة الكمبيوتر الأخرى الخاصة بك من خلال مجلد يحتفظ به Dropbox أو iCloud Drive أو Syncthing متزامناً بالفعل. يكتب كل جهاز ملفه الخاص فقط، ويتم عرض بيانات الأجهزة الأخرى في الرؤى دون خلطها ببياناتك. لا تتم مشاركة التطبيقات الخاصة والمواقع وعناوين النوافذ أبداً. يؤدي إيقاف تشغيل المزامنة إلى إزالة ملف هذا الجهاز من المجلد.';

  @override
  String get dsToggle => 'مزامنة من خلال مجلد';

  @override
  String get dsFolder => 'مجلد المزامنة';

  @override
  String get dsNoFolder => 'لم يتم اختيار مجلد';

  @override
  String get dsChooseFolder => 'اختيار مجلد';

  @override
  String get dsDeviceName => 'اسم هذا الجهاز';

  @override
  String get dsSyncNow => 'مزامنة الآن';

  @override
  String get dsNeverSynced => 'لم تتم المزامنة بعد';

  @override
  String dsLastSynced(String time) {
    return 'آخر مزامنة $time';
  }

  @override
  String get dsOtherDevices => 'أجهزة أخرى';

  @override
  String get dsNoOthers =>
      'لم يتم العثور على أجهزة أخرى بعد. قم بتشغيل المزامنة على جهاز الكمبيوتر الآخر واختر نفس المجلد.';

  @override
  String dsPeerUpdated(String name, String time) {
    return '$name · تم التحديث $time';
  }

  @override
  String dsError(String error) {
    return 'مشكلة في المزامنة: $error';
  }

  @override
  String get insThisDevice => 'هذا الجهاز';

  @override
  String get insAllDevices => 'جميع الأجهزة';

  @override
  String insTimelineUnplaced(String time) {
    return '$time من هذا اليوم غير معروضة أعلاه لأنه لم يتم تسجيل وقت محدد لها.';
  }

  @override
  String get mcpEnableTitle => 'السماح لمساعدي الذكاء الاصطناعي بالاتصال';

  @override
  String mcpStatusError(String error) {
    return 'تعذر البدء: $error';
  }

  @override
  String get mcpPortTitle => 'المنفذ';

  @override
  String get mcpPortDescription =>
      'يتصل المساعدون بهذا المنفذ. غيّره إذا كان برنامج آخر يستخدمه.';

  @override
  String get mcpPickFreePort => 'اختيار منفذ متاح';

  @override
  String get mcpAutoOffTitle => 'إيقاف تلقائي';

  @override
  String get mcpAutoOffDescription =>
      'يوقف الخادم بعد فترة حتى لا يبقى يعمل عن غير قصد.';

  @override
  String get mcpAutoOffNever => 'أبدًا';

  @override
  String get mcpAutoOff30m => 'بعد 30 دقيقة';

  @override
  String get mcpAutoOff1h => 'بعد ساعة واحدة';

  @override
  String get mcpAutoOff8h => 'بعد 8 ساعات';

  @override
  String get mcpClientsTitle => 'المساعدون';

  @override
  String get mcpClientsEmpty =>
      'لا يوجد مساعدون بعد. أضف واحدًا للحصول على رمز اتصال.';

  @override
  String get mcpAddClient => 'إضافة مساعد';

  @override
  String mcpClientLastUsed(String when) {
    return 'آخر استخدام: $when';
  }

  @override
  String get mcpClientNeverUsed => 'لم يُستخدم أبدًا';

  @override
  String get mcpClientLimitReached => 'يمكنك إضافة ما يصل إلى 10 مساعدين.';

  @override
  String get mcpRevoke => 'إلغاء الوصول';

  @override
  String get mcpNewToken => 'رمز جديد';

  @override
  String get mcpCreate => 'إنشاء';

  @override
  String get mcpCancel => 'إلغاء';

  @override
  String get mcpDone => 'تم';

  @override
  String get mcpCopy => 'نسخ';

  @override
  String get mcpCopied => 'تم النسخ';

  @override
  String get mcpScopeRangeTitle => 'السجل';

  @override
  String get mcpScopeRangeDescription =>
      'إلى أي مدى يمكن للمساعدين الرجوع إلى الوراء.';

  @override
  String get mcpRange7 => 'آخر 7 أيام';

  @override
  String get mcpRange30 => 'آخر 30 يومًا';

  @override
  String get mcpRange90 => 'آخر 90 يومًا';

  @override
  String get mcpRange365 => 'آخر سنة';

  @override
  String get mcpRangeAll => 'كل السجل';

  @override
  String get mcpScopeApps => 'استخدام التطبيقات';

  @override
  String get mcpScopeWebsites => 'استخدام المواقع';

  @override
  String get mcpScopeFocus => 'جلسات التركيز';

  @override
  String get mcpScopeLimits => 'الحدود';

  @override
  String get mcpScopeTitles => 'عناوين النوافذ';

  @override
  String get mcpScopeTitlesDescription =>
      'قد تحتوي العناوين على نص خاص. يتطلب تفعيل تتبع عناوين النوافذ.';

  @override
  String get mcpScopeHidden => 'العناصر المخفية';

  @override
  String get mcpScopeHiddenDescription =>
      'تضمين التطبيقات والمواقع التي أخفيتها من القوائم.';

  @override
  String get mcpPrivateNote =>
      'العناصر التي وضعت عليها علامة خاصة لا تتم مشاركتها مع المساعدين أبدًا.';

  @override
  String get mcpToolsTitle => 'الأدوات';

  @override
  String get mcpToolsDescription =>
      'أوقف الأدوات التي لا تريد أن يستخدمها المساعدون. الأدوات الموقوفة مخفية عنهم.';

  @override
  String get mcpActivityTitle => 'النشاط الأخير';

  @override
  String get mcpActivityEmpty => 'لا توجد طلبات بعد.';

  @override
  String get mcpActivityClear => 'مسح';

  @override
  String get mcpActivityKeep => 'الاحتفاظ بسجل النشاط';

  @override
  String get mcpConnectDescription => 'اختر مساعدًا ثم انسخ إعدادات أداتك.';

  @override
  String get mcpConnectCodex => 'Codex (config.toml)';

  @override
  String get mcpConnectClaudeCode => 'Claude Code (الطرفية)';

  @override
  String get mcpConnectGeneric => 'عملاء آخرون (JSON)';

  @override
  String get mcpConnectDesktopNote =>
      'لا يستطيع Claude Desktop الوصول إلى الخوادم المحلية عبر عنوان URL، لذا يستخدم امتدادًا صغيرًا. احفظه، وافتح الملف لتثبيته، والصق الرمز عند الطلب.';

  @override
  String get mcpToolStateOff => 'متوقف';

  @override
  String get mcpToolStateAsk => 'اسألني';

  @override
  String get mcpToolStateOn => 'سماح';

  @override
  String get mcpToolsWriteTitle => 'أدوات تُجري تغييرات';

  @override
  String get mcpChangesTitle => 'تغييرات أجراها المساعدون';

  @override
  String get mcpChangesEmpty => 'لا توجد تغييرات بعد.';

  @override
  String get mcpUndo => 'تراجع';

  @override
  String get mcpUndone => 'تم التراجع';

  @override
  String get mcpApprovalTitle => 'يريد مساعد إجراء تغيير';

  @override
  String mcpApprovalFrom(String client) {
    return 'من $client';
  }

  @override
  String get mcpApprovalAllowOnce => 'السماح مرة واحدة';

  @override
  String get mcpApprovalAllowSession => 'السماح لمدة 30 دقيقة';

  @override
  String get mcpApprovalDeny => 'رفض';

  @override
  String get mcpOriginsTitle => 'أصول الويب المسموح بها';

  @override
  String get mcpOriginsDescription =>
      'متقدم. صفحات الويب محظورة افتراضيًا. أضف أصلًا مثل https://example.com فقط إذا كانت أداة قائمة على المتصفح تحتاج إلى الاتصال.';

  @override
  String get mcpOriginsInvalid =>
      'استخدم أصولًا مثل https://example.com مفصولة بفواصل.';

  @override
  String get mcpBundleSave => 'حفظ امتداد Claude Desktop';

  @override
  String mcpBundleSaved(String path) {
    return 'تم الحفظ في $path';
  }

  @override
  String mcpBundleFailed(String error) {
    return 'تعذر حفظ الامتداد: $error';
  }

  @override
  String mcpChangeLimit(String name, String limit, String previous) {
    return 'ضبط الحد اليومي لـ «$name» على $limit (الآن: $previous)';
  }

  @override
  String mcpChangeOverall(String limit, String previous) {
    return 'ضبط الحد اليومي الإجمالي على $limit (الآن: $previous)';
  }

  @override
  String mcpChangeCategory(String name, String from, String to) {
    return 'نقل «$name» من «$from» إلى «$to»';
  }

  @override
  String mcpChangeRule(String text, String category) {
    return 'إضافة قاعدة: التطبيقات التي تحتوي على «$text» تذهب إلى «$category»';
  }

  @override
  String get mcpChangeFocusStart => 'بدء جلسة تركيز';

  @override
  String get mcpChangeFocusPause => 'إيقاف مؤقت لمؤقت التركيز';

  @override
  String get mcpChangeFocusResume => 'استئناف مؤقت التركيز';

  @override
  String get mcpChangeFocusStop => 'إيقاف جلسة التركيز (سيُعاد ضبط التقدم)';

  @override
  String get mcpUndoStaleLimit =>
      'تم تغيير الحد مرة أخرى منذ ذلك الحين، لذا تُرك كما هو.';

  @override
  String get mcpUndoStaleCategory =>
      'تم تغيير الفئة مرة أخرى منذ ذلك الحين، لذا تُركت كما هي.';

  @override
  String get mcpUndoRuleGone => 'تمت إزالة القاعدة بالفعل.';

  @override
  String get mcpUndoFailed => 'تعذر التراجع عن هذا التغيير.';

  @override
  String get mcpToolGetServerInfo => 'معلومات الوصول';

  @override
  String get mcpToolGetScreenTimeSummary => 'ملخص وقت الشاشة';

  @override
  String get mcpToolGetDailyTotals => 'الإجماليات اليومية';

  @override
  String get mcpToolGetTopApps => 'أكثر التطبيقات استخدامًا';

  @override
  String get mcpToolGetAppDetails => 'تفاصيل التطبيق';

  @override
  String get mcpToolGetTopWebsites => 'أكثر المواقع زيارة';

  @override
  String get mcpToolGetWebsiteDetails => 'تفاصيل الموقع';

  @override
  String get mcpToolGetCategoryBreakdown => 'التوزيع حسب الفئة';

  @override
  String get mcpToolComparePeriods => 'المقارنة بالفترة السابقة';

  @override
  String get mcpToolGetLimitsStatus => 'حالة الحدود';

  @override
  String get mcpToolGetFocusStats => 'إحصاءات التركيز';

  @override
  String get mcpToolListCategories => 'الفئات';

  @override
  String get mcpToolGetWindowTitles => 'عناوين النوافذ';

  @override
  String get mcpToolSetAppLimit => 'ضبط حد تطبيق';

  @override
  String get mcpToolSetSiteLimit => 'ضبط حد موقع';

  @override
  String get mcpToolSetOverallLimit => 'ضبط الحد اليومي الإجمالي';

  @override
  String get mcpToolSetCategory => 'تغيير فئة';

  @override
  String get mcpToolAddCategoryRule => 'إضافة قاعدة فئة';

  @override
  String get mcpToolControlFocus => 'التحكم في مؤقت التركيز';

  @override
  String get mcpToolListBrowsers => 'المتصفحات';

  @override
  String get mcpToolGetUsagePatterns => 'أنماط الاستخدام';

  @override
  String get mcpToolGetFocusStatus => 'حالة مؤقت التركيز';

  @override
  String get mcpToolListCategoryRules => 'قواعد الفئات';

  @override
  String mcpChangeHide(String name) {
    return 'إخفاء «$name» من قوائمك';
  }

  @override
  String get mcpUndoStaleVisibility => 'لم يعد مخفيًا، لذلك لم يتغير شيء.';

  @override
  String get mcpToolGetStreaks => 'سلاسل الأيام';

  @override
  String get mcpToolHideItem => 'إخفاء تطبيق أو موقع';

  @override
  String get mcpToolSearchItems => 'البحث في التطبيقات والمواقع';

  @override
  String get mcpToolGetAlertSettings => 'إعدادات التنبيهات';

  @override
  String get mcpToolExportUsageCsv => 'تصدير الاستخدام بصيغة CSV';

  @override
  String get mcpToolListCategoryLimits => 'حدود الفئات';

  @override
  String get mcpToolGetCategoryVisibility => 'ظهور الفئات';

  @override
  String get mcpToolListPrivacyFilters => 'مرشحات الخصوصية';

  @override
  String get mcpToolGetTrackingSettings => 'إعدادات التتبع';

  @override
  String get mcpToolGetFocusSettings => 'إعدادات التركيز';

  @override
  String get mcpToolGetDailyDigest => 'الملخص اليومي';

  @override
  String get mcpToolGetInsights => 'الرؤى';

  @override
  String get mcpToolGetHabitProfile => 'ملف العادات';

  @override
  String get mcpToolGetWeeklyStory => 'قصة الأسبوع';

  @override
  String get mcpToolGetManualLog => 'سجل الوقت اليدوي';

  @override
  String get mcpToolListDevices => 'الأجهزة الأخرى';

  @override
  String get mcpToolGetDeviceUsage => 'الاستخدام على الأجهزة الأخرى';

  @override
  String get mcpToolGetExtensionStatus => 'حالة إضافة المتصفح';

  @override
  String get mcpToolListBlockedSites => 'المواقع المحظورة';

  @override
  String get mcpToolSetCategoryLimit => 'تعيين حد لفئة';

  @override
  String get mcpToolDeleteCategoryLimit => 'إزالة حد فئة';

  @override
  String get mcpToolExcludeFromCategoryLimit => 'استثناء تطبيق من حد فئة';

  @override
  String get mcpToolAddManualEntry => 'تسجيل وقت يدويًا';

  @override
  String get mcpToolDeleteManualEntry => 'حذف إدخال وقت يدوي';

  @override
  String get mcpToolStartStopwatch => 'بدء ساعة الإيقاف';

  @override
  String get mcpToolStopStopwatch => 'إيقاف ساعة الإيقاف';

  @override
  String get mcpToolSetFocusSettings => 'تغيير إعدادات التركيز';

  @override
  String get mcpToolSetAlertSettings => 'تغيير إعدادات التنبيهات';

  @override
  String get mcpToolSetNotificationTypes => 'تغيير أنواع الإشعارات';

  @override
  String get mcpToolSetDailyDigest => 'تغيير الملخص اليومي';

  @override
  String get mcpToolUpdateCategoryRule => 'تعديل قاعدة فئة';

  @override
  String get mcpToolDeleteCategoryRule => 'حذف قاعدة فئة';

  @override
  String get mcpToolMoveCategoryRule => 'إعادة ترتيب قاعدة فئة';

  @override
  String get mcpToolCreateCategory => 'إنشاء فئة';

  @override
  String get mcpToolRenameItem => 'إعادة تسمية تطبيق أو موقع';

  @override
  String get mcpToolSetCategoryVisibility => 'جعل فئة خاصة أو مخفية';

  @override
  String get mcpToolMarkPrivate => 'وضع علامة خاص على تطبيق أو موقع';

  @override
  String get mcpToolRenameBrowser => 'إعادة تسمية متصفح';

  @override
  String get mcpToolDismissInsight => 'تجاهل رؤية';

  @override
  String get mcpToolSetBlockingBehavior => 'تحديد ما يحدث عند بلوغ الحد';

  @override
  String get mcpToolSetIdleTimeout => 'تعيين مهلة الخمول';

  @override
  String mcpChangeCatLimit(String category, String limit, String previous) {
    return 'تعيين حد قدره $limit يوميًا للفئة «$category» (الحالي: $previous)';
  }

  @override
  String mcpChangeCatLimitSoft(String category, String limit, String previous) {
    return 'تعيين حد مرن قدره $limit يوميًا للفئة «$category» (نافذة يمكنك تجاهلها؛ الحالي: $previous)';
  }

  @override
  String mcpChangeCatLimitDelete(String category) {
    return 'إزالة الحد اليومي للفئة «$category»';
  }

  @override
  String mcpChangeCatLimitExclude(String name, String category) {
    return 'استثناء «$name» من حد الفئة «$category»';
  }

  @override
  String mcpChangeCatLimitInclude(String name, String category) {
    return 'إدراج «$name» مجددًا في حد الفئة «$category»';
  }

  @override
  String mcpChangeManualAdd(String minutes, String label) {
    return 'تسجيل $minutes باسم «$label» في سجل الوقت اليدوي';
  }

  @override
  String mcpChangeManualDelete(String label) {
    return 'حذف إدخال الوقت اليدوي «$label»';
  }

  @override
  String mcpChangeStopwatchStart(String label) {
    return 'بدء ساعة الإيقاف لـ «$label»';
  }

  @override
  String mcpChangeStopwatchStop(String label) {
    return 'إيقاف ساعة الإيقاف «$label» وتسجيل الوقت';
  }

  @override
  String mcpChangeFocusSettings(String details) {
    return 'تغيير إعدادات التركيز: $details';
  }

  @override
  String mcpChangeAlertSettings(String details) {
    return 'تغيير إعدادات التنبيهات: $details';
  }

  @override
  String mcpChangeNotificationTypes(String details) {
    return 'تغيير الإشعارات: $details';
  }

  @override
  String mcpChangeDigestSet(String hour) {
    return 'تشغيل الملخص اليومي عند $hour';
  }

  @override
  String get mcpChangeDigestOff => 'إيقاف الملخص اليومي';

  @override
  String mcpChangeIdle(String seconds) {
    return 'اعتباري خاملًا بعد $seconds دون إدخال';
  }

  @override
  String get mcpChangeBlockingSoft => 'عند بلوغ الحد، عرض نافذة يمكن تجاهلها';

  @override
  String get mcpChangeBlockingNone => 'عند بلوغ الحد، التذكير فقط';

  @override
  String mcpChangeRuleUpdate(String text, String category) {
    return 'تغيير قاعدة الفئة لـ «$text»: تنتقل الآن إلى «$category»';
  }

  @override
  String mcpChangeRuleEnable(String text) {
    return 'تشغيل قاعدة الفئة لـ «$text»';
  }

  @override
  String mcpChangeRuleDisable(String text) {
    return 'إيقاف قاعدة الفئة لـ «$text»';
  }

  @override
  String mcpChangeRuleDelete(String text) {
    return 'حذف قاعدة الفئة لـ «$text»';
  }

  @override
  String mcpChangeRuleMove(String text, String position) {
    return 'نقل قاعدة الفئة لـ «$text» إلى الموضع $position';
  }

  @override
  String mcpChangeCategoryCreate(String name) {
    return 'إنشاء الفئة «$name»';
  }

  @override
  String mcpChangeItemRename(String name, String newName) {
    return 'إعادة تسمية «$name» إلى «$newName»';
  }

  @override
  String mcpChangeVisibilityPrivate(String category) {
    return 'جعل الفئة «$category» خاصة';
  }

  @override
  String mcpChangeVisibilityHidden(String category) {
    return 'إخفاء الفئة «$category»';
  }

  @override
  String mcpChangeMarkPrivate(String name) {
    return 'وضع علامة خاص على «$name»';
  }

  @override
  String mcpChangeBrowserRename(String oldName, String newName) {
    return 'إعادة تسمية المتصفح «$oldName» إلى «$newName»';
  }

  @override
  String mcpChangeInsightDismiss(String title) {
    return 'تجاهل الرؤية «$title»';
  }

  @override
  String get mcpChangeFocusShortBreak => 'بدء استراحة قصيرة';

  @override
  String get mcpChangeFocusLongBreak => 'بدء استراحة طويلة';

  @override
  String get mcpUndoStaleValue =>
      'تم تغييره منذ ذلك الحين، لذا لم يتم التراجع عن شيء.';

  @override
  String get mcpScopeManual => 'سجل الوقت اليدوي';

  @override
  String get mcpScopeManualDescription =>
      'التسميات التي كتبتها للوقت الذي سجلته بنفسك. متوقف افتراضيًا.';

  @override
  String get mcpScopeDevices => 'الأجهزة الأخرى';

  @override
  String get mcpScopeDevicesDescription =>
      'الاستخدام الذي تشاركه أجهزتك الأخرى عبر مزامنة الأجهزة. متوقف افتراضيًا.';

  @override
  String get mcpCompactToolsTitle => 'قائمة أدوات مضغوطة';

  @override
  String get mcpCompactToolsDescription =>
      'تعرض للمساعدين قائمة قصيرة بمجموعات الأدوات بدل كل الأدوات، مما يوفر الكثير من السياق. يبحثون عن الأدوات التي يحتاجونها. أوقفها إذا واجه مساعدك صعوبة في العثور على الأدوات.';

  @override
  String mcpRevokeConfirmTitle(String client) {
    return 'إزالة $client؟';
  }

  @override
  String mcpRevokeConfirmBody(String client) {
    return 'يفقد $client الوصول فورًا ويتوقف رمزه عن العمل.';
  }

  @override
  String mcpNewTokenConfirmTitle(String client) {
    return 'إنشاء رمز جديد لـ $client؟';
  }

  @override
  String mcpNewTokenConfirmBody(String client) {
    return 'يتوقف الرمز الحالي عن العمل فورًا. ستحتاج إلى إعطاء $client الرمز الجديد.';
  }

  @override
  String mcpApprovalCountdown(int seconds) {
    return 'تنتهي خلال $seconds ث';
  }

  @override
  String mcpApprovalQueue(int current, int total) {
    return 'الطلب $current من $total';
  }

  @override
  String get mcpApprovalSessionNote =>
      '«السماح لمدة 30 دقيقة» يشمل هذا النوع من التغييرات من هذا المساعد فقط.';

  @override
  String get mcpApprovalCareful =>
      'يغيّر هذا طريقة عمل الحدود أو الحظر أو التتبع أو الخصوصية. راجعه بعناية.';

  @override
  String get mcpToolOffByDefault =>
      'يبدأ متوقفًا لأنه يغيّر طريقة عمل الحدود أو التتبع أو الخصوصية.';

  @override
  String get mcpToolNeedsScope =>
      'غير متاح بينما إذن البيانات الخاص به أعلاه متوقف.';

  @override
  String get mcpToolsSearch => 'ابحث في الأدوات';

  @override
  String get mcpToolsNoMatch => 'لا توجد أدوات مطابقة.';

  @override
  String get mcpPortInvalid => 'أدخل منفذًا بين 1024 و65535.';

  @override
  String get mcpPortChangeNote =>
      'تغيير المنفذ يقطع اتصال المساعدين. حدّث إعدادات الاتصال لديهم بعد ذلك.';

  @override
  String get mcpShowMore => 'عرض المزيد';

  @override
  String get mcpShowFewer => 'عرض أقل';

  @override
  String get mcpChangesDescription =>
      'يمكن التراجع عن التغييرات هنا لمدة 7 أيام.';

  @override
  String get mcpCatOverview => 'نظرة عامة وتقارير';

  @override
  String get mcpCatApps => 'التطبيقات';

  @override
  String get mcpCatWebsites => 'المواقع والمتصفحات';

  @override
  String get mcpCatLimits => 'الحدود والتنبيهات';

  @override
  String get mcpCatFocus => 'مؤقت التركيز';

  @override
  String get mcpCatOrganize => 'الفئات والأسماء';

  @override
  String get mcpCatPrivacy => 'الخصوصية';

  @override
  String get mcpCatInsights => 'الرؤى';

  @override
  String get mcpCatTimeLog => 'سجل الوقت اليدوي';

  @override
  String get mcpCatDevices => 'الأجهزة الأخرى';

  @override
  String get mcpCatTracking => 'التتبع';

  @override
  String get mcpConnectTokenHint =>
      'اختر مساعدًا ليُملأ رمزه أدناه جاهزًا للنسخ. المساعدون الذين أُنشئوا قبل هذا التحديث يحتاجون أولًا إلى رمز جديد.';

  @override
  String get mcpShowToken => 'إظهار الرمز';

  @override
  String get mcpConnectChoose => 'المساعد المراد ملؤه';

  @override
  String get mcpConnectPlaceholder => 'عنصر نائب (بدون رمز)';

  @override
  String get aiButtonLabel => 'المساعد';

  @override
  String get aiButtonTooltip => 'فتح مساعد الذكاء الاصطناعي';

  @override
  String get aiPageTitle => 'المساعد';

  @override
  String get aiNewChat => 'محادثة جديدة';

  @override
  String get aiHistory => 'المحادثات';

  @override
  String get aiSettingsButton => 'إعدادات الذكاء الاصطناعي';

  @override
  String get aiChangeModel => 'تغيير النموذج';

  @override
  String get aiGreeting => 'ماذا تريد أن تستعرض؟';

  @override
  String get aiGreetingSub =>
      'اسأل عن وقت الشاشة لديك. يقرأ المساعد استخدامك، ولا يغيّر الحدود والإعدادات إلا بموافقتك.';

  @override
  String get aiStarterWeekTitle => 'كيف كان أسبوعي؟';

  @override
  String get aiStarterWeekArea => 'نظرة عامة';

  @override
  String get aiStarterWeekPrompt =>
      'أعطني مراجعة موجزة لوقت الشاشة لديّ هذا الأسبوع: الإجمالي وأكثر التطبيقات والمواقع استخدامًا ومقارنته بالأسبوع الماضي.';

  @override
  String get aiStarterDistractTitle => 'ما أكثر ما يشتتني؟';

  @override
  String get aiStarterDistractArea => 'التطبيقات والمواقع';

  @override
  String get aiStarterDistractPrompt =>
      'ما التطبيقات والمواقع التي تستهلك معظم وقتي دون فائدة؟ اعرض الأرقام ونبّه إلى الأنماط، مثل وقت اليوم.';

  @override
  String get aiStarterLimitsTitle => 'اقتراح حدود صحية';

  @override
  String get aiStarterLimitsArea => 'الحدود';

  @override
  String get aiStarterLimitsPrompt =>
      'انظر إلى استخدامي الأخير واقترح حدودًا يومية معقولة للتطبيقات والمواقع التي أقضي فيها أطول وقت. اشرح كل حد واسألني قبل ضبط أي شيء.';

  @override
  String get aiStarterFocusTitle => 'تخطيط وقت التركيز';

  @override
  String get aiStarterFocusArea => 'التركيز';

  @override
  String get aiStarterFocusPrompt =>
      'بناءً على الأوقات التي أكون فيها الأكثر نشاطًا وما يشتتني، اقترح جدول تركيز لغد.';

  @override
  String get aiComposerHint => 'اسأل عن وقت الشاشة لديك…';

  @override
  String get aiSend => 'إرسال';

  @override
  String get aiStop => 'إيقاف';

  @override
  String aiPrivacyRemote(String provider) {
    return 'تأتي الإجابات من $provider. تُرسل إليه بيانات وقت الشاشة التي يقرؤها المساعد.';
  }

  @override
  String get aiPrivacyLocal =>
      'يعمل على هذا الكمبيوتر. لا يُرسل شيء عبر الإنترنت.';

  @override
  String get aiSetupTitle => 'اربط نموذجًا';

  @override
  String get aiSetupBody =>
      'أضف مفتاح API الخاص بك، أو استخدم نموذجًا يعمل على هذا الكمبيوتر. لا يُرسل شيء إلى أي مكان حتى تفعل ذلك.';

  @override
  String get aiSetupAdd => 'إضافة مزوّد';

  @override
  String get aiSetupLocal => 'استخدام نموذج محلي';

  @override
  String get aiSetupLocalMissing =>
      'لم يُعثر على خادم نماذج محلي على localhost:11434. شغّل Ollama أو أضف مزوّدًا يدويًا.';

  @override
  String aiSetupLocalFound(int count) {
    return 'تم العثور على Ollama وفيه $count نموذجًا.';
  }

  @override
  String get aiNoModelTitle => 'اختر نموذجًا';

  @override
  String get aiNoModelBody =>
      'لم يُحدَّد نموذج لهذا المزوّد بعد. افتح إعدادات الذكاء الاصطناعي واجلب نموذجًا أو أضفه.';

  @override
  String aiConsentTitle(String provider) {
    return 'إرسال بياناتك إلى $provider؟';
  }

  @override
  String aiConsentBody(String provider) {
    return 'للإجابة، يرسل المساعد ما يقرؤه (مثل أسماء التطبيقات والمواقع والوقت المستغرق) إلى $provider. لا تُضمَّن العناصر الخاصة والمخفية أبدًا. أنت من يقرر ما يمكنه قراءته في إعدادات الذكاء الاصطناعي.';
  }

  @override
  String get aiConsentAllow => 'سماح';

  @override
  String get aiConsentReview => 'مراجعة ما يمكنه قراءته';

  @override
  String aiSteps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count خطوة',
      many: '$count خطوة',
      few: '$count خطوات',
      two: 'خطوتان',
      one: 'خطوة واحدة',
    );
    return '$_temp0';
  }

  @override
  String get aiStepDenied => 'مرفوض';

  @override
  String get aiStepFailed => 'فشل';

  @override
  String aiStepRunning(String tool) {
    return 'جارٍ تشغيل $tool…';
  }

  @override
  String get aiThinking => 'يفكّر…';

  @override
  String get aiCopy => 'نسخ';

  @override
  String get aiCopied => 'تم النسخ';

  @override
  String get aiRegenerate => 'حاول مرة أخرى';

  @override
  String get aiEditMessage => 'تعديل';

  @override
  String get aiEditSend => 'إرسال مرة أخرى';

  @override
  String get aiCancel => 'إلغاء';

  @override
  String get aiCutOff => 'انقطعت هذه الإجابة.';

  @override
  String get aiStoppedNote => 'تم الإيقاف.';

  @override
  String get aiChangesNotUndone =>
      'التغييرات التي أجراها المساعد بالفعل لا يتم التراجع عنها. يمكنك التراجع عنها من إعدادات الذكاء الاصطناعي.';

  @override
  String get aiRetry => 'إعادة المحاولة';

  @override
  String aiRetrying(int seconds) {
    return 'إعادة المحاولة بعد $seconds ث…';
  }

  @override
  String get aiToolsUnsupported =>
      'هذا النموذج لا يستطيع استخدام الأدوات، لذا يمكنه الدردشة لكن لا يمكنه قراءة بياناتك. اختر نموذجًا آخر لذلك.';

  @override
  String get aiErrAuth =>
      'تم رفض المفتاح. تحقق من مفتاح API في إعدادات الذكاء الاصطناعي.';

  @override
  String get aiErrRate => 'طلبات كثيرة جدًا أو لا يوجد رصيد. حاول لاحقًا.';

  @override
  String get aiErrNotFound =>
      'لم يُعثر على العنوان أو النموذج. تحقق منهما في إعدادات الذكاء الاصطناعي.';

  @override
  String get aiErrContext =>
      'هذه المحادثة أطول من أن يتحملها النموذج. ابدأ محادثة جديدة.';

  @override
  String aiErrBad(String detail) {
    return 'رفض المزوّد الطلب: $detail';
  }

  @override
  String get aiErrServer => 'واجه المزوّد مشكلة. حاول مرة أخرى بعد قليل.';

  @override
  String get aiErrNetwork =>
      'تعذّر الوصول إلى المزوّد. تحقق من اتصالك والعنوان.';

  @override
  String get aiErrMalformed => 'أرسل المزوّد إجابة لا يمكن قراءتها.';

  @override
  String get aiErrFiltered => 'رفض النموذج الإجابة عن هذا.';

  @override
  String get aiApprovalTitle => 'يريد المساعد إجراء تغيير';

  @override
  String get aiHistoryEmpty => 'لا توجد محادثات محفوظة بعد.';

  @override
  String get aiHistoryOff =>
      'لا يتم حفظ المحادثات. يمكنك تفعيل ذلك في إعدادات الذكاء الاصطناعي.';

  @override
  String get aiHistorySearch => 'بحث في المحادثات';

  @override
  String get aiHistoryRename => 'إعادة تسمية';

  @override
  String get aiHistoryDelete => 'حذف';

  @override
  String get aiDeleteChatTitle => 'حذف هذه المحادثة؟';

  @override
  String get aiDeleteChatBody => 'ستُزال من هذا الجهاز ولا يمكن استرجاعها.';

  @override
  String get aiUntitledChat => 'محادثة جديدة';

  @override
  String get aiSettingsTitle => 'إعدادات الذكاء الاصطناعي';

  @override
  String get aiSettingsBack => 'العودة إلى المحادثة';

  @override
  String get aiTabProviders => 'المزوّدون';

  @override
  String get aiTabAssistant => 'المساعد';

  @override
  String get aiTabAccess => 'الوصول إلى البيانات';

  @override
  String get aiTabTools => 'الأدوات';

  @override
  String get aiTabMcp => 'خادم MCP';

  @override
  String get aiProvidersIntro =>
      'استخدم حسابك الخاص مع أي مزوّد. تبقى المفاتيح على هذا الجهاز.';

  @override
  String get aiProvidersEmpty => 'لا يوجد مزوّدون بعد.';

  @override
  String get aiAddProvider => 'إضافة مزوّد';

  @override
  String get aiEditProvider => 'تعديل';

  @override
  String get aiProviderPreset => 'المزوّد';

  @override
  String get aiProviderName => 'الاسم';

  @override
  String get aiProviderType => 'نوع واجهة API';

  @override
  String get aiTypeOpenai => 'متوافق مع OpenAI';

  @override
  String get aiTypeAnthropic => 'Anthropic';

  @override
  String get aiTypeGoogle => 'Google Gemini';

  @override
  String get aiProviderUrl => 'العنوان';

  @override
  String get aiProviderUrlInvalid =>
      'أدخل عنوانًا كاملًا، مثل https://api.example.com/v1';

  @override
  String aiProviderFinalUrl(String url) {
    return 'تُرسل الطلبات إلى: $url';
  }

  @override
  String get aiProviderPlainHttp =>
      'هذا العنوان غير مشفّر. استخدمه فقط لبرنامج على هذا الكمبيوتر أو شبكة تثق بها.';

  @override
  String get aiProviderKey => 'مفتاح API';

  @override
  String get aiProviderKeySaved =>
      'يوجد مفتاح محفوظ. اكتب مفتاحًا جديدًا لاستبداله.';

  @override
  String get aiProviderKeyNone => 'لا يحتاج هذا المزوّد إلى مفتاح.';

  @override
  String get aiProviderGetKey => 'الحصول على مفتاح';

  @override
  String get aiProviderKeyChangedNote =>
      'يؤدي تغيير العنوان إلى حذف المفتاح المحفوظ، حتى لا يُرسل أبدًا إلى مضيف آخر.';

  @override
  String get aiProviderKeyFailed =>
      'تعذّر على هذا الكمبيوتر تخزين المفتاح بأمان، لذا لم يُحفظ شيء.';

  @override
  String get aiProviderTest => 'اختبار الاتصال';

  @override
  String get aiProviderTestOk => 'تم الاتصال.';

  @override
  String get aiProviderFetchModels => 'جلب النماذج';

  @override
  String aiProviderFetched(int count) {
    return 'تم العثور على $count نموذجًا.';
  }

  @override
  String get aiProviderModels => 'النماذج في المحادثة';

  @override
  String get aiProviderModelsHint =>
      'حدّد النماذج التي تريد الاختيار بينها في المحادثة.';

  @override
  String get aiProviderNoModelList =>
      'لم تعرض هذه الخدمة قائمة نماذجها. أضف نموذجًا بالاسم أدناه.';

  @override
  String get aiProviderAddModel => 'إضافة نموذج بالاسم';

  @override
  String get aiProviderAddModelHint => 'اسم النموذج';

  @override
  String get aiProviderDefault => 'افتراضي';

  @override
  String get aiProviderLocalBadge => 'على هذا الكمبيوتر';

  @override
  String get aiProviderSave => 'حفظ';

  @override
  String get aiProviderRemove => 'إزالة المزوّد';

  @override
  String aiProviderRemoveConfirm(String name) {
    return 'إزالة $name؟ سيُحذف مفتاحه المحفوظ.';
  }

  @override
  String get aiProviderNameRequired => 'أعطِ المزوّد اسمًا.';

  @override
  String get aiAllowWritesTitle => 'السماح بالتغييرات';

  @override
  String get aiAllowWritesDesc =>
      'دع المساعد يغيّر الحدود والإعدادات. لا تزال كل تغيير يحتاج إلى موافقتك.';

  @override
  String get aiSaveHistoryTitle => 'حفظ المحادثات على هذا الجهاز';

  @override
  String get aiSaveHistoryDesc =>
      'احتفظ بالمحادثات لتتمكن من فتحها مرة أخرى. أوقفه كي لا يُحفظ شيء.';

  @override
  String get aiMaxStepsTitle => 'الخطوات لكل إجابة';

  @override
  String get aiMaxStepsDesc =>
      'عدد استدعاءات الأدوات التي يمكن للمساعد إجراؤها لسؤال واحد.';

  @override
  String get aiInstructionsTitle => 'تعليماتك';

  @override
  String get aiInstructionsDesc =>
      'تُضاف إلى كل محادثة، مثل الطريقة التي تحب أن تُكتب بها الإجابات.';

  @override
  String get aiInstructionsHint =>
      'مثال: اجعل الإجابات قصيرة واستخدم الدقائق بدلًا من الثواني.';

  @override
  String get aiCompactTitle => 'قائمة أدوات مختصرة';

  @override
  String get aiCompactDesc =>
      'ترسل قائمة قصيرة من الأدوات وتترك للمساعد البحث عن الباقي. تستهلك رموزًا أقل بكثير.';

  @override
  String get aiClearChats => 'حذف كل المحادثات';

  @override
  String get aiClearChatsConfirm =>
      'حذف كل المحادثات المحفوظة؟ لا يمكن التراجع عن ذلك.';

  @override
  String get aiClearChatsDone => 'تم حذف كل المحادثات.';

  @override
  String get aiAccessIntro =>
      'ما يمكن للمساعد قراءته. وهو منفصل عمّا يمكن للتطبيقات الأخرى قراءته عبر خادم MCP.';

  @override
  String get aiConsentedTitle => 'المزوّدون الذين سمحت لهم باستلام البيانات';

  @override
  String get aiConsentedNone => 'لا أحد حتى الآن.';

  @override
  String get aiConsentRevoke => 'اسأل مجددًا';

  @override
  String get aiToolsIntro =>
      'أوقف أدوات معينة، أو اجعل التغييرات تطلب الموافقة دائمًا. تبدأ الأدوات الحساسة متوقفة.';

  @override
  String get aiToolsNone => 'لا توجد أدوات متاحة هنا.';

  @override
  String get aiWebReadOnly =>
      'في إضافة المتصفح، يمكن للمساعد قراءة وقت المواقع لكنه لا يستطيع تغيير أي شيء.';

  @override
  String get aiCardTitle => 'مساعد الذكاء الاصطناعي';

  @override
  String get aiCardDescription =>
      'تحدّث مع نموذج عن وقت الشاشة لديك باستخدام مفتاح API الخاص بك، ودع التطبيقات الأخرى تتصل عبر MCP.';

  @override
  String get aiCardOpen => 'فتح إعدادات الذكاء الاصطناعي';

  @override
  String aiCardStatusProvider(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تم إعداد $count مزوّد',
      many: 'تم إعداد $count مزوّدًا',
      few: 'تم إعداد $count مزوّدين',
      two: 'تم إعداد مزوّدين',
      one: 'تم إعداد مزوّد واحد',
    );
    return '$_temp0';
  }

  @override
  String get aiCardStatusNone => 'لم يتم إعداد أي مزوّد بعد';

  @override
  String get aiEffortLabel => 'الاستدلال';

  @override
  String get aiEffortAuto => 'تلقائي';

  @override
  String get aiEffortOff => 'إيقاف';

  @override
  String get aiEffortLow => 'منخفض';

  @override
  String get aiEffortMedium => 'متوسط';

  @override
  String get aiEffortHigh => 'مرتفع';

  @override
  String get aiEffortHint =>
      'مقدار تفكير النموذج قبل الإجابة. كلما ارتفع كان أبطأ واستهلك رموزًا أكثر. لا تدعمه كل النماذج.';

  @override
  String get aiProfileTitle => 'عنك';

  @override
  String get aiProfileDesc =>
      'تتم مشاركتها مع المساعد في كل محادثة ليخاطبك ويجيب بالطريقة التي تناسبك.';

  @override
  String get aiProfileNameHint => 'بماذا يجب أن ينادِيك؟';

  @override
  String get aiProfileAboutHint =>
      'ما ينبغي أن يعرفه: أهدافك وجدولك وما تريد تقليله.';

  @override
  String get aiMemoryTitle => 'الذاكرة';

  @override
  String get aiMemoryDesc =>
      'ملاحظات قصيرة يحتفظ بها المساعد في كل محادثة. تبقى على هذا الجهاز وتُرسل إلى مزوّدك مع كل رسالة.';

  @override
  String get aiMemoryEnableTitle => 'استخدام الذاكرة';

  @override
  String get aiMemoryAdd => 'إضافة ملاحظة';

  @override
  String get aiMemoryHint =>
      'مثال: أدرس من 9 إلى 12، لا تقترح حدودًا في هذا الوقت.';

  @override
  String get aiMemoryEmpty => 'لا توجد ملاحظات بعد.';

  @override
  String get aiMemoryRemove => 'إزالة';

  @override
  String get aiMemoryFull => 'الذاكرة ممتلئة. أزل ملاحظة لإضافة أخرى.';

  @override
  String get aiAutoCompactTitle => 'تلخيص المحادثات الطويلة';

  @override
  String get aiAutoCompactDesc =>
      'عندما تطول المحادثة تُستبدل الرسائل الأقدم بملخص قصير لتستمر المحادثة. تبقى المحادثة الكاملة على الشاشة.';

  @override
  String get aiCompacting => 'جارٍ تلخيص المحادثة السابقة…';

  @override
  String get aiRemember => 'تذكّر هذا';

  @override
  String get aiRemembered => 'تم الحفظ في الذاكرة';

  @override
  String get aiConnectLink => 'استخدام Claude أو ChatGPT أو تطبيق آخر';

  @override
  String get aiConnectTitle =>
      'استخدم تطبيق الذكاء الاصطناعي الخاص بك مع Scolect';

  @override
  String get aiConnectIntro =>
      'هل تستخدم بالفعل تطبيق ذكاء اصطناعي مثل Claude أو ChatGPT أو Cursor؟ يمكنك السماح له برؤية وقت الشاشة لديك لتسأله هناك بدلًا من هنا. يستغرق الأمر دقيقة تقريبًا.';

  @override
  String get aiConnectStep1Title => 'اسمح لتطبيقات أخرى على هذا الكمبيوتر';

  @override
  String get aiConnectStep1Body =>
      'يفتح هذا اتصالاً محلياً فقط على هذا الكمبيوتر، بحيث لا يمكن إلا للتطبيقات التي تُعدّها أن تطلب من Scolect استخدامك. Scolect لا يرسل شيئاً عبر الإنترنت بنفسه؛ والتطبيق الذي تربطه قد يشارك ما يقرأه مع مزوّد الذكاء الاصطناعي الخاص به. يمكنك إيقاف هذا في أي وقت.';

  @override
  String get aiConnectStep2Title => 'اختر تطبيقك وانسخ الإعداد';

  @override
  String get aiConnectStep2Body =>
      'اختر تطبيقك من القائمة. يعرض Scolect بالضبط ما تنسخه وأين تلصقه.';

  @override
  String get aiConnectStep3Title => 'الصقه وأعد تشغيل تطبيقك';

  @override
  String get aiConnectStep3Body =>
      'ثم اسأله شيئًا مثل «كم من الوقت قضيت على YouTube هذا الأسبوع؟»';

  @override
  String get aiConnectStep4Title => 'أنت المتحكم';

  @override
  String get aiConnectStep4Body =>
      'لا تقرأ التطبيقات إلا ما تسمح به، ويسألك Scolect قبل تغيير أي شيء.';

  @override
  String get aiConnectOn => 'يمكن للتطبيقات الأخرى الاتصال';

  @override
  String get aiConnectOff => 'لا يمكن للتطبيقات الأخرى الاتصال';

  @override
  String get aiConnectOpenSetup => 'اختيار تطبيقي ونسخ الإعداد';

  @override
  String get aiConnectClose => 'إغلاق';

  @override
  String get aiSetupConnectChip => 'ربط نموذج';

  @override
  String get aiToolHelp => 'اطّلع على دليل المساعدة';

  @override
  String get aiToolRemember => 'حفظ ملاحظة في الذاكرة';

  @override
  String get aiToolForget => 'أزال ملاحظة من الذاكرة';

  @override
  String get aiCodeCopy => 'نسخ الشيفرة';

  @override
  String get aiPrivateChat => 'محادثة خاصة (لا تُحفظ)';

  @override
  String get aiPrivateBanner => 'محادثة خاصة: لن يتم حفظ هذه المحادثة.';

  @override
  String get aiMoreMenu => 'المزيد';

  @override
  String get aiCopyChat => 'نسخ المحادثة بصيغة Markdown';

  @override
  String get aiChatCopied => 'تم نسخ المحادثة';

  @override
  String get aiWhatIsSent => 'ما يتم إرساله';

  @override
  String get aiSentTitle => 'ما يتلقاه النموذج';

  @override
  String get aiSentBody =>
      'مع كل رسالة، يتلقى المزوّد الذي اخترته التعليمات أدناه والمحادثة حتى الآن ونتائج الأدوات التي استخدمها. لا يغادر جهازك أي شيء آخر.';

  @override
  String get aiSentNothing => 'أرسل رسالة أولاً لترى ما يتم إرساله.';

  @override
  String aiSentTools(int count) {
    return 'الأدوات المتاحة ($count)';
  }

  @override
  String get aiSentSystem => 'التعليمات';

  @override
  String aiTokensUsed(String amount) {
    return 'تم استخدام $amount رمزاً في هذه المحادثة';
  }

  @override
  String get aiAutoDeleteTitle => 'حذف المحادثات القديمة';

  @override
  String get aiAutoDeleteDesc =>
      'تُحذف المحادثات المحفوظة الأقدم من هذه المدة تلقائياً. المحادثات المثبّتة تبقى.';

  @override
  String get aiAutoDeleteNever => 'أبداً';

  @override
  String aiAutoDeleteDays(int count) {
    return 'بعد $count يوماً';
  }

  @override
  String get aiWizardStart => 'الإعداد بمساعدة دليل';

  @override
  String aiWizardStep(int step, int total) {
    return 'الخطوة $step من $total';
  }

  @override
  String get aiWizardPickTitle => 'أي نموذج تريد استخدامه؟';

  @override
  String get aiWizardPickBody =>
      'يحتاج المساعد إلى نموذج ليفكر به. اختر واحداً، ويمكنك تغييره في أي وقت.';

  @override
  String get aiWizardLocalName => 'على هذا الكمبيوتر';

  @override
  String get aiWizardLocalDesc =>
      'يعمل على جهازك عبر Ollama. خاص، بلا حساب ولا مفتاح.';

  @override
  String get aiWizardCloudDesc =>
      'من سحابة الشركة. يتطلب حساباً ومفتاحاً وقد يكون الاستخدام مدفوعاً.';

  @override
  String get aiWizardOther => 'شيء آخر…';

  @override
  String aiWizardKeyTitle(String name) {
    return 'أضف مفتاح $name';
  }

  @override
  String aiWizardKeyBody(String name) {
    return 'المفتاح يشبه كلمة مرور تتيح لـ Scolect التحدث إلى $name نيابةً عنك. أنشئه على موقعهم ثم الصقه هنا.';
  }

  @override
  String aiWizardGetKey(String name) {
    return 'افتح صفحة مفاتيح $name';
  }

  @override
  String get aiWizardKeyHint => 'الصق مفتاحك هنا';

  @override
  String get aiWizardKeyStays =>
      'يُحفظ مفتاحك بأمان على هذا الكمبيوتر ولا يُرسل إلا إلى هذه الشركة.';

  @override
  String get aiWizardLocalBody =>
      'ثبّت Ollama وشغّله أولاً ثم اضغط التالي. سيبحث Scolect عنه على هذا الكمبيوتر.';

  @override
  String get aiWizardNext => 'التالي';

  @override
  String get aiWizardBack => 'رجوع';

  @override
  String get aiWizardModelsTitle => 'اختر نماذجك';

  @override
  String get aiWizardModelsBody =>
      'حدد نموذجاً أو أكثر. يمكنك التبديل بينها في المحادثة.';

  @override
  String aiWizardPrivacy(String name) {
    return 'عند طرح سؤال، تُرسل البيانات اللازمة (مثل أسماء التطبيقات والأوقات) إلى $name. يمكنك تقييد ما يقرؤه من إعدادات المساعد.';
  }

  @override
  String get aiWizardFinish => 'ابدأ المحادثة';

  @override
  String get aiWizardNoModels =>
      'تم الاتصال ولكن لم تُعرض نماذج. أغلق هذه النافذة وأضف واحداً يدوياً من الإعدادات.';

  @override
  String get aiWizardKeyMissing => 'الصق مفتاحك أولاً.';

  @override
  String get aiHistoryPin => 'تثبيت';

  @override
  String get aiHistoryUnpin => 'إلغاء التثبيت';

  @override
  String get aiDisclaimerTitle => 'استخدم نموذج الذكاء الاصطناعي الخاص بك';

  @override
  String get aiDisclaimerBody =>
      'Scolect برنامج مفتوح المصدر ولا يوفّر نماذج الذكاء الاصطناعي أو الاستدلال. لاستخدام المساعد، اربط المزوّد ومفتاح API الخاصين بك. كل ما تستخدمه يُرسل إلى المزوّد الذي تختاره، بما في ذلك رسائلك وملفك الشخصي وذاكرتك ونتائج الأدوات. نحن لا نجمع بياناتك وتبقى على جهازك، لكن المزوّد يتلقى ما يحتاجه للإجابة.';

  @override
  String get aiDisclaimerDismiss => 'فهمت';

  @override
  String get aiAgentTitle => 'شخصية المساعد';

  @override
  String get aiAgentDesc => 'امنح المساعد اسماً واختر كيف يتحدث ويتصرف.';

  @override
  String get aiAgentNameHint => 'ماذا ينبغي أن يسمّي نفسه؟';

  @override
  String get aiPersonaLabel => 'الشخصية';

  @override
  String get aiPersonaBalanced => 'متوازنة';

  @override
  String get aiPersonaFriendly => 'ودودة';

  @override
  String get aiPersonaConcise => 'موجزة';

  @override
  String get aiPersonaCoach => 'مدرّب';

  @override
  String get aiPersonaDirect => 'مباشرة';

  @override
  String get aiPersonaCustomHint =>
      'صف كيف يتحدث ويتصرف. مثلاً: صبور، يستخدم كلمات بسيطة، يسأل سؤالاً واحداً في كل مرة.';

  @override
  String get aiDisplayTitle => 'عرض المحادثة';

  @override
  String get aiShowToolsTitle => 'إظهار استدعاءات الأدوات';

  @override
  String get aiShowToolsDesc =>
      'اعرض الخطوات التي نفّذها المساعد، بما في ذلك الأدوات التي استخدمها.';

  @override
  String get aiShowThinkingTitle => 'إظهار التقدّم';

  @override
  String get aiShowThinkingDesc =>
      'اعرض حالة التفكير وإعادة المحاولة وتشغيل الأدوات أثناء إجابة المساعد.';

  @override
  String get aiShowTokensTitle => 'إظهار عدد الرموز';

  @override
  String get aiShowTokensDesc => 'اعرض عدد الرموز التي استخدمتها هذه المحادثة.';

  @override
  String get aiShowStartersTitle => 'إظهار الاقتراحات في محادثة جديدة';

  @override
  String get aiShowStartersDesc => 'اعرض أسئلة مثال عندما تكون المحادثة فارغة.';

  @override
  String get aiShowFollowUpsTitle => 'إظهار الأسئلة التالية';

  @override
  String get aiShowFollowUpsDesc =>
      'اعرض أسئلة مقترحة للخطوة التالية أسفل الإجابة.';

  @override
  String get aiContextTitle => 'حد السياق';

  @override
  String get aiContextDesc =>
      'كم من المحادثة يمكن للنموذج استيعابه في المرة الواحدة. يستخدم «تلقائي» الحد المعروف للنموذج.';

  @override
  String get aiContextAuto => 'تلقائي';

  @override
  String get countBackgroundAudioTitle =>
      'احتساب المواقع التي تشغّل صوتاً في علامات تبويب أخرى';

  @override
  String get countBackgroundAudioDescription =>
      'احتسب أيضاً وقت الموقع الذي يشغّل صوتاً أو فيديو في علامة تبويب لا تنظر إليها، مثل الموسيقى أو فيديو تستمع إليه أثناء العمل. متوقف افتراضياً.';

  @override
  String get guardianSectionTitle => 'الرقابة الأبوية';

  @override
  String get guardianStatusOff => 'متوقفة';

  @override
  String get guardianStatusLocked => 'مفعّلة ومقفلة';

  @override
  String get guardianStatusUnlocked => 'مفعّلة وغير مقفلة';

  @override
  String get guardianIntro =>
      'اقفل الحدود والحظر والتتبع برمز PIN خاص بولي الأمر. بدون الرمز لا يمكن لأحد رفع حد أو إزالته، أو إخفاء الاستخدام، أو استعادة نسخة احتياطية، أو السماح لمساعد بتغيير الإعدادات.';

  @override
  String get guardianAdminNote =>
      'لا يصمد هذا إلا على حساب عادي (غير مسؤول). من يملك صلاحيات المسؤول لا يزال بإمكانه إنهاء Scolect أو إزالته؛ وتُسجَّل المحاولات في السجل أدناه.';

  @override
  String get guardianEnableTitle => 'تشغيل الرقابة الأبوية';

  @override
  String get guardianEnableDescription =>
      'اختر رمز PIN واحتفظ برمز الاسترداد في مكان لا يراه الطفل.';

  @override
  String get guardianEnableAction => 'إعداد';

  @override
  String get guardianDisableTitle => 'إيقاف الرقابة الأبوية';

  @override
  String get guardianDisableDescription =>
      'يزيل رمز PIN ويفتح قفل جميع الإعدادات.';

  @override
  String get guardianDisableAction => 'إيقاف';

  @override
  String get guardianUnlockTitle => 'فتح قفل الإعدادات';

  @override
  String get guardianUnlockDescription =>
      'مطلوب لتغيير الحدود والحظر والتتبع والمساعدين.';

  @override
  String get guardianUnlockAction => 'فتح القفل';

  @override
  String get guardianLockNow => 'اقفل الآن';

  @override
  String get guardianLockedTitle => 'رمز PIN لولي الأمر مطلوب';

  @override
  String get guardianLockedDescription =>
      'الرقابة الأبوية مفعّلة. أدخل رمز PIN لولي الأمر للمتابعة.';

  @override
  String get guardianPinPlaceholder => 'رمز PIN لولي الأمر';

  @override
  String get guardianPinWrong => 'رمز PIN خاطئ.';

  @override
  String guardianPinLockedOut(int minutes) {
    return 'محاولات كثيرة جدًا. أعد المحاولة بعد $minutes دقيقة.';
  }

  @override
  String get guardianForgotPin => 'هل نسيت رمز PIN؟';

  @override
  String get guardianNewPinPlaceholder => 'رمز PIN جديد (4 أحرف على الأقل)';

  @override
  String get guardianConfirmPinPlaceholder => 'أعد إدخال رمز PIN';

  @override
  String get guardianPinTooShort => 'استخدم 4 أحرف على الأقل.';

  @override
  String get guardianPinMismatch => 'رمزا PIN غير متطابقين.';

  @override
  String get guardianChangePinTitle => 'تغيير رمز PIN';

  @override
  String get guardianChangePinDescription => 'يتطلب رمز PIN الحالي.';

  @override
  String get guardianCurrentPinPlaceholder => 'رمز PIN الحالي';

  @override
  String get guardianRecoveryTitle => 'احفظ رمز الاسترداد';

  @override
  String get guardianRecoveryDescription =>
      'يعيد هذا الرمز تعيين PIN إذا نُسي. يظهر مرة واحدة فقط. إذا ضاع رمز PIN ورمز الاسترداد معًا، فالحل الوحيد هو إعادة تعيين بيانات Scolect.';

  @override
  String get guardianRecoverySaved => 'لقد حفظت الرمز';

  @override
  String get guardianRecoveryEnterCode => 'رمز الاسترداد';

  @override
  String get guardianRecoveryAction => 'إعادة تعيين رمز PIN';

  @override
  String get guardianRecoveryWrong => 'هذا الرمز غير صحيح.';

  @override
  String get guardianDoneAction => 'تم';

  @override
  String get guardianBlockingNote =>
      'ضُبط الحظر على الوضع الصارم حتى تُطبَّق الحدود لا أن يُبلَّغ عنها فقط.';

  @override
  String get guardianDowntimeTitle => 'وقت التوقف';

  @override
  String get guardianDowntimeDescription =>
      'يحظر كل التطبيقات ما عدا المسموح بها خلال الفترات أدناه، مثلًا ليلًا أو خلال ساعات الدراسة.';

  @override
  String get guardianDowntimeAddWindow => 'إضافة فترة';

  @override
  String get guardianDowntimeEditWindow => 'تعديل الفترة';

  @override
  String get guardianDowntimeName => 'الاسم';

  @override
  String get guardianDowntimeDays => 'الأيام';

  @override
  String get guardianDowntimeFrom => 'من';

  @override
  String get guardianDowntimeTo => 'إلى';

  @override
  String get guardianDowntimeNoWindows => 'لا توجد فترات توقف بعد.';

  @override
  String get guardianDowntimeNameDefault => 'وقت التوقف';

  @override
  String get guardianAllowedAppsTitle => 'تطبيقات مسموح بها دائمًا';

  @override
  String get guardianAllowedAppsDescription =>
      'أسماء أو معرّفات التطبيقات المتاحة أثناء وقت التوقف، مفصولة بفواصل. يُسمح دائمًا بـ Finder وExplorer وScolect.';

  @override
  String get guardianSave => 'حفظ';

  @override
  String get guardianDelete => 'حذف';

  @override
  String get guardianDayMon => 'الاثنين';

  @override
  String get guardianDayTue => 'الثلاثاء';

  @override
  String get guardianDayWed => 'الأربعاء';

  @override
  String get guardianDayThu => 'الخميس';

  @override
  String get guardianDayFri => 'الجمعة';

  @override
  String get guardianDaySat => 'السبت';

  @override
  String get guardianDaySun => 'الأحد';

  @override
  String get guardianRequestsTitle => 'طلبات وقت إضافي';

  @override
  String get guardianRequestsEmpty => 'لا توجد طلبات معلقة.';

  @override
  String guardianRequestWants(String app) {
    return 'يريد $app مزيدًا من الوقت.';
  }

  @override
  String get guardianGrant15 => '15 دقيقة';

  @override
  String get guardianGrant60 => 'ساعة واحدة';

  @override
  String get guardianGrantToday => 'بقية اليوم';

  @override
  String get guardianDeny => 'رفض';

  @override
  String get guardianRequestSent => 'طُلب من ولي الأمر وقت إضافي.';

  @override
  String get guardianLogTitle => 'سجل النشاط';

  @override
  String get guardianLogDescription =>
      'محاولات تغيير الإعدادات المقفلة وأحداث أخرى، الأحدث أولًا.';

  @override
  String get guardianLogEmpty => 'لا شيء بعد.';

  @override
  String get guardianLogClear => 'مسح السجل';

  @override
  String get guardianLogWrongPin => 'أُدخل رمز PIN خاطئ';

  @override
  String guardianLogBlocked(String what) {
    return 'تغيير محظور: $what';
  }

  @override
  String guardianLogClockBack(String amount) {
    return 'أُرجعت الساعة إلى الوراء بمقدار $amount';
  }

  @override
  String get guardianLogPolicyEdited =>
      'عُدّلت إعدادات مقفلة من خارج التطبيق ثم استُعيدت';

  @override
  String guardianLogGap(String amount) {
    return 'لم يكن Scolect قيد التشغيل لمدة $amount';
  }

  @override
  String get guardianLogPinChanged => 'تم تغيير رمز PIN';

  @override
  String get guardianLogEnabled => 'تم تشغيل الرقابة الأبوية';

  @override
  String get guardianLogDisabled => 'تم إيقاف الرقابة الأبوية';

  @override
  String get guardianLogRecovered => 'أُعيد تعيين رمز PIN برمز الاسترداد';

  @override
  String guardianLogOverride(String what) {
    return 'مُنح وقت إضافي: $what';
  }

  @override
  String get guardianClockTitle => 'تصحيح الساعة';

  @override
  String get guardianClockDescription =>
      'لاحظ Scolect أن ساعة النظام أُرجعت إلى الوراء، وهو يواصل العد من حيث كان. أعد التعيين بعد إصلاح ساعة خاطئة فعلًا.';

  @override
  String get guardianClockReset => 'إعادة تعيين';

  @override
  String get guardianSessionTitle => 'البقاء غير مقفل لمدة';

  @override
  String get guardianSessionDescription =>
      'المدة التي تبقى فيها الإعدادات غير مقفلة بعد إدخال رمز PIN.';

  @override
  String get guardianExitTitle => 'إنهاء Scolect؟';

  @override
  String get guardianExitDescription =>
      'الرقابة الأبوية مفعّلة. الإنهاء يوقف الحدود والحظر؛ أدخل رمز PIN لولي الأمر للمتابعة.';

  @override
  String get guardianAssistantLocked =>
      'الرقابة الأبوية مفعّلة، لذا يمكن للمساعدين قراءة استخدامك دون تغيير أي شيء.';

  @override
  String get guardianLogQuit => 'أُنهي Scolect من قائمة شريط المهام';

  @override
  String guardianUnlockedRetry(int minutes) {
    return 'القفل مفتوح لمدة $minutes دقيقة. أعد إجراء التغيير.';
  }

  @override
  String get guardianAskMoreTimeTitle => 'طلب مزيد من الوقت';

  @override
  String get guardianAskMoreTimeDescription =>
      'يرسل طلبًا للتطبيق الذي حُظر للتو. يمكن لولي الأمر منح وقت إضافي برمز PIN.';

  @override
  String get guardianAskMoreTimeAction => 'اطلب';

  @override
  String get guardianAskMoreTimeNone => 'لم يُحظر شيء مؤخرًا.';

  @override
  String guardianLogClockRestored(String amount) {
    return 'أُعيدت الساعة إلى وقتها الصحيح ($amount)';
  }

  @override
  String guardianLogBlockedSync(String what) {
    return 'حاولت إضافة متصفح تخفيف أحد الحدود: $what';
  }

  @override
  String get trayClickTitle => 'النقر';

  @override
  String get trayClickDescription =>
      'ما يحدث عند النقر بالزر الأيسر على الأيقونة.';

  @override
  String get trayClickQuickView => 'عرض سريع';

  @override
  String get trayClickOpenApp => 'فتح Scolect';

  @override
  String get traySectionTitle => 'أيقونة شريط النظام';

  @override
  String get trayPopupTitle => 'نافذة العرض السريع';

  @override
  String get trayPopupDescription =>
      'ملخص قصير لليوم يُفتح من أيقونة شريط النظام.';

  @override
  String get trayDoubleClickTitle => 'النقر المزدوج';

  @override
  String get trayDoubleClickDescription =>
      'ما يحدث عند نقرتين سريعتين بالزر الأيسر.';

  @override
  String get trayActionMenu => 'عرض القائمة';

  @override
  String get trayActionNone => 'لا شيء';

  @override
  String get trayOptions => 'خيارات';

  @override
  String get trayRightClickTitle => 'النقر بالزر الأيمن';

  @override
  String get trayRightClickDescription =>
      'تبقى القائمة أو العرض السريع على إحدى النقرتين حتى يمكنك الإنهاء دائمًا.';

  @override
  String get mcpToolGetTraySettings => 'إعدادات أيقونة شريط النظام';

  @override
  String get mcpToolSetTraySettings => 'تغيير إعدادات أيقونة شريط النظام';

  @override
  String mcpChangeTraySettings(String details) {
    return 'تغيير إعدادات أيقونة شريط النظام: $details';
  }

  @override
  String trayUpdateTo(String version) {
    return 'التحديث إلى $version';
  }

  @override
  String get mcpUxTitle => 'اسأل تطبيق الذكاء الاصطناعي عن وقت الشاشة';

  @override
  String get mcpUxIntro =>
      'اربط تطبيقًا مثل Claude أو Codex أو Cursor ثم اسأله مثلًا: «كم من الوقت قضيت على YouTube هذا الأسبوع؟»';

  @override
  String get mcpUxEnableDescription =>
      'لا يمكن الاتصال إلا للتطبيقات التي تعدّها على هذا الحاسوب. لا يرسل Scolect شيئًا عبر الإنترنت، لكن قد يشارك التطبيق المتصل ما يقرؤه مع شركة الذكاء الاصطناعي الخاصة به.';

  @override
  String get mcpUxOn =>
      'مفعّل. أبقِ Scolect مفتوحًا أثناء استخدام تطبيق الذكاء الاصطناعي.';

  @override
  String get mcpUxOff => 'متوقف. لا يمكن لأي تطبيق قراءة أي شيء.';

  @override
  String get mcpUxStartFailed =>
      'تعذّر على Scolect بدء الاتصال. ربما يعيقه برنامج آخر.';

  @override
  String get mcpUxFix => 'إصلاح';

  @override
  String get mcpUxConnectTitle => '١. اربط تطبيق الذكاء الاصطناعي';

  @override
  String get mcpUxConnectHint =>
      'اختر التطبيق الذي تستخدمه وسيرشدك Scolect خطوة بخطوة.';

  @override
  String get mcpUxOtherApp => 'تطبيق آخر';

  @override
  String get mcpUxAppNameHint => 'اسم التطبيق، مثل Cursor';

  @override
  String get mcpUxNotUsedYet => 'لم يتصل بعد';

  @override
  String get mcpUxSetup => 'خطوات الإعداد';

  @override
  String get mcpUxRemove => 'إزالة';

  @override
  String get mcpUxSeeTitle => '٢. اختر ما يمكنه رؤيته';

  @override
  String get mcpUxAppsHint => 'التطبيقات التي تستخدمها ومدة استخدامها.';

  @override
  String get mcpUxWebsitesHint => 'المواقع التي تزورها ومدة الزيارة.';

  @override
  String get mcpUxFocusHint => 'جلسات التركيز الخاصة بك.';

  @override
  String get mcpUxLimitsHint => 'الحدود اليومية التي وضعتها.';

  @override
  String get mcpUxMorePrivate =>
      'تفاصيل أكثر خصوصية. تبقى متوقفة ما لم تفعّلها.';

  @override
  String get mcpUxChangeTitle => '٣. هل يمكنه تغيير الأشياء؟';

  @override
  String get mcpUxViewOnly => 'لا، يمكنه الاطلاع فقط';

  @override
  String get mcpUxViewOnlyHint => 'يجيب عن الأسئلة ولا يغيّر شيئًا.';

  @override
  String get mcpUxAskFirst => 'نعم، لكن اسألني أولًا';

  @override
  String get mcpUxAskFirstHint =>
      'يمكنه وضع الحدود وترتيب الفئات وتشغيل مؤقت التركيز. توافق على التغييرات في Scolect ويمكنك التراجع عن معظمها.';

  @override
  String get mcpUxAdvanced => 'إعدادات متقدمة';

  @override
  String get mcpUxAdvancedHint => 'لا تحتاج إليها في الاستخدام العادي.';

  @override
  String get mcpUxManual => 'إعداد يدوي';

  @override
  String mcpUxDialogTitle(String app) {
    return 'ربط $app';
  }

  @override
  String get mcpUxDesktop1 => 'احفظ إضافة Scolect.';

  @override
  String get mcpUxSaveAddon => 'حفظ الإضافة';

  @override
  String get mcpUxDesktop2 =>
      'افتح الملف المحفوظ وسيطلب Claude Desktop تثبيته.';

  @override
  String get mcpUxDesktop3 => 'عندما يطلب رمز Scolect، الصق رمز الوصول.';

  @override
  String mcpUxDesktopPort(String port) {
    return 'في خانة المنفذ أدخل $port.';
  }

  @override
  String get mcpUxCopyCode => 'نسخ رمز الوصول';

  @override
  String get mcpUxTerm1 => 'انسخ أمر الإعداد.';

  @override
  String get mcpUxCopyCommand => 'نسخ الأمر';

  @override
  String get mcpUxTerm2 => 'افتح الطرفية والصقه ثم اضغط Enter.';

  @override
  String get mcpUxCopyStep => 'انسخ الإعدادات.';

  @override
  String get mcpUxCopySettings => 'نسخ الإعدادات';

  @override
  String get mcpUxCodex2 =>
      'أضف الجزء الأول إلى الملف .codex/config.toml في مجلدك الرئيسي، ونفّذ السطر الأخير في الطرفية.';

  @override
  String get mcpUxOther2 =>
      'في تطبيقك افتح إعدادات خوادم MCP وأضف خادمًا ثم الصق.';

  @override
  String mcpUxRestart(String app) {
    return 'أغلق $app ثم افتحه من جديد.';
  }

  @override
  String get mcpUxTry => 'ثم اسأله: «كم كان وقت الشاشة لدي اليوم؟»';

  @override
  String get mcpUxPrivate => 'رمز الوصول مثل كلمة المرور. لا تشاركه.';

  @override
  String get mcpUxShowDetails => 'عرض ما يتم نسخه';

  @override
  String get mcpUxWaiting => 'في انتظار اتصال تطبيقك…';

  @override
  String get mcpUxSuccess => 'تم الاتصال! تلقّى Scolect طلبًا من تطبيقك.';

  @override
  String get mcpUxNewCode => 'إنشاء رمز جديد';

  @override
  String get exportIncludePrivateTitle => 'تضمين التطبيقات والمواقع الخاصة';

  @override
  String get exportIncludePrivateOffDescription =>
      'تُستبعد العناصر الخاصة من القائمة ومن الإجماليات.';

  @override
  String get exportIncludePrivateWarning =>
      'الملف غير محمي بكلمة مرور. يمكن لأي شخص يفتحه رؤية عناصرك الخاصة.';

  @override
  String get exportIncludePrivateSetupHint =>
      'عيّن كلمة مرور للوضع الخاص في الإعدادات لتضمين العناصر الخاصة.';

  @override
  String get exportPrivateOnlyNote =>
      'أنت تعرض العناصر الخاصة، لذا سيحتوي هذا الملف عليها فقط.';
}
