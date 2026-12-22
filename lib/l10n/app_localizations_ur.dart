// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Urdu (`ur`).
class AppLocalizationsUr extends AppLocalizations {
  AppLocalizationsUr([String locale = 'ur']) : super(locale);

  @override
  String get appWindowTitle =>
      'Scolect - اسکرین ٹائم اور ایپ استعمال کی نگرانی';

  @override
  String get appName => 'Scolect';

  @override
  String get appTitle => 'پیداواری اسکرین ٹائم';

  @override
  String get sidebarTitle => 'اسکرین ٹائم';

  @override
  String get sidebarSubtitle => 'اوپن سورس';

  @override
  String get startupDataStoreWarningTitle =>
      'آپ کے استعمال کا ڈیٹا لوڈ نہیں کیا جا سکا';

  @override
  String startupDataStoreWarningBody(String path) {
    return 'Scolect اپنا ڈیٹا اسٹوریج نہیں کھول سکا، اس لیے اسکرین ٹائم ریکارڈ نہیں ہو رہا ہے۔ تفصیلات $path پر محفوظ کر دی گئیں۔';
  }

  @override
  String get trayShowWindow => 'ونڈو دکھائیں';

  @override
  String get trayStartFocusMode => 'فوکس موڈ شروع کریں';

  @override
  String get trayStopFocusMode => 'فوکس موڈ بند کریں';

  @override
  String get trayReports => 'رپورٹیں';

  @override
  String get trayAlertsLimits => 'الرٹس اور حدود';

  @override
  String get trayApplications => 'ایپلیکیشنز';

  @override
  String get trayDisableNotifications => 'اطلاعات بند کریں';

  @override
  String get trayEnableNotifications => 'اطلاعات چالو کریں';

  @override
  String get trayVersionPrefix => 'ورژن: ';

  @override
  String trayVersion(String version) {
    return 'ورژن: $version';
  }

  @override
  String get trayExit => 'باہر نکلیں';

  @override
  String get navOverview => 'جائزہ';

  @override
  String get navApplications => 'ایپلیکیشنز';

  @override
  String get navAlertsLimits => 'الرٹس اور حدود';

  @override
  String get navReports => 'رپورٹیں';

  @override
  String get navFocusMode => 'فوکس موڈ';

  @override
  String get navBrowser => 'براؤزر';

  @override
  String get navSettings => 'ترتیبات';

  @override
  String get navHelp => 'مدد';

  @override
  String get navPrivate => 'نجی';

  @override
  String get helpTitle => 'مدد';

  @override
  String get faqCategoryGeneral => 'عام سوالات';

  @override
  String get faqCategoryApplications => 'ایپلیکیشنز کا انتظام';

  @override
  String get faqCategoryReports => 'استعمال کے تجزیات اور رپورٹیں';

  @override
  String get faqCategoryAlerts => 'الرٹس اور حدود';

  @override
  String get faqCategoryFocusMode => 'فوکس موڈ اور پومودورو ٹائمر';

  @override
  String get faqCategorySettings => 'ترتیبات اور حسب ضرورت';

  @override
  String get faqCategoryBrowser => 'براؤزر ایکسٹینشن';

  @override
  String get faqCategoryTroubleshooting => 'مسائل حل کرنا';

  @override
  String get faqGeneralQ1 => 'یہ ایپ اسکرین ٹائم کیسے ٹریک کرتی ہے؟';

  @override
  String get faqGeneralA1 =>
      'ایپ آپ کے آلے کے استعمال کو ریئل ٹائم میں مانیٹر کرتی ہے، مختلف ایپلیکیشنز پر گزارے گئے وقت کو ٹریک کرتی ہے۔ یہ آپ کی ڈیجیٹل عادات کے بارے میں جامع بصیرت فراہم کرتی ہے، بشمول کل اسکرین ٹائم، پیداواری وقت، اور ایپلیکیشن کے مخصوص استعمال۔';

  @override
  String get faqGeneralQ2 => 'ایپ کو \'پیداواری\' کیا بناتا ہے؟';

  @override
  String get faqGeneralA2 =>
      'آپ \'ایپلیکیشنز\' سیکشن میں ایپس کو دستی طور پر پیداواری کے طور پر نشان زد کر سکتے ہیں۔ پیداواری ایپس آپ کے پیداواری سکور میں حصہ ڈالتی ہیں، جو کام سے متعلق یا فائدہ مند ایپلیکیشنز پر گزارے گئے اسکرین ٹائم کی فیصد کا حساب لگاتا ہے۔';

  @override
  String get faqGeneralQ3 => 'اسکرین ٹائم ٹریکنگ کتنی درست ہے؟';

  @override
  String get faqGeneralA3 =>
      'ایپ آپ کے آلے کے استعمال کی درست پیمائش فراہم کرنے کے لیے سسٹم لیول ٹریکنگ استعمال کرتی ہے۔ یہ کم بیٹری اثر کے ساتھ ہر ایپلیکیشن کے لیے فورگراؤنڈ وقت کیپچر کرتی ہے۔';

  @override
  String get faqGeneralQ4 =>
      'کیا میں اپنی ایپ کی درجہ بندی کو حسب ضرورت بنا سکتا ہوں؟';

  @override
  String get faqGeneralA4 =>
      'بالکل! آپ حسب ضرورت زمرے بنا سکتے ہیں، ایپس کو مخصوص زمروں میں تفویض کر سکتے ہیں، اور \'ایپلیکیشنز\' سیکشن میں ان تفویضات کو آسانی سے تبدیل کر سکتے ہیں۔ اس سے زیادہ معنی خیز استعمال کے تجزیات بنانے میں مدد ملتی ہے۔';

  @override
  String get faqGeneralQ5 => 'میں اس ایپ سے کیا بصیرت حاصل کر سکتا ہوں؟';

  @override
  String get faqGeneralA5 =>
      'ایپ جامع بصیرت پیش کرتی ہے بشمول پیداواری سکور، دن کے وقت کے حساب سے استعمال کے پیٹرن، تفصیلی ایپلیکیشن استعمال، فوکس سیشن ٹریکنگ، اور بصری تجزیات جیسے گراف اور پائی چارٹس جو آپ کی ڈیجیٹل عادات کو سمجھنے اور بہتر بنانے میں مدد کرتے ہیں۔';

  @override
  String get faqGeneralQ6 =>
      'کون سی زبانیں سپورٹ کی جاتی ہیں اور میں زبان کیسے تبدیل کروں؟';

  @override
  String get faqGeneralA6 =>
      'زبان ترتیبات کے عمومی سیکشن میں تبدیل کی جا سکتی ہے — تمام دستیاب زبانیں وہیں درج ہیں۔ تراجم انگریزی سے AI کے ذریعے بنائے گئے ہیں، اس لیے کچھ نامکمل ہو سکتے ہیں۔ اگر آپ کو کوئی غلطی نظر آئے تو ترتیبات میں بگ رپورٹ کریں بٹن کے ذریعے اطلاع دیں یا GitHub پر issue کھولیں۔ تراجم میں تعاون کا خیر مقدم ہے!';

  @override
  String get faqAppsQ1 => 'میں مخصوص ایپس کو ٹریکنگ سے کیسے چھپاؤں؟';

  @override
  String get faqAppsA1 =>
      '\'ایپلیکیشنز\' سیکشن میں، آپ ایپس کی نمائش کو ٹوگل کر سکتے ہیں۔';

  @override
  String get faqAppsQ2 => 'کیا میں اپنی ایپلیکیشنز تلاش اور فلٹر کر سکتا ہوں؟';

  @override
  String get faqAppsA2 =>
      'ہاں، ایپلیکیشنز سیکشن میں تلاش کی فعالیت اور فلٹرنگ کے اختیارات شامل ہیں۔ آپ ایپس کو زمرے، پیداواری حیثیت، ٹریکنگ حیثیت، اور نمائش کے حساب سے فلٹر کر سکتے ہیں۔';

  @override
  String get faqAppsQ3 =>
      'ایپلیکیشنز کے لیے کون سے ترمیم کے اختیارات دستیاب ہیں؟';

  @override
  String get faqAppsA3 =>
      'ہر ایپلیکیشن کے لیے، آپ ترمیم کر سکتے ہیں: زمرہ تفویض، پیداواری حیثیت، استعمال کی ٹریکنگ، رپورٹس میں نمائش، اور انفرادی روزانہ وقت کی حدود مقرر کر سکتے ہیں۔';

  @override
  String get faqAppsQ4 => 'ایپلیکیشن کے زمرے کیسے طے کیے جاتے ہیں؟';

  @override
  String get faqAppsA4 =>
      'ابتدائی زمرے سسٹم کی تجویز کردہ ہیں، لیکن آپ کو اپنے ورک فلو اور ترجیحات کی بنیاد پر حسب ضرورت زمرے بنانے، ترمیم کرنے، اور تفویض کرنے کا مکمل کنٹرول ہے۔';

  @override
  String get faqAppsQ5 => 'کوئی ایپ بہت کم یا صفر وقت کیوں دکھا رہی ہے؟';

  @override
  String get faqAppsA5 =>
      'ٹریکنگ اس لمحے سے شروع ہوتی ہے جب ایپ پہلی بار فور گراؤنڈ میں پائی جائے۔ اگر آپ نے ابھی Scolect انسٹال کیا ہے تو پچھلا استعمال دستیاب نہیں — صرف آگے کا وقت ریکارڈ ہوتا ہے۔ بہت کم وقت کا مطلب عموماً یہ ہوتا ہے کہ آپ مختصر وقت کے لیے اس ایپ پر گئے اور پھر ہٹ گئے۔';

  @override
  String get faqReportsQ1 => 'کون سی قسم کی رپورٹیں دستیاب ہیں؟';

  @override
  String get faqReportsA1 =>
      'رپورٹس میں شامل ہیں: کل اسکرین ٹائم، پیداواری وقت، سب سے زیادہ استعمال ہونے والی ایپس، فوکس سیشنز، روزانہ اسکرین ٹائم گراف، زمرے کی تقسیم کا پائی چارٹ، تفصیلی ایپلیکیشن استعمال، ہفتہ وار استعمال کے رجحانات، اور دن کے وقت کے حساب سے استعمال کے پیٹرن کا تجزیہ۔';

  @override
  String get faqReportsQ2 => 'ایپلیکیشن کے استعمال کی رپورٹیں کتنی تفصیلی ہیں؟';

  @override
  String get faqReportsA2 =>
      'تفصیلی ایپلیکیشن استعمال کی رپورٹس دکھاتی ہیں: ایپ کا نام، زمرہ، کل گزارا ہوا وقت، پیداواری حیثیت، اور ایک \'ایکشنز\' سیکشن پیش کرتی ہیں جس میں گہری بصیرت جیسے استعمال کا خلاصہ، روزانہ حدود، استعمال کے رجحانات، اور پیداواری میٹرکس شامل ہیں۔';

  @override
  String get faqReportsQ3 =>
      'کیا میں وقت کے ساتھ اپنے استعمال کے رجحانات کا تجزیہ کر سکتا ہوں؟';

  @override
  String get faqReportsA3 =>
      'ہاں! ایپ ہفتہ بہ ہفتہ موازنے فراہم کرتی ہے، پچھلے ہفتوں کے استعمال کے گراف، اوسط روزانہ استعمال، طویل ترین سیشنز، اور ہفتہ وار کل دکھاتی ہے تاکہ آپ اپنی ڈیجیٹل عادات کو ٹریک کر سکیں۔';

  @override
  String get faqReportsQ4 => '\'استعمال کا پیٹرن\' تجزیہ کیا ہے؟';

  @override
  String get faqReportsA4 =>
      'استعمال کا پیٹرن آپ کے اسکرین ٹائم کو صبح، دوپہر، شام، اور رات کے حصوں میں تقسیم کرتا ہے۔ اس سے آپ کو سمجھنے میں مدد ملتی ہے کہ آپ اپنے آلے پر کب سب سے زیادہ فعال ہیں اور بہتری کے ممکنہ شعبوں کی نشاندہی کرتے ہیں۔';

  @override
  String get faqAlertsQ1 => 'اسکرین ٹائم کی حدود کتنی تفصیلی ہیں؟';

  @override
  String get faqAlertsA1 =>
      'آپ مجموعی روزانہ اسکرین ٹائم کی حدود اور انفرادی ایپ کی حدود مقرر کر سکتے ہیں۔ حدود گھنٹوں اور منٹوں میں ترتیب دی جا سکتی ہیں، ضرورت کے مطابق ری سیٹ یا ایڈجسٹ کرنے کے اختیارات کے ساتھ۔';

  @override
  String get faqAlertsQ2 => 'کون سے اطلاع کے اختیارات دستیاب ہیں؟';

  @override
  String get faqAlertsA2 =>
      'ایپ متعدد اقسام کی اطلاعات پیش کرتی ہے: جب آپ اسکرین ٹائم سے تجاوز کریں تو سسٹم الرٹس، حسب ضرورت وقفوں پر بار بار الرٹس (1، 5، 15، 30، یا 60 منٹ)، اور فوکس موڈ، اسکرین ٹائم، اور ایپلیکیشن کے مخصوص اطلاعات کے لیے ٹوگلز۔';

  @override
  String get faqAlertsQ3 => 'کیا میں حد کے الرٹس کو حسب ضرورت بنا سکتا ہوں؟';

  @override
  String get faqAlertsA3 =>
      'ہاں، آپ الرٹ کی تعدد کو حسب ضرورت بنا سکتے ہیں، مخصوص قسم کے الرٹس کو فعال/غیر فعال کر سکتے ہیں، اور مجموعی اسکرین ٹائم اور انفرادی ایپلیکیشنز کے لیے مختلف حدود مقرر کر سکتے ہیں۔';

  @override
  String get faqAlertsQ4 =>
      'کیا میں مختلف ایپس کے لیے مختلف حدیں مقرر کر سکتا ہوں؟';

  @override
  String get faqAlertsA4 =>
      'جی ہاں۔ ایپلیکیشنز سیکشن میں کسی بھی ایپ کا ترمیمی پینل کھولیں اور اس کے لیے روزانہ کی الگ حد مقرر کریں۔ آپ الرٹس اور حدود سیکشن سے بھی براہ راست حدیں مقرر کر سکتے ہیں۔ ہر ایپ کی اپنی آزاد حد اور ری سیٹ سائیکل ہوتا ہے۔';

  @override
  String get faqFocusQ1 => 'کون سی قسم کے فوکس موڈز دستیاب ہیں؟';

  @override
  String get faqFocusA1 =>
      'دستیاب موڈز میں ڈیپ ورک (طویل توجہ مرکوز سیشنز)، کوئک ٹاسکس (کام کے مختصر دورانیے)، اور ریڈنگ موڈ شامل ہیں۔ ہر موڈ آپ کو اپنے کام اور وقفے کے اوقات کو مؤثر طریقے سے منظم کرنے میں مدد کرتا ہے۔';

  @override
  String get faqFocusQ2 => 'پومودورو ٹائمر کتنا لچکدار ہے؟';

  @override
  String get faqFocusA2 =>
      'ٹائمر انتہائی حسب ضرورت ہے۔ آپ کام کی مدت، مختصر وقفے کی لمبائی، اور طویل وقفے کی مدت کو ایڈجسٹ کر سکتے ہیں۔ اضافی اختیارات میں اگلے سیشنز کے لیے آٹو سٹارٹ اور اطلاع کی ترتیبات شامل ہیں۔';

  @override
  String get faqFocusQ3 => 'فوکس موڈ کی تاریخ کیا دکھاتی ہے؟';

  @override
  String get faqFocusA3 =>
      'فوکس موڈ کی تاریخ روزانہ فوکس سیشنز کو ٹریک کرتی ہے، روزانہ سیشنز کی تعداد، رجحانات کا گراف، اوسط سیشن کی مدت، کل فوکس وقت، اور ایک وقت کی تقسیم کا پائی چارٹ دکھاتی ہے جو کام کے سیشنز، مختصر وقفوں، اور طویل وقفوں کو تقسیم کرتا ہے۔';

  @override
  String get faqFocusQ4 =>
      'کیا میں اپنے فوکس سیشن کی پیشرفت کو ٹریک کر سکتا ہوں؟';

  @override
  String get faqFocusA4 =>
      'ایپ میں پلے/پاز، ری لوڈ، اور سیٹنگز بٹنز کے ساتھ ایک سرکلر ٹائمر UI ہے۔ آپ بدیہی کنٹرولز کے ساتھ اپنے فوکس سیشنز کو آسانی سے ٹریک اور منظم کر سکتے ہیں۔';

  @override
  String get faqSettingsQ1 => 'کون سے حسب ضرورت اختیارات دستیاب ہیں؟';

  @override
  String get faqSettingsA1 =>
      'حسب ضرورت میں تھیم کا انتخاب (سسٹم، لائٹ، ڈارک)، زبان کی ترتیبات، سٹارٹ اپ رویہ، جامع اطلاع کے کنٹرولز، اور ڈیٹا مینجمنٹ کے اختیارات جیسے ڈیٹا صاف کرنا یا ترتیبات کو ری سیٹ کرنا شامل ہیں۔';

  @override
  String get faqSettingsQ2 => 'میں رائے کیسے دوں یا مسائل کی رپورٹ کیسے کروں؟';

  @override
  String get faqSettingsA2 =>
      'ترتیبات سیکشن کے نیچے، آپ کو بگ رپورٹ کرنے، رائے جمع کرانے، یا سپورٹ سے رابطہ کرنے کے بٹن ملیں گے۔ یہ آپ کو مناسب سپورٹ چینلز پر ری ڈائریکٹ کریں گے۔';

  @override
  String get faqSettingsQ3 => 'جب میں اپنا ڈیٹا صاف کرتا ہوں تو کیا ہوتا ہے؟';

  @override
  String get faqSettingsA3 =>
      'ڈیٹا صاف کرنے سے آپ کے تمام استعمال کے اعدادوشمار، فوکس سیشن کی تاریخ، اور حسب ضرورت ترتیبات ری سیٹ ہو جائیں گی۔ یہ نئے سرے سے شروع کرنے یا مسائل حل کرنے کے لیے مفید ہے۔';

  @override
  String get faqSettingsQ4 => 'میں بگ کی اطلاع یا رائے کیسے بھیجوں؟';

  @override
  String get faqSettingsA4 =>
      'ترتیبات سیکشن کے سب سے نیچے جائیں — وہاں آپ کو بگ رپورٹ کریں، رائے جمع کرائیں اور سپورٹ سے رابطہ کریں کے بٹن ملیں گے۔ یہ متعلقہ لنکس آپ کے براؤزر میں کھولتے ہیں۔ آپ Scolect کی GitHub ریپوزٹری پر براہ راست issue بھی کھول سکتے ہیں۔';

  @override
  String get faqBrowserQ1 => 'براؤزر ایکسٹینشن کیا ٹریک کرتی ہے؟';

  @override
  String get faqBrowserA1 =>
      'ایکسٹینشن ہر اس ویب سائٹ کا ڈومین اور اس پر گزارا گیا وقت ٹریک کرتی ہے جس پر آپ جاتے ہیں، بشمول فی ڈومین فی دن وزٹس کی تعداد۔ تمام ڈیٹا آپ کے براؤزر کی اسٹوریج میں مقامی طور پر محفوظ ہوتا ہے — کچھ بھی آپ کے آلے سے باہر نہیں جاتا۔';

  @override
  String get faqBrowserQ2 =>
      'ایکسٹینشن کے موڈز (اسٹینڈ الون، صرف ٹریکر، ہائبرڈ) کیا ہیں؟';

  @override
  String get faqBrowserA2 =>
      'اسٹینڈ الون موڈ میں ایکسٹینشن اپنے ڈیش بورڈ کے ساتھ آزادانہ چلتی ہے اور ڈیسک ٹاپ ایپ سے منسلک نہیں ہوتی۔ صرف ٹریکر موڈ آپ کے براؤزر کے استعمال کا ڈیٹا Scolect ڈیسک ٹاپ ایپ کو بھیجتا ہے تاکہ وہ مقامی ایپ ٹریکنگ کے ساتھ مل جائے، لیکن ایکسٹینشن ڈیش بورڈ استعمال نہیں ہوتا۔ ہائبرڈ موڈ دونوں کرتا ہے — ایکسٹینشن کا اپنا ڈیش بورڈ ہوتا ہے اور وہ ڈیٹا ڈیسک ٹاپ ایپ کے ساتھ سنک بھی کرتی ہے۔';

  @override
  String get faqBrowserQ3 => 'ایکسٹینشن ڈیسک ٹاپ ایپ سے کیسے جڑتی ہے؟';

  @override
  String get faqBrowserA3 =>
      'ڈیسک ٹاپ ایپ پورٹ 46000 پر ایک مقامی HTTP سرور چلاتی ہے (ترتیبات میں تبدیل کیا جا سکتا ہے)۔ جب ایکسٹینشن صرف ٹریکر یا ہائبرڈ موڈ میں ہو تو وہ وقفے وقفے سے آپ کا براؤزنگ ڈیٹا اس پتے پر بھیجتی ہے۔ دونوں ایپس کا ایک ہی مشین پر چلنا ضروری ہے۔ اگر ڈیسک ٹاپ ایپ کھلی نہ ہو تو ایکسٹینشن مقامی طور پر ٹریک کرتی رہتی ہے اور اگلی بار کنکشن بننے پر سنک کر دے گی۔';

  @override
  String get faqBrowserQ4 => 'کوئی ویب سائٹ کیوں بلاک ہو رہی ہے؟';

  @override
  String get faqBrowserA4 =>
      'کوئی سائٹ اس وقت بلاک ہوتی ہے جب وہ اپنی روزانہ وقت کی حد تک پہنچ جائے اور اس حد کے لیے بلاکنگ فعال ہو۔ آپ کو آدھی رات تک کاؤنٹ ڈاؤن کے ساتھ ایک بلاک پیج نظر آئے گا، جب حد ری سیٹ ہوتی ہے۔ فوری طور پر ان بلاک کرنے کے لیے ڈیسک ٹاپ ایپ میں الرٹس اور حدود پر جائیں اور اس سائٹ کی حد بڑھائیں یا ہٹا دیں، یا بلاکنگ بند کر دیں۔';

  @override
  String get faqBrowserQ5 =>
      'کیا ایکسٹینشن انکاگنیٹو / پرائیویٹ موڈ میں ٹریک کرتی ہے؟';

  @override
  String get faqBrowserA5 =>
      'نہیں۔ ڈیفالٹ طور پر Chrome ایکسٹینشنز کو انکاگنیٹو ٹیبز تک رسائی نہیں ہوتی۔ اگر آپ Chrome کی ایکسٹینشن ترتیبات میں ایکسٹینشن کو انکاگنیٹو کی رسائی واضح طور پر دیں تو وہ ان ٹیبز کو بھی ٹریک کرے گی — لیکن آپ کی پرائیویسی کا احترام کرتے ہوئے یہ ڈیفالٹ طور پر بند ہے۔';

  @override
  String get faqBrowserQ6 =>
      'میں اپنی ویب سائٹ کے استعمال کا ڈیٹا کہاں دیکھ سکتا ہوں؟';

  @override
  String get faqBrowserA6 =>
      'براؤزر ٹول بار میں Scolect آئیکن پر کلک کر کے ڈیش بورڈ کھولیں منتخب کریں، یا ایکسٹینشن کے انڈیکس پیج پر جا کر ایکسٹینشن ڈیش بورڈ کھولیں۔ ویب سائٹس ٹیب تمام ٹریک کیے گئے ڈومینز کو گزارے گئے وقت، وزٹس کی تعداد اور ہر سائٹ کے 7 دن کی ہسٹری چارٹ کے ساتھ دکھاتا ہے۔ آپ یہ ڈیٹا Excel میں ایکسپورٹ بھی کر سکتے ہیں۔';

  @override
  String get faqTroubleQ1 => 'ڈیٹا نہیں دکھ رہا، hive نہیں کھل رہا کی خرابی';

  @override
  String get faqTroubleA1 =>
      'یہ مسئلہ معلوم ہے، عارضی حل یہ ہے کہ ترتیبات کے ذریعے ڈیٹا صاف کریں اور اگر یہ کام نہ کرے تو Documents میں جائیں اور درج ذیل فائلیں اگر موجود ہوں تو حذف کریں - harman_screentime_app_usage_box.hive اور harman_screentime_app_usage.lock، آپ کو ایپ کو تازہ ترین ورژن میں اپڈیٹ کرنے کا بھی مشورہ دیا جاتا ہے۔';

  @override
  String get faqTroubleQ2 => 'ایپ ہر سٹارٹ اپ پر کھلتی ہے، کیا کروں؟';

  @override
  String get faqTroubleA2 =>
      'یہ ایک معلوم مسئلہ ہے جو ونڈوز 10 پر ہوتا ہے، عارضی حل یہ ہے کہ ترتیبات میں Launch as Minimized فعال کریں تاکہ یہ Minimized کے طور پر لانچ ہو۔';

  @override
  String get faqTroubleQ3 =>
      'براؤزر ایکسٹینشن کوئی ویب سائٹ ڈیٹا نہیں دکھا رہی';

  @override
  String get faqTroubleA3 =>
      'یقینی بنائیں کہ ایکسٹینشن انسٹال کرنے کے بعد آپ نے کم از کم ایک ویب سائٹ دیکھی ہے — انسٹالیشن سے پہلے کا کوئی ڈیٹا نہیں ہوتا۔ دیکھیں کہ ایکسٹینشن کے پاس مطلوبہ اجازتیں ہیں (وقت ٹریک کرنے کے لیے اسے تمام URLs تک رسائی چاہیے)۔ اگر ڈیش بورڈ کھلا ہے لیکن خالی ہے تو ڈیش بورڈ ٹیب بند کر کے دوبارہ کھولیں۔ مسئلہ برقرار رہے تو ایکسٹینشن ہٹا کر دوبارہ انسٹال کریں۔';

  @override
  String get faqTroubleQ4 => 'ایکسٹینشن اور ڈیسک ٹاپ ایپ سنک نہیں ہو رہیں';

  @override
  String get faqTroubleA4 =>
      'یقینی بنائیں کہ ڈیسک ٹاپ ایپ چل رہی ہے اور ایکسٹینشن موڈ صرف ٹریکر یا ہائبرڈ پر سیٹ ہے (اسٹینڈ الون نہیں)۔ دونوں جگہ پورٹ نمبر چیک کریں — ڈیسک ٹاپ ایپ کی ترتیبات اور ایکسٹینشن کی ترتیبات میں ایک ہی پورٹ (ڈیفالٹ 46000) نظر آنا چاہیے۔ فائر وال یا اینٹی وائرس مقامی کنکشنز کو بلاک کر سکتے ہیں؛ جانچ کے لیے انہیں عارضی طور پر بند کر کے دیکھیں۔ سنک فعال ہونے پر ایکسٹینشن کنکشن انڈیکیٹر دکھائے گی۔';

  @override
  String get usageAnalytics => 'استعمال کے تجزیات';

  @override
  String get last7Days => 'پچھلے 7 دن';

  @override
  String get lastMonth => 'پچھلا مہینہ';

  @override
  String get last3Months => 'پچھلے 3 مہینے';

  @override
  String get lifetime => 'ہمیشہ';

  @override
  String get custom => 'حسب ضرورت';

  @override
  String get loadingAnalyticsData => 'تجزیات کا ڈیٹا لوڈ ہو رہا ہے...';

  @override
  String get tryAgain => 'دوبارہ کوشش کریں';

  @override
  String get failedToInitialize =>
      'تجزیات کو شروع کرنے میں ناکام۔ براہ کرم ایپلیکیشن دوبارہ شروع کریں۔';

  @override
  String unexpectedError(String error) {
    return 'ایک غیر متوقع خرابی پیش آئی: $error۔ براہ کرم بعد میں دوبارہ کوشش کریں۔';
  }

  @override
  String errorLoadingAnalytics(String error) {
    return 'تجزیات کا ڈیٹا لوڈ کرنے میں خرابی: $error۔ براہ کرم اپنا کنکشن چیک کریں اور دوبارہ کوشش کریں۔';
  }

  @override
  String get customDialogTitle => 'حسب ضرورت';

  @override
  String get dateRange => 'تاریخ کی حد:';

  @override
  String get specificDate => 'مخصوص تاریخ';

  @override
  String get startDate => 'شروع کی تاریخ: ';

  @override
  String get endDate => 'اختتام کی تاریخ: ';

  @override
  String get date => 'تاریخ';

  @override
  String get cancel => 'منسوخ کریں';

  @override
  String get apply => 'لاگو کریں';

  @override
  String get ok => 'ٹھیک ہے';

  @override
  String get invalidDateRange => 'غلط تاریخ کی حد';

  @override
  String get startDateBeforeEndDate =>
      'شروع کی تاریخ اختتام کی تاریخ سے پہلے یا برابر ہونی چاہیے۔';

  @override
  String get totalScreenTime => 'کل سکرین وقت';

  @override
  String get productiveTime => 'پیداواری وقت';

  @override
  String get mostUsedApp => 'سب سے زیادہ استعمال شدہ ایپ';

  @override
  String get focusSessions => 'فوکس سیشنز';

  @override
  String positiveComparison(String percent) {
    return '+$percent% پچھلے عرصے کے مقابلے';
  }

  @override
  String negativeComparison(String percent) {
    return '$percent% پچھلے عرصے کے مقابلے';
  }

  @override
  String iconLabel(String title) {
    return '$title آئیکن';
  }

  @override
  String get dailyScreenTime => 'روزانہ سکرین وقت';

  @override
  String get categoryBreakdown => 'زمرہ تقسیم';

  @override
  String get noDataAvailable => 'کوئی ڈیٹا دستیاب نہیں';

  @override
  String sectionLabel(String title) {
    return '$title سیکشن';
  }

  @override
  String get detailedApplicationUsage => 'تفصیلی ایپلیکیشن استعمال';

  @override
  String get searchApplications => 'ایپلیکیشنز تلاش کریں';

  @override
  String get nameHeader => 'نام';

  @override
  String get categoryHeader => 'زمرہ';

  @override
  String get totalTimeHeader => 'کل وقت';

  @override
  String get productivityHeader => 'پیداواریت';

  @override
  String get actionsHeader => 'اعمال';

  @override
  String sortByOption(String option) {
    return 'ترتیب بلحاظ: $option';
  }

  @override
  String get sortByName => 'نام';

  @override
  String get sortByCategory => 'زمرہ';

  @override
  String get sortByUsage => 'استعمال';

  @override
  String get productive => 'پیداواری';

  @override
  String get nonProductive => 'غیر پیداواری';

  @override
  String get noApplicationsMatch =>
      'آپ کے تلاش کے معیار سے کوئی ایپلیکیشن میل نہیں کھاتی';

  @override
  String get viewDetails => 'تفصیلات دیکھیں';

  @override
  String get usageSummary => 'استعمال کا خلاصہ';

  @override
  String get usageOverPastWeek => 'پچھلے ہفتے کا استعمال';

  @override
  String get usagePatternByTimeOfDay => 'دن کے وقت کے حساب سے استعمال کا پیٹرن';

  @override
  String get patternAnalysis => 'پیٹرن تجزیہ';

  @override
  String get today => 'آج';

  @override
  String get dailyLimit => 'روزانہ حد';

  @override
  String get noLimit => 'کوئی حد نہیں';

  @override
  String get usageTrend => 'استعمال کا رجحان';

  @override
  String get productivity => 'پیداواریت';

  @override
  String get increasing => 'بڑھ رہا ہے';

  @override
  String get decreasing => 'کم ہو رہا ہے';

  @override
  String get stable => 'مستحکم';

  @override
  String get avgDailyUsage => 'اوسط روزانہ استعمال';

  @override
  String get longestSession => 'طویل ترین سیشن';

  @override
  String get weeklyTotal => 'ہفتہ وار کل';

  @override
  String get noHistoricalData => 'کوئی تاریخی ڈیٹا دستیاب نہیں';

  @override
  String get morning => 'صبح (6-12)';

  @override
  String get afternoon => 'دوپہر (12-5)';

  @override
  String get evening => 'شام (5-9)';

  @override
  String get night => 'رات (9-6)';

  @override
  String get usageInsights => 'استعمال کی بصیرت';

  @override
  String get limitStatus => 'حد کی حیثیت';

  @override
  String get close => 'بند کریں';

  @override
  String primaryUsageTime(String appName, String timeOfDay) {
    return 'آپ بنیادی طور پر $appName کو $timeOfDay میں استعمال کرتے ہیں۔';
  }

  @override
  String significantIncrease(String percentage) {
    return 'آپ کا استعمال پچھلے عرصے کے مقابلے میں نمایاں طور پر ($percentage%) بڑھ گیا ہے۔';
  }

  @override
  String get trendingUpward =>
      'آپ کا استعمال پچھلے عرصے کے مقابلے میں بڑھ رہا ہے۔';

  @override
  String significantDecrease(String percentage) {
    return 'آپ کا استعمال پچھلے عرصے کے مقابلے میں نمایاں طور پر ($percentage%) کم ہو گیا ہے۔';
  }

  @override
  String get trendingDownward =>
      'آپ کا استعمال پچھلے عرصے کے مقابلے میں کم ہو رہا ہے۔';

  @override
  String get consistentUsage =>
      'آپ کا استعمال پچھلے عرصے کے مقابلے میں مستقل رہا ہے۔';

  @override
  String get markedAsProductive =>
      'یہ آپ کی ترتیبات میں پیداواری ایپ کے طور پر نشان زد ہے۔';

  @override
  String get markedAsNonProductive =>
      'یہ آپ کی ترتیبات میں غیر پیداواری ایپ کے طور پر نشان زد ہے۔';

  @override
  String mostActiveTime(String time) {
    return 'آپ کا سب سے فعال وقت $time کے قریب ہے۔';
  }

  @override
  String get noLimitSet =>
      'اس ایپلیکیشن کے لیے کوئی استعمال کی حد مقرر نہیں کی گئی ہے۔';

  @override
  String get limitReached =>
      'آپ نے اس ایپلیکیشن کے لیے اپنی روزانہ حد تک پہنچ لیا ہے۔';

  @override
  String aboutToReachLimit(String remainingTime) {
    return 'آپ اپنی روزانہ حد تک پہنچنے والے ہیں صرف $remainingTime باقی ہے۔';
  }

  @override
  String percentOfLimitUsed(int percent, String remainingTime) {
    return 'آپ نے اپنی روزانہ حد کا $percent% استعمال کیا ہے $remainingTime باقی ہے۔';
  }

  @override
  String remainingTime(String time) {
    return 'آپ کی روزانہ حد میں سے $time باقی ہے۔';
  }

  @override
  String get todayChart => 'آج';

  @override
  String hourPeriodAM(int hour) {
    return '$hour صبح';
  }

  @override
  String hourPeriodPM(int hour) {
    return '$hour شام';
  }

  @override
  String durationHoursMinutes(int hours, int minutes) {
    return '$hoursگھ $minutesم';
  }

  @override
  String durationMinutesOnly(int minutes) {
    return '$minutesم';
  }

  @override
  String get alertsLimitsTitle => 'الرٹس اور حدود';

  @override
  String get notificationsSettings => 'اطلاعات کی ترتیبات';

  @override
  String get overallScreenTimeLimit => 'مجموعی اسکرین ٹائم کی حد';

  @override
  String get applicationLimits => 'ایپلیکیشن کی حدود';

  @override
  String get popupAlerts => 'پاپ اپ الرٹس';

  @override
  String get frequentAlerts => 'بار بار الرٹس';

  @override
  String get soundAlerts => 'آواز کے الرٹس';

  @override
  String get systemAlerts => 'سسٹم الرٹس';

  @override
  String get dailyTotalLimit => 'روزانہ کل حد: ';

  @override
  String get hours => 'گھنٹے';

  @override
  String get minutes => 'منٹ';

  @override
  String get currentUsage => 'موجودہ استعمال: ';

  @override
  String get tableName => 'نام';

  @override
  String get tableCategory => 'زمرہ';

  @override
  String get tableDailyLimit => 'روزانہ حد';

  @override
  String get tableCurrentUsage => 'موجودہ استعمال';

  @override
  String get tableStatus => 'حیثیت';

  @override
  String get tableActions => 'اعمال';

  @override
  String get addLimit => 'حد شامل کریں';

  @override
  String get noApplicationsToDisplay => 'دکھانے کے لیے کوئی ایپلیکیشنز نہیں';

  @override
  String get statusActive => 'فعال';

  @override
  String get statusOff => 'بند';

  @override
  String get durationNone => 'کوئی نہیں';

  @override
  String get addApplicationLimit => 'ایپلیکیشن کی حد شامل کریں';

  @override
  String get selectApplication => 'ایپلیکیشن منتخب کریں';

  @override
  String get selectApplicationPlaceholder => 'ایک ایپلیکیشن منتخب کریں';

  @override
  String get enableLimit => 'حد فعال کریں: ';

  @override
  String editLimitTitle(String appName) {
    return 'حد میں ترمیم کریں: $appName';
  }

  @override
  String failedToLoadData(String error) {
    return 'ڈیٹا لوڈ کرنے میں ناکام: $error';
  }

  @override
  String get resetSettingsTitle => 'ترتیبات ری سیٹ کریں؟';

  @override
  String get resetSettingsContent =>
      'اگر آپ ترتیبات ری سیٹ کرتے ہیں، تو آپ اسے بازیاب نہیں کر سکیں گے۔ کیا آپ اسے ری سیٹ کرنا چاہتے ہیں؟';

  @override
  String get resetAll => 'سب ری سیٹ کریں';

  @override
  String get refresh => 'ریفریش کریں';

  @override
  String get save => 'محفوظ کریں';

  @override
  String get add => 'شامل کریں';

  @override
  String get error => 'خرابی';

  @override
  String get retry => 'دوبارہ کوشش کریں';

  @override
  String get applicationsTitle => 'ایپلیکیشنز';

  @override
  String get searchApplication => 'ایپلیکیشن تلاش کریں';

  @override
  String get tracking => 'ٹریک شدہ';

  @override
  String get hiddenVisible => 'پوشیدہ/نظر آنے والا';

  @override
  String get selectCategory => 'زمرہ منتخب کریں';

  @override
  String get allCategories => 'سب';

  @override
  String get tableScreenTime => 'اسکرین ٹائم';

  @override
  String get tableTracking => 'ٹریکنگ';

  @override
  String get tableHidden => 'پوشیدہ';

  @override
  String get tableEdit => 'ترمیم';

  @override
  String editAppTitle(String appName) {
    return '$appName میں ترمیم کریں';
  }

  @override
  String get categorySection => 'زمرہ';

  @override
  String get customCategory => 'حسب ضرورت';

  @override
  String get customCategoryPlaceholder => 'حسب ضرورت زمرے کا نام درج کریں';

  @override
  String get uncategorized => 'غیر درجہ بند';

  @override
  String get isProductive => 'پیداواری ہے';

  @override
  String get trackUsage => 'استعمال ٹریک کریں';

  @override
  String get visibleInReports => 'رپورٹس میں نظر آنے والا';

  @override
  String get timeLimitsSection => 'وقت کی حدود';

  @override
  String get enableDailyLimit => 'روزانہ حد فعال کریں';

  @override
  String get setDailyTimeLimit => 'روزانہ وقت کی حد مقرر کریں:';

  @override
  String get saveChanges => 'تبدیلیاں محفوظ کریں';

  @override
  String errorLoadingData(String error) {
    return 'جائزہ ڈیٹا لوڈ کرنے میں خرابی: $error';
  }

  @override
  String get focusModeTitle => 'فوکس موڈ';

  @override
  String get historySection => 'تاریخ';

  @override
  String get trendsSection => 'رجحانات';

  @override
  String get timeDistributionSection => 'وقت کی تقسیم';

  @override
  String get sessionHistorySection => 'سیشن کی تاریخ';

  @override
  String get workSession => 'کام کا سیشن';

  @override
  String get shortBreak => 'مختصر وقفہ';

  @override
  String get longBreak => 'طویل وقفہ';

  @override
  String get dateHeader => 'تاریخ';

  @override
  String get durationHeader => 'دورانیہ';

  @override
  String get monday => 'پیر';

  @override
  String get tuesday => 'منگل';

  @override
  String get wednesday => 'بدھ';

  @override
  String get thursday => 'جمعرات';

  @override
  String get friday => 'جمعہ';

  @override
  String get saturday => 'ہفتہ';

  @override
  String get sunday => 'اتوار';

  @override
  String get focusModeSettingsTitle => 'فوکس موڈ کی ترتیبات';

  @override
  String get modeCustom => 'حسب ضرورت';

  @override
  String get modeDeepWork => 'ڈیپ ورک (60 منٹ)';

  @override
  String get modeQuickTasks => 'کوئک ٹاسکس (25 منٹ)';

  @override
  String get modeReading => 'ریڈنگ (45 منٹ)';

  @override
  String workDurationLabel(int minutes) {
    return 'کام کی مدت: $minutes منٹ';
  }

  @override
  String shortBreakLabel(int minutes) {
    return 'مختصر وقفہ';
  }

  @override
  String longBreakLabel(int minutes) {
    return 'طویل وقفہ';
  }

  @override
  String get autoStartNextSession => 'اگلا سیشن خود بخود شروع کریں';

  @override
  String get blockDistractions => 'فوکس موڈ کے دوران خلل کو روکیں';

  @override
  String get enableNotifications => 'اطلاعات فعال کریں';

  @override
  String get saved => 'محفوظ ہو گیا';

  @override
  String errorLoadingFocusModeData(String error) {
    return 'فوکس موڈ ڈیٹا لوڈ کرنے میں خرابی: $error';
  }

  @override
  String get overviewTitle => 'آج کا جائزہ';

  @override
  String get startFocusMode => 'فوکس موڈ شروع کریں';

  @override
  String get loadingProductivityData => 'آپ کا پیداواری ڈیٹا لوڈ ہو رہا ہے...';

  @override
  String get noActivityDataAvailable =>
      'ابھی تک کوئی سرگرمی کا ڈیٹا دستیاب نہیں';

  @override
  String get startUsingApplications =>
      'اسکرین ٹائم اور پیداواریت کو ٹریک کرنے کے لیے اپنی ایپلیکیشنز استعمال کرنا شروع کریں۔';

  @override
  String get refreshData => 'ڈیٹا تازہ کریں';

  @override
  String get topApplications => 'سرفہرست ایپلیکیشنز';

  @override
  String get noAppUsageDataAvailable =>
      'ابھی تک ایپلیکیشن کے استعمال کا کوئی ڈیٹا دستیاب نہیں';

  @override
  String get noApplicationDataAvailable => 'کوئی ایپلیکیشن ڈیٹا دستیاب نہیں';

  @override
  String get noCategoryDataAvailable => 'کوئی زمرہ ڈیٹا دستیاب نہیں';

  @override
  String get noApplicationLimitsSet => 'کوئی ایپلیکیشن کی حدود مقرر نہیں';

  @override
  String get screenLabel => 'اسکرین';

  @override
  String get timeLabel => 'وقت';

  @override
  String get productiveLabel => 'پیداواری';

  @override
  String get scoreLabel => 'سکور';

  @override
  String get defaultNone => 'کوئی نہیں';

  @override
  String get defaultTime => '0 گھنٹے 0 منٹ';

  @override
  String get defaultCount => '0';

  @override
  String get unknownApp => 'نامعلوم';

  @override
  String get settingsTitle => 'ترتیبات';

  @override
  String get generalSection => 'عام';

  @override
  String get notificationsSection => 'اطلاعات';

  @override
  String get dataSection => 'ڈیٹا';

  @override
  String get versionSection => 'ورژن';

  @override
  String get languageTitle => 'زبان';

  @override
  String get languageDescription => 'ایپلیکیشن کی زبان';

  @override
  String get startupBehaviourTitle => 'سٹارٹ اپ رویہ';

  @override
  String get startupBehaviourDescription => 'OS سٹارٹ اپ پر لانچ کریں';

  @override
  String get launchMinimizedTitle => 'Minimized کے طور پر لانچ کریں';

  @override
  String get launchMinimizedDescription =>
      'ایپلیکیشن کو سسٹم ٹرے میں شروع کریں (ونڈوز 10 کے لیے تجویز کردہ)';

  @override
  String get browserExtensionTitle => 'براؤزر ایکسٹینشن';

  @override
  String get browserExtensionDescription =>
      'Scolect براؤزر ایکسٹینشن کو ویب سائٹ استعمال کا ڈیٹا جوڑنے اور مطابقت پذیر کرنے کی اجازت دیں';

  @override
  String get crashReportingTitle => 'کریش رپورٹنگ';

  @override
  String get crashReportingDescription =>
      'Scolect کو بہتر بنانے میں مدد کے لیے غیر فعال کریش رپورٹس بھیجیں۔ اس میں کوئی ذاتی ڈیٹا یا استعمال کی تاریخ شامل نہیں ہے۔';

  @override
  String get notificationsTitle => 'اطلاعات';

  @override
  String get notificationsAllDescription => 'ایپلیکیشن کی تمام اطلاعات';

  @override
  String get focusModeNotificationsTitle => 'فوکس موڈ';

  @override
  String get focusModeNotificationsDescription => 'فوکس موڈ کی تمام اطلاعات';

  @override
  String get screenTimeNotificationsTitle => 'اسکرین ٹائم';

  @override
  String get screenTimeNotificationsDescription =>
      'اسکرین ٹائم پابندی کی تمام اطلاعات';

  @override
  String get appScreenTimeNotificationsTitle => 'ایپلیکیشن اسکرین ٹائم';

  @override
  String get appScreenTimeNotificationsDescription =>
      'ایپلیکیشن اسکرین ٹائم پابندی کی تمام اطلاعات';

  @override
  String get frequentAlertsTitle => 'بار بار الرٹس کا وقفہ';

  @override
  String get frequentAlertsDescription =>
      'بار بار اطلاعات کے لیے وقفہ مقرر کریں (منٹ)';

  @override
  String get clearDataTitle => 'ڈیٹا صاف کریں';

  @override
  String get clearDataDescription => 'تمام تاریخ اور متعلقہ ڈیٹا صاف کریں';

  @override
  String get resetSettingsTitle2 => 'ترتیبات ری سیٹ کریں';

  @override
  String get resetSettingsDescription => 'تمام ترتیبات ری سیٹ کریں';

  @override
  String get versionTitle => 'ورژن';

  @override
  String get versionDescription => 'ایپ کا موجودہ ورژن';

  @override
  String get contactButton => 'رابطہ';

  @override
  String get reportBugButton => 'بگ رپورٹ کریں';

  @override
  String get submitFeedbackButton => 'رائے جمع کرائیں';

  @override
  String get githubButton => 'گٹ ہب';

  @override
  String get clearDataDialogTitle => 'ڈیٹا صاف کریں؟';

  @override
  String get clearDataDialogContent =>
      'یہ تمام تاریخ اور متعلقہ ڈیٹا صاف کر دے گا۔ آپ اسے بازیاب نہیں کر سکیں گے۔ کیا آپ آگے بڑھنا چاہتے ہیں؟';

  @override
  String get clearDataButtonLabel => 'ڈیٹا صاف کریں';

  @override
  String get resetSettingsDialogTitle => 'ترتیبات ری سیٹ کریں؟';

  @override
  String get resetSettingsDialogContent =>
      'یہ تمام ترتیبات کو ان کی ڈیفالٹ اقدار پر ری سیٹ کر دے گا۔ کیا آپ آگے بڑھنا چاہتے ہیں؟';

  @override
  String get resetButtonLabel => 'ری سیٹ';

  @override
  String get cancelButton => 'منسوخ کریں';

  @override
  String couldNotLaunchUrl(String url) {
    return '$url لانچ نہیں ہو سکا';
  }

  @override
  String errorMessage(String message) {
    return 'خرابی: $message';
  }

  @override
  String get chart_focusTrends => 'فوکس کے رجحانات';

  @override
  String get chart_sessionCount => 'سیشن کی تعداد';

  @override
  String get chart_avgDuration => 'اوسط دورانیہ';

  @override
  String get chart_totalFocus => 'کل فوکس';

  @override
  String get chart_yAxis_sessions => 'سیشنز';

  @override
  String get chart_yAxis_minutes => 'منٹ';

  @override
  String get chart_yAxis_value => 'قدر';

  @override
  String get chart_monthOverMonthChange => 'ماہانہ تبدیلی: ';

  @override
  String get chart_customRange => 'حسب ضرورت رینج';

  @override
  String get day_monday => 'پیر';

  @override
  String get day_mondayShort => 'پیر';

  @override
  String get day_mondayAbbr => 'پ';

  @override
  String get day_tuesday => 'منگل';

  @override
  String get day_tuesdayShort => 'منگل';

  @override
  String get day_tuesdayAbbr => 'م';

  @override
  String get day_wednesday => 'بدھ';

  @override
  String get day_wednesdayShort => 'بدھ';

  @override
  String get day_wednesdayAbbr => 'ب';

  @override
  String get day_thursday => 'جمعرات';

  @override
  String get day_thursdayShort => 'جمعرات';

  @override
  String get day_thursdayAbbr => 'ج';

  @override
  String get day_friday => 'جمعہ';

  @override
  String get day_fridayShort => 'جمعہ';

  @override
  String get day_fridayAbbr => 'جم';

  @override
  String get day_saturday => 'ہفتہ';

  @override
  String get day_saturdayShort => 'ہفتہ';

  @override
  String get day_saturdayAbbr => 'ہ';

  @override
  String get day_sunday => 'اتوار';

  @override
  String get day_sundayShort => 'اتوار';

  @override
  String get day_sundayAbbr => 'ا';

  @override
  String time_hours(int count) {
    return '$count گھنٹے';
  }

  @override
  String time_hoursMinutes(int hours, int minutes) {
    return '$hours گھنٹے $minutes منٹ';
  }

  @override
  String time_minutesFormat(String count) {
    return '$count منٹ';
  }

  @override
  String tooltip_dateScreenTime(String date, int hours, int minutes) {
    return '$date: $hours گھنٹے $minutes منٹ';
  }

  @override
  String tooltip_hoursFormat(String count) {
    return '$count گھنٹے';
  }

  @override
  String get month_january => 'جنوری';

  @override
  String get month_januaryShort => 'جنوری';

  @override
  String get month_february => 'فروری';

  @override
  String get month_februaryShort => 'فروری';

  @override
  String get month_march => 'مارچ';

  @override
  String get month_marchShort => 'مارچ';

  @override
  String get month_april => 'اپریل';

  @override
  String get month_aprilShort => 'اپریل';

  @override
  String get month_may => 'مئی';

  @override
  String get month_mayShort => 'مئی';

  @override
  String get month_june => 'جون';

  @override
  String get month_juneShort => 'جون';

  @override
  String get month_july => 'جولائی';

  @override
  String get month_julyShort => 'جولائی';

  @override
  String get month_august => 'اگست';

  @override
  String get month_augustShort => 'اگست';

  @override
  String get month_september => 'ستمبر';

  @override
  String get month_septemberShort => 'ستمبر';

  @override
  String get month_october => 'اکتوبر';

  @override
  String get month_octoberShort => 'اکتوبر';

  @override
  String get month_november => 'نومبر';

  @override
  String get month_novemberShort => 'نومبر';

  @override
  String get month_december => 'دسمبر';

  @override
  String get month_decemberShort => 'دسمبر';

  @override
  String get categoryAll => 'سب';

  @override
  String get categoryProductivity => 'پیداواریت';

  @override
  String get categoryDevelopment => 'ڈیولپمنٹ';

  @override
  String get categorySocialMedia => 'سوشل میڈیا';

  @override
  String get categoryEntertainment => 'تفریح';

  @override
  String get categoryGaming => 'گیمنگ';

  @override
  String get categoryCommunication => 'مواصلات';

  @override
  String get categoryWebBrowsing => 'ویب براؤزنگ';

  @override
  String get categoryCreative => 'تخلیقی';

  @override
  String get categoryEducation => 'تعلیم';

  @override
  String get categoryUtility => 'یوٹیلیٹی';

  @override
  String get categoryUncategorized => 'غیر درجہ بند';

  @override
  String get categoryNews => 'خبریں';

  @override
  String get categoryShopping => 'خریداری';

  @override
  String get categoryFinance => 'مالیات';

  @override
  String get categoryHealthFitness => 'صحت اور فٹنس';

  @override
  String get categoryTravel => 'سفر';

  @override
  String get categoryMusic => 'موسیقی';

  @override
  String get categorySports => 'کھیل';

  @override
  String get categoryFoodDrink => 'کھانا اور مشروبات';

  @override
  String get categoryReference => 'حوالہ';

  @override
  String get categorySearch => 'تلاش';

  @override
  String get categorySecurity => 'سیکیورٹی';

  @override
  String get categoryAITools => 'اے آئی ٹولز';

  @override
  String get categoryBusiness => 'کاروبار';

  @override
  String get categoryAdult => 'بالغوں کے لیے';

  @override
  String get categoryDating => 'ڈیٹنگ';

  @override
  String get categoryGambling => 'جوا';

  @override
  String get categoryBlogsPublishing => 'بلاگز اور اشاعت';

  @override
  String get categoryJobsCareers => 'ملازمتیں اور کیریئر';

  @override
  String get categoryGovernment => 'حکومت';

  @override
  String get categoryBooksReading => 'کتابیں اور مطالعہ';

  @override
  String get categorySystem => 'سسٹم';

  @override
  String get categoryLifestyle => 'طرزِ زندگی';

  @override
  String get categoryRealEstate => 'املاک';

  @override
  String get categoryPhotography => 'فوٹوگرافی';

  @override
  String get appMicrosoftWord => 'مائیکروسافٹ ورڈ';

  @override
  String get appExcel => 'ایکسل';

  @override
  String get appPowerPoint => 'پاورپوائنٹ';

  @override
  String get appGoogleDocs => 'گوگل ڈاکس';

  @override
  String get appNotion => 'نوشن';

  @override
  String get appEvernote => 'ایورنوٹ';

  @override
  String get appTrello => 'ٹریلو';

  @override
  String get appAsana => 'اسانا';

  @override
  String get appSlack => 'سلیک';

  @override
  String get appMicrosoftTeams => 'مائیکروسافٹ ٹیمز';

  @override
  String get appZoom => 'زوم';

  @override
  String get appGoogleCalendar => 'گوگل کیلنڈر';

  @override
  String get appAppleCalendar => 'کیلنڈر';

  @override
  String get appVisualStudioCode => 'ویژول اسٹوڈیو کوڈ';

  @override
  String get appTerminal => 'ٹرمینل';

  @override
  String get appCommandPrompt => 'کمانڈ پرامپٹ';

  @override
  String get appChrome => 'کروم';

  @override
  String get appFirefox => 'فائرفاکس';

  @override
  String get appSafari => 'سفاری';

  @override
  String get appEdge => 'ایج';

  @override
  String get appOpera => 'اوپیرا';

  @override
  String get appBrave => 'بریو';

  @override
  String get appNetflix => 'نیٹ فلکس';

  @override
  String get appYouTube => 'یوٹیوب';

  @override
  String get appSpotify => 'سپاٹیفائی';

  @override
  String get appAppleMusic => 'ایپل میوزک';

  @override
  String get appCalculator => 'کیلکولیٹر';

  @override
  String get appNotes => 'نوٹس';

  @override
  String get appSystemPreferences => 'سسٹم ترجیحات';

  @override
  String get appTaskManager => 'ٹاسک مینیجر';

  @override
  String get appFileExplorer => 'فائل ایکسپلورر';

  @override
  String get appDropbox => 'ڈراپ باکس';

  @override
  String get appGoogleDrive => 'گوگل ڈرائیو';

  @override
  String get loadingApplication => 'ایپلیکیشن لوڈ ہو رہی ہے...';

  @override
  String get loadingData => 'ڈیٹا لوڈ ہو رہا ہے...';

  @override
  String get reportsError => 'خرابی';

  @override
  String get reportsRetry => 'دوبارہ کوشش کریں';

  @override
  String get backupRestoreSection => 'بیک اپ اور بحالی';

  @override
  String get backupRestoreTitle => 'بیک اپ اور بحالی';

  @override
  String get exportDataTitle => 'ڈیٹا برآمد کریں';

  @override
  String get exportDataDescription => 'اپنے تمام ڈیٹا کا بیک اپ بنائیں';

  @override
  String get importDataTitle => 'ڈیٹا درآمد کریں';

  @override
  String get importDataDescription => 'بیک اپ فائل سے بحال کریں';

  @override
  String get exportButton => 'برآمد کریں';

  @override
  String get importButton => 'درآمد کریں';

  @override
  String get closeButton => 'بند کریں';

  @override
  String get noButton => 'نہیں';

  @override
  String get shareButton => 'شیئر کریں';

  @override
  String get exportStarting => 'برآمد شروع ہو رہی ہے...';

  @override
  String get exportSuccessful => 'برآمد کامیاب';

  @override
  String get exportFailed => 'برآمد ناکام';

  @override
  String get exportComplete => 'برآمد مکمل';

  @override
  String get shareFailed => 'فائل شیئر کرنے میں ناکامی';

  @override
  String get shareBackupQuestion => 'کیا آپ بیک اپ فائل شیئر کرنا چاہیں گے؟';

  @override
  String get importStarting => 'درآمد شروع ہو رہی ہے...';

  @override
  String get importSuccessful => 'درآمد کامیاب!';

  @override
  String get importFailed => 'درآمد ناکام';

  @override
  String get importOptionsTitle => 'درآمد کے اختیارات';

  @override
  String get importOptionsQuestion => 'آپ ڈیٹا کیسے درآمد کرنا چاہیں گے؟';

  @override
  String get replaceModeTitle => 'تبدیل کریں';

  @override
  String get replaceModeDescription => 'تمام موجودہ ڈیٹا کو تبدیل کریں';

  @override
  String get mergeModeTitle => 'ضم کریں';

  @override
  String get mergeModeDescription => 'موجودہ ڈیٹا کے ساتھ ملائیں';

  @override
  String get appendModeTitle => 'شامل کریں';

  @override
  String get appendModeDescription => 'صرف نئے ریکارڈز شامل کریں';

  @override
  String get warningTitle => '⚠️ انتباہ';

  @override
  String get replaceWarningMessage =>
      'یہ آپ کے تمام موجودہ ڈیٹا کو تبدیل کر دے گا۔ کیا آپ واقعی جاری رکھنا چاہتے ہیں؟';

  @override
  String get replaceAllButton => 'سب تبدیل کریں';

  @override
  String get fileLabel => 'فائل';

  @override
  String get sizeLabel => 'سائز';

  @override
  String get recordsLabel => 'ریکارڈز';

  @override
  String get usageRecordsLabel => 'استعمال کے ریکارڈز';

  @override
  String get focusSessionsLabel => 'فوکس سیشنز';

  @override
  String get appMetadataLabel => 'ایپ میٹا ڈیٹا';

  @override
  String get updatedLabel => 'اپڈیٹ شدہ';

  @override
  String get skippedLabel => 'چھوڑ دیا گیا';

  @override
  String get activityTrackingSection => 'سرگرمی کی ٹریکنگ';

  @override
  String get idleDetectionTitle => 'بیکار ہونے کا پتہ لگانا';

  @override
  String get idleDetectionDescription => 'غیر فعال ہونے پر ٹریکنگ بند کریں';

  @override
  String get keepActiveDuringMediaTitle => 'میڈیا پلے بیک کے دوران فعال رکھیں';

  @override
  String get keepActiveDuringMediaDescription =>
      'ویڈیو یا آڈیو چلنے کے دوران غیر فعال وقفے کو نظر انداز کریں (جیسے یوٹیوب، نیٹ فلکس)';

  @override
  String get pauseOnWindowBlurTitle => 'ونڈو فوکس ختم ہونے پر روکیں';

  @override
  String get pauseOnWindowBlurDescription =>
      'براؤزر ونڈو کا فوکس ختم ہونے پر ٹریکنگ روکیں';

  @override
  String get ignoreWindowBlurOnMediaTitle =>
      'میڈیا کے دوران ونڈو فوکس ختم ہونا نظر انداز کریں';

  @override
  String get ignoreWindowBlurOnMediaDescription =>
      'ویڈیو یا آڈیو چلنے کے دوران اسکرین تبدیل کرنے پر بھی ٹریکنگ فعال رکھیں';

  @override
  String get pauseOnTabUnfocusTitle => 'ٹیب تبدیل یا ان فوکس ہونے پر روکیں';

  @override
  String get pauseOnTabUnfocusDescription =>
      'ٹیب کے غیر فعال یا بیک گراؤنڈ میں ہونے پر ٹریکنگ روکیں';

  @override
  String get idleTimeoutTitle => 'بیکار ٹائم آؤٹ';

  @override
  String idleTimeoutDescription(String timeout) {
    return 'بیکار سمجھنے سے پہلے کا وقت ($timeout)';
  }

  @override
  String get advancedWarning =>
      'جدید خصوصیات وسائل کے استعمال میں اضافہ کر سکتی ہیں۔ صرف ضرورت پڑنے پر فعال کریں۔';

  @override
  String get monitorAudioTitle => 'سسٹم آڈیو کی نگرانی کریں';

  @override
  String get monitorAudioDescription => 'آڈیو پلے بیک سے سرگرمی کا پتہ لگائیں';

  @override
  String get audioSensitivityTitle => 'آڈیو حساسیت';

  @override
  String audioSensitivityDescription(String value) {
    return 'پتہ لگانے کی حد ($value)';
  }

  @override
  String get monitorControllersTitle => 'گیم کنٹرولرز کی نگرانی کریں';

  @override
  String get monitorControllersDescription =>
      'Xbox/XInput کنٹرولرز کا پتہ لگائیں';

  @override
  String get monitorHIDTitle => 'HID آلات کی نگرانی کریں';

  @override
  String get monitorHIDDescription =>
      'وہیلز، ٹیبلٹس، حسب ضرورت آلات کا پتہ لگائیں';

  @override
  String get setIdleTimeoutTitle => 'بیکار ٹائم آؤٹ سیٹ کریں';

  @override
  String get idleTimeoutDialogDescription =>
      'منتخب کریں کہ آپ کو بیکار سمجھنے سے پہلے کتنی دیر انتظار کرنا ہے:';

  @override
  String get seconds30 => '30 سیکنڈ';

  @override
  String get minute1 => '1 منٹ';

  @override
  String get minutes2 => '2 منٹ';

  @override
  String get minutes5 => '5 منٹ';

  @override
  String get minutes10 => '10 منٹ';

  @override
  String get customOption => 'حسب ضرورت';

  @override
  String get customDurationTitle => 'حسب ضرورت مدت';

  @override
  String get minutesLabel => 'منٹ';

  @override
  String get secondsLabel => 'سیکنڈ';

  @override
  String get minAbbreviation => 'م';

  @override
  String get secAbbreviation => 'س';

  @override
  String totalLabel(String duration) {
    return 'کل: $duration';
  }

  @override
  String minimumError(String value) {
    return 'کم از کم $value ہے';
  }

  @override
  String maximumError(String value) {
    return 'زیادہ سے زیادہ $value ہے';
  }

  @override
  String rangeInfo(String min, String max) {
    return 'حد: $min - $max';
  }

  @override
  String get saveButton => 'محفوظ کریں';

  @override
  String timeFormatSeconds(int seconds) {
    return '$secondsس';
  }

  @override
  String get timeFormatMinute => '1 منٹ';

  @override
  String timeFormatMinutes(int minutes) {
    return '$minutes منٹ';
  }

  @override
  String timeFormatMinutesSeconds(int minutes, int seconds) {
    return '$minutes م $secondsس';
  }

  @override
  String get themeLight => 'ہلکا';

  @override
  String get themeDark => 'گہرا';

  @override
  String get themeSystem => 'سسٹم';

  @override
  String get themeTitle => 'تھیم';

  @override
  String get themeDescription => 'ایپلیکیشن کا رنگین تھیم';

  @override
  String get voiceGenderTitle => 'آواز کی جنس';

  @override
  String get voiceGenderDescription =>
      'ٹائمر اطلاعات کے لیے آواز کی جنس منتخب کریں';

  @override
  String get voiceGenderMale => 'مرد';

  @override
  String get voiceGenderFemale => 'عورت';

  @override
  String get alertsLimitsSubtitle =>
      'اپنے اسکرین ٹائم کی حدود اور اطلاعات کا نظم کریں';

  @override
  String get applicationsSubtitle => 'اپنی ٹریک کردہ ایپلیکیشنز کا نظم کریں';

  @override
  String applicationCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ایپلیکیشنز',
    );
    return '$_temp0';
  }

  @override
  String get noApplicationsFound => 'کوئی ایپلیکیشن نہیں ملی';

  @override
  String get tryAdjustingFilters => 'اپنے فلٹرز کو ایڈجسٹ کرنے کی کوشش کریں';

  @override
  String get configureAppSettings => 'ایپلیکیشن کی ترتیبات کو تشکیل دیں';

  @override
  String get behaviorSection => 'رویہ';

  @override
  String helpSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '7 زمروں میں $count سوالات',
    );
    return '$_temp0';
  }

  @override
  String get searchForHelp => 'مدد تلاش کریں...';

  @override
  String get quickNavGeneral => 'عمومی';

  @override
  String get quickNavApps => 'ایپس';

  @override
  String get quickNavReports => 'رپورٹس';

  @override
  String get quickNavFocus => 'فوکس';

  @override
  String get noResultsFound => 'کوئی نتیجہ نہیں ملا';

  @override
  String get tryDifferentKeywords =>
      'مختلف مطلوبہ الفاظ کے ساتھ تلاش کرنے کی کوشش کریں';

  @override
  String get clearSearch => 'تلاش صاف کریں';

  @override
  String get greetingMorning => 'صبح بخیر! یہ آپ کی سرگرمی کا خلاصہ ہے۔';

  @override
  String get greetingAfternoon => 'سہ پہر بخیر! یہ آپ کی سرگرمی کا خلاصہ ہے۔';

  @override
  String get greetingEvening => 'شام بخیر! یہ آپ کی سرگرمی کا خلاصہ ہے۔';

  @override
  String get screenTimeProgress => 'اسکرین\nٹائم';

  @override
  String get productiveScoreProgress => 'پیداواری\nسکور';

  @override
  String get focusModeSubtitle => 'توجہ مرکوز رکھیں، پیداواری بنیں';

  @override
  String get thisWeek => 'اس ہفتے';

  @override
  String get sessions => 'سیشنز';

  @override
  String get totalTime => 'کل وقت';

  @override
  String get avgLength => 'اوسط لمبائی';

  @override
  String get focusTime => 'فوکس ٹائم';

  @override
  String get paused => 'موقوف';

  @override
  String get shortBreakStatus => 'مختصر وقفہ';

  @override
  String get longBreakStatus => 'طویل وقفہ';

  @override
  String get readyToFocus => 'فوکس کے لیے تیار';

  @override
  String get focus => 'فوکس';

  @override
  String get restartSession => 'سیشن دوبارہ شروع کریں';

  @override
  String get skipToNext => 'اگلے پر جائیں';

  @override
  String get settings => 'ترتیبات';

  @override
  String sessionsCompleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count سیشنز مکمل',
    );
    return '$_temp0';
  }

  @override
  String get focusModePreset => 'فوکس موڈ پری سیٹ';

  @override
  String get focusDuration => 'فوکس کی مدت';

  @override
  String minutesFormat(int minutes) {
    return '$minutes منٹ';
  }

  @override
  String get shortBreakDuration => 'مختصر وقفہ';

  @override
  String get longBreakDuration => 'طویل وقفہ';

  @override
  String get enableSounds => 'آوازیں فعال کریں';

  @override
  String get focus_mode_this_week => 'اس ہفتے';

  @override
  String get focus_mode_best_day => 'بہترین دن';

  @override
  String focus_mode_sessions_count(int count) {
    return '$count سیشن';
  }

  @override
  String get focus_mode_no_data_yet => 'ابھی تک کوئی ڈیٹا نہیں';

  @override
  String get chart_current => 'موجودہ';

  @override
  String get chart_previous => 'پچھلا';

  @override
  String get permission_error => 'اجازت کی خرابی';

  @override
  String get notification_permission_denied => 'اطلاع کی اجازت مسترد';

  @override
  String get notification_permission_denied_message =>
      'ScreenTime کو آپ کو الرٹس اور یاد دہانیاں بھیجنے کے لیے اطلاع کی اجازت درکار ہے۔\n\nکیا آپ اطلاعات کو فعال کرنے کے لیے سسٹم کی ترتیبات کھولنا چاہیں گے؟';

  @override
  String get notification_permission_denied_hint =>
      'ScreenTime کے لیے اطلاعات کو فعال کرنے کے لیے سسٹم کی ترتیبات کھولیں۔';

  @override
  String get notification_permission_required => 'اطلاع کی اجازت درکار';

  @override
  String get notification_permission_required_message =>
      'ScreenTime کو آپ کو اطلاعات بھیجنے کے لیے اجازت درکار ہے۔';

  @override
  String get open_settings => 'ترتیبات کھولیں';

  @override
  String get allow_notifications => 'اطلاعات کی اجازت دیں';

  @override
  String get permission_allowed => 'اجازت دی گئی';

  @override
  String get permission_denied => 'مسترد';

  @override
  String get permission_not_set => 'سیٹ نہیں';

  @override
  String get on => 'آن';

  @override
  String get off => 'آف';

  @override
  String get enable_notification_permission_hint =>
      'الرٹس حاصل کرنے کے لیے اطلاع کی اجازت فعال کریں';

  @override
  String minutes_format(int minutes) {
    return '$minutes منٹ';
  }

  @override
  String get chart_average => 'اوسط';

  @override
  String get chart_peak => 'چوٹی';

  @override
  String get chart_lowest => 'سب سے کم';

  @override
  String get active => 'فعال';

  @override
  String get disabled => 'غیر فعال';

  @override
  String get advanced_options => 'اعلی درجے کے اختیارات';

  @override
  String get sync_ready => 'سنک تیار';

  @override
  String get success => 'کامیابی';

  @override
  String get destructive_badge => 'تباہ کن';

  @override
  String get recommended_badge => 'تجویز کردہ';

  @override
  String get safe_badge => 'محفوظ';

  @override
  String get overview => 'جائزہ';

  @override
  String get patterns => 'نمونے';

  @override
  String get apps => 'ایپس';

  @override
  String get sortAscending => 'چڑھتی ترتیب';

  @override
  String get sortDescending => 'اترتی ترتیب';

  @override
  String applicationsShowing(int count) {
    return '$count ایپلیکیشنز دکھائی جا رہی ہیں';
  }

  @override
  String valueLabel(String value) {
    return 'قدر: $value';
  }

  @override
  String appsCount(int count) {
    return '$count ایپس';
  }

  @override
  String categoriesCount(int count) {
    return '$count زمرے';
  }

  @override
  String get systemNotificationsDisabled =>
      'سسٹم نوٹیفکیشنز غیر فعال ہیں۔ فوکس الرٹس کے لیے انہیں سسٹم سیٹنگز میں فعال کریں۔';

  @override
  String get openSystemSettings => 'سسٹم سیٹنگز کھولیں';

  @override
  String get appNotificationsDisabled =>
      'ایپ کی سیٹنگز میں نوٹیفکیشنز غیر فعال ہیں۔ فوکس الرٹس وصول کرنے کے لیے انہیں فعال کریں۔';

  @override
  String get goToSettings => 'سیٹنگز پر جائیں';

  @override
  String get focusModeNotificationsDisabled =>
      'فوکس موڈ نوٹیفکیشنز غیر فعال ہیں۔ سیشن الرٹس وصول کرنے کے لیے انہیں فعال کریں۔';

  @override
  String get notificationsDisabled => 'نوٹیفکیشنز غیر فعال';

  @override
  String get dontShowAgain => 'دوبارہ نہ دکھائیں';

  @override
  String get systemSettingsRequired => 'سسٹم سیٹنگز درکار';

  @override
  String get notificationsDisabledSystemLevel =>
      'سسٹم لیول پر نوٹیفکیشنز غیر فعال ہیں۔ فعال کرنے کے لیے:';

  @override
  String get step1OpenSystemSettings => '1. سسٹم سیٹنگز کھولیں (سسٹم ترجیحات)';

  @override
  String get step2GoToNotifications => '2. نوٹیفکیشنز پر جائیں';

  @override
  String get step3FindApp => '3. Scolect تلاش کریں اور منتخب کریں';

  @override
  String get step4EnableNotifications =>
      '4. \"نوٹیفکیشنز کی اجازت دیں\" فعال کریں';

  @override
  String get returnToAppMessage =>
      'پھر اس ایپ پر واپس آئیں اور نوٹیفکیشنز کام کریں گی۔';

  @override
  String get gotIt => 'سمجھ گیا';

  @override
  String get noSessionsYet => 'ابھی تک کوئی سیشن نہیں';

  @override
  String applicationsTracked(int count) {
    return '$count ایپلیکیشنز ٹریک کی گئیں';
  }

  @override
  String get applicationHeader => 'ایپلیکیشن';

  @override
  String get currentUsageHeader => 'موجودہ استعمال';

  @override
  String get dailyLimitHeader => 'روزانہ کی حد';

  @override
  String get edit => 'ترمیم کریں';

  @override
  String get showPopupNotifications => 'پاپ اپ نوٹیفکیشنز دکھائیں';

  @override
  String get moreFrequentReminders => 'زیادہ بار یاد دہانیاں';

  @override
  String get playSoundWithAlerts => 'الرٹس کے ساتھ آواز چلائیں';

  @override
  String get systemTrayNotifications => 'سسٹم ٹرے نوٹیفکیشنز';

  @override
  String screenTimeUsed(String current, String limit) {
    return '$current / $limit استعمال شدہ';
  }

  @override
  String get todaysScreenTime => 'آج کا اسکرین ٹائم';

  @override
  String get activeLimits => 'فعال حدود';

  @override
  String get nearLimit => 'حد کے قریب';

  @override
  String get colorPickerSpectrum => 'سپیکٹرم';

  @override
  String get colorPickerPresets => 'پری سیٹس';

  @override
  String get colorPickerSliders => 'سلائیڈرز';

  @override
  String get colorPickerBasicColors => 'بنیادی رنگ';

  @override
  String get colorPickerExtendedPalette => 'توسیع شدہ پیلیٹ';

  @override
  String get colorPickerRed => 'سرخ';

  @override
  String get colorPickerGreen => 'سبز';

  @override
  String get colorPickerBlue => 'نیلا';

  @override
  String get colorPickerHue => 'رنگت';

  @override
  String get colorPickerSaturation => 'سنترپتی';

  @override
  String get colorPickerBrightness => 'چمک';

  @override
  String get colorPickerHexColor => 'ہیکس رنگ';

  @override
  String get colorPickerHexPlaceholder => 'RRGGBB';

  @override
  String get colorPickerRGB => 'RGB';

  @override
  String get select => 'منتخب کریں';

  @override
  String get themeCustomization => 'تھیم کی تخصیص';

  @override
  String get chooseThemePreset => 'تھیم پری سیٹ منتخب کریں';

  @override
  String get yourCustomThemes => 'آپ کی کسٹم تھیمز';

  @override
  String get createCustomTheme => 'کسٹم تھیم بنائیں';

  @override
  String get designOwnColorScheme => 'اپنی رنگ اسکیم ڈیزائن کریں';

  @override
  String get newTheme => 'نئی تھیم';

  @override
  String get editCurrentTheme => 'موجودہ تھیم میں ترمیم کریں';

  @override
  String customizeColorsFor(String themeName) {
    return '$themeName کے لیے رنگ تخصیص کریں';
  }

  @override
  String customThemeNumber(int number) {
    return 'کسٹم تھیم $number';
  }

  @override
  String get deleteCustomTheme => 'کسٹم تھیم حذف کریں';

  @override
  String confirmDeleteTheme(String themeName) {
    return 'کیا آپ واقعی \"$themeName\" کو حذف کرنا چاہتے ہیں؟';
  }

  @override
  String get delete => 'حذف کریں';

  @override
  String get customizeTheme => 'تھیم تخصیص کریں';

  @override
  String get preview => 'پیش نظارہ';

  @override
  String get themeName => 'تھیم کا نام';

  @override
  String get brandColors => 'برانڈ رنگ';

  @override
  String get lightTheme => 'ہلکی تھیم';

  @override
  String get darkTheme => 'گہری تھیم';

  @override
  String get reset => 'دوبارہ ترتیب دیں';

  @override
  String get saveTheme => 'تھیم محفوظ کریں';

  @override
  String get customTheme => 'کسٹم تھیم';

  @override
  String get primaryColors => 'بنیادی رنگ';

  @override
  String get primaryColorsDesc => 'پوری ایپ میں استعمال ہونے والے اہم زور رنگ';

  @override
  String get primaryAccent => 'بنیادی زور';

  @override
  String get primaryAccentDesc => 'اہم برانڈ رنگ، بٹن، لنکس';

  @override
  String get secondaryAccent => 'ثانوی زور';

  @override
  String get secondaryAccentDesc => 'گریڈینٹس کے لیے تکمیلی زور';

  @override
  String get semanticColors => 'معنوی رنگ';

  @override
  String get semanticColorsDesc => 'رنگ جو معنی اور حالت کو ظاہر کرتے ہیں';

  @override
  String get successColor => 'کامیابی کا رنگ';

  @override
  String get successColorDesc => 'مثبت اعمال، تصدیقات';

  @override
  String get warningColor => 'انتباہ کا رنگ';

  @override
  String get warningColorDesc => 'احتیاط، زیر التواء حالات';

  @override
  String get errorColor => 'خرابی کا رنگ';

  @override
  String get errorColorDesc => 'خرابیاں، تباہ کن اعمال';

  @override
  String get backgroundColors => 'پس منظر کے رنگ';

  @override
  String get backgroundColorsLightDesc =>
      'ہلکے موڈ کے لیے اہم پس منظر کی سطحیں';

  @override
  String get backgroundColorsDarkDesc => 'گہرے موڈ کے لیے اہم پس منظر کی سطحیں';

  @override
  String get background => 'پس منظر';

  @override
  String get backgroundDesc => 'اہم ایپ کا پس منظر';

  @override
  String get surface => 'سطح';

  @override
  String get surfaceDesc => 'کارڈز، ڈائیلاگز، بلند سطحیں';

  @override
  String get surfaceSecondary => 'ثانوی سطح';

  @override
  String get surfaceSecondaryDesc => 'ثانوی کارڈز، سائیڈبارز';

  @override
  String get border => 'سرحد';

  @override
  String get borderDesc => 'تقسیم کار، کارڈ کی سرحدیں';

  @override
  String get textColors => 'متن کے رنگ';

  @override
  String get textColorsLightDesc => 'ہلکے موڈ کے لیے ٹائپوگرافی رنگ';

  @override
  String get textColorsDarkDesc => 'گہرے موڈ کے لیے ٹائپوگرافی رنگ';

  @override
  String get textPrimary => 'بنیادی متن';

  @override
  String get textPrimaryDesc => 'عنوانات، اہم متن';

  @override
  String get textSecondary => 'ثانوی متن';

  @override
  String get textSecondaryDesc => 'تفصیلات، کیپشنز';

  @override
  String previewMode(String mode) {
    return 'پیش نظارہ: $mode موڈ';
  }

  @override
  String get dark => 'گہرا';

  @override
  String get light => 'ہلکا';

  @override
  String get sampleCardTitle => 'نمونہ کارڈ کا عنوان';

  @override
  String get sampleSecondaryText => 'یہ ثانوی متن ہے جو نیچے ظاہر ہوتا ہے۔';

  @override
  String get primary => 'بنیادی';

  @override
  String get secondary => 'ثانوی';

  @override
  String get warning => 'انتباہ';

  @override
  String get launchAtStartupTitle => 'اسٹارٹ اپ پر شروع کریں';

  @override
  String get launchAtStartupDescription =>
      'جب آپ اپنے کمپیوٹر میں لاگ ان کریں تو خودکار طور پر Scolect شروع کریں';

  @override
  String get inputMonitoringPermissionTitle => 'کی بورڈ مانیٹرنگ دستیاب نہیں';

  @override
  String get inputMonitoringPermissionDescription =>
      'کی بورڈ کی سرگرمی کو ٹریک کرنے کے لیے ان پٹ مانیٹرنگ کی اجازت فعال کریں۔ فی الحال صرف ماؤس ان پٹ مانیٹر کیا جا رہا ہے۔';

  @override
  String get openSettings => 'سیٹنگز کھولیں';

  @override
  String get permissionGrantedTitle => 'اجازت دے دی گئی';

  @override
  String get permissionGrantedDescription =>
      'ان پٹ مانیٹرنگ کے مؤثر ہونے کے لیے ایپ کو دوبارہ شروع کرنا ہوگا۔';

  @override
  String get continueButton => 'جاری رکھیں';

  @override
  String get restartRequiredTitle => 'دوبارہ شروع کرنا ضروری ہے';

  @override
  String get restartRequiredDescription =>
      'کی بورڈ مانیٹرنگ فعال کرنے کے لیے ایپ کو دوبارہ شروع کرنا ضروری ہے۔ یہ macOS کی جانب سے لازمی ہے۔';

  @override
  String get restartNote =>
      'دوبارہ شروع ہونے کے بعد ایپ خود بخود دوبارہ کھل جائے گی۔';

  @override
  String get restartNow => 'ابھی دوبارہ شروع کریں';

  @override
  String get restartLater => 'بعد میں دوبارہ شروع کریں';

  @override
  String get restartFailedTitle => 'دوبارہ شروع ناکام';

  @override
  String get restartFailedMessage =>
      'ایپ خود بخود دوبارہ شروع نہیں ہو سکی۔ براہ کرم بند کریں (Cmd+Q) اور دستی طور پر دوبارہ کھولیں۔';

  @override
  String get exportAnalyticsReport => 'تجزیاتی رپورٹ برآمد کریں';

  @override
  String get chooseExportFormat => 'برآمد فارمیٹ منتخب کریں:';

  @override
  String get beautifulExcelReport => 'خوبصورت ایکسل رپورٹ';

  @override
  String get beautifulExcelReportDescription =>
      'چارٹس، ایموجیز اور بصیرت کے ساتھ شاندار، رنگین اسپریڈشیٹ ✨';

  @override
  String get excelReportIncludes => 'ایکسل رپورٹ میں شامل ہے:';

  @override
  String get summarySheetDescription =>
      '📊 خلاصہ شیٹ - رجحانات کے ساتھ اہم میٹرکس';

  @override
  String get dailyBreakdownDescription =>
      '📅 روزانہ تفصیل - بصری استعمال کے پیٹرن';

  @override
  String get appsSheetDescription => '📱 ایپس شیٹ - تفصیلی ایپ رینکنگ';

  @override
  String get insightsDescription => '💡 بصیرت - ہوشیار سفارشات';

  @override
  String get beautifulExcelExportSuccess =>
      'خوبصورت ایکسل رپورٹ کامیابی سے برآمد ہوگئی! 🎉';

  @override
  String failedToExportReport(String error) {
    return 'رپورٹ برآمد کرنے میں ناکام: $error';
  }

  @override
  String get exporting => 'برآمد ہو رہا ہے...';

  @override
  String get exportExcel => 'ایکسل برآمد کریں';

  @override
  String get saveAnalyticsReport => 'تجزیاتی رپورٹ محفوظ کریں';

  @override
  String analyticsReportFileName(String timestamp) {
    return 'تجزیاتی_رپورٹ_$timestamp.xlsx';
  }

  @override
  String get usageAnalyticsReportTitle => 'استعمال کی تجزیاتی رپورٹ';

  @override
  String get generated => 'تیار کیا گیا:';

  @override
  String get period => 'مدت:';

  @override
  String dateRangeValue(String startDate, String endDate) {
    return '$startDate سے $endDate';
  }

  @override
  String get keyMetrics => 'اہم میٹرکس';

  @override
  String get metric => 'میٹرک';

  @override
  String get value => 'قدر';

  @override
  String get change => 'تبدیلی';

  @override
  String get trend => 'رجحان';

  @override
  String get productivityRate => 'پیداواری شرح';

  @override
  String get trendUp => 'اوپر';

  @override
  String get trendDown => 'نیچے';

  @override
  String get trendExcellent => 'بہترین';

  @override
  String get trendGood => 'اچھا';

  @override
  String get trendNeedsImprovement => 'بہتری کی ضرورت';

  @override
  String get trendActive => 'فعال';

  @override
  String get trendNone => 'کوئی نہیں';

  @override
  String get trendTop => 'سب سے اوپر';

  @override
  String get category => 'زمرہ';

  @override
  String get percentage => 'فیصد';

  @override
  String get visual => 'بصری';

  @override
  String get statistics => 'اعدادوشمار';

  @override
  String get averageDaily => 'روزانہ اوسط';

  @override
  String get highestDay => 'سب سے زیادہ دن';

  @override
  String get lowestDay => 'سب سے کم دن';

  @override
  String get day => 'دن';

  @override
  String get applicationUsageDetails => 'ایپلیکیشن استعمال کی تفصیلات';

  @override
  String get totalApps => 'کل ایپس:';

  @override
  String get productiveApps => 'پیداواری ایپس:';

  @override
  String get rank => 'درجہ';

  @override
  String get application => 'ایپلیکیشن';

  @override
  String get time => 'وقت';

  @override
  String get percentOfTotal => 'کل کا %';

  @override
  String get type => 'قسم';

  @override
  String get usageLevel => 'استعمال کی سطح';

  @override
  String get leisure => 'تفریح';

  @override
  String get usageLevelVeryHigh => 'بہت زیادہ ||||||||';

  @override
  String get usageLevelHigh => 'زیادہ ||||||';

  @override
  String get usageLevelMedium => 'درمیانی ||||';

  @override
  String get usageLevelLow => 'کم ||';

  @override
  String get keyInsightsTitle => 'اہم بصیرت اور سفارشات';

  @override
  String get personalizedRecommendations => 'ذاتی سفارشات';

  @override
  String insightHighDailyUsage(String hours) {
    return 'زیادہ روزانہ استعمال: آپ اوسطاً روزانہ $hours گھنٹے سکرین وقت استعمال کر رہے ہیں';
  }

  @override
  String insightLowDailyUsage(String hours) {
    return 'کم روزانہ استعمال: آپ اوسطاً روزانہ $hours گھنٹے - بہترین توازن!';
  }

  @override
  String insightModerateUsage(String hours) {
    return 'معتدل استعمال: اوسطاً روزانہ $hours گھنٹے سکرین وقت';
  }

  @override
  String insightExcellentProductivity(String percentage) {
    return 'بہترین پیداواریت: آپ کے سکرین وقت کا $percentage% پیداواری کام ہے!';
  }

  @override
  String insightGoodProductivity(String percentage) {
    return 'اچھی پیداواریت: آپ کے سکرین وقت کا $percentage% پیداواری ہے';
  }

  @override
  String insightLowProductivity(String percentage) {
    return 'کم پیداواریت کا انتباہ: صرف $percentage% سکرین وقت پیداواری ہے';
  }

  @override
  String insightFocusSessions(int count, String avgPerDay) {
    return 'فوکس سیشنز: $count سیشنز مکمل کیے (اوسطاً روزانہ $avgPerDay)';
  }

  @override
  String insightGreatFocusHabit(int count) {
    return 'بہترین فوکس عادت: آپ نے $count مکمل سیشنز کے ساتھ ایک شاندار فوکس روٹین بنایا ہے!';
  }

  @override
  String get insightNoFocusSessions =>
      'کوئی فوکس سیشنز نہیں: پیداواریت بڑھانے کے لیے فوکس موڈ استعمال کرنے پر غور کریں';

  @override
  String insightScreenTimeTrend(String direction, String percentage) {
    return 'سکرین وقت کا رجحان: پچھلی مدت کے مقابلے میں آپ کا استعمال $percentage% $direction';
  }

  @override
  String insightProductiveTimeTrend(String direction, String percentage) {
    return 'پیداواری وقت کا رجحان: پچھلی مدت کے مقابلے میں آپ کا پیداواری وقت $percentage% $direction';
  }

  @override
  String get directionIncreased => 'بڑھا';

  @override
  String get directionDecreased => 'گھٹا';

  @override
  String insightTopCategory(String category, String percentage) {
    return 'سب سے اوپر زمرہ: $category آپ کے کل وقت کا $percentage% ہے';
  }

  @override
  String insightMostUsedApp(
      String appName, String percentage, String duration) {
    return 'سب سے زیادہ استعمال شدہ ایپ: $appName آپ کے وقت کا $percentage% ($duration) ہے';
  }

  @override
  String insightUsageVaries(String highDay, String multiplier, String lowDay) {
    return 'استعمال میں نمایاں فرق: $highDay میں $lowDay سے ${multiplier}x زیادہ استعمال تھا';
  }

  @override
  String get insightNoInsights => 'کوئی اہم بصیرت دستیاب نہیں';

  @override
  String get recScheduleFocusSessions =>
      'پیداواریت بڑھانے کے لیے دن بھر میں مزید فوکس سیشنز شیڈول کرنے کی کوشش کریں';

  @override
  String get recSetAppLimits =>
      'تفریحی ایپلیکیشنز پر حدود مقرر کرنے پر غور کریں';

  @override
  String get recAimForFocusSessions =>
      'مستقل عادت بنانے کے لیے روزانہ کم از کم 1-2 فوکس سیشنز کا ہدف رکھیں';

  @override
  String get recTakeBreaks =>
      'آپ کا روزانہ سکرین وقت کافی زیادہ ہے۔ 20-20-20 قاعدے کا استعمال کرتے ہوئے باقاعدگی سے وقفے لینے کی کوشش کریں';

  @override
  String get recSetDailyGoals =>
      'آہستہ آہستہ استعمال کم کرنے کے لیے روزانہ سکرین وقت کے اہداف مقرر کرنے پر غور کریں';

  @override
  String get recBalanceEntertainment =>
      'تفریحی ایپس آپ کے وقت کا بڑا حصہ لیتی ہیں۔ زیادہ پیداواری سرگرمیوں کے ساتھ توازن پر غور کریں';

  @override
  String get recReviewUsagePatterns =>
      'آپ کا سکرین وقت نمایاں طور پر بڑھ گیا ہے۔ اپنے استعمال کے پیٹرن کا جائزہ لیں اور حدود مقرر کریں';

  @override
  String get recScheduleFocusedWork =>
      'آپ کا پیداواری وقت کم ہوا ہے۔ اپنے کیلنڈر میں فوکسڈ کام کے بلاکس شیڈول کرنے کی کوشش کریں';

  @override
  String get recKeepUpGreatWork =>
      'بہترین کام جاری رکھیں! آپ کی سکرین وقت کی عادات صحت مند نظر آتی ہیں';

  @override
  String get recContinueFocusSessions =>
      'پیداواریت برقرار رکھنے کے لیے فوکس سیشنز کا استعمال جاری رکھیں';

  @override
  String get sheetSummary => 'خلاصہ';

  @override
  String get sheetDailyBreakdown => 'روزانہ تفصیل';

  @override
  String get sheetApps => 'ایپس';

  @override
  String get sheetInsights => 'بصیرت';

  @override
  String get statusHeader => 'حیثیت';

  @override
  String workSessions(int count) {
    return '$count کام کے سیشن';
  }

  @override
  String get complete => 'مکمل';

  @override
  String get inProgress => 'جاری ہے';

  @override
  String get workTime => 'کام کا وقت';

  @override
  String get breakTime => 'وقفے کا وقت';

  @override
  String get phasesCompleted => 'مکمل مراحل';

  @override
  String hourMinuteFormat(String hours, String minutes) {
    return '$hours گھنٹہ $minutes منٹ';
  }

  @override
  String hourOnlyFormat(String hours) {
    return '$hours گھنٹہ';
  }

  @override
  String minuteFormat(String minutes) {
    return '$minutes منٹ';
  }

  @override
  String sessionsCount(int count) {
    return '$count سیشن';
  }

  @override
  String get workPhases => 'کام کے مراحل';

  @override
  String get averageLength => 'اوسط مدت';

  @override
  String get mostProductive => 'سب سے زیادہ پیداواری';

  @override
  String get work => 'کام';

  @override
  String get breaks => 'وقفے';

  @override
  String get none => 'کوئی نہیں';

  @override
  String minuteShortFormat(String minutes) {
    return '$minutesم';
  }

  @override
  String get importTheme => 'تھیم درآمد کریں';

  @override
  String get exportTheme => 'تھیم برآمد کریں';

  @override
  String get import => 'درآمد';

  @override
  String get export => 'برآمد';

  @override
  String get chooseExportMethod => 'اپنی تھیم برآمد کرنے کا طریقہ منتخب کریں:';

  @override
  String get saveAsFile => 'فائل کے طور پر محفوظ کریں';

  @override
  String get saveThemeAsJSONFile =>
      'تھیم کو اپنے آلے پر JSON فائل کے طور پر محفوظ کریں';

  @override
  String get copyToClipboard => 'کلپ بورڈ پر کاپی کریں';

  @override
  String get copyThemeJSONToClipboard => 'تھیم ڈیٹا کلپ بورڈ پر کاپی کریں';

  @override
  String get share => 'شیئر کریں';

  @override
  String get shareThemeViaSystemSheet =>
      'سسٹم شیئر شیٹ کا استعمال کرتے ہوئے تھیم شیئر کریں';

  @override
  String get chooseImportMethod => 'تھیم درآمد کرنے کا طریقہ منتخب کریں:';

  @override
  String get loadFromFile => 'فائل سے لوڈ کریں';

  @override
  String get selectJSONFileFromDevice =>
      'اپنے آلے سے JSON تھیم فائل منتخب کریں';

  @override
  String get pasteFromClipboard => 'کلپ بورڈ سے پیسٹ کریں';

  @override
  String get importFromClipboardJSON => 'کلپ بورڈ JSON ڈیٹا سے تھیم درآمد کریں';

  @override
  String get importFromFile => 'فائل سے تھیم درآمد کریں';

  @override
  String get clipboardImportTitle => 'کلپ بورڈ سے درآمد کریں';

  @override
  String get clipboardImportDescription =>
      'نیچے تھیم JSON ڈیٹا پیسٹ یا ترمیم کریں:';

  @override
  String get clipboardImportPlaceholder => 'یہاں تھیم JSON پیسٹ کریں...';

  @override
  String clipboardImportErrorLoadFailed(String error) {
    return 'کلپ بورڈ لوڈ کرنے میں ناکامی: $error';
  }

  @override
  String get clipboardImportErrorNotJsonObject => 'ایک JSON آبجیکٹ متوقع تھا';

  @override
  String clipboardImportErrorMissingField(String field) {
    return 'مطلوبہ فیلڈ غائب ہے: $field';
  }

  @override
  String get clipboardImportErrorInvalidJson => 'غلط JSON فارمیٹ';

  @override
  String get clipboardImportValidData => 'درست تھیم ڈیٹا';

  @override
  String get themeCreatedSuccessfully => 'تھیم کامیابی سے بنائی گئی!';

  @override
  String get themeUpdatedSuccessfully => 'تھیم کامیابی سے اپڈیٹ ہوگئی!';

  @override
  String get themeDeletedSuccessfully => 'تھیم کامیابی سے حذف ہوگئی!';

  @override
  String get themeExportedSuccessfully => 'تھیم کامیابی سے برآمد ہوگئی!';

  @override
  String get themeCopiedToClipboard => 'تھیم کلپ بورڈ پر کاپی ہوگئی!';

  @override
  String themeImportedSuccessfully(String themeName) {
    return 'تھیم \"$themeName\" کامیابی سے درآمد ہوگئی!';
  }

  @override
  String get noThemeDataFound => 'کوئی تھیم ڈیٹا نہیں ملا';

  @override
  String get invalidThemeFormat =>
      'غلط تھیم فارمیٹ۔ براہ کرم JSON ڈیٹا چیک کریں۔';

  @override
  String get trackingModeTitle => 'ٹریکنگ موڈ';

  @override
  String get trackingModeDescription =>
      'منتخب کریں کہ ایپ کا استعمال کیسے ٹریک کیا جائے';

  @override
  String get trackingModePolling => 'معیاری (کم وسائل)';

  @override
  String get trackingModePrecise => 'درست (اعلیٰ درستگی)';

  @override
  String get trackingModePollingHint =>
      'ہر منٹ چیک کرتا ہے - کم وسائل کا استعمال';

  @override
  String get trackingModePreciseHint =>
      'ریئل ٹائم ٹریکنگ - زیادہ درستگی، زیادہ وسائل';

  @override
  String get trackingModeChangeError =>
      'ٹریکنگ موڈ تبدیل کرنے میں ناکامی۔ براہ کرم دوبارہ کوشش کریں۔';

  @override
  String get errorTitle => 'خرابی';

  @override
  String get monitorKeyboardTitle => 'کی بورڈ کی نگرانی';

  @override
  String get monitorKeyboardDescription =>
      'صارف کی موجودگی کا پتہ لگانے کے لیے کی بورڈ کی سرگرمی کو ٹریک کریں';

  @override
  String get changelogWhatsNew => 'نیا کیا ہے';

  @override
  String changelogReleasedOn(String date) {
    return '$date کو جاری کیا گیا';
  }

  @override
  String get changelogNoContent =>
      'اس ورژن کے لیے کوئی تبدیلی کا ریکارڈ دستیاب نہیں ہے۔';

  @override
  String get changelogUnableToLoad => 'تبدیلی کا ریکارڈ لوڈ نہیں ہو سکا';

  @override
  String get changelogErrorDescription =>
      'اس ورژن کے لیے تبدیلی کا ریکارڈ حاصل نہیں کیا جا سکا۔ براہ کرم اپنا انٹرنیٹ کنکشن چیک کریں یا GitHub کے ریلیز صفحہ پر جائیں۔';

  @override
  String get allTracking => 'تمام ایپس';

  @override
  String get notTracking => 'غیر ٹریک شدہ';

  @override
  String get allVisibility => 'تمام';

  @override
  String get visible => 'نمایاں';

  @override
  String get hidden => 'چھپے ہوئے';

  @override
  String get todaysLimitUsage => 'آج کی حد کا استعمال';

  @override
  String get thisWeekAtAGlance => 'اس ہفتے کا خلاصہ';

  @override
  String get hourlyActivityHeatmap => 'فی گھنٹہ سرگرمی ہیٹ میپ';

  @override
  String get productivityScore => 'پیداواری اسکور';

  @override
  String get streaks => 'مسلسل دن';

  @override
  String get weekOverWeek => 'ہفتہ بہ ہفتہ';

  @override
  String get sameAsLastWeek => 'پچھلے ہفتے جیسا';

  @override
  String moreUsageThanLastWeek(String percent) {
    return 'پچھلے ہفتے سے $percent% زیادہ';
  }

  @override
  String lessUsageThanLastWeek(String percent) {
    return 'پچھلے ہفتے سے $percent% کم';
  }

  @override
  String limitExceededBy(String duration) {
    return 'حد $duration سے تجاوز کر گئی';
  }

  @override
  String timeRemaining(String duration) {
    return '$duration باقی';
  }

  @override
  String get totalSessions => 'کل سیشنز';

  @override
  String get avgSession => 'اوسط سیشن';

  @override
  String get mostActive => 'سب سے زیادہ فعال';

  @override
  String get peakUsage => 'زیادہ سے زیادہ استعمال';

  @override
  String get dailyAverage => 'روزانہ اوسط';

  @override
  String get daysUsedInARow => 'مسلسل استعمال کے دن';

  @override
  String get daysSingular => 'دن';

  @override
  String get daysPlural => 'دن';

  @override
  String get daysOverLimitInARow => 'مسلسل حد سے تجاوز کے دن';

  @override
  String get withinLimitAllWeek => 'پورے ہفتے حد کے اندر';

  @override
  String get productivityScoreGreat => 'بہترین';

  @override
  String get productivityScoreModerate => 'معتدل';

  @override
  String get productivityScoreNeedsAttention => 'توجہ کی ضرورت ہے';

  @override
  String get productiveAppMotivation => 'پیداواری ایپ — جاری رکھیں';

  @override
  String get nonProductiveAppSuggestion => 'غیر پیداواری — کم کرنے پر غور کریں';

  @override
  String get legendUsage => 'استعمال';

  @override
  String get legendAverage => 'اوسط';

  @override
  String get legendLimit => 'حد';

  @override
  String get chartPeak => 'چوٹی';

  @override
  String overLimitBy(String duration) {
    return '+$duration حد سے زیادہ';
  }

  @override
  String get noData => 'کوئی ڈیٹا نہیں';

  @override
  String get yesterday => 'کل';

  @override
  String get changelog => 'تبدیلیوں کا ریکارڈ';

  @override
  String get exportingLabel => 'برآمد کیا جا رہا ہے...';

  @override
  String get exportExcelLabel => 'Excel برآمد کریں';

  @override
  String get dailyResetTimeTitle => 'روزانہ ری سیٹ کا وقت';

  @override
  String get dailyResetTimeDescription =>
      'وہ وقت متعین کریں جب آپ کے اسکرین ٹائم کاؤنٹر نئے دن کے لیے دوبارہ شروع ہوگا۔';

  @override
  String narrativeTodaySpent(String timeStr) {
    return 'آج آپ نے اپنے کمپیوٹر پر $timeStr گزارے۔';
  }

  @override
  String narrativeMostFocused(String start, String end) {
    return 'آپ کا سب سے زیادہ توجہ کا وقت $start – $end تھا۔';
  }

  @override
  String narrativeFocusSessions(
      int focusSessions, int focusSessionsCount, int fsMinutes) {
    String _temp0 = intl.Intl.pluralLogic(
      focusSessionsCount,
      locale: localeName,
      other: 'سیشنز',
      one: 'سیشن',
    );
    return 'آپ نے کل ${fsMinutes}m میں $focusSessions فوکس $_temp0 مکمل کیے۔';
  }

  @override
  String narrativeCheckedAppShort(String topAppName, int topAppOpenCount) {
    return 'آپ نے $topAppName کو $topAppOpenCount بار چیک کیا لیکن ہر وزٹ کو مختصر رکھا۔';
  }

  @override
  String narrativeCheckedAppLong(
      String topAppName, int topAppOpenCount, int topAppOpenCountPlural) {
    String _temp0 = intl.Intl.pluralLogic(
      topAppOpenCountPlural,
      locale: localeName,
      other: 'سیشنز',
      one: 'سیشن',
    );
    return 'آپ کا زیادہ تر وقت $topAppName پر صرف $topAppOpenCount $_temp0 میں گزرا۔';
  }

  @override
  String get narrativeToneSolid => 'ٹھوس دن۔';

  @override
  String get narrativeToneDecent => 'اچھی پیش رفت۔';

  @override
  String get narrativeToneLight => 'ہلکا دن — اس میں کوئی حرج نہیں۔';

  @override
  String get narrativeToneImprove => 'کل بہتری کی گنجائش ہے۔';

  @override
  String get habitDnaTitle => 'آپ کا عادت DNA';

  @override
  String habitDnaAnalyzed(int daysAnalyzed) {
    return '${daysAnalyzed}d تجزیہ کیا گیا';
  }

  @override
  String get habitDnaChronotype => 'کرونوٹائپ';

  @override
  String get habitDnaWorkStyle => 'کام کا انداز';

  @override
  String get habitDnaPeakFocus => 'پیک فوکس';

  @override
  String get habitDnaAvgSession => 'اوسط سیشن';

  @override
  String get habitDnaBestDay => 'بہترین دن';

  @override
  String get habitDnaRoughDay => 'مشکل دن';

  @override
  String habitDnaKryptonite(String appName) {
    return 'سب سے بڑی خلفشار: $appName';
  }

  @override
  String get chronotypeMorning => 'صبح کا شخص';

  @override
  String get chronotypeAfternoon => 'دوپہر کا عروج';

  @override
  String get chronotypeNight => 'رات کا الو';

  @override
  String get chronotypeMixed => 'ملا جلا';

  @override
  String get workStyleDeep => 'گہرا فوکس';

  @override
  String get workStyleSwitcher => 'ٹاسک سوئچر';

  @override
  String get workStyleBalanced => 'متوازن';

  @override
  String timeFormatAm(int hour) {
    return '$hour AM';
  }

  @override
  String timeFormatPm(int hour) {
    return '$hour PM';
  }

  @override
  String get timeFormatMidnight => 'آدھی رات';

  @override
  String get timeFormatNoon => 'دوپہر';

  @override
  String get weeklyStoryTitle => 'اس ہفتے';

  @override
  String weeklyStoryWeekNumber(int weekNumber) {
    return 'ہفتہ $weekNumber';
  }

  @override
  String weeklyStoryHeadline(int weekNumber, String timeStr) {
    return 'ہفتہ $weekNumber — اب تک سکرین پر $timeStr۔';
  }

  @override
  String weeklyStoryReclaimed(String diff) {
    return 'آپ نے ہفتہ 1 کے مقابلے میں $diff بچایا ہے۔';
  }

  @override
  String weeklyStoryUp(String diff) {
    return 'ہفتہ 1 سے سکرین کا وقت $diff بڑھ گیا ہے۔';
  }

  @override
  String weeklyStoryImprovementArea(String timeLabel, String worstCat) {
    return 'ابھی بھی کام کر رہے ہیں: $worstCat میں $timeLabel۔';
  }

  @override
  String get weekdayNameMonday => 'پیر';

  @override
  String get weekdayNameTuesday => 'منگل';

  @override
  String get weekdayNameWednesday => 'بدھ';

  @override
  String get weekdayNameThursday => 'جمعرات';

  @override
  String get weekdayNameFriday => 'جمعہ';

  @override
  String get weekdayNameSaturday => 'ہفتہ';

  @override
  String get weekdayNameSunday => 'اتوار';

  @override
  String get weekdayNameUnknown => 'وہ دن';

  @override
  String get browserTitle => 'براؤزر';

  @override
  String get browserWebsiteTracking => 'ویب سائٹ ٹریکنگ';

  @override
  String get browserSubtitle =>
      'اپنی ویب سائٹ کے استعمال کو ٹریک اور منظم کریں';

  @override
  String get browserToday => 'آج';

  @override
  String get browserSites => 'سائٹس';

  @override
  String get browserSevenDayActivity => '7 دن کی سرگرمی';

  @override
  String get browserExtensionSettings => 'ایکسٹینشن کی ترتیبات';

  @override
  String get browserSyncing => 'مطابقت پذیری';

  @override
  String get browserTabOverview => 'جائزہ';

  @override
  String get browserTabWebsites => 'ویب سائٹس';

  @override
  String get browserTabCategories => 'زمرے';

  @override
  String get browserTabLimits => 'حدود';

  @override
  String get browserTabHistory => 'تاریخ';

  @override
  String get browserHistoryTitle => 'ہفتہ وار جائزہ';

  @override
  String get browserHistorySubtitle => 'گزشتہ 7 دنوں میں آپ کا براؤزنگ وقت';

  @override
  String get browserHistoryNoData => 'ابھی تک کوئی براؤزنگ ڈیٹا نہیں';

  @override
  String get browserHistoryAvgPerDay => 'اوسط / دن';

  @override
  String get browserHistoryPeakDay => 'عروج کا دن';

  @override
  String get browserHistoryTotalWeek => 'اس ہفتے کل';

  @override
  String get browserHistoryTopSites => 'اس ہفتے کی اہم سائٹس';

  @override
  String get browserTodayWebTime => 'آج کا ویب وقت';

  @override
  String get browserSitesVisited => 'سائٹس کا دورہ';

  @override
  String get browserPageVisits => 'صفحات کا دورہ';

  @override
  String get browserTopSitesToday => 'آج کی اہم سائٹس';

  @override
  String get browserViewAll => 'سب دیکھیں →';

  @override
  String get browserNoWebActivityTitle => 'آج ابھی تک کوئی ویب سرگرمی نہیں';

  @override
  String get browserNoActivityWebSubtitle =>
      'اپنا وقت ٹریک کرنا شروع کرنے کے لیے ویب براؤز کریں';

  @override
  String get browserNoActivityDesktopSubtitle =>
      'ٹریکنگ شروع کرنے کے لیے براؤزر ایکسٹینشن انسٹال کریں';

  @override
  String get browserNoCategoriesTitle => 'ابھی تک کوئی زمرہ نہیں';

  @override
  String get browserNoCategoriesSubtitle =>
      'ویب سائٹس ٹریک ہونے کے بعد زمرے ظاہر ہوں گے';

  @override
  String get browserByCategory => 'زمرے کے مطابق';

  @override
  String browserVisitCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دورے',
      one: '1 دورہ',
    );
    return '$_temp0';
  }

  @override
  String get browserSearchPlaceholder => 'ویب سائٹ یا ڈومین تلاش کریں…';

  @override
  String get browserFilterAllTracking => 'تمام ٹریکنگ';

  @override
  String get browserFilterTracked => 'ٹریک شدہ';

  @override
  String get browserFilterUntracked => 'غیر ٹریک شدہ';

  @override
  String get browserFilterAllTypes => 'تمام اقسام';

  @override
  String get browserFilterUnproductive => 'غیر پیداواری';

  @override
  String browserWebsiteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ویب سائٹس',
      one: '1 ویب سائٹ',
    );
    return '$_temp0';
  }

  @override
  String get browserColumnDomain => 'ڈومین';

  @override
  String get browserColumnTimeToday => 'آج کا وقت';

  @override
  String get browserColumnVisits => 'دورے';

  @override
  String get browserColumnTracking => 'ٹریکنگ';

  @override
  String get browserNoWebsitesTitle => 'کوئی ویب سائٹ نہیں ملی';

  @override
  String get browserNoWebsitesWebSubtitle =>
      'ویب براؤز کریں — آپ کی سائٹس یہاں ظاہر ہوں گی۔';

  @override
  String get browserNoWebsitesDesktopSubtitle =>
      'اپنے فلٹرز کو ایڈجسٹ کریں یا انتظار کریں\nجب تک ایکسٹینشن کچھ ڈیٹا مطابقت پذیر کرے۔';

  @override
  String get browserTimeDistribution => 'وقت کی تقسیم';

  @override
  String browserSiteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count سائٹس',
      one: '1 سائٹ',
    );
    return '$_temp0';
  }

  @override
  String get browserActiveLimits => 'فعال حدود';

  @override
  String browserActiveLimitsSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ویب سائٹس روزانہ کی حدود کے ساتھ',
      one: '1 ویب سائٹ روزانہ کی حد کے ساتھ',
    );
    return '$_temp0';
  }

  @override
  String get browserNoLimitsTitle => 'کوئی حد مقرر نہیں';

  @override
  String get browserNoLimitsSubtitle => 'نیچے روزانہ کی وقت کی حدود مقرر کریں';

  @override
  String get browserAllWebsites => 'تمام ویب سائٹس';

  @override
  String get browserAllWebsitesSubtitle =>
      'روزانہ کی حد مقرر یا تبدیل کرنے کے لیے کسی سائٹ پر تھپتھپائیں';

  @override
  String get browserAllSitesHaveLimits => 'تمام سائٹس کی حدود ہیں';

  @override
  String browserShowMoreSites(int count, int remaining) {
    return 'مزید $count دکھائیں ($remaining باقی)';
  }

  @override
  String get browserNoWebsitesTrackedTitle =>
      'ابھی تک کوئی ویب سائٹ ٹریک نہیں ہوئی';

  @override
  String get browserNoWebsitesTrackedWebSubtitle =>
      'اپنی سائٹس یہاں دیکھنے کے لیے ویب براؤز کریں';

  @override
  String get browserNoWebsitesTrackedDesktopSubtitle =>
      'شروع کرنے کے لیے ایکسٹینشن انسٹال کریں اور براؤز کریں';

  @override
  String browserDailyLimitDialog(String domain) {
    return 'روزانہ کی حد – $domain';
  }

  @override
  String get browserDailyLimitDialogDesc =>
      'یہ مقرر کریں کہ آپ روزانہ اس سائٹ پر کتنا وقت گزار سکتے ہیں۔';

  @override
  String get browserHours => 'گھنٹے';

  @override
  String get browserRemoveLimit => 'حد ہٹائیں';

  @override
  String browserTimeUsed(String time) {
    return '$time استعمال ہوا';
  }

  @override
  String get browserSetLimit => 'حد مقرر کریں';

  @override
  String get browserExtensionMode => 'ایکسٹینشن موڈ';

  @override
  String get browserDesktopAppUrl => 'ڈیسک ٹاپ ایپ URL';

  @override
  String get browserDesktopAppUrlDesc =>
      'وہ URL جہاں Scolect ڈیسک ٹاپ ایپ اپنا مقامی سرور چلا رہا ہے۔';

  @override
  String get browserAbout => 'کے بارے میں';

  @override
  String get browserAboutExtension => 'ایکسٹینشن';

  @override
  String get browserAboutExtensionValue => 'Scolect – Web Time Tracker';

  @override
  String get browserAboutVersion => 'ورژن';

  @override
  String get browserAboutStorage => 'اسٹوریج';

  @override
  String get browserAboutStorageValue => 'chrome.storage.local';

  @override
  String get browserAboutHistory => 'تاریخ';

  @override
  String get browserAboutHistoryValue => 'آخری 30 دن محفوظ';

  @override
  String get browserConnectedBrowsers => 'منسلک براؤزرز';

  @override
  String get browserConnectedBrowsersDesc =>
      'وہ براؤزرز جنہوں نے اس ڈیسک ٹاپ ایپ کے ساتھ ویب سائٹ ڈیٹا سنک کیا ہے۔ حوالے کے لیے انہیں نام دیں، یا جو اب استعمال نہیں ہوتے انہیں ہٹا دیں۔';

  @override
  String get browserConnectedBrowsersEmpty =>
      'ابھی تک کوئی براؤزر منسلک نہیں ہوا۔';

  @override
  String get browserSourceAllBrowsers => 'تمام براؤزرز';

  @override
  String browserSourceDefaultName(int index) {
    return 'براؤزر $index';
  }

  @override
  String get browserSourceLastSeen => 'آخری بار دیکھا گیا';

  @override
  String browserSourceLastSeenDaysAgo(int days) {
    return '$days دن پہلے';
  }

  @override
  String get browserRenameDialogTitle => 'براؤزر کا نام تبدیل کریں';

  @override
  String get browserSourcePingTooltip => 'براؤزر تلاش کریں / پنگ کریں';

  @override
  String browserSourcePingSent(String name) {
    return '$name کو پنگ بھیج دیا گیا';
  }

  @override
  String get browserSourceRemoveTitle => 'براؤزر ہٹا دیں؟';

  @override
  String browserSourceRemoveConfirm(String name) {
    return 'کیا \"$name\" کو منسلک براؤزرز سے ہٹا دیں؟ اس کی استعمال کی تاریخ محفوظ رہے گی، لیکن دوبارہ سنک کرنے کے لیے اسے دوبارہ منسلک ہونا ہوگا۔';
  }

  @override
  String get browserLimitsScopeTitle => 'ویب سائٹ کی حد کا دائرہ کار';

  @override
  String get browserLimitsScopeSubtitle =>
      'منتخب کریں کہ آیا ویب سائٹ کی حدود اور ٹریکنگ ہر براؤزر پروفائل کے مطابق لاگو ہوں یا تمام براؤزرز پر یکساں طور پر۔';

  @override
  String get browserLimitsScopeScoped => 'ہر براؤزر پروفائل کے لیے (مخصوص)';

  @override
  String get browserLimitsScopeScopedDesc =>
      'حدود صرف اسی مخصوص براؤزر پروفائل پر لاگو ہوتی ہیں جہاں وہ ترتیب دی گئی ہوں۔';

  @override
  String get browserLimitsScopeGlobal => 'عالمی (تمام براؤزرز میں)';

  @override
  String get browserLimitsScopeGlobalDesc =>
      'تمام منسلک براؤزرز پر مجموعی طور پر حدود لاگو ہوتی ہیں۔';

  @override
  String get browserSourceRemoveAction => 'ہٹائیں';

  @override
  String get browserDangerZone => 'خطرے کا علاقہ';

  @override
  String get browserClearDataTitle => 'تمام ویب سائٹ ڈیٹا صاف کریں';

  @override
  String get browserClearDataDesc =>
      'تمام ٹریک شدہ ویب سائٹ کی تاریخ مستقل طور پر حذف کرتا ہے۔ یہ واپس نہیں ہو سکتا۔';

  @override
  String get browserClearDataButton => 'ڈیٹا صاف کریں';

  @override
  String get browserAreYouSure => 'کیا آپ کو یقین ہے؟';

  @override
  String get browserYesDelete => 'ہاں، حذف کریں';

  @override
  String get browserDesktopUrlSaved => 'ڈیسک ٹاپ URL محفوظ ہو گیا';

  @override
  String get browserDataCleared => 'تمام ویب سائٹ ڈیٹا صاف ہو گیا';

  @override
  String get browserTrackingActive => 'ٹریکنگ فعال';

  @override
  String get browserTrackingActiveDesc =>
      'آپ کی براؤزر سرگرمی ٹریک ہو رہی ہے اور\nScolect ڈیسک ٹاپ ایپ کے ساتھ مطابقت پذیر ہو رہی ہے۔';

  @override
  String get browserConnectedToDesktop => 'Scolect ڈیسک ٹاپ سے جڑا ہوا';

  @override
  String get browserDesktopNotReachable => 'Scolect ڈیسک ٹاپ قابل رسائی نہیں';

  @override
  String get browserRefreshSyncStatus => 'مطابقت پذیری کی حالت تازہ کریں';

  @override
  String get browserSwitchToStandalone => 'اسٹینڈ الون موڈ میں جائیں →';

  @override
  String get browserSetupTitle => 'براؤزر ایکسٹینشن جوڑیں';

  @override
  String get browserSetupSubtitle =>
      'مقامی سرور کو فعال کریں تاکہ Scolect براؤزر ایکسٹینشن آپ کی ویب سرگرمی کو ڈیسک ٹاپ ایپلیکیشن سے مطابقت پذیر کر سکے۔';

  @override
  String get browserSetupEnableServer => 'ایکسٹینشن سرور فعال کریں';

  @override
  String browserSetupServerRunning(int port) {
    return 'سرور چل رہا ہے · پورٹ $port';
  }

  @override
  String get browserSetupServerOff => 'سرور غیر فعال';

  @override
  String get browserSetupStep1 => 'اوپر والے ٹوگل سے سرور فعال کریں';

  @override
  String get browserSetupStep2 =>
      'اپنے براؤزر میں Scolect ایکسٹینشن انسٹال کریں';

  @override
  String get browserSetupStep3 => 'اپنا براؤزر کھولیں اور کسی سائٹ پر جائیں';

  @override
  String get browserSetupStep4 => 'ویب سرگرمی یہاں خودبخود ظاہر ہو گی';

  @override
  String get browserSetupHowTo => 'شروع کرنے کا طریقہ';

  @override
  String get browserSetupServerActive => 'سرور فعال';

  @override
  String get browserSetupServerActiveDesc =>
      'آپ کی براؤزر ایکسٹینشن اب جڑ سکتی ہے اور ڈیٹا مطابقت پذیر کر سکتی ہے۔';

  @override
  String get browserSyncedJustNow => 'ابھی ابھی سنک ہوا';

  @override
  String browserSyncedMinutesAgo(int minutes) {
    return '$minutes منٹ پہلے سنک ہوا';
  }

  @override
  String browserSyncedHoursAgo(int hours) {
    return '$hours گھنٹے پہلے سنک ہوا';
  }

  @override
  String get browserNeverSynced => 'ابھی تک سنک نہیں ہوا';

  @override
  String get browserSyncStalled => 'سنک رک گئی ہے — ایکسٹینشن چیک کریں';

  @override
  String get browserServerPort => 'سرور پورٹ';

  @override
  String get browserServerPortDesc =>
      'وہ پورٹ جو مقامی سرور سنتا ہے۔ اگر پورٹ 46000 پہلے سے استعمال میں ہو تو تبدیل کریں۔';

  @override
  String get browserServerPortSaved =>
      'پورٹ اپڈیٹ ہوا — ایکسٹینشن دوبارہ جڑ رہی ہے';

  @override
  String get browserServerPortInvalid =>
      '1024 سے 65535 کے درمیان پورٹ درج کریں';

  @override
  String get browserServerBindFailed =>
      'سرور شروع نہیں ہو سکا — ہو سکتا ہے یہ پورٹ پہلے سے استعمال میں ہو';

  @override
  String get browserDisableServer => 'ایکسٹینشن سرور غیر فعال کریں';

  @override
  String get browserDesktopClearDataTitle => 'براؤزر ڈیٹا حذف کریں';

  @override
  String get browserDesktopClearDataDescription =>
      'براؤزر ایکسٹینشن سے ہم آہنگ کردہ تمام ویب سائٹ استعمال کی تاریخ اور ترتیبات حذف کریں۔ آپ کے نیٹو ایپ ٹریکنگ ڈیٹا پر کوئی اثر نہیں پڑے گا۔';

  @override
  String get browserDesktopClearDataButtonLabel => 'براؤزر ڈیٹا حذف کریں';

  @override
  String get browserDesktopClearDataDialogTitle => 'براؤزر ڈیٹا حذف کریں؟';

  @override
  String get browserDesktopClearDataDialogContent =>
      'اس سے براؤزر ایکسٹینشن سے ہم آہنگ کردہ تمام ویب سائٹ استعمال کی تاریخ اور سائٹ کی ترتیبات مستقل طور پر حذف ہو جائیں گی۔ آپ کے نیٹو ایپ ٹریکنگ ڈیٹا پر کوئی اثر نہیں پڑے گا۔ آپ اس ڈیٹا کو بحال نہیں کر سکیں گے۔ کیا آپ آگے بڑھنا چاہتے ہیں؟';

  @override
  String get browserEditSiteName => 'ڈسپلے نام ترمیم کریں';

  @override
  String get browserSiteNameHint => 'ڈسپلے نام (مثلاً YouTube)';

  @override
  String get browserNoDataYet => 'ابھی کوئی ڈیٹا نہیں ہے';

  @override
  String get browserNoProductiveSites => 'کوئی مفید سائٹس ریکارڈ نہیں ہوئیں';

  @override
  String get browserDays => 'دن';

  @override
  String browserProductivePercent(int percent) {
    return '$percent% مفید';
  }

  @override
  String browserLimitsBadge(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count حدود',
      one: '1 حد',
    );
    return '$_temp0';
  }

  @override
  String get browserTopFocus => 'اہم فوکس';

  @override
  String get browserLimitsHealth => 'حدود کی حالت';

  @override
  String get browserAllRespected => 'سب حدود میں ہیں';

  @override
  String browserLimitsExceeded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count حدود سے زیادہ',
      one: '1 حد سے زیادہ',
    );
    return '$_temp0';
  }

  @override
  String browserLimitsActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count حدود فعال',
      one: '1 حد فعال',
    );
    return '$_temp0';
  }

  @override
  String get browserCategoryShare => 'کیٹیگری کا حصہ';

  @override
  String get browserProductiveTime => 'مفید وقت';

  @override
  String get browserColumnDailyLimit => 'روزانہ کی حد';

  @override
  String get browserDistracting => 'توجہ ہٹانے والا';

  @override
  String get browserClassification => 'درجہ بندی';

  @override
  String get browserPageSessions => 'صفحہ سیشنز';

  @override
  String get browserTotalTimeToday => 'آج کا کل وقت';

  @override
  String get browserOpenInBrowser => 'براؤزر میں کھولیں';

  @override
  String get browserEditDailyLimit => 'حد تبدیل کریں';

  @override
  String get browserSetDailyLimit => 'روزانہ کی حد مقرر کریں';

  @override
  String get browserRecommendedLimits => 'تجویز کردہ حدود';

  @override
  String get browserRecommendedLimitsDesc =>
      'بغیر حد والی ان سائٹس پر آج زیادہ استعمال دیکھا گیا';

  @override
  String get browserSetOneHourLimit => '1 گھنٹے کی حد لگائیں';

  @override
  String get browserCustom => 'اپنی مرضی';

  @override
  String get browserPeriodTotal => 'مدت کا کل وقت';

  @override
  String get browserActiveDays => 'فعال دن';

  @override
  String get browserDayInspector => 'دن کی تفصیل';

  @override
  String get browserDayInspectorPrompt =>
      'اس دن کی سب سے زیادہ دیکھی جانے والی سائٹس دیکھنے کے لیے چارٹ پر کلک کریں۔';

  @override
  String browserVsAverage(String percent) {
    return '$percent% بمقابلہ اوسط';
  }

  @override
  String browserTopSitesOnDate(String date) {
    return '$date پر سرفہرست سائٹس';
  }

  @override
  String get browserLast7Days => '7 دن';

  @override
  String get browserLast14Days => '14 دن';

  @override
  String get browserLast30Days => '30 دن';

  @override
  String get browserLimitsExtensionInfo =>
      'براؤزر کی حدود کروم ایکسٹینشن کے ذریعے نافذ کی جاتی ہیں';

  @override
  String get browserLimitsExtensionInfoDesc =>
      'روزانہ کی حد مکمل ہونے پر، ایکسٹینشن براؤزر میں خودکار طور پر اس ڈومین تک رسائی روک دیتی ہے۔';

  @override
  String browserSevenDayTotalSummary(String time, int visits) {
    return '7 دن کا کل: $time · $visits وزٹس';
  }

  @override
  String get browserAllSitesHaveLimitsSubtitle =>
      'تمام ٹریک شدہ ویب سائٹس پر فی الحال فعال حدود مقرر ہیں۔';

  @override
  String get browserActiveLimitsHealthSafe =>
      'تمام حدود فی الحال محفوظ دائرے میں ہیں۔';

  @override
  String browserActiveLimitsHealthWarning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ویب سائٹس نے روزانہ کی حد پار کر لی ہے!',
      one: '1 ویب سائٹ نے روزانہ کی حد پار کر لی ہے!',
    );
    return '$_temp0';
  }

  @override
  String browserShareOfWeb(int percent) {
    return 'ویب کا $percent%';
  }

  @override
  String get browserLimitEnforced => 'حد نافذ ہے';

  @override
  String get browserClickToSetLimitPrompt => 'حد مقرر کرنے کے لیے کلک کریں';

  @override
  String get webExportDataDescription =>
      'تمام ایکسٹینشن ڈیٹا کو JSON بیک اپ فائل کے طور پر ڈاؤن لوڈ کریں';

  @override
  String get webImportDataDescription =>
      'پہلے سے ایکسپورٹ شدہ JSON فائل سے ایکسٹینشن ڈیٹا بحال کریں';

  @override
  String get webExportSuccessTitle => 'ایکسپورٹ کامیاب رہا';

  @override
  String get webExportSuccessMessage =>
      'آپ کا ڈیٹا JSON فائل کے طور پر ڈاؤن لوڈ ہو گیا ہے۔';

  @override
  String get webImportSuccessTitle => 'امپورٹ کامیاب رہا';

  @override
  String webImportSuccessMessage(int count) {
    return '$count اسٹوریج کیز بحال ہو گئیں۔';
  }

  @override
  String get webImportConfirmTitle => 'بیک اپ سے بحال کریں؟';

  @override
  String get webImportConfirmMessage =>
      'یہ آپ کے موجودہ ایکسٹینشن ڈیٹا کو بیک اپ فائل کے مواد سے تبدیل کر دے گا۔ بحال کی گئی کیز کا موجودہ ڈیٹا تبدیل ہو جائے گا۔';

  @override
  String get webImportConfirmButton => 'بحال کریں';

  @override
  String get blockOverlayBadge => 'Scolect اسکرین ٹائم';

  @override
  String get blockOverlayTitle => 'روزانہ کی حد پوری ہو گئی';

  @override
  String get blockOverlayTimeSpent => 'استعمال شدہ وقت';

  @override
  String get blockOverlayDailyLimit => 'روزانہ کی حد';

  @override
  String get blockOverlayVisitsToday => 'آج کے وزٹ';

  @override
  String get blockOverlayResetsIn => 'ری سیٹ ہوگا';

  @override
  String get blockOverlayGoBack => 'واپس جائیں';

  @override
  String get blockOverlayOpenDashboard => 'ڈیش بورڈ کھولیں';

  @override
  String get blockOverlayUnblockToday => 'آج کے لیے بلاک ہٹائیں';

  @override
  String blockOverlayUnblockConfirmLabel(String siteName) {
    return 'آج کے باقی وقت کے لیے $siteName ٹائپ کریں:';
  }

  @override
  String get blockOverlayUnblockButton => 'بلاک ہٹائیں';

  @override
  String get blockOverlayFooter => 'Scolect · اسکرین ٹائم ٹریکر';

  @override
  String get markAsPrivate => 'نجی';

  @override
  String get privateModeUnlockTitle => 'پرائیویٹ موڈ ان لاک کریں';

  @override
  String get privateModePasswordPlaceholder => 'پاس ورڈ';

  @override
  String get privateModeConfirmPasswordPlaceholder => 'پاس ورڈ کی تصدیق کریں';

  @override
  String get privateModeIncorrectPassword => 'غلط پاس ورڈ';

  @override
  String get privateModeUnlockAction => 'ان لاک کریں';

  @override
  String get privateModeShowAction => 'نجی آئٹمز دکھائیں';

  @override
  String get privateModeHideAction => 'نجی آئٹمز چھپائیں';

  @override
  String get privateModeLockHint => 'ابھی لاک کرنے کے لیے دایاں کلک کریں';

  @override
  String get privateModeShowOnlyDescription =>
      'اپنے روزمرہ کے منظر کے بجائے صرف نجی نشان زد ایپس اور ویب سائٹس دکھائیں۔ ٹائٹل بار سے بھی دستیاب ہے۔';

  @override
  String get privateModeSectionTitle => 'پرائیویٹ موڈ';

  @override
  String get privateModeSetPasswordTitle => 'پاس ورڈ سیٹ کریں';

  @override
  String get privateModeChangePasswordTitle => 'پاس ورڈ تبدیل کریں';

  @override
  String get privateModePasswordDescription =>
      'ان لاک ہونے تک نجی نشان زد ایپس اور ویب سائٹس کو چھپانے کے لیے پاس ورڈ سیٹ کریں۔';

  @override
  String get privateModeSetPasswordAction => 'پاس ورڈ سیٹ کریں';

  @override
  String get privateModeChangePasswordAction => 'پاس ورڈ تبدیل کریں';

  @override
  String get privateModePasswordEmpty => 'پاس ورڈ خالی نہیں ہو سکتا';

  @override
  String get privateModePasswordMismatch => 'پاس ورڈ مماثل نہیں ہیں';

  @override
  String get privateModeIncludeInTotalsTitle =>
      'کل اعدادوشمار میں نجی آئٹمز شامل کریں';

  @override
  String get privateModeIncludeInTotalsDescription =>
      'آن ہونے پر، نجی ایپس اور ویب سائٹس چھپی ہونے کے باوجود آپ کے یومیہ ٹوٹل میں شمار ہوں گی۔';

  @override
  String get privateModeSessionTimeoutTitle => 'خودکار لاک برائے';

  @override
  String get privateModeSessionTimeoutDescription =>
      'پرائیویٹ موڈ اتنے منٹوں کے بعد خود بخود دوبارہ لاک ہو جاتا ہے۔';

  @override
  String get privateModeResetPasswordTitle => 'پاس ورڈ ری سیٹ کریں';

  @override
  String get privateModeResetPasswordDescription =>
      'یہ آپ کا پرائیویٹ موڈ پاس ورڈ صاف کر دیتا ہے۔ پہلے سے نجی نشان زد آئٹمز نیا پاس ورڈ سیٹ کرنے تک نجی رہیں گے — پاس ورڈ کی بازیابی ممکن نہیں ہے۔';

  @override
  String get privateModeResetPasswordAction => 'پاس ورڈ ری سیٹ کریں';

  @override
  String get privateModeForgotPassword => 'پاس ورڈ بھول گئے؟';

  @override
  String get privateModeRecoveryTitle => 'نجی موڈ بحال کریں';

  @override
  String get privateModeRecoveryTabBackupCode => 'بیک اپ کوڈ';

  @override
  String get privateModeRecoveryTabSecurityQuestion => 'سیکیورٹی سوال';

  @override
  String get privateModeBackupCodePlaceholder => 'XXXX-XXXX-XXXX-XXXX';

  @override
  String get privateModeSecurityAnswerPlaceholder => 'آپ کا جواب';

  @override
  String get privateModeRecoveryIncorrect =>
      'یہ مماثل نہیں ہے۔ براہ کرم دوبارہ کوشش کریں۔';

  @override
  String get privateModeRecoverySuccessTitle => 'شناخت کی توثیق ہو گئی';

  @override
  String get privateModeRecoverySuccessDescription =>
      'آپ کا پرانا پاس ورڈ صاف کر دیا گیا ہے۔ جاری رکھنے کے لیے نیا پاس ورڈ سیٹ کریں — آپ کو نیا بیک اپ کوڈ اور سیکیورٹی سوال بھی ملے گا۔';

  @override
  String get privateModeSetupRecoveryTitle => 'بحالی سیٹ اپ کریں';

  @override
  String get privateModeBackupCodeGeneratedTitle => 'آپ کا بیک اپ کوڈ';

  @override
  String get privateModeBackupCodeWarning =>
      'اس کوڈ کو کسی محفوظ جگہ پر محفوظ کریں۔ یہ صرف ایک بار دکھایا جائے گا، اور اگر آپ اپنا پاس ورڈ بھول جائیں تو آپ کو اس کی ضرورت ہوگی۔';

  @override
  String get privateModeCopyBackupCode => 'کاپی کریں';

  @override
  String get privateModeBackupCodeCopied => 'بیک اپ کوڈ کاپی ہو گیا';

  @override
  String get privateModeDownloadBackupCode => 'ڈاؤن لوڈ کریں';

  @override
  String get privateModeSecurityQuestionLabel => 'سیکیورٹی سوال';

  @override
  String get privateModeSecurityAnswerLabel => 'آپ کا جواب';

  @override
  String get privateModeSecurityQuestionCustomOption => 'اپنا سوال خود لکھیں…';

  @override
  String get privateModeChooseSecurityQuestion => 'سیکیورٹی سوال منتخب کریں';

  @override
  String get privateModeSecurityAnswerEmpty => 'جواب خالی نہیں ہو سکتا';

  @override
  String get privateModeIveSavedThis => 'میں نے یہ بیک اپ کوڈ محفوظ کر لیا ہے';

  @override
  String get privateModeRecoveryOptionsTitle => 'بحالی کے اختیارات';

  @override
  String get privateModeRecoveryOptionsDescription =>
      'اپنا پاس ورڈ تبدیل کیے بغیر اپنا بیک اپ کوڈ اور سیکیورٹی سوال دوبارہ تیار کریں۔';

  @override
  String get privateModeRegenerateRecoveryAction => 'دوبارہ تیار کریں';

  @override
  String get privateModeQuestionPetName =>
      'آپ کے پہلے پالتو جانور کا نام کیا تھا؟';

  @override
  String get privateModeQuestionBirthCity => 'آپ کس شہر میں پیدا ہوئے تھے؟';

  @override
  String get privateModeQuestionFirstSchool =>
      'آپ کے پہلے اسکول کا نام کیا تھا؟';

  @override
  String get privateModeQuestionMotherMaidenName =>
      'آپ کی والدہ کا شادی سے پہلے کا نام کیا ہے؟';

  @override
  String get privateModeQuestionFavoriteBook => 'آپ کی پسندیدہ کتاب کون سی ہے؟';

  @override
  String get privateModeNotSetUpDescription =>
      'حساس ایپس اور ویب سائٹس کو اپنے روزمرہ کے منظر سے دور رکھنے کے لیے ترتیبات میں نجی موڈ سیٹ اپ کریں۔';

  @override
  String get privateModeGoToSettingsAction => 'ترتیبات پر جائیں';

  @override
  String get privateModeLockedDescription =>
      'اپنی نجی ایپس اور ویب سائٹس دیکھنے کے لیے انلاک کریں۔';

  @override
  String get privateModeUnlockedDescription =>
      'وہ ایپس اور ویب سائٹس جنہیں آپ نے نجی نشان زد کیا ہے۔';

  @override
  String get privateModeNoItemsDescription =>
      'ابھی تک کسی نجی ایپ یا ویب سائٹ کا پتہ نہیں چلا ہے۔ اسے یہاں دیکھنے کے لیے اس کی تفصیلات سے آئٹم کو نجی کے طور پر نشان زد کریں۔';

  @override
  String get privateModeItemsCount => 'نجی آئٹمز';

  @override
  String get permissionBannerNotificationsDisabled => 'اطلاعات غیر فعال ہیں';

  @override
  String get permissionBannerSystemDesc =>
      'فوکس سیشن الرٹس حاصل کرنے کے لیے سسٹم کی ترتیبات میں اطلاعات کو فعال کریں۔';

  @override
  String get permissionBannerOpenSystemSettings => 'سسٹم کی ترتیبات کھولیں';

  @override
  String get permissionBannerAppDesc =>
      'فوکس سیشن الرٹس حاصل کرنے کے لیے ایپ کی ترتیبات میں اطلاعات کو فعال کریں۔';

  @override
  String get permissionBannerFocusDisabled => 'فوکس اطلاعات غیر فعال ہیں';

  @override
  String get permissionBannerFocusDesc =>
      'سیشن الرٹس حاصل کرنے کے لیے ترتیبات میں فوکس موڈ کی اطلاعات کو فعال کریں۔';

  @override
  String get topWebsites => 'اہم ویب سائٹس';

  @override
  String get noWebsitesTrackedYet => 'ابھی تک کسی ویب سائٹ کا پتہ نہیں چلا ہے';

  @override
  String get browserDetailBlockedTooltip =>
      'روزانہ کی حد ختم ہو گئی – سائٹ بلاک ہے';

  @override
  String get browserDetailTimeToday => 'آج کا وقت';

  @override
  String get browserDetailVisitsToday => 'آج کے دورے';

  @override
  String get browserDetailDailyLimit => 'روزانہ کی حد';

  @override
  String get browserChartLegendTime => 'وقت';

  @override
  String get browserChartLegendVisits => 'دورے';

  @override
  String get blockingBehaviorTitle => 'بلاک کرنے کا رویہ';

  @override
  String get blockingBehaviorNotificationOnlyTitle => 'صرف اطلاع';

  @override
  String get blockingBehaviorNotificationOnlySubtitle =>
      'حد ختم ہونے پر آپ کو الرٹ کریں، کوئی اور کارروائی نہیں۔';

  @override
  String get blockingBehaviorSoftBlockTitle => 'نرم بلاک';

  @override
  String get blockingBehaviorSoftBlockSubtitle =>
      'ایپ کو کم سے کم کرنے، چھوڑنے، اسنوز کرنے، یا ان بلاک کرنے کے اختیارات کے ساتھ Scolect کو سامنے لائیں۔';

  @override
  String get blockingBehaviorHardBlockTitle => 'سخت بلاک';

  @override
  String get blockingBehaviorHardBlockSubtitle =>
      'نرم بلاک کی طرح، اور ایپ کو فوری طور پر آپ کی اسکرین سے بھی چھپا دیتا ہے۔';

  @override
  String get blockingBehaviorNudgeNote =>
      'نوٹ: بلاک کرنا ایک یاد دہانی ہے، تالا نہیں۔ آپ پھر بھی ڈوک یا ٹاسک بار سے ایپ کو دوبارہ کھول سکتے ہیں۔';

  @override
  String get aboutUpdateChecking => 'چیک کیا جا رہا ہے...';

  @override
  String get aboutUpdateCheckButton => 'اپ ڈیٹس چیک کریں';

  @override
  String get aboutUpdateCheckingProgress => 'اپ ڈیٹس تلاش کی جا رہی ہیں...';

  @override
  String get aboutUpdateUpToDate => 'آپ کا ورژن اپ ٹو ڈیٹ ہے';

  @override
  String get aboutUpdateFailed => 'اپ ڈیٹس چیک نہیں کی جا سکیں';

  @override
  String get aboutUpdateRetryPrompt =>
      'دوبارہ کوشش کرنے کے لیے \"اپ ڈیٹس چیک کریں\" دبائیں';

  @override
  String get aboutUpdateScheduled => 'اپ ڈیٹ چیک شیڈول ہو گئی';

  @override
  String get updatePromptTitle => 'اپ ڈیٹ دستیاب ہے';

  @override
  String updatePromptVersion(String version) {
    return 'Scolect $version انسٹال کے لیے تیار ہے۔';
  }

  @override
  String get updatePromptWhatsNew => 'نیا کیا ہے';

  @override
  String get updatePromptUpdateNow => 'ابھی اپ ڈیٹ کریں';

  @override
  String get updatePromptLater => 'بعد میں';

  @override
  String get updatePromptDontShowAgain => 'اگلی اپ ڈیٹ تک دوبارہ نہ دکھائیں';

  @override
  String get aboutOpenSettingsFailed => 'سسٹم کی ترتیبات کھولنے میں ناکام';

  @override
  String get onboardingWelcomeTitle => 'Scolect میں خوش آمدید';

  @override
  String get onboardingWelcomeDesc =>
      'اپنے وقت پر قابو پائیں۔ Scolect پس منظر میں خاموشی سے کام کرتا ہے — ہر ایپ، ہر سیشن اور ہر منٹ کو ٹریک کرتا ہے۔';

  @override
  String get onboardingEveryAppTitle => 'ہر ایپ، خودکار طور پر';

  @override
  String get onboardingEveryAppDesc =>
      'Scolect فعال ایپ کی نگرانی کرتا ہے اور خاموشی سے ریکارڈ کرتا ہے کہ آپ ہر ایک پر کتنا وقت گزارتے ہیں — ٹائمر شروع کرنے کی کوئی ضرورت نہیں۔';

  @override
  String get onboardingSeeTimeTitle => 'دیکھیں آپ کا وقت کہاں جاتا ہے';

  @override
  String get onboardingSeeTimeDesc =>
      'خوبصورت روزانہ اور ہفتہ وار رپورٹس آپ کے سب سے زیادہ استعمال ہونے والے ایپس، کل اسکرین ٹائم اور رجحانات ایک نظر میں دکھاتی ہیں۔';

  @override
  String get onboardingSmartLimitsTitle => 'اسمارٹ حدود اور الرٹس';

  @override
  String get onboardingSmartLimitsDesc =>
      'ہر ایپ کے لیے یا کل اسکرین ٹائم کے لیے روزانہ کی وقت کی حد مقرر کریں۔ اپنی حدود تک پہنچنے سے پہلے اطلاع حاصل کریں۔';

  @override
  String get onboardingDeepFocusTitle => 'گہرے فوکس کا موڈ';

  @override
  String get onboardingDeepFocusDesc =>
      'پومودورو سیشنز کے دوران توجہ بھٹکانے والی ایپس کو بلاک کریں۔ اختیاری ماحول کی آوازوں کے ساتھ کسٹم کام اور وقفے کے وقفے آپ کو پرعزم رکھتے ہیں۔';

  @override
  String get onboardingTrackBrowserTitle => 'براؤزر کا وقت بھی ٹریک کریں';

  @override
  String get onboardingTrackBrowserDesc =>
      'ویب سائٹس پر گزارے گئے وقت کو ریکارڈ کرنے کے لیے مفت براؤزر ایکسٹینشن انسٹال کریں۔ ایک ہی ڈیش بورڈ میں مکمل تصویر۔';

  @override
  String get onboardingAllSetTitle => 'آپ بالکل تیار ہیں';

  @override
  String get onboardingAllSetDesc =>
      'Scolect ٹریک کرنے کے لیے تیار ہے۔ آپ کا ڈیٹا مکمل طور پر ڈیوائس پر رہتا ہے — مکمل طور پر نجی، کبھی کہیں اپ لوڈ نہیں ہوتا۔';

  @override
  String get onboardingGetStarted => 'شروع کریں';

  @override
  String get onboardingNext => 'اگلا';

  @override
  String get onboardingGoToDashboard => 'ڈیش بورڈ پر جائیں';

  @override
  String get onboardingWorksInBrowserTitle =>
      'براہ راست آپ کے براؤزر میں کام کرتا ہے';

  @override
  String get onboardingWorksInBrowserDesc =>
      'براؤز کرتے وقت خودکار طور پر ویب سرگرمی کو ٹریک کریں۔ شروع کرنے کے لیے کسی ڈیسک ٹاپ ایپ کی ضرورت نہیں۔';

  @override
  String get onboardingUsageRightHereTitle => 'آپ کا استعمال، بالکل یہاں';

  @override
  String get onboardingUsageRightHereDesc =>
      'صاف اور آسان چارٹس میں ہر ویب سائٹ پر گزارے گئے وقت کی تفصیلی روزانہ اور ہفتہ وار رپورٹس دیکھیں۔';

  @override
  String get onboardingSyncWithDesktopTitle => 'ڈیسک ٹاپ ایپ کے ساتھ سنک کریں';

  @override
  String get onboardingSyncWithDesktopDesc =>
      'مقامی ایپ اور ویب سائٹ کے مشترکہ تجزیات کے لیے Scolect ڈیسک ٹاپ ایپ کے ساتھ آسانی سے جڑیں۔';

  @override
  String get onboarding100PrivateTitle => '100% نجی';

  @override
  String get onboarding100PrivateDesc =>
      'تمام ٹریکنگ ڈیٹا مقامی طور پر آپ کے براؤزر اور مشین پر محفوظ ہوتا ہے۔ کلاؤڈ پر کچھ بھی نہیں بھیجا جاتا ہے۔';

  @override
  String get onboardingBack => 'پیچھے';

  @override
  String get onboardingSkip => 'چھوڑیں';

  @override
  String get extAccessSectionTitle => 'براؤزر ایکسٹینشن تک رسائی';

  @override
  String get extAccessRequireTitle => 'براؤزرز کے لیے منظوری لازمی قرار دیں';

  @override
  String get extAccessRequireDescription =>
      'اختیاری۔ فعال ہونے پر، مطابقت پذیری (sync) سے پہلے ہر براؤزر ایکسٹینشن کی یہاں منظوری ہونی چاہیے، تاکہ اس کمپیوٹر پر موجود دیگر پروگرام Scolect کو ڈیٹا نہ بھیج سکیں۔ پرانے ایکسٹینشن ورژنز کی منظوری نہیں دی جا سکتی اور اپ ڈیٹ ہونے تک ان کی مطابقت پذیری رک جائے گی۔';

  @override
  String get extAccessPendingTitle => 'منظوری کے منتظر';

  @override
  String get extAccessPendingDescription =>
      'ان براؤزرز نے Scolect کے ساتھ مطابقت پذیری کی درخواست کی ہے۔';

  @override
  String get extAccessApprovedTitle => 'منظور شدہ براؤزرز';

  @override
  String get extAccessNoneApproved =>
      'ابھی تک کوئی براؤزر منظور نہیں ہوا۔ ایکسٹینشن کھولیں اور یہ یہاں ظاہر ہو جائے گا۔';

  @override
  String get extAccessApprove => 'منظور کریں';

  @override
  String get extAccessDeny => 'مسترد کریں';

  @override
  String get extAccessRevoke => 'واپس لیں';

  @override
  String get extAccessUnknownBrowser => 'نامعلوم براؤزر';

  @override
  String get extAccessAllowDeniedAgain =>
      'مسترد شدہ براؤزرز کو دوبارہ پوچھنے کی اجازت دیں';

  @override
  String extAccessBlockedNotice(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'لانچ کے بعد سے $count غیر مجاز مطابقت پذیری کی کوششیں بلاک کی گئیں',
    );
    return '$_temp0';
  }

  @override
  String get extAccessBannerTitle =>
      'ایک براؤزر Scolect کے ساتھ مطابقت پذیری چاہتا ہے';

  @override
  String extAccessBannerBody(String name) {
    return '$name آپ کی منظوری کا منتظر ہے۔';
  }

  @override
  String get pfTitle => 'پرائیویسی فلٹرز';

  @override
  String get pfDescription =>
      'منتخب ایپس اور ویب سائٹس کو اپنے ٹریک کردہ ڈیٹا سے باہر رکھیں۔ قواعد ریگولر ایکسپریشنز ہیں جو ایپ کے ناموں اور ویب سائٹ ڈومینز سے ملائے جاتے ہیں۔ پہلے سے ریکارڈ شدہ ہسٹری تبدیل نہیں ہوتی۔';

  @override
  String get pfAddRule => 'قاعدہ شامل کریں';

  @override
  String get pfEditRule => 'قاعدہ میں ترمیم کریں';

  @override
  String get pfNoRules => 'ابھی تک کوئی قواعد نہیں۔';

  @override
  String get pfPatternLabel => 'پیٹرن (ریگولر ایکسپریشن)';

  @override
  String get pfPatternHint => 'مثال کے طور پر bank|vault';

  @override
  String get pfAppliesTo => 'لاگو ہوتا ہے بر';

  @override
  String get pfTargetApps => 'ایپس';

  @override
  String get pfTargetWebsites => 'ویب سائٹس';

  @override
  String get pfTargetBoth => 'ایپس اور ویب سائٹس';

  @override
  String get pfActionLabel => 'کارروائی';

  @override
  String get pfActionExclude => 'ٹریک نہ کریں';

  @override
  String get pfActionRedact => 'دوسرے نام سے ٹریک کریں';

  @override
  String get pfReplacementLabel => 'اس کی جگہ ریکارڈ کرنے کے لیے نام';

  @override
  String get pfReplacementHint => 'پوشیدہ';

  @override
  String get pfErrorEmpty => 'ایک پیٹرن درج کریں۔';

  @override
  String get pfErrorInvalid => 'یہ ایک درست ریگولر ایکسپریشن نہیں ہے۔';

  @override
  String get pfErrorTooLong => 'پیٹرن بہت طویل ہے (زیادہ سے زیادہ 200 حروف)۔';

  @override
  String get pfRuleSummaryExclude => 'ٹریک نہیں کیا گیا';

  @override
  String pfRuleSummaryRedact(String name) {
    return '\"$name\" کے طور پر ریکارڈ کیا گیا';
  }

  @override
  String get crTitle => 'زمرے کے قواعد';

  @override
  String get crDescription =>
      'ایپس کو خودکار طریقے سے زمروں میں ترتیب دیں۔ پہلا مماثل قاعدہ ترجیح پاتا ہے اور پہلے سے موجود فہرست پر غالب آتا ہے۔ پیٹرنز ایپ کے نام سے ملائے جانے والے ریگولر ایکسپریشنز ہیں۔';

  @override
  String get crCategoryLabel => 'زمرہ';

  @override
  String get crCategoryHint => 'ایک منتخب کریں یا اپنا درج کریں';

  @override
  String get crErrorCategory => 'ایک زمرہ منتخب کریں۔';

  @override
  String get crApplyExisting => 'موجودہ ایپس پر لاگو کریں';

  @override
  String crApplyResult(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ایپس دوبارہ زمرہ بند کی گئیں',
      zero: 'کسی ایپ میں تبدیلی کی ضرورت نہیں پڑی',
    );
    return '$_temp0';
  }

  @override
  String get crMoveUp => 'اوپر لے جائیں';

  @override
  String get crMoveDown => 'نیچے لے جائیں';

  @override
  String get crHintTitle => 'آپ کا بہت سا وقت غیر زمرہ بند ہے';

  @override
  String crHintBody(int percent, String apps) {
    return 'گزشتہ 7 دنوں کا $percent% وقت بغیر زمرے کی ایپس میں گزرا ہے، زیادہ تر $apps۔ زمرے کا قاعدہ انہیں آپ کے لیے ترتیب دے سکتا ہے۔';
  }

  @override
  String get crHintAction => 'قاعدہ شامل کریں';

  @override
  String get crHintDismiss => 'مسترد کریں';

  @override
  String get wtSectionTitle => 'ونڈو کے عنوانات';

  @override
  String get wtToggleTitle => 'ونڈو کے عنوانات ریکارڈ کریں';

  @override
  String get wtToggleDescription =>
      'یاد رکھیں کہ آپ کن ونڈوز میں وقت گزارتے ہیں، جیسے دستاویز یا صفحہ کا عنوان، جس کا تقریباً فی منٹ ایک بار جائزہ لیا جاتا ہے۔ عنوانات اسی ڈیوائس پر رہتے ہیں، آپ کے پرائیویسی فلٹرز کی پیروی کرتے ہیں، اور فی ایپ روزانہ صرف 15 طویل ترین عنوانات رکھے جاتے ہیں۔ پہلے سے بند ہے۔';

  @override
  String get wtClearTitle => 'محفوظ شدہ عنوانات حذف کریں';

  @override
  String get wtClearDescription =>
      'ہر ریکارڈ شدہ ونڈو کا عنوان حذف کر دیتا ہے۔ آپ کے استعمال کے کل اوقات متاثر نہیں ہوتے۔';

  @override
  String get wtClearAction => 'عنوانات حذف کریں';

  @override
  String wtCleared(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ریکارڈز سے عنوانات حذف کر دیے گئے',
      zero: 'کوئی محفوظ شدہ عنوانات نہیں ملے',
    );
    return '$_temp0';
  }

  @override
  String get wtTopWindows => 'اہم ونڈوز (گزشتہ 7 دن)';

  @override
  String get wtOther => 'دیگر ونڈوز';

  @override
  String get insTitle => 'بصیرت';

  @override
  String get insTrendsTitle => 'اس ہفتے بمقابلہ پچھلا ہفتہ';

  @override
  String get insThisWeek => 'اس ہفتے';

  @override
  String get insLastWeek => 'پچھلا ہفتہ';

  @override
  String get insByCategory => 'زمرے کے لحاظ سے';

  @override
  String get insBiggestChanges => 'سب سے بڑی تبدیلیاں';

  @override
  String get insNoData => 'ابھی تک کافی ڈیٹا دستیاب نہیں۔';

  @override
  String get insHeatmapTitle => 'روزانہ کی سرگرمی، گزشتہ 26 ہفتے';

  @override
  String insHeatmapTip(String date, String time) {
    return '$date: $time';
  }

  @override
  String get insLess => 'کم';

  @override
  String get insMore => 'زیادہ';

  @override
  String insLastWeekValue(String time) {
    return 'پچھلا: $time';
  }

  @override
  String get insConsistency => 'تسلسل';

  @override
  String insDaysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دن',
      one: '1 دن',
    );
    return '$_temp0';
  }

  @override
  String insAvgPerActiveDay(String time) {
    return 'اوسط $time / فعال دن';
  }

  @override
  String get insSelectedDay => 'منتخب دن';

  @override
  String insAppsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ایپس',
      one: '1 ایپ',
    );
    return '$_temp0';
  }

  @override
  String get insIdle => 'غیر فعال';

  @override
  String get insLive => 'لائیو';

  @override
  String insTodayValue(String time) {
    return 'آج: $time';
  }

  @override
  String insActiveDaysSummary(int days, String time) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days فعال دن',
      one: '1 فعال دن',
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
      other: '$count مماثل ونڈوز',
      one: '1 مماثل ونڈو',
    );
    return '$_temp0';
  }

  @override
  String insShowingFirst(int shown, int total) {
    return '$total میں سے پہلے $shown دکھائے جا رہے ہیں';
  }

  @override
  String get insHighlightsTitle => 'اہم جھلکیاں';

  @override
  String insHlWeekUp(int pct) {
    return 'اسکرین ٹائم پچھلے ہفتے سے $pct% زیادہ ہے';
  }

  @override
  String insHlWeekDown(int pct) {
    return 'اسکرین ٹائم پچھلے ہفتے سے $pct% کم ہے';
  }

  @override
  String insHlDriver(String app, String delta) {
    return '$app سب سے زیادہ تبدیلی کی وجہ بنی ($delta)';
  }

  @override
  String insHlStreakGoal(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'روزانہ حد کے اندر مسلسل $count دن',
      one: 'روزانہ حد کے اندر مسلسل 1 دن',
    );
    return '$_temp0';
  }

  @override
  String insHlStreakActive(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'سرگرمی کے ساتھ مسلسل $count دن',
      one: 'سرگرمی کے ساتھ مسلسل 1 دن',
    );
    return '$_temp0';
  }

  @override
  String insHlPeak(String hour) {
    return 'آپ $hour بجے کے قریب سب سے زیادہ فعال ہوتے ہیں';
  }

  @override
  String insHlWeekday(String weekday) {
    return '$weekday آپ کا سب سے مصروف دن ہے';
  }

  @override
  String insHlFocus(int pct) {
    return 'اس ہفتے آپ کا $pct% وقت پیداواری ایپس میں گزرا';
  }

  @override
  String insHlLate(String time) {
    return 'اس ہفتے آپ نے رات گئے $time گزارے';
  }

  @override
  String get insPatternTitle => 'فعال اوقات کی ترتیب';

  @override
  String get insPeakHour => 'عروج کا گھنٹہ';

  @override
  String get insBusiestWeekday => 'سب سے مصروف دن';

  @override
  String insAvgPerDay(String time) {
    return 'اوسط $time روزانہ';
  }

  @override
  String get insRecordsTitle => 'تسلسل اور ریکارڈز';

  @override
  String get insCurrentStreak => 'موجودہ تسلسل';

  @override
  String get insLongestStreak => 'طویل ترین تسلسل';

  @override
  String get insBusiestDay => 'سب سے مصروف دن';

  @override
  String get insLightestDay => 'سب سے کم استعمال کا دن';

  @override
  String get insBusiestWeek => 'سب سے مصروف ہفتہ';

  @override
  String insStreakGoalNote(String time) {
    return 'آپ کی روزانہ $time حد کے اندر دنوں کا شمار۔';
  }

  @override
  String get insStreakActiveNote =>
      'سرگرمی والے دنوں کا شمار۔ ہدف کے تحت شمار کے لیے انتباہات اور حدود میں مجموعی حد کو آن کریں۔';

  @override
  String insGoalProgress(int hit, int total) {
    return 'پچھلے ہفتے $total میں سے $hit دن حد کے اندر رہے';
  }

  @override
  String get insFocusTitle => 'فوکس بمقابلہ دیگر';

  @override
  String get insProductive => 'پیداواری';

  @override
  String get insOtherApps => 'باقی تمام';

  @override
  String insFocusShare(int pct) {
    return '$pct% پیداواری';
  }

  @override
  String get insHabitsTitle => 'استعمال کی عادات';

  @override
  String get insAvgSession => 'ہر بار کھولنے کا اوسط وقت';

  @override
  String get insOpensPerHour => 'فی فعال گھنٹہ کھولنا';

  @override
  String get insLongestBlock => 'طویل ترین مسلسل وقفہ';

  @override
  String insLongestBlockValue(String time, String app) {
    return '$time میں $app';
  }

  @override
  String get insLateNight => 'رات گئے (رات 11 سے صبح 5 بجے)';

  @override
  String get insVsLastWeek => 'بمقابلہ پچھلا ہفتہ';

  @override
  String get insAppTrendsTitle => 'نمایاں ایپس، پچھلے 4 ہفتے';

  @override
  String insWeeksAgo(int count) {
    return '$count ہفتے پہلے';
  }

  @override
  String get insTrackedVsLoggedTitle => 'ٹریک شدہ بمقابلہ دستی اندراج';

  @override
  String get insTracked => 'ایپ کا وقت';

  @override
  String get insLogged => 'دستی اندراج';

  @override
  String get insNothingLogged => 'گزشتہ 7 دنوں میں کچھ درج نہیں کیا گیا۔';

  @override
  String get insDevicesTitle => 'بلحاظ ڈیوائس';

  @override
  String get insTopWindowsTitle =>
      'اس ہفتے سب سے زیادہ استعمال ہونے والی ونڈوز';

  @override
  String get insFirstApp => 'دن کی پہلی ایپ';

  @override
  String get insLastApp => 'دن کی آخری ایپ';

  @override
  String get insNow => 'ابھی';

  @override
  String get insStreakAtRecord => 'آپ اپنے طویل ترین ریکارڈ پر ہیں';

  @override
  String insStreakToRecord(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ریکارڈ توڑنے کے لیے مزید $count دن',
      one: 'ریکارڈ توڑنے کے لیے مزید 1 دن',
    );
    return '$_temp0';
  }

  @override
  String get insTimelineTitle => 'دن کی ٹائم لائن';

  @override
  String get insTimelineOther => 'دیگر ایپس';

  @override
  String get insTimelineEmpty => 'اس دن کے لیے کوئی سرگرمی ریکارڈ نہیں کی گئی۔';

  @override
  String get insPrevDay => 'پچھلا دن';

  @override
  String get insNextDay => 'اگلا دن';

  @override
  String get insSearchTitle => 'ونڈو کے عنوانات تلاش کریں';

  @override
  String get insSearchHint => 'دستاویز، صفحہ یا پروجیکٹ کے نام تلاش کریں';

  @override
  String get insSearchDisabled =>
      'ابھی تک ونڈو کا کوئی عنوان ریکارڈ نہیں ہوا۔ آپ ترتیبات > ونڈو کے عنوانات میں ریکارڈنگ آن کر سکتے ہیں۔';

  @override
  String get insSearchNoResults =>
      'گزشتہ 30 دنوں میں کوئی مماثل ونڈوز نہیں ملیں۔';

  @override
  String get tlTitle => 'ٹائم لاگ';

  @override
  String get tlHint => 'آپ کس چیز پر کام کر رہے ہیں؟';

  @override
  String get tlStart => 'شروع کریں';

  @override
  String get tlStop => 'روکیں';

  @override
  String get tlDiscard => 'مسترد کریں';

  @override
  String get tlAddEntry => 'اندراج شامل کریں';

  @override
  String get tlToday => 'آج';

  @override
  String get tlThisWeek => 'اس ہفتے';

  @override
  String get tlNothingToday => 'آج کچھ لاگ نہیں کیا گیا۔';

  @override
  String get tlDescription =>
      'وہ وقت لاگ کریں جو خودکار طور پر ٹریک نہیں ہوتا، جیسے میٹنگز یا مطالعہ۔ اسے ایپ کے وقت سے الگ رکھا جاتا ہے، تاکہ کوئی چیز دو بار شمار نہ ہو۔';

  @override
  String get tlDurationLabel => 'دورانیہ';

  @override
  String get tlHours => 'گھنٹے';

  @override
  String get tlMinutes => 'منٹ';

  @override
  String get tlDateLabel => 'تاریخ';

  @override
  String get tlErrorLabel => 'درج کریں کہ آپ نے کس چیز پر کام کیا۔';

  @override
  String get tlErrorDuration => 'صفر سے زیادہ کا دورانیہ درج کریں۔';

  @override
  String get clTitle => 'زمرے کی حدود';

  @override
  String get clDescription =>
      'جب کسی زمرے میں مشترکہ وقت یومیہ حد سے تجاوز کر جائے تو الرٹ حاصل کریں۔ یہ صرف الرٹس ہیں؛ ایپس کو بلاک نہیں کیا جاتا۔';

  @override
  String get clAdd => 'حد شامل کریں';

  @override
  String get clEdit => 'حد میں ترمیم کریں';

  @override
  String get clLimitLabel => 'یومیہ حد';

  @override
  String get clErrorLimit => 'صفر سے زیادہ حد درج کریں۔';

  @override
  String get clErrorCategory => 'ایک زمرہ منتخب کریں۔';

  @override
  String get clActionLabel => 'حد پوری ہونے پر';

  @override
  String get clActionAlert => 'صرف الرٹ';

  @override
  String get clActionSoft => 'نرم بلاک (بند کیا جا سکتا ہے)';

  @override
  String get clActionHard => 'سخت بلاک';

  @override
  String get clExcludedLabel => 'خارج کردہ ایپس';

  @override
  String get clExcludedAdd => 'اس حد سے کوئی ایپ خارج کریں';

  @override
  String get clExcludedHint =>
      'یہ ایپس اس حد میں شمار نہیں ہوتیں اور اس کی وجہ سے کبھی بلاک نہیں ہوتیں۔';

  @override
  String get cvTitle => 'زمرے کی نمائش';

  @override
  String get cvDescription =>
      'کسی زمرے کی تمام ایپس اور سائٹس کو نجی یا چھپا ہوا بنائیں۔ نجی آئٹمز صرف پرائیویٹ موڈ ان لاک ہونے پر دکھائی دیتے ہیں۔ چھپے ہوئے آئٹمز نہ دکھائے جاتے ہیں نہ ٹریک ہوتے ہیں۔ ہر آئٹم کی اپنی ترتیبات محفوظ رہتی ہیں، اس لیے عام پر واپس جانے سے سب بحال ہو جاتا ہے۔';

  @override
  String get cvNormal => 'عام';

  @override
  String get cvPrivate => 'نجی';

  @override
  String get cvHidden => 'چھپا ہوا';

  @override
  String get cvAdd => 'زمرہ شامل کریں';

  @override
  String get ddTitle => 'روزانہ کا خلاصہ';

  @override
  String get ddToggleTitle => 'روزانہ کا خلاصہ';

  @override
  String get ddToggleDescription =>
      'منتخب کردہ گھنٹہ گزرنے کے بعد آپ کے دن کا خلاصہ پیش کرنے والا نوٹیفکیشن۔ نجی ایپس کو چھوڑ دیا جاتا ہے۔';

  @override
  String get ddHourLabel => 'اس کے بعد بھیجیں';

  @override
  String get dsTitle => 'ڈیوائس سنک';

  @override
  String get dsDescription =>
      'اپنے دیگر کمپیوٹرز کے ساتھ اس فولڈر کے ذریعے اپنے استعمال کا اشتراک کریں جسے Dropbox، iCloud Drive یا Syncthing پہلے سے ہم آہنگ رکھتا ہے۔ ہر ڈیوائس صرف اپنی فائل لکھتی ہے، اور دیگر آلات کا ڈیٹا آپ کے ڈیٹا میں ملے بغیر بصیرت میں دکھایا جاتا ہے۔ نجی ایپس، ویب سائٹس اور ونڈو کے عنوانات کا اشتراک کبھی نہیں کیا جاتا۔ مطابقت پذیری بند کرنے سے فولڈر سے اس ڈیوائس کی فائل ہٹ جاتی ہے۔';

  @override
  String get dsToggle => 'فولڈر کے ذریعے مطابقت پذیری کریں';

  @override
  String get dsFolder => 'سنک فولڈر';

  @override
  String get dsNoFolder => 'کوئی فولڈر منتخب نہیں کیا گیا';

  @override
  String get dsChooseFolder => 'فولڈر منتخب کریں';

  @override
  String get dsDeviceName => 'اس ڈیوائس کا نام';

  @override
  String get dsSyncNow => 'ابھی سنک کریں';

  @override
  String get dsNeverSynced => 'ابھی تک سنک نہیں ہوا';

  @override
  String dsLastSynced(String time) {
    return 'آخری سنک $time';
  }

  @override
  String get dsOtherDevices => 'دیگر آلات';

  @override
  String get dsNoOthers =>
      'ابھی تک کوئی دوسرا آلہ نہیں ملا۔ اپنے دوسرے کمپیوٹر پر سنک آن کریں اور وہی فولڈر منتخب کریں۔';

  @override
  String dsPeerUpdated(String name, String time) {
    return '$name · اپ ڈیٹ شدہ $time';
  }

  @override
  String dsError(String error) {
    return 'سنک کا مسئلہ: $error';
  }

  @override
  String get insThisDevice => 'یہ آلہ';

  @override
  String get insAllDevices => 'تمام آلات';

  @override
  String insTimelineUnplaced(String time) {
    return 'اس دن کا $time اوپر نہیں دکھایا گیا ہے کیونکہ اس کے لیے دن کا کوئی مخصوص وقت ریکارڈ نہیں کیا گیا تھا۔';
  }

  @override
  String get mcpEnableTitle => 'AI معاونین کو منسلک ہونے دیں';

  @override
  String mcpStatusError(String error) {
    return 'شروع نہیں ہو سکا: $error';
  }

  @override
  String get mcpPortTitle => 'پورٹ';

  @override
  String get mcpPortDescription =>
      'معاون اسی پورٹ سے جڑتے ہیں۔ اگر کوئی اور پروگرام اسے استعمال کر رہا ہو تو اسے بدلیں۔';

  @override
  String get mcpPickFreePort => 'خالی پورٹ منتخب کریں';

  @override
  String get mcpAutoOffTitle => 'خودکار طور پر بند کریں';

  @override
  String get mcpAutoOffDescription =>
      'کچھ وقت بعد سرور بند کر دیتا ہے تاکہ غلطی سے چالو نہ رہے۔';

  @override
  String get mcpAutoOffNever => 'کبھی نہیں';

  @override
  String get mcpAutoOff30m => '30 منٹ بعد';

  @override
  String get mcpAutoOff1h => '1 گھنٹے بعد';

  @override
  String get mcpAutoOff8h => '8 گھنٹے بعد';

  @override
  String get mcpClientsTitle => 'معاونین';

  @override
  String get mcpClientsEmpty =>
      'ابھی کوئی معاون نہیں ہے۔ کنکشن ٹوکن حاصل کرنے کے لیے ایک شامل کریں۔';

  @override
  String get mcpAddClient => 'معاون شامل کریں';

  @override
  String mcpClientLastUsed(String when) {
    return 'آخری استعمال: $when';
  }

  @override
  String get mcpClientNeverUsed => 'کبھی استعمال نہیں ہوا';

  @override
  String get mcpClientLimitReached =>
      'آپ زیادہ سے زیادہ 10 معاون شامل کر سکتے ہیں۔';

  @override
  String get mcpRevoke => 'منسوخ کریں';

  @override
  String get mcpNewToken => 'نیا ٹوکن';

  @override
  String get mcpCreate => 'بنائیں';

  @override
  String get mcpCancel => 'منسوخ';

  @override
  String get mcpDone => 'مکمل';

  @override
  String get mcpCopy => 'کاپی کریں';

  @override
  String get mcpCopied => 'کاپی ہو گیا';

  @override
  String get mcpScopeRangeTitle => 'تاریخ';

  @override
  String get mcpScopeRangeDescription => 'معاون کتنا پیچھے تک دیکھ سکتے ہیں۔';

  @override
  String get mcpRange7 => 'پچھلے 7 دن';

  @override
  String get mcpRange30 => 'پچھلے 30 دن';

  @override
  String get mcpRange90 => 'پچھلے 90 دن';

  @override
  String get mcpRange365 => 'پچھلا سال';

  @override
  String get mcpRangeAll => 'پوری تاریخ';

  @override
  String get mcpScopeApps => 'ایپ کا استعمال';

  @override
  String get mcpScopeWebsites => 'ویب سائٹ کا استعمال';

  @override
  String get mcpScopeFocus => 'فوکس سیشن';

  @override
  String get mcpScopeLimits => 'حدود';

  @override
  String get mcpScopeTitles => 'ونڈو عنوانات';

  @override
  String get mcpScopeTitlesDescription =>
      'عنوانات میں نجی متن ہو سکتا ہے۔ اس کے لیے ونڈو عنوانات کی ٹریکنگ آن ہونی چاہیے۔';

  @override
  String get mcpScopeHidden => 'چھپی ہوئی اشیا';

  @override
  String get mcpScopeHiddenDescription =>
      'وہ ایپس اور سائٹس شامل کریں جو آپ نے فہرستوں سے چھپائی ہیں۔';

  @override
  String get mcpPrivateNote =>
      'جن اشیا کو آپ نے نجی نشان زد کیا ہے وہ معاونین کے ساتھ کبھی شیئر نہیں کی جاتیں۔';

  @override
  String get mcpToolsTitle => 'ٹولز';

  @override
  String get mcpToolsDescription =>
      'جو ٹولز آپ معاونین سے استعمال نہیں کروانا چاہتے انہیں بند کریں۔ بند ٹولز ان سے چھپے رہتے ہیں۔';

  @override
  String get mcpActivityTitle => 'حالیہ سرگرمی';

  @override
  String get mcpActivityEmpty => 'ابھی کوئی درخواست نہیں۔';

  @override
  String get mcpActivityClear => 'صاف کریں';

  @override
  String get mcpActivityKeep => 'سرگرمی لاگ رکھیں';

  @override
  String get mcpConnectDescription =>
      'ایک اسسٹنٹ منتخب کریں، پھر اپنے ٹول کی سیٹنگز کاپی کریں۔';

  @override
  String get mcpConnectCodex => 'Codex (config.toml)';

  @override
  String get mcpConnectClaudeCode => 'Claude Code (ٹرمینل)';

  @override
  String get mcpConnectGeneric => 'دیگر کلائنٹس (JSON)';

  @override
  String get mcpConnectDesktopNote =>
      'Claude Desktop URL کے ذریعے مقامی سرورز تک نہیں پہنچ سکتا، اس لیے یہ ایک چھوٹی ایکسٹینشن استعمال کرتا ہے۔ اسے محفوظ کریں، انسٹال کرنے کے لیے فائل کھولیں اور پوچھے جانے پر ٹوکن چسپاں کریں۔';

  @override
  String get mcpToolStateOff => 'بند';

  @override
  String get mcpToolStateAsk => 'مجھ سے پوچھیں';

  @override
  String get mcpToolStateOn => 'اجازت دیں';

  @override
  String get mcpToolsWriteTitle => 'تبدیلیاں کرنے والے ٹولز';

  @override
  String get mcpChangesTitle => 'معاونین کی کی ہوئی تبدیلیاں';

  @override
  String get mcpChangesEmpty => 'ابھی کوئی تبدیلی نہیں۔';

  @override
  String get mcpUndo => 'واپس کریں';

  @override
  String get mcpUndone => 'واپس کر دیا گیا';

  @override
  String get mcpApprovalTitle => 'ایک معاون تبدیلی کرنا چاہتا ہے';

  @override
  String mcpApprovalFrom(String client) {
    return '$client کی طرف سے';
  }

  @override
  String get mcpApprovalAllowOnce => 'ایک بار اجازت دیں';

  @override
  String get mcpApprovalAllowSession => '30 منٹ کے لیے اجازت دیں';

  @override
  String get mcpApprovalDeny => 'مسترد کریں';

  @override
  String get mcpOriginsTitle => 'اجازت یافتہ ویب اوریجنز';

  @override
  String get mcpOriginsDescription =>
      'اعلیٰ۔ ویب صفحات بطورِ طے شدہ مسدود ہیں۔ صرف تب https://example.com جیسا اوریجن شامل کریں جب کسی براؤزر پر مبنی ٹول کو جڑنا ہو۔';

  @override
  String get mcpOriginsInvalid =>
      'https://example.com جیسے اوریجن کوما سے الگ کر کے لکھیں۔';

  @override
  String get mcpBundleSave => 'Claude Desktop ایکسٹینشن محفوظ کریں';

  @override
  String mcpBundleSaved(String path) {
    return '$path میں محفوظ ہو گیا';
  }

  @override
  String mcpBundleFailed(String error) {
    return 'ایکسٹینشن محفوظ نہیں ہو سکی: $error';
  }

  @override
  String mcpChangeLimit(String name, String limit, String previous) {
    return '“$name” کی روزانہ حد $limit پر سیٹ کریں (ابھی: $previous)';
  }

  @override
  String mcpChangeOverall(String limit, String previous) {
    return 'کل روزانہ حد $limit پر سیٹ کریں (ابھی: $previous)';
  }

  @override
  String mcpChangeCategory(String name, String from, String to) {
    return '“$name” کو “$from” سے “$to” میں منتقل کریں';
  }

  @override
  String mcpChangeRule(String text, String category) {
    return 'اصول شامل کریں: جن ایپس کے نام میں “$text” ہو وہ “$category” میں جائیں گی';
  }

  @override
  String get mcpChangeFocusStart => 'فوکس سیشن شروع کریں';

  @override
  String get mcpChangeFocusPause => 'فوکس ٹائمر روکیں';

  @override
  String get mcpChangeFocusResume => 'فوکس ٹائمر دوبارہ شروع کریں';

  @override
  String get mcpChangeFocusStop =>
      'فوکس سیشن بند کریں (پیش رفت ری سیٹ ہو جائے گی)';

  @override
  String get mcpUndoStaleLimit =>
      'اس کے بعد حد دوبارہ بدلی گئی، اس لیے اسے جوں کا توں چھوڑ دیا گیا۔';

  @override
  String get mcpUndoStaleCategory =>
      'اس کے بعد زمرہ دوبارہ بدلا گیا، اس لیے اسے جوں کا توں چھوڑ دیا گیا۔';

  @override
  String get mcpUndoRuleGone => 'یہ اصول پہلے ہی ہٹایا جا چکا ہے۔';

  @override
  String get mcpUndoFailed => 'یہ تبدیلی واپس نہیں کی جا سکی۔';

  @override
  String get mcpToolGetServerInfo => 'رسائی کی معلومات';

  @override
  String get mcpToolGetScreenTimeSummary => 'اسکرین ٹائم کا خلاصہ';

  @override
  String get mcpToolGetDailyTotals => 'روزانہ کا کل';

  @override
  String get mcpToolGetTopApps => 'سب سے زیادہ استعمال ہونے والی ایپس';

  @override
  String get mcpToolGetAppDetails => 'ایپ کی تفصیلات';

  @override
  String get mcpToolGetTopWebsites => 'سب سے زیادہ دیکھی گئی سائٹس';

  @override
  String get mcpToolGetWebsiteDetails => 'سائٹ کی تفصیلات';

  @override
  String get mcpToolGetCategoryBreakdown => 'زمرے کے لحاظ سے تفصیل';

  @override
  String get mcpToolComparePeriods => 'پچھلی مدت سے موازنہ';

  @override
  String get mcpToolGetLimitsStatus => 'حدود کی صورتحال';

  @override
  String get mcpToolGetFocusStats => 'فوکس کے اعداد و شمار';

  @override
  String get mcpToolListCategories => 'زمرے';

  @override
  String get mcpToolGetWindowTitles => 'ونڈو عنوانات';

  @override
  String get mcpToolSetAppLimit => 'ایپ کی حد سیٹ کریں';

  @override
  String get mcpToolSetSiteLimit => 'سائٹ کی حد سیٹ کریں';

  @override
  String get mcpToolSetOverallLimit => 'کل روزانہ حد سیٹ کریں';

  @override
  String get mcpToolSetCategory => 'زمرہ تبدیل کریں';

  @override
  String get mcpToolAddCategoryRule => 'زمرے کا اصول شامل کریں';

  @override
  String get mcpToolControlFocus => 'فوکس ٹائمر کنٹرول کریں';

  @override
  String get mcpToolListBrowsers => 'براؤزرز';

  @override
  String get mcpToolGetUsagePatterns => 'استعمال کے رجحانات';

  @override
  String get mcpToolGetFocusStatus => 'فوکس ٹائمر کی صورتحال';

  @override
  String get mcpToolListCategoryRules => 'زمرے کے اصول';

  @override
  String mcpChangeHide(String name) {
    return '“$name” کو اپنی فہرستوں سے چھپائیں';
  }

  @override
  String get mcpUndoStaleVisibility =>
      'یہ اب چھپی ہوئی نہیں ہے، اس لیے کچھ نہیں بدلا گیا۔';

  @override
  String get mcpToolGetStreaks => 'مسلسل دن';

  @override
  String get mcpToolHideItem => 'ایپ یا سائٹ چھپائیں';

  @override
  String get mcpToolSearchItems => 'ایپس اور ویب سائٹس تلاش کریں';

  @override
  String get mcpToolGetAlertSettings => 'الرٹ کی ترتیبات';

  @override
  String get mcpToolExportUsageCsv => 'استعمال کو CSV کے طور پر برآمد کریں';

  @override
  String get mcpToolListCategoryLimits => 'زمرے کی حدیں';

  @override
  String get mcpToolGetCategoryVisibility => 'زمروں کی مرئیت';

  @override
  String get mcpToolListPrivacyFilters => 'پرائیویسی فلٹرز';

  @override
  String get mcpToolGetTrackingSettings => 'ٹریکنگ کی ترتیبات';

  @override
  String get mcpToolGetFocusSettings => 'فوکس کی ترتیبات';

  @override
  String get mcpToolGetDailyDigest => 'روزانہ خلاصہ';

  @override
  String get mcpToolGetInsights => 'بصیرتیں';

  @override
  String get mcpToolGetHabitProfile => 'عادات کا پروفائل';

  @override
  String get mcpToolGetWeeklyStory => 'ہفتے کی کہانی';

  @override
  String get mcpToolGetManualLog => 'دستی وقت لاگ';

  @override
  String get mcpToolListDevices => 'دیگر آلات';

  @override
  String get mcpToolGetDeviceUsage => 'دیگر آلات پر استعمال';

  @override
  String get mcpToolGetExtensionStatus => 'براؤزر ایکسٹینشن کی حالت';

  @override
  String get mcpToolListBlockedSites => 'بلاک شدہ سائٹس';

  @override
  String get mcpToolSetCategoryLimit => 'زمرے کی حد مقرر کریں';

  @override
  String get mcpToolDeleteCategoryLimit => 'زمرے کی حد ہٹائیں';

  @override
  String get mcpToolExcludeFromCategoryLimit =>
      'ایپ کو زمرے کی حد سے خارج کریں';

  @override
  String get mcpToolAddManualEntry => 'دستی وقت درج کریں';

  @override
  String get mcpToolDeleteManualEntry => 'دستی وقت کا اندراج حذف کریں';

  @override
  String get mcpToolStartStopwatch => 'اسٹاپ واچ شروع کریں';

  @override
  String get mcpToolStopStopwatch => 'اسٹاپ واچ روکیں';

  @override
  String get mcpToolSetFocusSettings => 'فوکس کی ترتیبات تبدیل کریں';

  @override
  String get mcpToolSetAlertSettings => 'الرٹ کی ترتیبات تبدیل کریں';

  @override
  String get mcpToolSetNotificationTypes => 'اطلاعات کی اقسام تبدیل کریں';

  @override
  String get mcpToolSetDailyDigest => 'روزانہ خلاصہ تبدیل کریں';

  @override
  String get mcpToolUpdateCategoryRule => 'زمرے کا اصول ترمیم کریں';

  @override
  String get mcpToolDeleteCategoryRule => 'زمرے کا اصول حذف کریں';

  @override
  String get mcpToolMoveCategoryRule => 'زمرے کے اصول کی ترتیب بدلیں';

  @override
  String get mcpToolCreateCategory => 'زمرہ بنائیں';

  @override
  String get mcpToolRenameItem => 'ایپ یا ویب سائٹ کا نام بدلیں';

  @override
  String get mcpToolSetCategoryVisibility => 'زمرے کو نجی یا چھپا ہوا بنائیں';

  @override
  String get mcpToolMarkPrivate => 'ایپ یا ویب سائٹ کو نجی بنائیں';

  @override
  String get mcpToolRenameBrowser => 'براؤزر کا نام بدلیں';

  @override
  String get mcpToolDismissInsight => 'بصیرت مسترد کریں';

  @override
  String get mcpToolSetBlockingBehavior => 'حد پر پہنچنے پر کیا ہو، طے کریں';

  @override
  String get mcpToolSetIdleTimeout => 'غیر فعالیت کی مدت مقرر کریں';

  @override
  String mcpChangeCatLimit(String category, String limit, String previous) {
    return 'زمرہ “$category” کے لیے روزانہ $limit کی حد مقرر کریں (اب: $previous)';
  }

  @override
  String mcpChangeCatLimitSoft(String category, String limit, String previous) {
    return 'زمرہ “$category” کے لیے روزانہ $limit کی نرم حد مقرر کریں (بند کی جا سکنے والی اوورلے؛ اب: $previous)';
  }

  @override
  String mcpChangeCatLimitDelete(String category) {
    return 'زمرہ “$category” کی روزانہ حد ہٹائیں';
  }

  @override
  String mcpChangeCatLimitExclude(String name, String category) {
    return '“$name” کو زمرہ “$category” کی حد سے خارج کریں';
  }

  @override
  String mcpChangeCatLimitInclude(String name, String category) {
    return '“$name” کو زمرہ “$category” کی حد میں دوبارہ شامل کریں';
  }

  @override
  String mcpChangeManualAdd(String minutes, String label) {
    return 'دستی وقت لاگ میں “$label” کے طور پر $minutes درج کریں';
  }

  @override
  String mcpChangeManualDelete(String label) {
    return 'دستی وقت کا اندراج “$label” حذف کریں';
  }

  @override
  String mcpChangeStopwatchStart(String label) {
    return '“$label” کے لیے اسٹاپ واچ شروع کریں';
  }

  @override
  String mcpChangeStopwatchStop(String label) {
    return 'اسٹاپ واچ “$label” روکیں اور وقت درج کریں';
  }

  @override
  String mcpChangeFocusSettings(String details) {
    return 'فوکس کی ترتیبات تبدیل کریں: $details';
  }

  @override
  String mcpChangeAlertSettings(String details) {
    return 'الرٹ کی ترتیبات تبدیل کریں: $details';
  }

  @override
  String mcpChangeNotificationTypes(String details) {
    return 'اطلاعات تبدیل کریں: $details';
  }

  @override
  String mcpChangeDigestSet(String hour) {
    return 'روزانہ خلاصہ $hour پر آن کریں';
  }

  @override
  String get mcpChangeDigestOff => 'روزانہ خلاصہ بند کریں';

  @override
  String mcpChangeIdle(String seconds) {
    return '$seconds تک ان پٹ نہ ہونے پر مجھے غیر فعال سمجھیں';
  }

  @override
  String get mcpChangeBlockingSoft =>
      'حد پر پہنچنے پر بند کی جا سکنے والی اوورلے دکھائیں';

  @override
  String get mcpChangeBlockingNone => 'حد پر پہنچنے پر صرف یاد دہانی کرائیں';

  @override
  String mcpChangeRuleUpdate(String text, String category) {
    return '“$text” کے زمرے کا اصول تبدیل کریں: اب یہ “$category” میں جائے گا';
  }

  @override
  String mcpChangeRuleEnable(String text) {
    return '“$text” کے زمرے کا اصول آن کریں';
  }

  @override
  String mcpChangeRuleDisable(String text) {
    return '“$text” کے زمرے کا اصول بند کریں';
  }

  @override
  String mcpChangeRuleDelete(String text) {
    return '“$text” کے زمرے کا اصول حذف کریں';
  }

  @override
  String mcpChangeRuleMove(String text, String position) {
    return '“$text” کے زمرے کا اصول مقام $position پر لے جائیں';
  }

  @override
  String mcpChangeCategoryCreate(String name) {
    return 'زمرہ “$name” بنائیں';
  }

  @override
  String mcpChangeItemRename(String name, String newName) {
    return '“$name” کا نام بدل کر “$newName” کریں';
  }

  @override
  String mcpChangeVisibilityPrivate(String category) {
    return 'زمرہ “$category” کو نجی بنائیں';
  }

  @override
  String mcpChangeVisibilityHidden(String category) {
    return 'زمرہ “$category” کو چھپائیں';
  }

  @override
  String mcpChangeMarkPrivate(String name) {
    return '“$name” کو نجی بنائیں';
  }

  @override
  String mcpChangeBrowserRename(String oldName, String newName) {
    return 'براؤزر “$oldName” کا نام بدل کر “$newName” کریں';
  }

  @override
  String mcpChangeInsightDismiss(String title) {
    return 'بصیرت “$title” مسترد کریں';
  }

  @override
  String get mcpChangeFocusShortBreak => 'مختصر وقفہ شروع کریں';

  @override
  String get mcpChangeFocusLongBreak => 'طویل وقفہ شروع کریں';

  @override
  String get mcpUndoStaleValue =>
      'اس کے بعد اسے بدل دیا گیا ہے، اس لیے کچھ واپس نہیں کیا گیا۔';

  @override
  String get mcpScopeManual => 'دستی وقت لاگ';

  @override
  String get mcpScopeManualDescription =>
      'آپ کے خود درج کیے وقت کے لیے لکھے لیبل۔ بطورِ طے شدہ بند۔';

  @override
  String get mcpScopeDevices => 'دیگر آلات';

  @override
  String get mcpScopeDevicesDescription =>
      'ڈیوائس سنک کے ذریعے آپ کے دیگر کمپیوٹرز کا شیئر کیا ہوا استعمال۔ بطورِ طے شدہ بند۔';

  @override
  String get mcpCompactToolsTitle => 'مختصر ٹول فہرست';

  @override
  String get mcpCompactToolsDescription =>
      'اسسٹنٹس کو تمام ٹولز کی بجائے ٹول گروپس کی مختصر فہرست دکھاتا ہے، جس سے بہت سا سیاق بچتا ہے۔ وہ اپنی ضرورت کے ٹولز خود تلاش کرتے ہیں۔ اگر آپ کا اسسٹنٹ ٹولز نہ ڈھونڈ سکے تو اسے بند کریں۔';

  @override
  String mcpRevokeConfirmTitle(String client) {
    return '$client کو ہٹائیں؟';
  }

  @override
  String mcpRevokeConfirmBody(String client) {
    return '$client کی رسائی فوراً ختم ہو جائے گی اور اس کا ٹوکن کام کرنا بند کر دے گا۔';
  }

  @override
  String mcpNewTokenConfirmTitle(String client) {
    return '$client کے لیے نیا ٹوکن بنائیں؟';
  }

  @override
  String mcpNewTokenConfirmBody(String client) {
    return 'موجودہ ٹوکن فوراً کام کرنا بند کر دے گا۔ آپ کو $client کو نیا ٹوکن دینا ہوگا۔';
  }

  @override
  String mcpApprovalCountdown(int seconds) {
    return '$seconds سیکنڈ میں ختم';
  }

  @override
  String mcpApprovalQueue(int current, int total) {
    return 'درخواست $current از $total';
  }

  @override
  String get mcpApprovalSessionNote =>
      '\"30 منٹ کے لیے اجازت\" صرف اس اسسٹنٹ کی اس قسم کی تبدیلی پر لاگو ہوتی ہے۔';

  @override
  String get mcpApprovalCareful =>
      'یہ حدود، بلاکنگ، ٹریکنگ یا پرائیویسی کے کام کرنے کا طریقہ بدلتا ہے۔ احتیاط سے جانچیں۔';

  @override
  String get mcpToolOffByDefault =>
      'یہ شروع میں بند رہتا ہے کیونکہ یہ حدود، ٹریکنگ یا پرائیویسی کے کام کرنے کا طریقہ بدلتا ہے۔';

  @override
  String get mcpToolNeedsScope =>
      'اوپر اس کی ڈیٹا رسائی بند ہونے کی صورت میں دستیاب نہیں۔';

  @override
  String get mcpToolsSearch => 'ٹولز تلاش کریں';

  @override
  String get mcpToolsNoMatch => 'کوئی ٹول نہیں ملا۔';

  @override
  String get mcpPortInvalid => '1024 اور 65535 کے درمیان پورٹ درج کریں۔';

  @override
  String get mcpPortChangeNote =>
      'پورٹ بدلنے سے اسسٹنٹس منقطع ہو جاتے ہیں۔ بعد میں ان کی کنکشن سیٹنگز اپ ڈیٹ کریں۔';

  @override
  String get mcpShowMore => 'مزید دکھائیں';

  @override
  String get mcpShowFewer => 'کم دکھائیں';

  @override
  String get mcpChangesDescription =>
      'تبدیلیاں یہاں 7 دن تک واپس کی جا سکتی ہیں۔';

  @override
  String get mcpCatOverview => 'جائزہ اور رپورٹس';

  @override
  String get mcpCatApps => 'ایپس';

  @override
  String get mcpCatWebsites => 'ویب سائٹس اور براؤزرز';

  @override
  String get mcpCatLimits => 'حدود اور الرٹس';

  @override
  String get mcpCatFocus => 'فوکس ٹائمر';

  @override
  String get mcpCatOrganize => 'زمرے اور نام';

  @override
  String get mcpCatPrivacy => 'پرائیویسی';

  @override
  String get mcpCatInsights => 'بصیرتیں';

  @override
  String get mcpCatTimeLog => 'دستی وقت لاگ';

  @override
  String get mcpCatDevices => 'دیگر آلات';

  @override
  String get mcpCatTracking => 'ٹریکنگ';

  @override
  String get mcpConnectTokenHint =>
      'ایک اسسٹنٹ منتخب کریں تو اس کا ٹوکن نیچے بھر جائے گا، کاپی کے لیے تیار۔ اس اپ ڈیٹ سے پہلے بنے اسسٹنٹس کو پہلے نیا ٹوکن چاہیے۔';

  @override
  String get mcpShowToken => 'ٹوکن دکھائیں';

  @override
  String get mcpConnectChoose => 'بھرنے کے لیے اسسٹنٹ';

  @override
  String get mcpConnectPlaceholder => 'پلیس ہولڈر (ٹوکن کے بغیر)';

  @override
  String get aiButtonLabel => 'معاون';

  @override
  String get aiButtonTooltip => 'AI معاون کھولیں';

  @override
  String get aiPageTitle => 'معاون';

  @override
  String get aiNewChat => 'نئی چیٹ';

  @override
  String get aiHistory => 'چیٹس';

  @override
  String get aiSettingsButton => 'AI ترتیبات';

  @override
  String get aiChangeModel => 'ماڈل تبدیل کریں';

  @override
  String get aiGreeting => 'آپ کیا دیکھنا چاہتے ہیں؟';

  @override
  String get aiGreetingSub =>
      'اپنے اسکرین ٹائم کے بارے میں پوچھیں۔ معاون آپ کا استعمال پڑھتا ہے اور صرف آپ کی منظوری سے حدیں اور ترتیبات بدلتا ہے۔';

  @override
  String get aiStarterWeekTitle => 'میرا ہفتہ کیسا رہا؟';

  @override
  String get aiStarterWeekArea => 'خلاصہ';

  @override
  String get aiStarterWeekPrompt =>
      'اس ہفتے کے میرے اسکرین ٹائم کا مختصر جائزہ دیں: کل وقت، سب سے زیادہ استعمال ہونے والی ایپس اور ویب سائٹس، اور پچھلے ہفتے سے موازنہ۔';

  @override
  String get aiStarterDistractTitle => 'مجھے سب سے زیادہ کیا بھٹکاتا ہے؟';

  @override
  String get aiStarterDistractArea => 'ایپس اور ویب سائٹس';

  @override
  String get aiStarterDistractPrompt =>
      'کون سی ایپس اور ویب سائٹس میرا سب سے زیادہ وقت لیتی ہیں جبکہ وہ کارآمد نہیں؟ اعداد دکھائیں اور رجحانات بتائیں، جیسے دن کا وقت۔';

  @override
  String get aiStarterLimitsTitle => 'مناسب حدیں تجویز کریں';

  @override
  String get aiStarterLimitsArea => 'حدیں';

  @override
  String get aiStarterLimitsPrompt =>
      'میرا حالیہ استعمال دیکھ کر ان ایپس اور ویب سائٹس کے لیے مناسب روزانہ حدیں تجویز کریں جن پر میں سب سے زیادہ وقت گزارتا ہوں۔ ہر ایک کی وجہ بتائیں اور کچھ بھی مقرر کرنے سے پہلے مجھ سے پوچھیں۔';

  @override
  String get aiStarterFocusTitle => 'میرا فوکس وقت منصوبہ بند کریں';

  @override
  String get aiStarterFocusArea => 'فوکس';

  @override
  String get aiStarterFocusPrompt =>
      'میں عموماً کب سب سے زیادہ متحرک ہوتا ہوں اور کیا مجھے بھٹکاتا ہے، اس کی بنیاد پر کل کے لیے فوکس شیڈول تجویز کریں۔';

  @override
  String get aiComposerHint => 'اپنے اسکرین ٹائم کے بارے میں پوچھیں…';

  @override
  String get aiSend => 'بھیجیں';

  @override
  String get aiStop => 'روکیں';

  @override
  String aiPrivacyRemote(String provider) {
    return 'جوابات $provider سے آتے ہیں۔ معاون جو اسکرین ٹائم ڈیٹا پڑھتا ہے وہ اسے بھیجا جاتا ہے۔';
  }

  @override
  String get aiPrivacyLocal =>
      'یہ اس کمپیوٹر پر چلتا ہے۔ انٹرنیٹ پر کچھ نہیں بھیجا جاتا۔';

  @override
  String get aiSetupTitle => 'ماڈل جوڑیں';

  @override
  String get aiSetupBody =>
      'اپنی API کلید شامل کریں، یا اس کمپیوٹر پر چلنے والا ماڈل استعمال کریں۔ جب تک آپ ایسا نہ کریں کچھ نہیں بھیجا جاتا۔';

  @override
  String get aiSetupAdd => 'فراہم کنندہ شامل کریں';

  @override
  String get aiSetupLocal => 'مقامی ماڈل استعمال کریں';

  @override
  String get aiSetupLocalMissing =>
      'localhost:11434 پر کوئی مقامی ماڈل سرور نہیں ملا۔ Ollama شروع کریں یا فراہم کنندہ ہاتھ سے شامل کریں۔';

  @override
  String aiSetupLocalFound(int count) {
    return 'Ollama ملا، $count ماڈلز کے ساتھ۔';
  }

  @override
  String get aiNoModelTitle => 'ماڈل منتخب کریں';

  @override
  String get aiNoModelBody =>
      'اس فراہم کنندہ کے لیے ابھی کوئی ماڈل منتخب نہیں ہے۔ AI ترتیبات کھولیں اور ماڈل حاصل کریں یا شامل کریں۔';

  @override
  String aiConsentTitle(String provider) {
    return 'اپنا ڈیٹا $provider کو بھیجیں؟';
  }

  @override
  String aiConsentBody(String provider) {
    return 'جواب دینے کے لیے معاون جو پڑھتا ہے (جیسے ایپس اور ویب سائٹس کے نام اور گزارا گیا وقت) وہ $provider کو بھیجتا ہے۔ نجی اور چھپی ہوئی اشیا کبھی شامل نہیں ہوتیں۔ وہ کیا پڑھ سکتا ہے یہ آپ AI ترتیبات میں طے کرتے ہیں۔';
  }

  @override
  String get aiConsentAllow => 'اجازت دیں';

  @override
  String get aiConsentReview => 'دیکھیں کہ وہ کیا پڑھ سکتا ہے';

  @override
  String aiSteps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مراحل',
      one: '1 مرحلہ',
    );
    return '$_temp0';
  }

  @override
  String get aiStepDenied => 'مسترد';

  @override
  String get aiStepFailed => 'ناکام';

  @override
  String aiStepRunning(String tool) {
    return '$tool چل رہا ہے…';
  }

  @override
  String get aiThinking => 'سوچ رہا ہے…';

  @override
  String get aiCopy => 'کاپی کریں';

  @override
  String get aiCopied => 'کاپی ہو گیا';

  @override
  String get aiRegenerate => 'دوبارہ کوشش کریں';

  @override
  String get aiEditMessage => 'ترمیم کریں';

  @override
  String get aiEditSend => 'دوبارہ بھیجیں';

  @override
  String get aiCancel => 'منسوخ کریں';

  @override
  String get aiCutOff => 'یہ جواب بیچ میں کٹ گیا۔';

  @override
  String get aiStoppedNote => 'روک دیا گیا۔';

  @override
  String get aiChangesNotUndone =>
      'معاون کی کی ہوئی تبدیلیاں واپس نہیں ہوتیں۔ آپ انہیں AI ترتیبات میں واپس کر سکتے ہیں۔';

  @override
  String get aiRetry => 'دوبارہ کوشش کریں';

  @override
  String aiRetrying(int seconds) {
    return '$seconds سیکنڈ میں دوبارہ کوشش ہوگی…';
  }

  @override
  String get aiToolsUnsupported =>
      'یہ ماڈل ٹولز استعمال نہیں کر سکتا، اس لیے چیٹ کر سکتا ہے لیکن آپ کا ڈیٹا نہیں پڑھ سکتا۔ اس کے لیے دوسرا ماڈل چنیں۔';

  @override
  String get aiErrAuth => 'کلید مسترد ہو گئی۔ AI ترتیبات میں API کلید جانچیں۔';

  @override
  String get aiErrRate =>
      'بہت زیادہ درخواستیں یا کریڈٹ ختم۔ بعد میں کوشش کریں۔';

  @override
  String get aiErrNotFound =>
      'پتہ یا ماڈل نہیں ملا۔ AI ترتیبات میں انہیں جانچیں۔';

  @override
  String get aiErrContext =>
      'یہ گفتگو ماڈل کے لیے بہت لمبی ہے۔ نئی چیٹ شروع کریں۔';

  @override
  String aiErrBad(String detail) {
    return 'فراہم کنندہ نے درخواست مسترد کر دی: $detail';
  }

  @override
  String get aiErrServer =>
      'فراہم کنندہ کو مسئلہ پیش آیا۔ تھوڑی دیر میں دوبارہ کوشش کریں۔';

  @override
  String get aiErrNetwork =>
      'فراہم کنندہ تک رسائی نہیں ہو سکی۔ اپنا کنکشن اور پتہ جانچیں۔';

  @override
  String get aiErrMalformed =>
      'فراہم کنندہ نے ایسا جواب بھیجا جو پڑھا نہیں جا سکا۔';

  @override
  String get aiErrFiltered => 'ماڈل نے جواب دینے سے انکار کر دیا۔';

  @override
  String get aiApprovalTitle => 'معاون ایک تبدیلی کرنا چاہتا ہے';

  @override
  String get aiHistoryEmpty => 'ابھی کوئی محفوظ چیٹ نہیں۔';

  @override
  String get aiHistoryOff =>
      'چیٹس محفوظ نہیں ہو رہیں۔ آپ AI ترتیبات میں اسے آن کر سکتے ہیں۔';

  @override
  String get aiHistorySearch => 'چیٹس تلاش کریں';

  @override
  String get aiHistoryRename => 'نام تبدیل کریں';

  @override
  String get aiHistoryDelete => 'حذف کریں';

  @override
  String get aiDeleteChatTitle => 'یہ چیٹ حذف کریں؟';

  @override
  String get aiDeleteChatBody =>
      'یہ اس آلے سے ہٹا دی جائے گی اور بحال نہیں ہو سکتی۔';

  @override
  String get aiUntitledChat => 'نئی چیٹ';

  @override
  String get aiSettingsTitle => 'AI ترتیبات';

  @override
  String get aiSettingsBack => 'چیٹ پر واپس';

  @override
  String get aiTabProviders => 'فراہم کنندگان';

  @override
  String get aiTabAssistant => 'معاون';

  @override
  String get aiTabAccess => 'ڈیٹا تک رسائی';

  @override
  String get aiTabTools => 'ٹولز';

  @override
  String get aiTabMcp => 'MCP سرور';

  @override
  String get aiProvidersIntro =>
      'کسی بھی فراہم کنندہ کے ساتھ اپنا اکاؤنٹ استعمال کریں۔ کلیدیں اسی آلے پر رہتی ہیں۔';

  @override
  String get aiProvidersEmpty => 'ابھی کوئی فراہم کنندہ نہیں۔';

  @override
  String get aiAddProvider => 'فراہم کنندہ شامل کریں';

  @override
  String get aiEditProvider => 'ترمیم کریں';

  @override
  String get aiProviderPreset => 'فراہم کنندہ';

  @override
  String get aiProviderName => 'نام';

  @override
  String get aiProviderType => 'API کی قسم';

  @override
  String get aiTypeOpenai => 'OpenAI سے مطابقت رکھنے والا';

  @override
  String get aiTypeAnthropic => 'Anthropic';

  @override
  String get aiTypeGoogle => 'Google Gemini';

  @override
  String get aiProviderUrl => 'پتہ';

  @override
  String get aiProviderUrlInvalid =>
      'مکمل پتہ درج کریں، جیسے https://api.example.com/v1';

  @override
  String aiProviderFinalUrl(String url) {
    return 'درخواستیں یہاں جاتی ہیں: $url';
  }

  @override
  String get aiProviderPlainHttp =>
      'یہ پتہ خفیہ کردہ نہیں ہے۔ اسے صرف اس کمپیوٹر کے پروگرام یا قابلِ اعتماد نیٹ ورک کے لیے استعمال کریں۔';

  @override
  String get aiProviderKey => 'API کلید';

  @override
  String get aiProviderKeySaved =>
      'ایک کلید محفوظ ہے۔ بدلنے کے لیے نئی کلید لکھیں۔';

  @override
  String get aiProviderKeyNone => 'اس فراہم کنندہ کو کلید کی ضرورت نہیں۔';

  @override
  String get aiProviderGetKey => 'کلید حاصل کریں';

  @override
  String get aiProviderKeyChangedNote =>
      'پتہ بدلنے سے محفوظ کلید حذف ہو جاتی ہے، تاکہ وہ کبھی کسی دوسرے ہوسٹ کو نہ بھیجی جائے۔';

  @override
  String get aiProviderKeyFailed =>
      'یہ کمپیوٹر کلید محفوظ طریقے سے ذخیرہ نہیں کر سکا، اس لیے کچھ محفوظ نہیں ہوا۔';

  @override
  String get aiProviderTest => 'کنکشن جانچیں';

  @override
  String get aiProviderTestOk => 'منسلک ہو گیا۔';

  @override
  String get aiProviderFetchModels => 'ماڈلز حاصل کریں';

  @override
  String aiProviderFetched(int count) {
    return '$count ماڈلز ملے۔';
  }

  @override
  String get aiProviderModels => 'چیٹ میں ماڈلز';

  @override
  String get aiProviderModelsHint =>
      'جن ماڈلز کو آپ چیٹ میں چننا چاہتے ہیں ان پر نشان لگائیں۔';

  @override
  String get aiProviderNoModelList =>
      'اس سروس نے اپنے ماڈلز کی فہرست نہیں دی۔ نیچے نام سے ایک شامل کریں۔';

  @override
  String get aiProviderAddModel => 'نام سے ماڈل شامل کریں';

  @override
  String get aiProviderAddModelHint => 'ماڈل کا نام';

  @override
  String get aiProviderDefault => 'طے شدہ';

  @override
  String get aiProviderLocalBadge => 'اس کمپیوٹر پر';

  @override
  String get aiProviderSave => 'محفوظ کریں';

  @override
  String get aiProviderRemove => 'فراہم کنندہ ہٹائیں';

  @override
  String aiProviderRemoveConfirm(String name) {
    return '$name ہٹائیں؟ اس کی محفوظ کلید حذف ہو جائے گی۔';
  }

  @override
  String get aiProviderNameRequired => 'فراہم کنندہ کو نام دیں۔';

  @override
  String get aiAllowWritesTitle => 'تبدیلیوں کی اجازت دیں';

  @override
  String get aiAllowWritesDesc =>
      'معاون کو حدیں اور ترتیبات بدلنے دیں۔ ہر تبدیلی کے لیے پھر بھی آپ کی منظوری ضروری ہے۔';

  @override
  String get aiSaveHistoryTitle => 'اس آلے پر چیٹس محفوظ کریں';

  @override
  String get aiSaveHistoryDesc =>
      'گفتگو رکھتا ہے تاکہ آپ انہیں دوبارہ کھول سکیں۔ بند کرنے پر کچھ محفوظ نہیں ہوگا۔';

  @override
  String get aiMaxStepsTitle => 'فی جواب مراحل';

  @override
  String get aiMaxStepsDesc =>
      'ایک سوال کے لیے معاون کتنی بار ٹول کال کر سکتا ہے۔';

  @override
  String get aiInstructionsTitle => 'آپ کی ہدایات';

  @override
  String get aiInstructionsDesc =>
      'ہر چیٹ میں شامل کی جاتی ہیں، جیسے آپ جوابات کیسے لکھے جانا پسند کرتے ہیں۔';

  @override
  String get aiInstructionsHint =>
      'مثال: جوابات مختصر رکھیں اور سیکنڈ کے بجائے منٹ میں بتائیں۔';

  @override
  String get aiCompactTitle => 'مختصر ٹول فہرست';

  @override
  String get aiCompactDesc =>
      'ٹولز کی چھوٹی فہرست بھیجتا ہے اور باقی معاون خود تلاش کرتا ہے۔ بہت کم ٹوکن لگتے ہیں۔';

  @override
  String get aiClearChats => 'تمام چیٹس حذف کریں';

  @override
  String get aiClearChatsConfirm =>
      'تمام محفوظ چیٹس حذف کریں؟ یہ واپس نہیں ہو سکتا۔';

  @override
  String get aiClearChatsDone => 'تمام چیٹس حذف کر دی گئیں۔';

  @override
  String get aiAccessIntro =>
      'معاون کیا پڑھ سکتا ہے۔ یہ اس سے الگ ہے جو دوسری ایپس MCP سرور کے ذریعے پڑھ سکتی ہیں۔';

  @override
  String get aiConsentedTitle =>
      'وہ فراہم کنندگان جنہیں آپ نے ڈیٹا وصول کرنے کی اجازت دی';

  @override
  String get aiConsentedNone => 'ابھی کوئی نہیں۔';

  @override
  String get aiConsentRevoke => 'دوبارہ پوچھیں';

  @override
  String get aiToolsIntro =>
      'انفرادی ٹولز بند کریں، یا تبدیلیوں کے لیے ہمیشہ پوچھنے کا کہیں۔ حساس ٹولز ابتدا میں بند ہوتے ہیں۔';

  @override
  String get aiToolsNone => 'یہاں کوئی ٹول دستیاب نہیں۔';

  @override
  String get aiWebReadOnly =>
      'براؤزر ایکسٹینشن میں معاون ویب سائٹس کا وقت پڑھ سکتا ہے لیکن کچھ تبدیل نہیں کر سکتا۔';

  @override
  String get aiCardTitle => 'AI معاون';

  @override
  String get aiCardDescription =>
      'اپنی API کلید سے اپنے اسکرین ٹائم کے بارے میں ماڈل سے چیٹ کریں، اور دوسری ایپس کو MCP کے ذریعے جڑنے دیں۔';

  @override
  String get aiCardOpen => 'AI ترتیبات کھولیں';

  @override
  String aiCardStatusProvider(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count فراہم کنندگان ترتیب دیے گئے',
      one: '1 فراہم کنندہ ترتیب دیا گیا',
    );
    return '$_temp0';
  }

  @override
  String get aiCardStatusNone => 'ابھی کوئی فراہم کنندہ ترتیب نہیں دیا گیا';

  @override
  String get aiEffortLabel => 'استدلال';

  @override
  String get aiEffortAuto => 'خودکار';

  @override
  String get aiEffortOff => 'بند';

  @override
  String get aiEffortLow => 'کم';

  @override
  String get aiEffortMedium => 'درمیانہ';

  @override
  String get aiEffortHigh => 'زیادہ';

  @override
  String get aiEffortHint =>
      'جواب دینے سے پہلے ماڈل کتنا سوچتا ہے۔ جتنا زیادہ، اتنا سست اور زیادہ ٹوکن لگتے ہیں۔ ہر ماڈل اسے سپورٹ نہیں کرتا۔';

  @override
  String get aiProfileTitle => 'آپ کے بارے میں';

  @override
  String get aiProfileDesc =>
      'ہر چیٹ میں معاون کے ساتھ شیئر کیا جاتا ہے تاکہ وہ آپ کو مخاطب کرے اور آپ کے انداز میں جواب دے۔';

  @override
  String get aiProfileNameHint => 'وہ آپ کو کیا کہہ کر بلائے؟';

  @override
  String get aiProfileAboutHint =>
      'اسے کیا معلوم ہونا چاہیے: آپ کے مقاصد، معمول، آپ کیا کم کرنا چاہتے ہیں۔';

  @override
  String get aiMemoryTitle => 'میموری';

  @override
  String get aiMemoryDesc =>
      'مختصر نوٹس جو معاون ہر چیٹ میں یاد رکھتا ہے۔ یہ اسی آلے پر رہتے ہیں اور ہر پیغام کے ساتھ آپ کے فراہم کنندہ کو جاتے ہیں۔';

  @override
  String get aiMemoryEnableTitle => 'میموری استعمال کریں';

  @override
  String get aiMemoryAdd => 'نوٹ شامل کریں';

  @override
  String get aiMemoryHint =>
      'مثال: میں 9 سے 12 پڑھائی کرتا ہوں، اس وقت حدیں تجویز نہ کریں۔';

  @override
  String get aiMemoryEmpty => 'ابھی کوئی نوٹ نہیں۔';

  @override
  String get aiMemoryRemove => 'ہٹائیں';

  @override
  String get aiMemoryFull =>
      'میموری بھر گئی ہے۔ نیا شامل کرنے کے لیے کوئی نوٹ ہٹائیں۔';

  @override
  String get aiAutoCompactTitle => 'لمبی چیٹس کا خلاصہ بنائیں';

  @override
  String get aiAutoCompactDesc =>
      'جب چیٹ لمبی ہو جائے تو پرانے پیغامات ایک مختصر خلاصے سے بدل دیے جاتے ہیں تاکہ گفتگو جاری رہے۔ مکمل چیٹ اسکرین پر رہتی ہے۔';

  @override
  String get aiCompacting => 'پچھلی گفتگو کا خلاصہ بن رہا ہے…';

  @override
  String get aiRemember => 'یہ یاد رکھیں';

  @override
  String get aiRemembered => 'میموری میں محفوظ ہو گیا';

  @override
  String get aiConnectLink => 'Claude، ChatGPT یا کوئی اور ایپ استعمال کریں';

  @override
  String get aiConnectTitle => 'اپنی AI ایپ Scolect کے ساتھ استعمال کریں';

  @override
  String get aiConnectIntro =>
      'کیا آپ پہلے سے Claude، ChatGPT یا Cursor جیسی AI ایپ استعمال کرتے ہیں؟ آپ اسے اپنا اسکرین ٹائم دیکھنے دے سکتے ہیں تاکہ یہاں کی بجائے وہیں سوال پوچھیں۔ اس میں تقریباً ایک منٹ لگتا ہے۔';

  @override
  String get aiConnectStep1Title => 'اس کمپیوٹر پر دیگر ایپس کو اجازت دیں';

  @override
  String get aiConnectStep1Body =>
      'یہ صرف اسی کمپیوٹر پر ایک مقامی کنکشن کھولتا ہے، تاکہ صرف وہی ایپس جو آپ سیٹ کریں Scolect سے آپ کا استعمال مانگ سکیں۔ Scolect خود انٹرنیٹ پر کچھ نہیں بھیجتا؛ جو ایپ آپ جوڑیں گے وہ پڑھی گئی معلومات اپنے AI پرووائیڈر کے ساتھ شیئر کر سکتی ہے۔ آپ اسے کسی بھی وقت بند کر سکتے ہیں۔';

  @override
  String get aiConnectStep2Title => 'اپنی ایپ چنیں اور سیٹ اپ کاپی کریں';

  @override
  String get aiConnectStep2Body =>
      'فہرست سے اپنی ایپ چنیں۔ Scolect ٹھیک بتاتا ہے کہ کیا کاپی کرنا ہے اور کہاں پیسٹ کرنا ہے۔';

  @override
  String get aiConnectStep3Title => 'پیسٹ کریں اور اپنی ایپ دوبارہ شروع کریں';

  @override
  String get aiConnectStep3Body =>
      'پھر اس سے کچھ ایسا پوچھیں: \"اس ہفتے میں نے YouTube پر کتنا وقت گزارا؟\"';

  @override
  String get aiConnectStep4Title => 'کنٹرول آپ کے پاس ہے';

  @override
  String get aiConnectStep4Body =>
      'ایپس صرف وہی پڑھ سکتی ہیں جس کی آپ اجازت دیں، اور کچھ بھی بدلنے سے پہلے Scolect آپ سے پوچھتا ہے۔';

  @override
  String get aiConnectOn => 'دیگر ایپس رابطہ کر سکتی ہیں';

  @override
  String get aiConnectOff => 'دیگر ایپس رابطہ نہیں کر سکتیں';

  @override
  String get aiConnectOpenSetup => 'میری ایپ چنیں اور سیٹ اپ کاپی کریں';

  @override
  String get aiConnectClose => 'بند کریں';

  @override
  String get aiSetupConnectChip => 'ماڈل جوڑیں';

  @override
  String get aiToolHelp => 'مدد گائیڈ دیکھی';

  @override
  String get aiToolRemember => 'میموری میں ایک نوٹ محفوظ کیا';

  @override
  String get aiToolForget => 'میموری سے ایک نوٹ ہٹایا';

  @override
  String get aiCodeCopy => 'کوڈ کاپی کریں';

  @override
  String get aiPrivateChat => 'نجی چیٹ (محفوظ نہیں ہوگی)';

  @override
  String get aiPrivateBanner => 'نجی چیٹ: یہ گفتگو محفوظ نہیں کی جائے گی۔';

  @override
  String get aiMoreMenu => 'مزید';

  @override
  String get aiCopyChat => 'چیٹ کو Markdown کے طور پر کاپی کریں';

  @override
  String get aiChatCopied => 'چیٹ کاپی ہو گئی';

  @override
  String get aiWhatIsSent => 'کیا بھیجا جاتا ہے';

  @override
  String get aiSentTitle => 'ماڈل کو کیا ملتا ہے';

  @override
  String get aiSentBody =>
      'ہر پیغام کے ساتھ آپ کے منتخب کردہ فراہم کنندہ کو نیچے دی گئی ہدایات، اب تک کی گفتگو اور استعمال شدہ ٹولز کے نتائج ملتے ہیں۔ اس کے علاوہ کچھ بھی آپ کے کمپیوٹر سے باہر نہیں جاتا۔';

  @override
  String get aiSentNothing =>
      'کیا بھیجا جاتا ہے یہ دیکھنے کے لیے پہلے ایک پیغام بھیجیں۔';

  @override
  String aiSentTools(int count) {
    return 'دستیاب ٹولز ($count)';
  }

  @override
  String get aiSentSystem => 'ہدایات';

  @override
  String aiTokensUsed(String amount) {
    return 'اس چیٹ میں $amount ٹوکن استعمال ہوئے';
  }

  @override
  String get aiAutoDeleteTitle => 'پرانی چیٹس حذف کریں';

  @override
  String get aiAutoDeleteDesc =>
      'اس سے پرانی محفوظ چیٹس خود بخود حذف ہو جاتی ہیں۔ پن کی گئی چیٹس رہتی ہیں۔';

  @override
  String get aiAutoDeleteNever => 'کبھی نہیں';

  @override
  String aiAutoDeleteDays(int count) {
    return '$count دن بعد';
  }

  @override
  String get aiWizardStart => 'گائیڈ کے ساتھ سیٹ اپ کریں';

  @override
  String aiWizardStep(int step, int total) {
    return 'مرحلہ $step از $total';
  }

  @override
  String get aiWizardPickTitle => 'آپ کون سا ماڈل استعمال کرنا چاہتے ہیں؟';

  @override
  String get aiWizardPickBody =>
      'اسسٹنٹ کو سوچنے کے لیے ایک ماڈل چاہیے۔ ایک چنیں؛ کبھی بھی بدل سکتے ہیں۔';

  @override
  String get aiWizardLocalName => 'اس کمپیوٹر پر';

  @override
  String get aiWizardLocalDesc =>
      'Ollama کے ساتھ آپ کے کمپیوٹر پر چلتا ہے۔ نجی، بغیر اکاؤنٹ یا کلید کے۔';

  @override
  String get aiWizardCloudDesc =>
      'کمپنی کے کلاؤڈ سے۔ اکاؤنٹ اور کلید درکار ہے؛ استعمال پر چارج لگ سکتا ہے۔';

  @override
  String get aiWizardOther => 'کچھ اور…';

  @override
  String aiWizardKeyTitle(String name) {
    return 'اپنی $name کلید شامل کریں';
  }

  @override
  String aiWizardKeyBody(String name) {
    return 'کلید ایک پاس ورڈ جیسی ہے جو Scolect کو آپ کی طرف سے $name سے بات کرنے دیتی ہے۔ ان کی ویب سائٹ پر بنائیں اور یہاں پیسٹ کریں۔';
  }

  @override
  String aiWizardGetKey(String name) {
    return '$name کا کلید صفحہ کھولیں';
  }

  @override
  String get aiWizardKeyHint => 'اپنی کلید یہاں پیسٹ کریں';

  @override
  String get aiWizardKeyStays =>
      'آپ کی کلید اس کمپیوٹر پر محفوظ رکھی جاتی ہے اور صرف اسی کمپنی کو بھیجی جاتی ہے۔';

  @override
  String get aiWizardLocalBody =>
      'پہلے Ollama انسٹال کر کے چلائیں، پھر اگلا دبائیں۔ Scolect اسے اسی کمپیوٹر پر تلاش کرے گا۔';

  @override
  String get aiWizardNext => 'اگلا';

  @override
  String get aiWizardBack => 'پیچھے';

  @override
  String get aiWizardModelsTitle => 'اپنے ماڈل چنیں';

  @override
  String get aiWizardModelsBody =>
      'ایک یا زیادہ پر نشان لگائیں۔ چیٹ میں ان کے درمیان بدل سکتے ہیں۔';

  @override
  String aiWizardPrivacy(String name) {
    return 'جب آپ سوال پوچھتے ہیں تو ضروری ڈیٹا (جیسے ایپ کے نام اور اوقات) $name کو بھیجا جاتا ہے۔ اسسٹنٹ کی سیٹنگز میں آپ محدود کر سکتے ہیں کہ وہ کیا پڑھے۔';
  }

  @override
  String get aiWizardFinish => 'چیٹ شروع کریں';

  @override
  String get aiWizardNoModels =>
      'جڑ گیا، مگر کوئی ماڈل درج نہیں ہوا۔ اسے بند کر کے سیٹنگز میں ہاتھ سے شامل کریں۔';

  @override
  String get aiWizardKeyMissing => 'پہلے اپنی کلید پیسٹ کریں۔';

  @override
  String get aiHistoryPin => 'پن کریں';

  @override
  String get aiHistoryUnpin => 'پن ہٹائیں';

  @override
  String get aiDisclaimerTitle => 'اپنا AI ماڈل استعمال کریں';

  @override
  String get aiDisclaimerBody =>
      'Scolect اوپن سورس سافٹ ویئر ہے اور AI ماڈلز یا انفرنس فراہم نہیں کرتا۔ اسسٹنٹ استعمال کرنے کے لیے اپنا پرووائیڈر اور API کلید جوڑیں۔ آپ جو بھی استعمال کرتے ہیں وہ آپ کے منتخب کردہ پرووائیڈر کو بھیجا جاتا ہے، بشمول آپ کے پیغامات، پروفائل، میموری اور ٹولز کے نتائج۔ ہم آپ کا ڈیٹا جمع نہیں کرتے اور یہ آپ کے ڈیوائس پر رہتا ہے، لیکن پرووائیڈر کو جواب دینے کے لیے مطلوبہ معلومات ملتی ہیں۔';

  @override
  String get aiDisclaimerDismiss => 'سمجھ گیا';

  @override
  String get aiAgentTitle => 'اسسٹنٹ کا مزاج';

  @override
  String get aiAgentDesc =>
      'اسسٹنٹ کو نام دیں اور منتخب کریں کہ وہ کیسے بولے اور برتاؤ کرے۔';

  @override
  String get aiAgentNameHint => 'وہ خود کو کیا کہے؟';

  @override
  String get aiPersonaLabel => 'شخصیت';

  @override
  String get aiPersonaBalanced => 'متوازن';

  @override
  String get aiPersonaFriendly => 'دوستانہ';

  @override
  String get aiPersonaConcise => 'مختصر';

  @override
  String get aiPersonaCoach => 'کوچ';

  @override
  String get aiPersonaDirect => 'سیدھا';

  @override
  String get aiPersonaCustomHint =>
      'لکھیں کہ وہ کیسے بولے اور برتاؤ کرے۔ مثلاً: صابر، آسان الفاظ استعمال کرے، ایک وقت میں ایک سوال پوچھے۔';

  @override
  String get aiDisplayTitle => 'چیٹ ڈسپلے';

  @override
  String get aiShowToolsTitle => 'ٹول کالز دکھائیں';

  @override
  String get aiShowToolsDesc =>
      'وہ مراحل دکھائیں جو اسسٹنٹ نے چلائے، بشمول استعمال شدہ ٹولز۔';

  @override
  String get aiShowThinkingTitle => 'پیش رفت دکھائیں';

  @override
  String get aiShowThinkingDesc =>
      'اسسٹنٹ کے جواب دیتے وقت سوچ، دوبارہ کوشش اور ٹول چلنے کی حالت دکھائیں۔';

  @override
  String get aiShowTokensTitle => 'ٹوکن شمار دکھائیں';

  @override
  String get aiShowTokensDesc => 'دکھائیں کہ اس چیٹ نے کتنے ٹوکن استعمال کیے۔';

  @override
  String get aiShowStartersTitle => 'نئی چیٹ میں تجاویز دکھائیں';

  @override
  String get aiShowStartersDesc => 'چیٹ خالی ہونے پر مثالی سوالات دکھائیں۔';

  @override
  String get aiShowFollowUpsTitle => 'فالو اپ سوالات دکھائیں';

  @override
  String get aiShowFollowUpsDesc =>
      'جواب کے نیچے اگلے تجویز کردہ سوالات دکھائیں۔';

  @override
  String get aiContextTitle => 'سیاق حد';

  @override
  String get aiContextDesc =>
      'ماڈل ایک وقت میں کتنی گفتگو رکھ سکتا ہے۔ خودکار ماڈل کی معلوم حد استعمال کرتا ہے۔';

  @override
  String get aiContextAuto => 'خودکار';

  @override
  String get countBackgroundAudioTitle =>
      'دوسرے ٹیبز میں آواز چلانے والی سائٹس شمار کریں';

  @override
  String get countBackgroundAudioDescription =>
      'اس سائٹ کا وقت بھی شمار کریں جو کسی ایسے ٹیب میں آڈیو یا ویڈیو چلا رہی ہو جسے آپ نہیں دیکھ رہے، جیسے کام کے دوران سنی جانے والی موسیقی یا ویڈیو۔ بطور ڈیفالٹ بند۔';

  @override
  String get guardianSectionTitle => 'والدین کا کنٹرول';

  @override
  String get guardianStatusOff => 'بند';

  @override
  String get guardianStatusLocked => 'فعال، مقفل';

  @override
  String get guardianStatusUnlocked => 'فعال، غیر مقفل';

  @override
  String get guardianIntro =>
      'حدود، بلاکنگ اور ٹریکنگ کو سرپرست PIN سے مقفل کریں۔ PIN کے بغیر کوئی بھی حد نہ بڑھا یا ہٹا سکتا ہے، نہ استعمال چھپا سکتا ہے، نہ بیک اپ بحال کر سکتا ہے اور نہ کسی معاون کو ترتیبات بدلنے دے سکتا ہے۔';

  @override
  String get guardianAdminNote =>
      'یہ صرف عام (غیر ایڈمن) اکاؤنٹ پر ہی مؤثر ہے۔ ایڈمن اختیارات رکھنے والا پھر بھی Scolect کو بند یا حذف کر سکتا ہے؛ ایسی کوششیں نیچے لاگ میں درج ہوتی ہیں۔';

  @override
  String get guardianEnableTitle => 'والدین کا کنٹرول آن کریں';

  @override
  String get guardianEnableDescription =>
      'ایک PIN منتخب کریں اور بازیابی کوڈ ایسی جگہ رکھیں جہاں بچہ نہ دیکھ سکے۔';

  @override
  String get guardianEnableAction => 'سیٹ اپ کریں';

  @override
  String get guardianDisableTitle => 'والدین کا کنٹرول آف کریں';

  @override
  String get guardianDisableDescription =>
      'PIN ہٹاتا ہے اور تمام ترتیبات کھول دیتا ہے۔';

  @override
  String get guardianDisableAction => 'آف کریں';

  @override
  String get guardianUnlockTitle => 'ترتیبات کھولیں';

  @override
  String get guardianUnlockDescription =>
      'حدود، بلاکنگ، ٹریکنگ اور معاونین بدلنے کے لیے ضروری ہے۔';

  @override
  String get guardianUnlockAction => 'کھولیں';

  @override
  String get guardianLockNow => 'ابھی مقفل کریں';

  @override
  String get guardianLockedTitle => 'سرپرست PIN درکار ہے';

  @override
  String get guardianLockedDescription =>
      'والدین کا کنٹرول آن ہے۔ جاری رکھنے کے لیے سرپرست PIN درج کریں۔';

  @override
  String get guardianPinPlaceholder => 'سرپرست PIN';

  @override
  String get guardianPinWrong => 'غلط PIN۔';

  @override
  String guardianPinLockedOut(int minutes) {
    return 'بہت زیادہ کوششیں۔ $minutes منٹ بعد دوبارہ کوشش کریں۔';
  }

  @override
  String get guardianForgotPin => 'PIN بھول گئے؟';

  @override
  String get guardianNewPinPlaceholder => 'نیا PIN (کم از کم 4 حروف)';

  @override
  String get guardianConfirmPinPlaceholder => 'PIN دوبارہ درج کریں';

  @override
  String get guardianPinTooShort => 'کم از کم 4 حروف استعمال کریں۔';

  @override
  String get guardianPinMismatch => 'دونوں PIN ایک جیسے نہیں ہیں۔';

  @override
  String get guardianChangePinTitle => 'PIN تبدیل کریں';

  @override
  String get guardianChangePinDescription => 'موجودہ PIN درکار ہے۔';

  @override
  String get guardianCurrentPinPlaceholder => 'موجودہ PIN';

  @override
  String get guardianRecoveryTitle => 'اپنا بازیابی کوڈ محفوظ کریں';

  @override
  String get guardianRecoveryDescription =>
      'PIN بھول جانے پر یہ کوڈ اسے ری سیٹ کرتا ہے۔ یہ صرف ایک بار دکھایا جاتا ہے۔ اگر PIN اور کوڈ دونوں گم ہو جائیں تو واحد راستہ Scolect کا ڈیٹا ری سیٹ کرنا ہے۔';

  @override
  String get guardianRecoverySaved => 'میں نے کوڈ محفوظ کر لیا ہے';

  @override
  String get guardianRecoveryEnterCode => 'بازیابی کوڈ';

  @override
  String get guardianRecoveryAction => 'PIN ری سیٹ کریں';

  @override
  String get guardianRecoveryWrong => 'یہ کوڈ درست نہیں ہے۔';

  @override
  String get guardianDoneAction => 'ہو گیا';

  @override
  String get guardianBlockingNote =>
      'بلاکنگ کو سخت کر دیا گیا ہے تاکہ حدود صرف بتائی نہ جائیں بلکہ نافذ ہوں۔';

  @override
  String get guardianDowntimeTitle => 'ڈاؤن ٹائم';

  @override
  String get guardianDowntimeDescription =>
      'نیچے دیے گئے اوقات میں اجازت یافتہ ایپس کے سوا ہر ایپ بلاک کریں، مثلاً رات کو یا اسکول کے اوقات میں۔';

  @override
  String get guardianDowntimeAddWindow => 'وقفہ شامل کریں';

  @override
  String get guardianDowntimeEditWindow => 'وقفہ ترمیم کریں';

  @override
  String get guardianDowntimeName => 'نام';

  @override
  String get guardianDowntimeDays => 'دن';

  @override
  String get guardianDowntimeFrom => 'سے';

  @override
  String get guardianDowntimeTo => 'تک';

  @override
  String get guardianDowntimeNoWindows => 'ابھی کوئی ڈاؤن ٹائم وقفہ نہیں۔';

  @override
  String get guardianDowntimeNameDefault => 'ڈاؤن ٹائم';

  @override
  String get guardianAllowedAppsTitle => 'ہمیشہ اجازت یافتہ ایپس';

  @override
  String get guardianAllowedAppsDescription =>
      'ڈاؤن ٹائم میں قابلِ استعمال ایپس کے نام یا آئی ڈی، کاما سے الگ کریں۔ Finder، Explorer اور Scolect کی ہمیشہ اجازت ہے۔';

  @override
  String get guardianSave => 'محفوظ کریں';

  @override
  String get guardianDelete => 'حذف کریں';

  @override
  String get guardianDayMon => 'پیر';

  @override
  String get guardianDayTue => 'منگل';

  @override
  String get guardianDayWed => 'بدھ';

  @override
  String get guardianDayThu => 'جمعرات';

  @override
  String get guardianDayFri => 'جمعہ';

  @override
  String get guardianDaySat => 'ہفتہ';

  @override
  String get guardianDaySun => 'اتوار';

  @override
  String get guardianRequestsTitle => 'مزید وقت کی درخواستیں';

  @override
  String get guardianRequestsEmpty => 'کوئی درخواست زیرِ التوا نہیں۔';

  @override
  String guardianRequestWants(String app) {
    return '$app کو مزید وقت چاہیے۔';
  }

  @override
  String get guardianGrant15 => '15 منٹ';

  @override
  String get guardianGrant60 => '1 گھنٹہ';

  @override
  String get guardianGrantToday => 'آج کا باقی وقت';

  @override
  String get guardianDeny => 'مسترد کریں';

  @override
  String get guardianRequestSent => 'سرپرست سے مزید وقت مانگا گیا ہے۔';

  @override
  String get guardianLogTitle => 'سرگرمی لاگ';

  @override
  String get guardianLogDescription =>
      'مقفل ترتیبات بدلنے کی کوششیں اور دیگر واقعات، تازہ ترین پہلے۔';

  @override
  String get guardianLogEmpty => 'ابھی کچھ نہیں۔';

  @override
  String get guardianLogClear => 'لاگ صاف کریں';

  @override
  String get guardianLogWrongPin => 'غلط PIN درج کیا گیا';

  @override
  String guardianLogBlocked(String what) {
    return 'تبدیلی روک دی گئی: $what';
  }

  @override
  String guardianLogClockBack(String amount) {
    return 'گھڑی $amount پیچھے کی گئی';
  }

  @override
  String get guardianLogPolicyEdited =>
      'مقفل ترتیبات ایپ کے باہر سے بدلی گئیں اور بحال کر دی گئیں';

  @override
  String guardianLogGap(String amount) {
    return 'Scolect $amount تک نہیں چل رہا تھا';
  }

  @override
  String get guardianLogPinChanged => 'PIN تبدیل کیا گیا';

  @override
  String get guardianLogEnabled => 'والدین کا کنٹرول آن کیا گیا';

  @override
  String get guardianLogDisabled => 'والدین کا کنٹرول آف کیا گیا';

  @override
  String get guardianLogRecovered => 'بازیابی کوڈ سے PIN ری سیٹ کیا گیا';

  @override
  String guardianLogOverride(String what) {
    return 'اضافی وقت دیا گیا: $what';
  }

  @override
  String get guardianClockTitle => 'گھڑی کی درستی';

  @override
  String get guardianClockDescription =>
      'Scolect نے دیکھا کہ سسٹم کی گھڑی پیچھے کی گئی ہے اور وہ پچھلی جگہ سے گنتی جاری رکھے ہوئے ہے۔ واقعی غلط گھڑی ٹھیک کرنے کے بعد ری سیٹ کریں۔';

  @override
  String get guardianClockReset => 'ری سیٹ کریں';

  @override
  String get guardianSessionTitle => 'اتنی دیر کھلا رہے';

  @override
  String get guardianSessionDescription =>
      'PIN درج کرنے کے بعد ترتیبات کتنی دیر کھلی رہتی ہیں۔';

  @override
  String get guardianExitTitle => 'Scolect بند کریں؟';

  @override
  String get guardianExitDescription =>
      'والدین کا کنٹرول آن ہے۔ بند کرنے سے حدود اور بلاکنگ رک جاتی ہیں؛ جاری رکھنے کے لیے سرپرست PIN درج کریں۔';

  @override
  String get guardianAssistantLocked =>
      'والدین کا کنٹرول آن ہے، اس لیے معاونین آپ کا استعمال پڑھ سکتے ہیں مگر کچھ بدل نہیں سکتے۔';

  @override
  String get guardianLogQuit => 'Scolect کو ٹرے مینو سے بند کیا گیا';

  @override
  String guardianUnlockedRetry(int minutes) {
    return '$minutes منٹ کے لیے کھلا ہے۔ اپنی تبدیلی دوبارہ کریں۔';
  }

  @override
  String get guardianAskMoreTimeTitle => 'مزید وقت مانگیں';

  @override
  String get guardianAskMoreTimeDescription =>
      'ابھی بلاک ہونے والی ایپ کے لیے درخواست بھیجتا ہے۔ سرپرست PIN سے اضافی وقت دے سکتا ہے۔';

  @override
  String get guardianAskMoreTimeAction => 'مانگیں';

  @override
  String get guardianAskMoreTimeNone => 'حال ہی میں کچھ بلاک نہیں ہوا۔';

  @override
  String guardianLogClockRestored(String amount) {
    return 'گھڑی دوبارہ درست کر دی گئی ($amount)';
  }

  @override
  String guardianLogBlockedSync(String what) {
    return 'ایک براؤزر ایکسٹینشن نے حد نرم کرنے کی کوشش کی: $what';
  }

  @override
  String get trayClickTitle => 'کلک';

  @override
  String get trayClickDescription => 'ٹرے آئیکن پر بائیں کلک سے کیا ہو۔';

  @override
  String get trayClickQuickView => 'فوری منظر دکھائیں';

  @override
  String get trayClickOpenApp => 'Scolect کھولیں';

  @override
  String get traySectionTitle => 'ٹرے آئیکن';

  @override
  String get trayPopupTitle => 'فوری منظر پاپ اپ';

  @override
  String get trayPopupDescription =>
      'آج کا مختصر خلاصہ جو ٹرے آئیکن سے کھلتا ہے۔';

  @override
  String get trayDoubleClickTitle => 'ڈبل کلک';

  @override
  String get trayDoubleClickDescription =>
      'جلدی سے دو بار بائیں کلک سے کیا ہو۔';

  @override
  String get trayActionMenu => 'مینو دکھائیں';

  @override
  String get trayActionNone => 'کچھ نہ کریں';

  @override
  String get trayOptions => 'اختیارات';

  @override
  String get trayRightClickTitle => 'دائیں کلک';

  @override
  String get trayRightClickDescription =>
      'مینو یا فوری منظر کسی ایک کلک پر رہتا ہے تاکہ آپ ہمیشہ بند کر سکیں۔';

  @override
  String get mcpToolGetTraySettings => 'ٹرے آئیکن کی ترتیبات';

  @override
  String get mcpToolSetTraySettings => 'ٹرے آئیکن کی ترتیبات تبدیل کریں';

  @override
  String mcpChangeTraySettings(String details) {
    return 'ٹرے آئیکن کی ترتیبات تبدیل کریں: $details';
  }

  @override
  String trayUpdateTo(String version) {
    return '$version پر اپ ڈیٹ کریں';
  }

  @override
  String get mcpUxTitle => 'اپنی AI ایپ سے اپنے اسکرین ٹائم کے بارے میں پوچھیں';

  @override
  String get mcpUxIntro =>
      'Claude، Codex یا Cursor جیسی ایپ جوڑیں، پھر پوچھیں “اس ہفتے میں نے YouTube پر کتنا وقت گزارا؟”';

  @override
  String get mcpUxEnableDescription =>
      'صرف وہی ایپس جڑ سکتی ہیں جنہیں آپ نے اس کمپیوٹر پر سیٹ کیا ہو۔ Scolect انٹرنیٹ پر کچھ نہیں بھیجتا، مگر جڑی ہوئی ایپ پڑھی ہوئی معلومات اپنی AI کمپنی کو دے سکتی ہے۔';

  @override
  String get mcpUxOn => 'آن ہے۔ AI ایپ استعمال کرتے وقت Scolect کھلا رکھیں۔';

  @override
  String get mcpUxOff => 'بند ہے۔ کوئی ایپ کچھ نہیں پڑھ سکتی۔';

  @override
  String get mcpUxStartFailed =>
      'Scolect کنکشن شروع نہ کر سکا۔ شاید کوئی دوسرا پروگرام رکاوٹ ہے۔';

  @override
  String get mcpUxFix => 'ٹھیک کریں';

  @override
  String get mcpUxConnectTitle => '1۔ اپنی AI ایپ جوڑیں';

  @override
  String get mcpUxConnectHint =>
      'اپنی ایپ چنیں۔ Scolect قدم بہ قدم رہنمائی کرے گا۔';

  @override
  String get mcpUxOtherApp => 'کوئی اور ایپ';

  @override
  String get mcpUxAppNameHint => 'ایپ کا نام، مثلاً Cursor';

  @override
  String get mcpUxNotUsedYet => 'ابھی نہیں جڑی';

  @override
  String get mcpUxSetup => 'سیٹ اپ کے مراحل';

  @override
  String get mcpUxRemove => 'ہٹائیں';

  @override
  String get mcpUxSeeTitle => '2۔ چنیں کہ وہ کیا دیکھ سکتی ہے';

  @override
  String get mcpUxAppsHint => 'آپ کون سی ایپس کتنی دیر استعمال کرتے ہیں۔';

  @override
  String get mcpUxWebsitesHint => 'آپ کون سی ویب سائٹس کتنی دیر دیکھتے ہیں۔';

  @override
  String get mcpUxFocusHint => 'آپ کے فوکس ٹائمر سیشن۔';

  @override
  String get mcpUxLimitsHint => 'آپ کی مقرر کردہ روزانہ حدیں۔';

  @override
  String get mcpUxMorePrivate =>
      'زیادہ ذاتی معلومات۔ جب تک آپ آن نہ کریں، بند رہتی ہیں۔';

  @override
  String get mcpUxChangeTitle => '3۔ کیا وہ چیزیں بدل سکتی ہے؟';

  @override
  String get mcpUxViewOnly => 'نہیں، صرف دیکھ سکتی ہے';

  @override
  String get mcpUxViewOnlyHint => 'سوالوں کے جواب دیتی ہے، مگر کچھ نہیں بدلتی۔';

  @override
  String get mcpUxAskFirst => 'ہاں، مگر پہلے مجھ سے پوچھیں';

  @override
  String get mcpUxAskFirstHint =>
      'حدیں مقرر کرنا، زمرے ترتیب دینا یا فوکس ٹائمر چلانا۔ آپ Scolect میں منظوری دیتے ہیں اور زیادہ تر تبدیلیاں واپس لے سکتے ہیں۔';

  @override
  String get mcpUxAdvanced => 'اعلیٰ ترتیبات';

  @override
  String get mcpUxAdvancedHint => 'عام استعمال کے لیے ان کی ضرورت نہیں۔';

  @override
  String get mcpUxManual => 'دستی سیٹ اپ';

  @override
  String mcpUxDialogTitle(String app) {
    return '$app جوڑیں';
  }

  @override
  String get mcpUxDesktop1 => 'Scolect ایڈ آن محفوظ کریں۔';

  @override
  String get mcpUxSaveAddon => 'ایڈ آن محفوظ کریں';

  @override
  String get mcpUxDesktop2 =>
      'محفوظ فائل کھولیں۔ Claude Desktop انسٹال کرنے کو کہے گا۔';

  @override
  String get mcpUxDesktop3 =>
      'جب Scolect ٹوکن مانگے تو اپنا رسائی کوڈ چسپاں کریں۔';

  @override
  String mcpUxDesktopPort(String port) {
    return 'پورٹ میں $port لکھیں۔';
  }

  @override
  String get mcpUxCopyCode => 'رسائی کوڈ کاپی کریں';

  @override
  String get mcpUxTerm1 => 'سیٹ اپ کمانڈ کاپی کریں۔';

  @override
  String get mcpUxCopyCommand => 'کمانڈ کاپی کریں';

  @override
  String get mcpUxTerm2 => 'ٹرمینل کھولیں، چسپاں کریں اور Enter دبائیں۔';

  @override
  String get mcpUxCopyStep => 'ترتیبات کاپی کریں۔';

  @override
  String get mcpUxCopySettings => 'ترتیبات کاپی کریں';

  @override
  String get mcpUxCodex2 =>
      'پہلا حصہ اپنے ہوم فولڈر کی فائل .codex/config.toml میں شامل کریں۔ آخری سطر ٹرمینل میں چلائیں۔';

  @override
  String get mcpUxOther2 =>
      'اپنی ایپ میں MCP سرور کی ترتیبات کھولیں، سرور شامل کریں اور چسپاں کریں۔';

  @override
  String mcpUxRestart(String app) {
    return '$app بند کر کے دوبارہ کھولیں۔';
  }

  @override
  String get mcpUxTry => 'پھر پوچھیں: “آج میرا اسکرین ٹائم کتنا رہا؟”';

  @override
  String get mcpUxPrivate => 'رسائی کوڈ پاس ورڈ جیسا ہے۔ کسی کو نہ دیں۔';

  @override
  String get mcpUxShowDetails => 'دیکھیں کیا کاپی ہوتا ہے';

  @override
  String get mcpUxWaiting => 'آپ کی ایپ کے جڑنے کا انتظار…';

  @override
  String get mcpUxSuccess => 'جڑ گئی! Scolect کو آپ کی ایپ کا پیغام ملا۔';

  @override
  String get mcpUxNewCode => 'نیا کوڈ بنائیں';

  @override
  String get exportIncludePrivateTitle => 'نجی ایپس اور ویب سائٹس شامل کریں';

  @override
  String get exportIncludePrivateOffDescription =>
      'نجی آئٹمز فہرست اور کل میزان سے باہر رکھے جاتے ہیں۔';

  @override
  String get exportIncludePrivateWarning =>
      'فائل پاس ورڈ سے محفوظ نہیں ہے۔ اسے کھولنے والا کوئی بھی آپ کے نجی آئٹمز دیکھ سکتا ہے۔';

  @override
  String get exportIncludePrivateSetupHint =>
      'نجی آئٹمز شامل کرنے کے لیے سیٹنگز میں پرائیویٹ موڈ کا پاس ورڈ سیٹ کریں۔';

  @override
  String get exportPrivateOnlyNote =>
      'آپ نجی آئٹمز دیکھ رہے ہیں، اس لیے اس فائل میں صرف وہی ہوں گے۔';
}
