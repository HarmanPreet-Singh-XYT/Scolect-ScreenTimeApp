// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bengali Bangla (`bn`).
class AppLocalizationsBn extends AppLocalizations {
  AppLocalizationsBn([String locale = 'bn']) : super(locale);

  @override
  String get appWindowTitle =>
      'টাইমমার্ক - স্ক্রিন টাইম এবং অ্যাপ ব্যবহার ট্র্যাক করুন';

  @override
  String get appName => 'টাইমমার্ক';

  @override
  String get appTitle => 'উৎপাদনশীল স্ক্রিনটাইম';

  @override
  String get sidebarTitle => 'স্ক্রিনটাইম';

  @override
  String get sidebarSubtitle => 'ওপেন সোর্স';

  @override
  String get startupDataStoreWarningTitle =>
      'আপনার ব্যবহারের ডেটা লোড করা যায়নি';

  @override
  String startupDataStoreWarningBody(String path) {
    return 'Scolect এর ডেটা স্টোরেজ খুলতে পারেনি, তাই স্ক্রিন টাইম রেকর্ড করা হচ্ছে না। বিস্তারিত $path-এ সংরক্ষণ করা হয়েছে।';
  }

  @override
  String get trayShowWindow => 'উইন্ডো দেখান';

  @override
  String get trayStartFocusMode => 'ফোকাস মোড শুরু করুন';

  @override
  String get trayStopFocusMode => 'ফোকাস মোড বন্ধ করুন';

  @override
  String get trayReports => 'রিপোর্ট';

  @override
  String get trayAlertsLimits => 'সতর্কতা এবং সীমা';

  @override
  String get trayApplications => 'অ্যাপ্লিকেশন';

  @override
  String get trayDisableNotifications => 'বিজ্ঞপ্তি বন্ধ করুন';

  @override
  String get trayEnableNotifications => 'বিজ্ঞপ্তি চালু করুন';

  @override
  String get trayVersionPrefix => 'সংস্করণ: ';

  @override
  String trayVersion(String version) {
    return 'সংস্করণ: $version';
  }

  @override
  String get trayExit => 'বের হন';

  @override
  String get navOverview => 'সারসংক্ষেপ';

  @override
  String get navApplications => 'অ্যাপ্লিকেশন';

  @override
  String get navAlertsLimits => 'সতর্কতা এবং সীমা';

  @override
  String get navReports => 'রিপোর্ট';

  @override
  String get navFocusMode => 'ফোকাস মোড';

  @override
  String get navBrowser => 'ব্রাউজার';

  @override
  String get navSettings => 'সেটিংস';

  @override
  String get navHelp => 'সাহায্য';

  @override
  String get navPrivate => 'ব্যক্তিগত';

  @override
  String get helpTitle => 'সাহায্য';

  @override
  String get faqCategoryGeneral => 'সাধারণ প্রশ্ন';

  @override
  String get faqCategoryApplications => 'অ্যাপ্লিকেশন ব্যবস্থাপনা';

  @override
  String get faqCategoryReports => 'ব্যবহার বিশ্লেষণ এবং রিপোর্ট';

  @override
  String get faqCategoryAlerts => 'সতর্কতা এবং সীমা';

  @override
  String get faqCategoryFocusMode => 'ফোকাস মোড এবং পোমোডোরো টাইমার';

  @override
  String get faqCategorySettings => 'সেটিংস এবং কাস্টমাইজেশন';

  @override
  String get faqCategoryBrowser => 'ব্রাউজার এক্সটেনশন';

  @override
  String get faqCategoryTroubleshooting => 'সমস্যা সমাধান';

  @override
  String get faqGeneralQ1 => 'এই অ্যাপ কীভাবে স্ক্রিন টাইম ট্র্যাক করে?';

  @override
  String get faqGeneralA1 =>
      'অ্যাপটি আপনার ডিভাইসের ব্যবহার রিয়েল-টাইমে পর্যবেক্ষণ করে, বিভিন্ন অ্যাপ্লিকেশনে ব্যয় করা সময় ট্র্যাক করে। এটি আপনার ডিজিটাল অভ্যাসের ব্যাপক অন্তর্দৃষ্টি প্রদান করে, যার মধ্যে মোট স্ক্রিন টাইম, উৎপাদনশীল সময় এবং অ্যাপ্লিকেশন-নির্দিষ্ট ব্যবহার অন্তর্ভুক্ত।';

  @override
  String get faqGeneralQ2 => 'কোন অ্যাপকে \'উৎপাদনশীল\' করে তোলে?';

  @override
  String get faqGeneralA2 =>
      'আপনি \'অ্যাপ্লিকেশন\' বিভাগে ম্যানুয়ালি অ্যাপগুলিকে উৎপাদনশীল হিসাবে চিহ্নিত করতে পারেন। উৎপাদনশীল অ্যাপগুলি আপনার উৎপাদনশীলতা স্কোরে অবদান রাখে, যা কাজ-সম্পর্কিত বা উপকারী অ্যাপ্লিকেশনে ব্যয় করা স্ক্রিন টাইমের শতাংশ গণনা করে।';

  @override
  String get faqGeneralQ3 => 'স্ক্রিন টাইম ট্র্যাকিং কতটা সঠিক?';

  @override
  String get faqGeneralA3 =>
      'অ্যাপটি আপনার ডিভাইস ব্যবহারের সুনির্দিষ্ট পরিমাপ প্রদান করতে সিস্টেম-স্তরের ট্র্যাকিং ব্যবহার করে। এটি ন্যূনতম ব্যাটারি প্রভাবে প্রতিটি অ্যাপ্লিকেশনের ফোরগ্রাউন্ড সময় ক্যাপচার করে।';

  @override
  String get faqGeneralQ4 =>
      'আমি কি আমার অ্যাপ শ্রেণীবিভাগ কাস্টমাইজ করতে পারি?';

  @override
  String get faqGeneralA4 =>
      'অবশ্যই! আপনি কাস্টম ক্যাটাগরি তৈরি করতে পারেন, নির্দিষ্ট ক্যাটাগরিতে অ্যাপ বরাদ্দ করতে পারেন এবং \'অ্যাপ্লিকেশন\' বিভাগে এই বরাদ্দগুলি সহজেই পরিবর্তন করতে পারেন। এটি আরও অর্থপূর্ণ ব্যবহার বিশ্লেষণ তৈরি করতে সাহায্য করে।';

  @override
  String get faqGeneralQ5 => 'এই অ্যাপ থেকে আমি কী অন্তর্দৃষ্টি পেতে পারি?';

  @override
  String get faqGeneralA5 =>
      'অ্যাপটি ব্যাপক অন্তর্দৃষ্টি প্রদান করে যার মধ্যে উৎপাদনশীলতা স্কোর, দিনের সময় অনুযায়ী ব্যবহারের প্যাটার্ন, বিস্তারিত অ্যাপ্লিকেশন ব্যবহার, ফোকাস সেশন ট্র্যাকিং এবং গ্রাফ এবং পাই চার্টের মতো ভিজ্যুয়াল বিশ্লেষণ অন্তর্ভুক্ত যা আপনাকে আপনার ডিজিটাল অভ্যাস বুঝতে এবং উন্নত করতে সাহায্য করে।';

  @override
  String get faqGeneralQ6 =>
      'কোন কোন ভাষা সমর্থিত এবং আমি কীভাবে ভাষা পরিবর্তন করব?';

  @override
  String get faqGeneralA6 =>
      'ভাষা সেটিংসের সাধারণ বিভাগে পরিবর্তন করা যায় — সব উপলব্ধ ভাষা সেখানে তালিকাভুক্ত আছে। অনুবাদগুলো ইংরেজি থেকে AI দ্বারা তৈরি, তাই কিছু অনুবাদ নিখুঁত নাও হতে পারে। কোনো ভুল চোখে পড়লে সেটিংসের বাগ রিপোর্ট করুন বোতামের মাধ্যমে জানাতে পারেন, অথবা GitHub-এ issue খুলতে পারেন। অনুবাদে অবদান রাখতে আপনাকে স্বাগত!';

  @override
  String get faqAppsQ1 =>
      'আমি কীভাবে নির্দিষ্ট অ্যাপ ট্র্যাকিং থেকে লুকাতে পারি?';

  @override
  String get faqAppsA1 =>
      '\'অ্যাপ্লিকেশন\' বিভাগে, আপনি অ্যাপগুলির দৃশ্যমানতা টগল করতে পারেন।';

  @override
  String get faqAppsQ2 =>
      'আমি কি আমার অ্যাপ্লিকেশনগুলি অনুসন্ধান এবং ফিল্টার করতে পারি?';

  @override
  String get faqAppsA2 =>
      'হ্যাঁ, অ্যাপ্লিকেশন বিভাগে একটি অনুসন্ধান কার্যকারিতা এবং ফিল্টারিং বিকল্প অন্তর্ভুক্ত রয়েছে। আপনি ক্যাটাগরি, উৎপাদনশীলতার স্থিতি, ট্র্যাকিং স্থিতি এবং দৃশ্যমানতা অনুযায়ী অ্যাপ ফিল্টার করতে পারেন।';

  @override
  String get faqAppsQ3 => 'অ্যাপ্লিকেশনের জন্য কোন সম্পাদনা বিকল্প উপলব্ধ?';

  @override
  String get faqAppsA3 =>
      'প্রতিটি অ্যাপ্লিকেশনের জন্য, আপনি সম্পাদনা করতে পারেন: ক্যাটাগরি বরাদ্দ, উৎপাদনশীলতার স্থিতি, ব্যবহার ট্র্যাকিং, রিপোর্টে দৃশ্যমানতা এবং পৃথক দৈনিক সময়সীমা সেট করুন।';

  @override
  String get faqAppsQ4 => 'অ্যাপ্লিকেশন ক্যাটাগরি কীভাবে নির্ধারণ করা হয়?';

  @override
  String get faqAppsA4 =>
      'প্রাথমিক ক্যাটাগরিগুলি সিস্টেম-প্রস্তাবিত, কিন্তু আপনার কর্মপ্রবাহ এবং পছন্দ অনুযায়ী কাস্টম ক্যাটাগরি তৈরি, পরিবর্তন এবং বরাদ্দ করার সম্পূর্ণ নিয়ন্ত্রণ আপনার কাছে রয়েছে।';

  @override
  String get faqAppsQ5 => 'কোনো অ্যাপ খুব কম বা শূন্য সময় দেখাচ্ছে কেন?';

  @override
  String get faqAppsA5 =>
      'অ্যাপটি প্রথমবার ফোরগ্রাউন্ডে শনাক্ত হওয়ার মুহূর্ত থেকে ট্র্যাকিং শুরু হয়। আপনি যদি সদ্য Scolect ইনস্টল করে থাকেন, তবে আগের ব্যবহারের ইতিহাস পাওয়া যাবে না — শুধু এখন থেকে সময় রেকর্ড হবে। খুব কম সময় সাধারণত বোঝায় যে আপনি অল্প সময়ের জন্য ওই অ্যাপে গিয়ে আবার সরে গেছেন।';

  @override
  String get faqReportsQ1 => 'কোন ধরনের রিপোর্ট উপলব্ধ?';

  @override
  String get faqReportsA1 =>
      'রিপোর্টে অন্তর্ভুক্ত: মোট স্ক্রিন টাইম, উৎপাদনশীল সময়, সবচেয়ে ব্যবহৃত অ্যাপ, ফোকাস সেশন, দৈনিক স্ক্রিন টাইম গ্রাফ, ক্যাটাগরি ব্রেকডাউন পাই চার্ট, বিস্তারিত অ্যাপ্লিকেশন ব্যবহার, সাপ্তাহিক ব্যবহারের প্রবণতা এবং দিনের সময় অনুযায়ী ব্যবহারের প্যাটার্ন বিশ্লেষণ।';

  @override
  String get faqReportsQ2 => 'অ্যাপ্লিকেশন ব্যবহারের রিপোর্ট কতটা বিস্তারিত?';

  @override
  String get faqReportsA2 =>
      'বিস্তারিত অ্যাপ্লিকেশন ব্যবহারের রিপোর্টে দেখানো হয়: অ্যাপের নাম, ক্যাটাগরি, মোট ব্যয় করা সময়, উৎপাদনশীলতার স্থিতি এবং ব্যবহারের সারাংশ, দৈনিক সীমা, ব্যবহারের প্রবণতা এবং উৎপাদনশীলতা মেট্রিক্সের মতো গভীর অন্তর্দৃষ্টি সহ একটি \'অ্যাকশন\' বিভাগ অফার করে।';

  @override
  String get faqReportsQ3 =>
      'আমি কি সময়ের সাথে আমার ব্যবহারের প্রবণতা বিশ্লেষণ করতে পারি?';

  @override
  String get faqReportsA3 =>
      'হ্যাঁ! অ্যাপটি সপ্তাহ-থেকে-সপ্তাহ তুলনা প্রদান করে, গত সপ্তাহগুলিতে ব্যবহারের গ্রাফ, গড় দৈনিক ব্যবহার, দীর্ঘতম সেশন এবং সাপ্তাহিক মোট দেখায় যা আপনাকে আপনার ডিজিটাল অভ্যাস ট্র্যাক করতে সাহায্য করে।';

  @override
  String get faqReportsQ4 => '\'ব্যবহারের প্যাটার্ন\' বিশ্লেষণ কী?';

  @override
  String get faqReportsA4 =>
      'ব্যবহারের প্যাটার্ন আপনার স্ক্রিন টাইমকে সকাল, বিকেল, সন্ধ্যা এবং রাতের অংশে ভাগ করে। এটি আপনাকে বুঝতে সাহায্য করে যে আপনি কখন আপনার ডিভাইসে সবচেয়ে বেশি সক্রিয় এবং উন্নতির সম্ভাব্য ক্ষেত্রগুলি চিহ্নিত করতে।';

  @override
  String get faqAlertsQ1 => 'স্ক্রিন টাইম সীমা কতটা সূক্ষ্ম?';

  @override
  String get faqAlertsA1 =>
      'আপনি সামগ্রিক দৈনিক স্ক্রিন টাইম সীমা এবং পৃথক অ্যাপ সীমা সেট করতে পারেন। সীমাগুলি ঘন্টা এবং মিনিটে কনফিগার করা যেতে পারে, প্রয়োজনমতো রিসেট বা সামঞ্জস্য করার বিকল্প সহ।';

  @override
  String get faqAlertsQ2 => 'কোন বিজ্ঞপ্তি বিকল্প উপলব্ধ?';

  @override
  String get faqAlertsA2 =>
      'অ্যাপটি একাধিক বিজ্ঞপ্তি প্রকার অফার করে: স্ক্রিন টাইম অতিক্রম করলে সিস্টেম সতর্কতা, কাস্টমাইজযোগ্য বিরতিতে ঘন ঘন সতর্কতা (১, ৫, ১৫, ৩০, বা ৬০ মিনিট) এবং ফোকাস মোড, স্ক্রিন টাইম এবং অ্যাপ্লিকেশন-নির্দিষ্ট বিজ্ঞপ্তির জন্য টগল।';

  @override
  String get faqAlertsQ3 => 'আমি কি সীমা সতর্কতা কাস্টমাইজ করতে পারি?';

  @override
  String get faqAlertsA3 =>
      'হ্যাঁ, আপনি সতর্কতার ফ্রিকোয়েন্সি কাস্টমাইজ করতে পারেন, নির্দিষ্ট ধরনের সতর্কতা সক্ষম/অক্ষম করতে পারেন এবং সামগ্রিক স্ক্রিন টাইম এবং পৃথক অ্যাপ্লিকেশনের জন্য বিভিন্ন সীমা সেট করতে পারেন।';

  @override
  String get faqAlertsQ4 =>
      'আমি কি বিভিন্ন অ্যাপের জন্য আলাদা সীমা নির্ধারণ করতে পারি?';

  @override
  String get faqAlertsA4 =>
      'হ্যাঁ। অ্যাপ্লিকেশন বিভাগে যেকোনো অ্যাপের সম্পাদনা প্যানেল খুলে সেটির জন্য আলাদা দৈনিক সীমা নির্ধারণ করুন। সতর্কতা এবং সীমা বিভাগ থেকেও সরাসরি সীমা নির্ধারণ করা যায়। প্রতিটি অ্যাপের নিজস্ব স্বাধীন সীমা ও রিসেট চক্র আছে।';

  @override
  String get faqFocusQ1 => 'কোন ধরনের ফোকাস মোড উপলব্ধ?';

  @override
  String get faqFocusA1 =>
      'উপলব্ধ মোডগুলির মধ্যে রয়েছে ডিপ ওয়ার্ক (দীর্ঘ ফোকাসড সেশন), কুইক টাস্ক (কাজের সংক্ষিপ্ত বিস্ফোরণ) এবং রিডিং মোড। প্রতিটি মোড আপনাকে আপনার কাজ এবং বিরতির সময় কার্যকরভাবে গঠন করতে সাহায্য করে।';

  @override
  String get faqFocusQ2 => 'পোমোডোরো টাইমার কতটা নমনীয়?';

  @override
  String get faqFocusA2 =>
      'টাইমারটি অত্যন্ত কাস্টমাইজযোগ্য। আপনি কাজের সময়কাল, সংক্ষিপ্ত বিরতির দৈর্ঘ্য এবং দীর্ঘ বিরতির সময়কাল সামঞ্জস্য করতে পারেন। অতিরিক্ত বিকল্পগুলির মধ্যে পরবর্তী সেশনের জন্য অটো-স্টার্ট এবং বিজ্ঞপ্তি সেটিংস অন্তর্ভুক্ত।';

  @override
  String get faqFocusQ3 => 'ফোকাস মোড ইতিহাস কী দেখায়?';

  @override
  String get faqFocusA3 =>
      'ফোকাস মোড ইতিহাস দৈনিক ফোকাস সেশন ট্র্যাক করে, প্রতিদিন সেশনের সংখ্যা, প্রবণতা গ্রাফ, গড় সেশনের সময়কাল, মোট ফোকাস সময় এবং কাজের সেশন, সংক্ষিপ্ত বিরতি এবং দীর্ঘ বিরতির ব্রেকডাউন সহ একটি সময় বিতরণ পাই চার্ট দেখায়।';

  @override
  String get faqFocusQ4 =>
      'আমি কি আমার ফোকাস সেশনের অগ্রগতি ট্র্যাক করতে পারি?';

  @override
  String get faqFocusA4 =>
      'অ্যাপটিতে প্লে/পজ, রিলোড এবং সেটিংস বোতাম সহ একটি বৃত্তাকার টাইমার UI রয়েছে। আপনি সহজাত নিয়ন্ত্রণগুলির সাথে সহজেই আপনার ফোকাস সেশনগুলি ট্র্যাক এবং পরিচালনা করতে পারেন।';

  @override
  String get faqSettingsQ1 => 'কোন কাস্টমাইজেশন বিকল্প উপলব্ধ?';

  @override
  String get faqSettingsA1 =>
      'কাস্টমাইজেশনে অন্তর্ভুক্ত থিম নির্বাচন (সিস্টেম, লাইট, ডার্ক), ভাষা সেটিংস, স্টার্টআপ আচরণ, ব্যাপক বিজ্ঞপ্তি নিয়ন্ত্রণ এবং ডেটা মুছে ফেলা বা সেটিংস রিসেট করার মতো ডেটা ব্যবস্থাপনা বিকল্প।';

  @override
  String get faqSettingsQ2 =>
      'আমি কীভাবে প্রতিক্রিয়া প্রদান করতে বা সমস্যা রিপোর্ট করতে পারি?';

  @override
  String get faqSettingsA2 =>
      'সেটিংস বিভাগের নীচে, আপনি বাগ রিপোর্ট, প্রতিক্রিয়া জমা দিন বা সাপোর্টে যোগাযোগ করার বোতাম পাবেন। এগুলি আপনাকে উপযুক্ত সাপোর্ট চ্যানেলে পুনঃনির্দেশ করবে।';

  @override
  String get faqSettingsQ3 => 'আমি যখন আমার ডেটা মুছে ফেলি তখন কী হয়?';

  @override
  String get faqSettingsA3 =>
      'ডেটা মুছে ফেলা আপনার সমস্ত ব্যবহারের পরিসংখ্যান, ফোকাস সেশন ইতিহাস এবং কাস্টম সেটিংস রিসেট করবে। এটি নতুন করে শুরু করতে বা সমস্যা সমাধানের জন্য দরকারী।';

  @override
  String get faqSettingsQ4 =>
      'আমি কীভাবে বাগ রিপোর্ট করব বা প্রতিক্রিয়া পাঠাব?';

  @override
  String get faqSettingsA4 =>
      'সেটিংস বিভাগের একদম নিচে স্ক্রল করুন — সেখানে বাগ রিপোর্ট করুন, প্রতিক্রিয়া জমা দিন এবং সাপোর্টে যোগাযোগ করুন বোতাম পাবেন। এগুলো আপনার ব্রাউজারে সংশ্লিষ্ট লিংক খোলে। আপনি সরাসরি Scolect-এর GitHub রিপোজিটরিতেও issue খুলতে পারেন।';

  @override
  String get faqBrowserQ1 => 'ব্রাউজার এক্সটেনশন কী ট্র্যাক করে?';

  @override
  String get faqBrowserA1 =>
      'এক্সটেনশন আপনার দেখা প্রতিটি ওয়েবসাইটের ডোমেইন এবং সেখানে কাটানো সময় ট্র্যাক করে, এর মধ্যে প্রতি ডোমেইনে প্রতিদিনের ভিজিট সংখ্যাও আছে। সব ডেটা আপনার ব্রাউজারের স্টোরেজে স্থানীয়ভাবে সংরক্ষিত থাকে — কিছুই আপনার ডিভাইস থেকে বাইরে যায় না।';

  @override
  String get faqBrowserQ2 =>
      'এক্সটেনশনের মোডগুলো (স্ট্যান্ডঅ্যালোন, শুধু ট্র্যাকার, হাইব্রিড) কী?';

  @override
  String get faqBrowserA2 =>
      'স্ট্যান্ডঅ্যালোন মোডে এক্সটেনশন নিজস্ব ড্যাশবোর্ড নিয়ে স্বাধীনভাবে চলে এবং ডেস্কটপ অ্যাপের সাথে সংযুক্ত থাকে না। শুধু ট্র্যাকার মোড আপনার ব্রাউজার ব্যবহারের ডেটা Scolect ডেস্কটপ অ্যাপে পাঠায় যাতে তা নেটিভ অ্যাপ ট্র্যাকিংয়ের সাথে একত্র হয়, কিন্তু এক্সটেনশন ড্যাশবোর্ড ব্যবহৃত হয় না। হাইব্রিড মোড উভয়ই করে — এক্সটেনশনের নিজস্ব ড্যাশবোর্ড থাকে এবং এটি ডেটা ডেস্কটপ অ্যাপের সাথে সিঙ্কও করে।';

  @override
  String get faqBrowserQ3 =>
      'এক্সটেনশন কীভাবে ডেস্কটপ অ্যাপের সাথে সংযুক্ত হয়?';

  @override
  String get faqBrowserA3 =>
      'ডেস্কটপ অ্যাপ পোর্ট 46000-এ একটি স্থানীয় HTTP সার্ভার চালায় (সেটিংসে পরিবর্তনযোগ্য)। এক্সটেনশন শুধু ট্র্যাকার বা হাইব্রিড মোডে থাকলে এটি নিয়মিত বিরতিতে আপনার ব্রাউজিং ডেটা ওই ঠিকানায় পাঠায়। দুটি অ্যাপই একই মেশিনে চালু থাকতে হবে। ডেস্কটপ অ্যাপ খোলা না থাকলেও এক্সটেনশন স্থানীয়ভাবে ট্র্যাক করতে থাকে এবং পরের বার সংযোগ স্থাপিত হলে সিঙ্ক করবে।';

  @override
  String get faqBrowserQ4 => 'একটি ওয়েবসাইট ব্লক হচ্ছে কেন?';

  @override
  String get faqBrowserA4 =>
      'কোনো সাইট তার দৈনিক সময়সীমায় পৌঁছালে এবং ওই সীমার জন্য ব্লকিং চালু থাকলে সেটি ব্লক হয়। আপনি মধ্যরাত পর্যন্ত কাউন্টডাউনসহ একটি ব্লক পেজ দেখবেন, তখন সীমা রিসেট হয়। সঙ্গে সঙ্গে আনব্লক করতে ডেস্কটপ অ্যাপের সতর্কতা এবং সীমা-তে গিয়ে ওই সাইটের সীমা বাড়ান বা সরিয়ে দিন, অথবা ব্লকিং বন্ধ করুন।';

  @override
  String get faqBrowserQ5 =>
      'এক্সটেনশন কি ইনকগনিটো / প্রাইভেট মোডে ট্র্যাক করে?';

  @override
  String get faqBrowserA5 =>
      'না। ডিফল্টভাবে Chrome এক্সটেনশনের ইনকগনিটো ট্যাবে অ্যাক্সেস থাকে না। আপনি যদি Chrome-এর এক্সটেনশন সেটিংসে এক্সটেনশনকে ইনকগনিটো অ্যাক্সেস স্পষ্টভাবে দেন, তবে এটি ওই ট্যাবগুলোও ট্র্যাক করবে — তবে আপনার গোপনীয়তার প্রতি সম্মান জানিয়ে এটি ডিফল্টভাবে বন্ধ থাকে।';

  @override
  String get faqBrowserQ6 => 'আমার ওয়েবসাইট ব্যবহারের ডেটা কোথায় দেখতে পারি?';

  @override
  String get faqBrowserA6 =>
      'ব্রাউজার টুলবারে Scolect আইকনে ক্লিক করে ড্যাশবোর্ড খুলুন নির্বাচন করে, অথবা এক্সটেনশনের ইনডেক্স পেজে গিয়ে এক্সটেনশন ড্যাশবোর্ড খুলুন। ওয়েবসাইট ট্যাবে সব ট্র্যাক করা ডোমেইন কাটানো সময়, ভিজিট সংখ্যা এবং প্রতিটি সাইটের ৭ দিনের ইতিহাস চার্টসহ দেখায়। আপনি এই ডেটা Excel-এ এক্সপোর্টও করতে পারেন।';

  @override
  String get faqTroubleQ1 => 'ডেটা দেখা যাচ্ছে না, হাইভ খুলছে না ত্রুটি';

  @override
  String get faqTroubleA1 =>
      'সমস্যাটি জানা আছে, অস্থায়ী সমাধান হল সেটিংসের মাধ্যমে ডেটা মুছে ফেলা এবং যদি এটি কাজ না করে তবে ডকুমেন্টসে যান এবং নিম্নলিখিত ফাইলগুলি মুছে ফেলুন যদি সেগুলি বিদ্যমান থাকে - harman_screentime_app_usage_box.hive এবং harman_screentime_app_usage.lock, আপনাকে অ্যাপটি সর্বশেষ সংস্করণে আপডেট করার পরামর্শ দেওয়া হচ্ছে।';

  @override
  String get faqTroubleQ2 => 'অ্যাপ প্রতিটি স্টার্টআপে খোলে, কী করব?';

  @override
  String get faqTroubleA2 =>
      'এটি একটি জানা সমস্যা যা Windows 10-এ ঘটে, অস্থায়ী সমাধান হল সেটিংসে মিনিমাইজড হিসাবে লঞ্চ সক্ষম করা যাতে এটি মিনিমাইজড হিসাবে চালু হয়।';

  @override
  String get faqTroubleQ3 =>
      'ব্রাউজার এক্সটেনশন কোনো ওয়েবসাইট ডেটা দেখাচ্ছে না';

  @override
  String get faqTroubleA3 =>
      'এক্সটেনশন ইনস্টল করার পর অন্তত একটি ওয়েবসাইট দেখেছেন কি না নিশ্চিত করুন — ইনস্টলের আগের কোনো ঐতিহাসিক ডেটা নেই। এক্সটেনশনের প্রয়োজনীয় অনুমতি আছে কি না দেখুন (সময় ট্র্যাক করতে সব URL-এ অ্যাক্সেস লাগে)। ড্যাশবোর্ড খোলা কিন্তু ফাঁকা থাকলে ড্যাশবোর্ড ট্যাব বন্ধ করে আবার খুলে দেখুন। সমস্যা থেকে গেলে এক্সটেনশন সরিয়ে আবার ইনস্টল করুন।';

  @override
  String get faqTroubleQ4 => 'এক্সটেনশন ও ডেস্কটপ অ্যাপ সিঙ্ক হচ্ছে না';

  @override
  String get faqTroubleA4 =>
      'নিশ্চিত করুন ডেস্কটপ অ্যাপ চালু আছে এবং এক্সটেনশন মোড শুধু ট্র্যাকার বা হাইব্রিড (স্ট্যান্ডঅ্যালোন নয়) করা আছে। দুই জায়গাতেই পোর্ট নম্বর দেখুন — ডেস্কটপ অ্যাপের সেটিংস ও এক্সটেনশনের সেটিংসে একই পোর্ট (ডিফল্ট 46000) দেখাতে হবে। ফায়ারওয়াল বা অ্যান্টিভাইরাস স্থানীয় সংযোগ ব্লক করতে পারে; পরীক্ষার জন্য সেগুলো সাময়িকভাবে বন্ধ করে দেখুন। সিঙ্ক সক্রিয় থাকলে এক্সটেনশন একটি সংযোগ সূচক দেখাবে।';

  @override
  String get usageAnalytics => 'ব্যবহার বিশ্লেষণ';

  @override
  String get last7Days => 'গত ৭ দিন';

  @override
  String get lastMonth => 'গত মাস';

  @override
  String get last3Months => 'গত ৩ মাস';

  @override
  String get lifetime => 'সারাজীবন';

  @override
  String get custom => 'কাস্টম';

  @override
  String get loadingAnalyticsData => 'বিশ্লেষণ ডেটা লোড হচ্ছে...';

  @override
  String get tryAgain => 'আবার চেষ্টা করুন';

  @override
  String get failedToInitialize =>
      'বিশ্লেষণ শুরু করতে ব্যর্থ। অনুগ্রহ করে অ্যাপ্লিকেশনটি পুনরায় চালু করুন।';

  @override
  String unexpectedError(String error) {
    return 'একটি অপ্রত্যাশিত ত্রুটি ঘটেছে: $error। অনুগ্রহ করে পরে আবার চেষ্টা করুন।';
  }

  @override
  String errorLoadingAnalytics(String error) {
    return 'বিশ্লেষণ ডেটা লোড করতে ত্রুটি: $error। অনুগ্রহ করে আপনার সংযোগ পরীক্ষা করুন এবং আবার চেষ্টা করুন।';
  }

  @override
  String get customDialogTitle => 'কাস্টম';

  @override
  String get dateRange => 'তারিখ পরিসর:';

  @override
  String get specificDate => 'নির্দিষ্ট তারিখ';

  @override
  String get startDate => 'শুরুর তারিখ: ';

  @override
  String get endDate => 'শেষ তারিখ: ';

  @override
  String get date => 'তারিখ';

  @override
  String get cancel => 'বাতিল করুন';

  @override
  String get apply => 'প্রয়োগ করুন';

  @override
  String get ok => 'ঠিক আছে';

  @override
  String get invalidDateRange => 'অবৈধ তারিখ পরিসীমা';

  @override
  String get startDateBeforeEndDate =>
      'শুরুর তারিখ শেষ তারিখের আগে বা সমান হতে হবে।';

  @override
  String get totalScreenTime => 'মোট স্ক্রিন সময়';

  @override
  String get productiveTime => 'উৎপাদনশীল সময়';

  @override
  String get mostUsedApp => 'সবচেয়ে বেশি ব্যবহৃত অ্যাপ';

  @override
  String get focusSessions => 'ফোকাস সেশন';

  @override
  String positiveComparison(String percent) {
    return '+$percent% বনাম পূর্ববর্তী সময়কাল';
  }

  @override
  String negativeComparison(String percent) {
    return '$percent% বনাম পূর্ববর্তী সময়কাল';
  }

  @override
  String iconLabel(String title) {
    return '$title আইকন';
  }

  @override
  String get dailyScreenTime => 'দৈনিক স্ক্রিন সময়';

  @override
  String get categoryBreakdown => 'বিভাগ বিশ্লেষণ';

  @override
  String get noDataAvailable => 'কোন ডেটা উপলব্ধ নেই';

  @override
  String sectionLabel(String title) {
    return '$title বিভাগ';
  }

  @override
  String get detailedApplicationUsage => 'বিস্তারিত অ্যাপ্লিকেশন ব্যবহার';

  @override
  String get searchApplications => 'অ্যাপ্লিকেশন অনুসন্ধান করুন';

  @override
  String get nameHeader => 'নাম';

  @override
  String get categoryHeader => 'ক্যাটাগরি';

  @override
  String get totalTimeHeader => 'মোট সময়';

  @override
  String get productivityHeader => 'উৎপাদনশীলতা';

  @override
  String get actionsHeader => 'অ্যাকশন';

  @override
  String sortByOption(String option) {
    return 'সাজান: $option';
  }

  @override
  String get sortByName => 'নাম';

  @override
  String get sortByCategory => 'ক্যাটাগরি';

  @override
  String get sortByUsage => 'ব্যবহার';

  @override
  String get productive => 'উৎপাদনশীল';

  @override
  String get nonProductive => 'অ-উৎপাদনশীল';

  @override
  String get noApplicationsMatch =>
      'আপনার অনুসন্ধান মানদণ্ডের সাথে কোন অ্যাপ্লিকেশন মেলেনি';

  @override
  String get viewDetails => 'বিস্তারিত দেখুন';

  @override
  String get usageSummary => 'ব্যবহারের সারাংশ';

  @override
  String get usageOverPastWeek => 'গত সপ্তাহের ব্যবহার';

  @override
  String get usagePatternByTimeOfDay =>
      'দিনের সময় অনুযায়ী ব্যবহারের প্যাটার্ন';

  @override
  String get patternAnalysis => 'প্যাটার্ন বিশ্লেষণ';

  @override
  String get today => 'আজ';

  @override
  String get dailyLimit => 'দৈনিক সীমা';

  @override
  String get noLimit => 'কোন সীমা নেই';

  @override
  String get usageTrend => 'ব্যবহারের প্রবণতা';

  @override
  String get productivity => 'উৎপাদনশীলতা';

  @override
  String get increasing => 'বৃদ্ধি পাচ্ছে';

  @override
  String get decreasing => 'হ্রাস পাচ্ছে';

  @override
  String get stable => 'স্থিতিশীল';

  @override
  String get avgDailyUsage => 'গড় দৈনিক ব্যবহার';

  @override
  String get longestSession => 'দীর্ঘতম সেশন';

  @override
  String get weeklyTotal => 'সাপ্তাহিক মোট';

  @override
  String get noHistoricalData => 'কোন ঐতিহাসিক ডেটা উপলব্ধ নেই';

  @override
  String get morning => 'সকাল (৬-১২)';

  @override
  String get afternoon => 'বিকেল (১২-৫)';

  @override
  String get evening => 'সন্ধ্যা (৫-৯)';

  @override
  String get night => 'রাত (৯-৬)';

  @override
  String get usageInsights => 'ব্যবহারের অন্তর্দৃষ্টি';

  @override
  String get limitStatus => 'সীমার স্থিতি';

  @override
  String get close => 'বন্ধ করুন';

  @override
  String primaryUsageTime(String appName, String timeOfDay) {
    return 'আপনি প্রধানত $timeOfDay-এ $appName ব্যবহার করেন।';
  }

  @override
  String significantIncrease(String percentage) {
    return 'পূর্ববর্তী সময়কালের তুলনায় আপনার ব্যবহার উল্লেখযোগ্যভাবে বেড়েছে ($percentage%)।';
  }

  @override
  String get trendingUpward =>
      'পূর্ববর্তী সময়কালের তুলনায় আপনার ব্যবহার ঊর্ধ্বমুখী।';

  @override
  String significantDecrease(String percentage) {
    return 'পূর্ববর্তী সময়কালের তুলনায় আপনার ব্যবহার উল্লেখযোগ্যভাবে কমেছে ($percentage%)।';
  }

  @override
  String get trendingDownward =>
      'পূর্ববর্তী সময়কালের তুলনায় আপনার ব্যবহার নিম্নমুখী।';

  @override
  String get consistentUsage =>
      'পূর্ববর্তী সময়কালের তুলনায় আপনার ব্যবহার সামঞ্জস্যপূর্ণ রয়েছে।';

  @override
  String get markedAsProductive =>
      'এটি আপনার সেটিংসে একটি উৎপাদনশীল অ্যাপ হিসাবে চিহ্নিত।';

  @override
  String get markedAsNonProductive =>
      'এটি আপনার সেটিংসে একটি অ-উৎপাদনশীল অ্যাপ হিসাবে চিহ্নিত।';

  @override
  String mostActiveTime(String time) {
    return 'আপনার সবচেয়ে সক্রিয় সময় প্রায় $time।';
  }

  @override
  String get noLimitSet =>
      'এই অ্যাপ্লিকেশনের জন্য কোন ব্যবহার সীমা সেট করা হয়নি।';

  @override
  String get limitReached => 'আপনি এই অ্যাপ্লিকেশনের দৈনিক সীমায় পৌঁছে গেছেন।';

  @override
  String aboutToReachLimit(String remainingTime) {
    return 'আপনি আপনার দৈনিক সীমায় প্রায় পৌঁছে যাচ্ছেন, মাত্র $remainingTime বাকি।';
  }

  @override
  String percentOfLimitUsed(int percent, String remainingTime) {
    return 'আপনি আপনার দৈনিক সীমার $percent% ব্যবহার করেছেন, $remainingTime বাকি।';
  }

  @override
  String remainingTime(String time) {
    return 'আপনার দৈনিক সীমা থেকে $time বাকি।';
  }

  @override
  String get todayChart => 'আজ';

  @override
  String hourPeriodAM(int hour) {
    return '$hour AM';
  }

  @override
  String hourPeriodPM(int hour) {
    return '$hour PM';
  }

  @override
  String durationHoursMinutes(int hours, int minutes) {
    return '$hoursঘ $minutesমি';
  }

  @override
  String durationMinutesOnly(int minutes) {
    return '$minutesমি';
  }

  @override
  String get alertsLimitsTitle => 'সতর্কতা এবং সীমা';

  @override
  String get notificationsSettings => 'বিজ্ঞপ্তি সেটিংস';

  @override
  String get overallScreenTimeLimit => 'সামগ্রিক স্ক্রিন টাইম সীমা';

  @override
  String get applicationLimits => 'অ্যাপ্লিকেশন সীমা';

  @override
  String get popupAlerts => 'পপ-আপ সতর্কতা';

  @override
  String get frequentAlerts => 'ঘন ঘন সতর্কতা';

  @override
  String get soundAlerts => 'শব্দ সতর্কতা';

  @override
  String get systemAlerts => 'সিস্টেম সতর্কতা';

  @override
  String get dailyTotalLimit => 'দৈনিক মোট সীমা: ';

  @override
  String get hours => 'ঘন্টা';

  @override
  String get minutes => 'মিনিট';

  @override
  String get currentUsage => 'বর্তমান ব্যবহার: ';

  @override
  String get tableName => 'নাম';

  @override
  String get tableCategory => 'ক্যাটাগরি';

  @override
  String get tableDailyLimit => 'দৈনিক সীমা';

  @override
  String get tableCurrentUsage => 'বর্তমান ব্যবহার';

  @override
  String get tableStatus => 'স্থিতি';

  @override
  String get tableActions => 'অ্যাকশন';

  @override
  String get addLimit => 'সীমা যোগ করুন';

  @override
  String get noApplicationsToDisplay =>
      'প্রদর্শন করার জন্য কোন অ্যাপ্লিকেশন নেই';

  @override
  String get statusActive => 'সক্রিয়';

  @override
  String get statusOff => 'বন্ধ';

  @override
  String get durationNone => 'কোনটি নয়';

  @override
  String get addApplicationLimit => 'অ্যাপ্লিকেশন সীমা যোগ করুন';

  @override
  String get selectApplication => 'অ্যাপ্লিকেশন নির্বাচন করুন';

  @override
  String get selectApplicationPlaceholder => 'একটি অ্যাপ্লিকেশন নির্বাচন করুন';

  @override
  String get enableLimit => 'সীমা সক্ষম করুন: ';

  @override
  String editLimitTitle(String appName) {
    return 'সীমা সম্পাদনা: $appName';
  }

  @override
  String failedToLoadData(String error) {
    return 'ডেটা লোড করতে ব্যর্থ: $error';
  }

  @override
  String get resetSettingsTitle => 'সেটিংস রিসেট করবেন?';

  @override
  String get resetSettingsContent =>
      'আপনি যদি সেটিংস রিসেট করেন, আপনি এটি পুনরুদ্ধার করতে পারবেন না। আপনি কি এটি রিসেট করতে চান?';

  @override
  String get resetAll => 'সব রিসেট করুন';

  @override
  String get refresh => 'রিফ্রেশ করুন';

  @override
  String get save => 'সংরক্ষণ করুন';

  @override
  String get add => 'যোগ করুন';

  @override
  String get error => 'ত্রুটি';

  @override
  String get retry => 'পুনরায় চেষ্টা করুন';

  @override
  String get applicationsTitle => 'অ্যাপ্লিকেশন';

  @override
  String get searchApplication => 'অ্যাপ্লিকেশন অনুসন্ধান করুন';

  @override
  String get tracking => 'ট্র্যাক করা';

  @override
  String get hiddenVisible => 'লুকানো/দৃশ্যমান';

  @override
  String get selectCategory => 'একটি ক্যাটাগরি নির্বাচন করুন';

  @override
  String get allCategories => 'সব';

  @override
  String get tableScreenTime => 'স্ক্রিন টাইম';

  @override
  String get tableTracking => 'ট্র্যাকিং';

  @override
  String get tableHidden => 'লুকানো';

  @override
  String get tableEdit => 'সম্পাদনা';

  @override
  String editAppTitle(String appName) {
    return '$appName সম্পাদনা করুন';
  }

  @override
  String get categorySection => 'ক্যাটাগরি';

  @override
  String get customCategory => 'কাস্টম';

  @override
  String get customCategoryPlaceholder => 'কাস্টম ক্যাটাগরির নাম লিখুন';

  @override
  String get uncategorized => 'শ্রেণীবিহীন';

  @override
  String get isProductive => 'উৎপাদনশীল';

  @override
  String get trackUsage => 'ব্যবহার ট্র্যাক করুন';

  @override
  String get visibleInReports => 'রিপোর্টে দৃশ্যমান';

  @override
  String get timeLimitsSection => 'সময় সীমা';

  @override
  String get enableDailyLimit => 'দৈনিক সীমা সক্ষম করুন';

  @override
  String get setDailyTimeLimit => 'দৈনিক সময় সীমা সেট করুন:';

  @override
  String get saveChanges => 'পরিবর্তন সংরক্ষণ করুন';

  @override
  String errorLoadingData(String error) {
    return 'ওভারভিউ ডেটা লোড করতে ত্রুটি: $error';
  }

  @override
  String get focusModeTitle => 'ফোকাস মোড';

  @override
  String get historySection => 'ইতিহাস';

  @override
  String get trendsSection => 'প্রবণতা';

  @override
  String get timeDistributionSection => 'সময় বিতরণ';

  @override
  String get sessionHistorySection => 'সেশন ইতিহাস';

  @override
  String get workSession => 'কাজের সেশন';

  @override
  String get shortBreak => 'সংক্ষিপ্ত বিরতি';

  @override
  String get longBreak => 'দীর্ঘ বিরতি';

  @override
  String get dateHeader => 'তারিখ';

  @override
  String get durationHeader => 'সময়কাল';

  @override
  String get monday => 'সোমবার';

  @override
  String get tuesday => 'মঙ্গলবার';

  @override
  String get wednesday => 'বুধবার';

  @override
  String get thursday => 'বৃহস্পতিবার';

  @override
  String get friday => 'শুক্রবার';

  @override
  String get saturday => 'শনিবার';

  @override
  String get sunday => 'রবিবার';

  @override
  String get focusModeSettingsTitle => 'ফোকাস মোড সেটিংস';

  @override
  String get modeCustom => 'কাস্টম';

  @override
  String get modeDeepWork => 'ডিপ ওয়ার্ক (৬০ মিনিট)';

  @override
  String get modeQuickTasks => 'কুইক টাস্ক (২৫ মিনিট)';

  @override
  String get modeReading => 'রিডিং (৪৫ মিনিট)';

  @override
  String workDurationLabel(int minutes) {
    return 'কাজের সময়কাল: $minutes মিনিট';
  }

  @override
  String shortBreakLabel(int minutes) {
    return 'সংক্ষিপ্ত বিরতি';
  }

  @override
  String longBreakLabel(int minutes) {
    return 'দীর্ঘ বিরতি';
  }

  @override
  String get autoStartNextSession => 'পরবর্তী সেশন অটো-স্টার্ট করুন';

  @override
  String get blockDistractions => 'ফোকাস মোডের সময় বিভ্রান্তি ব্লক করুন';

  @override
  String get enableNotifications => 'বিজ্ঞপ্তি সক্ষম করুন';

  @override
  String get saved => 'সংরক্ষিত';

  @override
  String errorLoadingFocusModeData(String error) {
    return 'ফোকাস মোড ডেটা লোড করতে ত্রুটি: $error';
  }

  @override
  String get overviewTitle => 'আজকের সারসংক্ষেপ';

  @override
  String get startFocusMode => 'ফোকাস মোড শুরু করুন';

  @override
  String get loadingProductivityData => 'আপনার উৎপাদনশীলতা ডেটা লোড হচ্ছে...';

  @override
  String get noActivityDataAvailable => 'এখনও কোন কার্যকলাপ ডেটা উপলব্ধ নেই';

  @override
  String get startUsingApplications =>
      'স্ক্রিন টাইম এবং উৎপাদনশীলতা ট্র্যাক করতে আপনার অ্যাপ্লিকেশনগুলি ব্যবহার শুরু করুন।';

  @override
  String get refreshData => 'ডেটা রিফ্রেশ করুন';

  @override
  String get topApplications => 'শীর্ষ অ্যাপ্লিকেশন';

  @override
  String get noAppUsageDataAvailable =>
      'এখনও কোন অ্যাপ্লিকেশন ব্যবহারের ডেটা উপলব্ধ নেই';

  @override
  String get noApplicationDataAvailable => 'কোন অ্যাপ্লিকেশন ডেটা উপলব্ধ নেই';

  @override
  String get noCategoryDataAvailable => 'কোন ক্যাটাগরি ডেটা উপলব্ধ নেই';

  @override
  String get noApplicationLimitsSet => 'কোন অ্যাপ্লিকেশন সীমা সেট করা নেই';

  @override
  String get screenLabel => 'স্ক্রিন';

  @override
  String get timeLabel => 'সময়';

  @override
  String get productiveLabel => 'উৎপাদনশীল';

  @override
  String get scoreLabel => 'স্কোর';

  @override
  String get defaultNone => 'কোনটি নয়';

  @override
  String get defaultTime => '০ঘ ০মি';

  @override
  String get defaultCount => '০';

  @override
  String get unknownApp => 'অজানা';

  @override
  String get settingsTitle => 'সেটিংস';

  @override
  String get generalSection => 'সাধারণ';

  @override
  String get notificationsSection => 'বিজ্ঞপ্তি';

  @override
  String get dataSection => 'ডেটা';

  @override
  String get versionSection => 'সংস্করণ';

  @override
  String get languageTitle => 'ভাষা';

  @override
  String get languageDescription => 'অ্যাপ্লিকেশনের ভাষা';

  @override
  String get startupBehaviourTitle => 'স্টার্টআপ আচরণ';

  @override
  String get startupBehaviourDescription => 'OS স্টার্টআপে লঞ্চ করুন';

  @override
  String get launchMinimizedTitle => 'মিনিমাইজড হিসাবে লঞ্চ করুন';

  @override
  String get launchMinimizedDescription =>
      'সিস্টেম ট্রেতে অ্যাপ্লিকেশন শুরু করুন (Windows 10-এর জন্য প্রস্তাবিত)';

  @override
  String get browserExtensionTitle => 'ব্রাউজার এক্সটেনশন';

  @override
  String get browserExtensionDescription =>
      'Scolect ব্রাউজার এক্সটেনশনকে সংযুক্ত হতে এবং ওয়েবসাইট ব্যবহারের ডেটা সিঙ্ক করতে অনুমতি দিন';

  @override
  String get crashReportingTitle => 'ক্র্যাশ রিপোর্টিং';

  @override
  String get crashReportingDescription =>
      'Scolect উন্নত করতে সাহায্য করার জন্য বেনামী ক্র্যাশ রিপোর্ট পাঠান। এতে কোনো ব্যক্তিগত ডেটা বা ব্যবহারের ইতিহাস অন্তর্ভুক্ত নেই।';

  @override
  String get notificationsTitle => 'বিজ্ঞপ্তি';

  @override
  String get notificationsAllDescription => 'অ্যাপ্লিকেশনের সমস্ত বিজ্ঞপ্তি';

  @override
  String get focusModeNotificationsTitle => 'ফোকাস মোড';

  @override
  String get focusModeNotificationsDescription =>
      'ফোকাস মোডের জন্য সমস্ত বিজ্ঞপ্তি';

  @override
  String get screenTimeNotificationsTitle => 'স্ক্রিন টাইম';

  @override
  String get screenTimeNotificationsDescription =>
      'স্ক্রিন টাইম সীমাবদ্ধতার জন্য সমস্ত বিজ্ঞপ্তি';

  @override
  String get appScreenTimeNotificationsTitle => 'অ্যাপ্লিকেশন স্ক্রিন টাইম';

  @override
  String get appScreenTimeNotificationsDescription =>
      'অ্যাপ্লিকেশন স্ক্রিন টাইম সীমাবদ্ধতার জন্য সমস্ত বিজ্ঞপ্তি';

  @override
  String get frequentAlertsTitle => 'ঘন ঘন সতর্কতার বিরতি';

  @override
  String get frequentAlertsDescription =>
      'ঘন ঘন বিজ্ঞপ্তির জন্য বিরতি সেট করুন (মিনিট)';

  @override
  String get clearDataTitle => 'ডেটা মুছে ফেলুন';

  @override
  String get clearDataDescription =>
      'সমস্ত ইতিহাস এবং অন্যান্য সম্পর্কিত ডেটা মুছে ফেলুন';

  @override
  String get resetSettingsTitle2 => 'সেটিংস রিসেট করুন';

  @override
  String get resetSettingsDescription => 'সমস্ত সেটিংস রিসেট করুন';

  @override
  String get versionTitle => 'সংস্করণ';

  @override
  String get versionDescription => 'অ্যাপের বর্তমান সংস্করণ';

  @override
  String get contactButton => 'যোগাযোগ';

  @override
  String get reportBugButton => 'বাগ রিপোর্ট করুন';

  @override
  String get submitFeedbackButton => 'প্রতিক্রিয়া জমা দিন';

  @override
  String get githubButton => 'গিটহাব';

  @override
  String get clearDataDialogTitle => 'ডেটা মুছে ফেলবেন?';

  @override
  String get clearDataDialogContent =>
      'এটি সমস্ত ইতিহাস এবং সম্পর্কিত ডেটা মুছে ফেলবে। আপনি এটি পুনরুদ্ধার করতে পারবেন না। আপনি কি এগিয়ে যেতে চান?';

  @override
  String get clearDataButtonLabel => 'ডেটা মুছে ফেলুন';

  @override
  String get resetSettingsDialogTitle => 'সেটিংস রিসেট করবেন?';

  @override
  String get resetSettingsDialogContent =>
      'এটি সমস্ত সেটিংস তাদের ডিফল্ট মানে রিসেট করবে। আপনি কি এগিয়ে যেতে চান?';

  @override
  String get resetButtonLabel => 'রিসেট';

  @override
  String get cancelButton => 'বাতিল';

  @override
  String couldNotLaunchUrl(String url) {
    return '$url লঞ্চ করা যায়নি';
  }

  @override
  String errorMessage(String message) {
    return 'ত্রুটি: $message';
  }

  @override
  String get chart_focusTrends => 'ফোকাস প্রবণতা';

  @override
  String get chart_sessionCount => 'সেশন সংখ্যা';

  @override
  String get chart_avgDuration => 'গড় সময়কাল';

  @override
  String get chart_totalFocus => 'মোট ফোকাস';

  @override
  String get chart_yAxis_sessions => 'সেশন';

  @override
  String get chart_yAxis_minutes => 'মিনিট';

  @override
  String get chart_yAxis_value => 'মান';

  @override
  String get chart_monthOverMonthChange => 'মাস-থেকে-মাস পরিবর্তন: ';

  @override
  String get chart_customRange => 'কাস্টম পরিসীমা';

  @override
  String get day_monday => 'সোমবার';

  @override
  String get day_mondayShort => 'সোম';

  @override
  String get day_mondayAbbr => 'সো';

  @override
  String get day_tuesday => 'মঙ্গলবার';

  @override
  String get day_tuesdayShort => 'মঙ্গল';

  @override
  String get day_tuesdayAbbr => 'মং';

  @override
  String get day_wednesday => 'বুধবার';

  @override
  String get day_wednesdayShort => 'বুধ';

  @override
  String get day_wednesdayAbbr => 'বু';

  @override
  String get day_thursday => 'বৃহস্পতিবার';

  @override
  String get day_thursdayShort => 'বৃহ';

  @override
  String get day_thursdayAbbr => 'বৃ';

  @override
  String get day_friday => 'শুক্রবার';

  @override
  String get day_fridayShort => 'শুক্র';

  @override
  String get day_fridayAbbr => 'শু';

  @override
  String get day_saturday => 'শনিবার';

  @override
  String get day_saturdayShort => 'শনি';

  @override
  String get day_saturdayAbbr => 'শ';

  @override
  String get day_sunday => 'রবিবার';

  @override
  String get day_sundayShort => 'রবি';

  @override
  String get day_sundayAbbr => 'র';

  @override
  String time_hours(int count) {
    return '$countঘ';
  }

  @override
  String time_hoursMinutes(int hours, int minutes) {
    return '$hoursঘ $minutesমি';
  }

  @override
  String time_minutesFormat(String count) {
    return '$count মিনিট';
  }

  @override
  String tooltip_dateScreenTime(String date, int hours, int minutes) {
    return '$date: $hoursঘ $minutesমি';
  }

  @override
  String tooltip_hoursFormat(String count) {
    return '$count ঘন্টা';
  }

  @override
  String get month_january => 'জানুয়ারি';

  @override
  String get month_januaryShort => 'জানু';

  @override
  String get month_february => 'ফেব্রুয়ারি';

  @override
  String get month_februaryShort => 'ফেব্রু';

  @override
  String get month_march => 'মার্চ';

  @override
  String get month_marchShort => 'মার্চ';

  @override
  String get month_april => 'এপ্রিল';

  @override
  String get month_aprilShort => 'এপ্রি';

  @override
  String get month_may => 'মে';

  @override
  String get month_mayShort => 'মে';

  @override
  String get month_june => 'জুন';

  @override
  String get month_juneShort => 'জুন';

  @override
  String get month_july => 'জুলাই';

  @override
  String get month_julyShort => 'জুলা';

  @override
  String get month_august => 'আগস্ট';

  @override
  String get month_augustShort => 'আগ';

  @override
  String get month_september => 'সেপ্টেম্বর';

  @override
  String get month_septemberShort => 'সেপ্টে';

  @override
  String get month_october => 'অক্টোবর';

  @override
  String get month_octoberShort => 'অক্টো';

  @override
  String get month_november => 'নভেম্বর';

  @override
  String get month_novemberShort => 'নভে';

  @override
  String get month_december => 'ডিসেম্বর';

  @override
  String get month_decemberShort => 'ডিসে';

  @override
  String get categoryAll => 'সব';

  @override
  String get categoryProductivity => 'উৎপাদনশীলতা';

  @override
  String get categoryDevelopment => 'ডেভেলপমেন্ট';

  @override
  String get categorySocialMedia => 'সোশ্যাল মিডিয়া';

  @override
  String get categoryEntertainment => 'বিনোদন';

  @override
  String get categoryGaming => 'গেমিং';

  @override
  String get categoryCommunication => 'যোগাযোগ';

  @override
  String get categoryWebBrowsing => 'ওয়েব ব্রাউজিং';

  @override
  String get categoryCreative => 'সৃজনশীল';

  @override
  String get categoryEducation => 'শিক্ষা';

  @override
  String get categoryUtility => 'ইউটিলিটি';

  @override
  String get categoryUncategorized => 'শ্রেণীবিহীন';

  @override
  String get categoryNews => 'সংবাদ';

  @override
  String get categoryShopping => 'কেনাকাটা';

  @override
  String get categoryFinance => 'অর্থ';

  @override
  String get categoryHealthFitness => 'স্বাস্থ্য ও ফিটনেস';

  @override
  String get categoryTravel => 'ভ্রমণ';

  @override
  String get categoryMusic => 'সঙ্গীত';

  @override
  String get categorySports => 'খেলাধুলা';

  @override
  String get categoryFoodDrink => 'খাদ্য ও পানীয়';

  @override
  String get categoryReference => 'রেফারেন্স';

  @override
  String get categorySearch => 'অনুসন্ধান';

  @override
  String get categorySecurity => 'নিরাপত্তা';

  @override
  String get categoryAITools => 'এআই টুল';

  @override
  String get categoryBusiness => 'ব্যবসা';

  @override
  String get categoryAdult => 'প্রাপ্তবয়স্ক';

  @override
  String get categoryDating => 'ডেটিং';

  @override
  String get categoryGambling => 'জুয়া';

  @override
  String get categoryBlogsPublishing => 'ব্লগ ও প্রকাশনা';

  @override
  String get categoryJobsCareers => 'চাকরি ও ক্যারিয়ার';

  @override
  String get categoryGovernment => 'সরকার';

  @override
  String get categoryBooksReading => 'বই ও পড়া';

  @override
  String get categorySystem => 'সিস্টেম';

  @override
  String get categoryLifestyle => 'জীবনধারা';

  @override
  String get categoryRealEstate => 'রিয়েল এস্টেট';

  @override
  String get categoryPhotography => 'ফটোগ্রাফি';

  @override
  String get appMicrosoftWord => 'মাইক্রোসফট ওয়ার্ড';

  @override
  String get appExcel => 'এক্সেল';

  @override
  String get appPowerPoint => 'পাওয়ারপয়েন্ট';

  @override
  String get appGoogleDocs => 'গুগল ডক্স';

  @override
  String get appNotion => 'নোশন';

  @override
  String get appEvernote => 'এভারনোট';

  @override
  String get appTrello => 'ট্রেলো';

  @override
  String get appAsana => 'আসানা';

  @override
  String get appSlack => 'স্ল্যাক';

  @override
  String get appMicrosoftTeams => 'মাইক্রোসফট টিমস';

  @override
  String get appZoom => 'জুম';

  @override
  String get appGoogleCalendar => 'গুগল ক্যালেন্ডার';

  @override
  String get appAppleCalendar => 'ক্যালেন্ডার';

  @override
  String get appVisualStudioCode => 'ভিজ্যুয়াল স্টুডিও কোড';

  @override
  String get appTerminal => 'টার্মিনাল';

  @override
  String get appCommandPrompt => 'কমান্ড প্রম্পট';

  @override
  String get appChrome => 'ক্রোম';

  @override
  String get appFirefox => 'ফায়ারফক্স';

  @override
  String get appSafari => 'সাফারি';

  @override
  String get appEdge => 'এজ';

  @override
  String get appOpera => 'অপেরা';

  @override
  String get appBrave => 'ব্রেভ';

  @override
  String get appNetflix => 'নেটফ্লিক্স';

  @override
  String get appYouTube => 'ইউটিউব';

  @override
  String get appSpotify => 'স্পটিফাই';

  @override
  String get appAppleMusic => 'অ্যাপল মিউজিক';

  @override
  String get appCalculator => 'ক্যালকুলেটর';

  @override
  String get appNotes => 'নোটস';

  @override
  String get appSystemPreferences => 'সিস্টেম প্রেফারেন্স';

  @override
  String get appTaskManager => 'টাস্ক ম্যানেজার';

  @override
  String get appFileExplorer => 'ফাইল এক্সপ্লোরার';

  @override
  String get appDropbox => 'ড্রপবক্স';

  @override
  String get appGoogleDrive => 'গুগল ড্রাইভ';

  @override
  String get loadingApplication => 'অ্যাপ্লিকেশন লোড হচ্ছে...';

  @override
  String get loadingData => 'ডেটা লোড হচ্ছে...';

  @override
  String get reportsError => 'ত্রুটি';

  @override
  String get reportsRetry => 'পুনরায় চেষ্টা করুন';

  @override
  String get backupRestoreSection => 'ব্যাকআপ এবং পুনরুদ্ধার';

  @override
  String get backupRestoreTitle => 'ব্যাকআপ এবং পুনরুদ্ধার';

  @override
  String get exportDataTitle => 'ডেটা রপ্তানি করুন';

  @override
  String get exportDataDescription =>
      'আপনার সমস্ত ডেটার একটি ব্যাকআপ তৈরি করুন';

  @override
  String get importDataTitle => 'ডেটা আমদানি করুন';

  @override
  String get importDataDescription => 'একটি ব্যাকআপ ফাইল থেকে পুনরুদ্ধার করুন';

  @override
  String get exportButton => 'রপ্তানি';

  @override
  String get importButton => 'আমদানি';

  @override
  String get closeButton => 'বন্ধ করুন';

  @override
  String get noButton => 'না';

  @override
  String get shareButton => 'শেয়ার করুন';

  @override
  String get exportStarting => 'রপ্তানি শুরু হচ্ছে...';

  @override
  String get exportSuccessful => 'রপ্তানি সফল';

  @override
  String get exportFailed => 'রপ্তানি ব্যর্থ';

  @override
  String get exportComplete => 'রপ্তানি সম্পন্ন';

  @override
  String get shareFailed => 'ফাইল শেয়ার করতে ব্যর্থ';

  @override
  String get shareBackupQuestion => 'আপনি কি ব্যাকআপ ফাইল শেয়ার করতে চান?';

  @override
  String get importStarting => 'আমদানি শুরু হচ্ছে...';

  @override
  String get importSuccessful => 'আমদানি সফল!';

  @override
  String get importFailed => 'আমদানি ব্যর্থ হয়েছে';

  @override
  String get importOptionsTitle => 'আমদানি বিকল্প';

  @override
  String get importOptionsQuestion => 'আপনি কীভাবে ডেটা আমদানি করতে চান?';

  @override
  String get replaceModeTitle => 'প্রতিস্থাপন';

  @override
  String get replaceModeDescription => 'সমস্ত বিদ্যমান ডেটা প্রতিস্থাপন করুন';

  @override
  String get mergeModeTitle => 'মার্জ';

  @override
  String get mergeModeDescription => 'বিদ্যমান ডেটার সাথে একত্রিত করুন';

  @override
  String get appendModeTitle => 'সংযুক্ত';

  @override
  String get appendModeDescription => 'শুধুমাত্র নতুন রেকর্ড যোগ করুন';

  @override
  String get warningTitle => '⚠️ সতর্কতা';

  @override
  String get replaceWarningMessage =>
      'এটি আপনার সমস্ত বিদ্যমান ডেটা প্রতিস্থাপন করবে। আপনি কি নিশ্চিতভাবে এগিয়ে যেতে চান?';

  @override
  String get replaceAllButton => 'সব প্রতিস্থাপন করুন';

  @override
  String get fileLabel => 'ফাইল';

  @override
  String get sizeLabel => 'আকার';

  @override
  String get recordsLabel => 'রেকর্ড';

  @override
  String get usageRecordsLabel => 'ব্যবহারের রেকর্ড';

  @override
  String get focusSessionsLabel => 'ফোকাস সেশন';

  @override
  String get appMetadataLabel => 'অ্যাপ মেটাডেটা';

  @override
  String get updatedLabel => 'আপডেট হয়েছে';

  @override
  String get skippedLabel => 'এড়িয়ে গেছে';

  @override
  String get activityTrackingSection => 'কার্যকলাপ ট্র্যাকিং';

  @override
  String get idleDetectionTitle => 'নিষ্ক্রিয় সনাক্তকরণ';

  @override
  String get idleDetectionDescription => 'নিষ্ক্রিয় থাকলে ট্র্যাকিং বন্ধ করুন';

  @override
  String get keepActiveDuringMediaTitle => 'মিডিয়া চলাকালীন সক্রিয় রাখুন';

  @override
  String get keepActiveDuringMediaDescription =>
      'ভিডিও বা অডিও চলাকালীন অলস বিরতি উপেক্ষা করুন (যেমন YouTube, Netflix)';

  @override
  String get pauseOnWindowBlurTitle => 'উইন্ডো ফোকাস হারালে বিরতি দিন';

  @override
  String get pauseOnWindowBlurDescription =>
      'ব্রাউজার উইন্ডো ফোকাস হারালে ট্র্যাকিং বিরতি দিন';

  @override
  String get ignoreWindowBlurOnMediaTitle =>
      'মিডিয়া চলাকালীন উইন্ডো ফোকাস উপেক্ষা করুন';

  @override
  String get ignoreWindowBlurOnMediaDescription =>
      'ভিডিও বা অডিও চলাকালীন স্ক্রিন পরিবর্তন করলেও ট্র্যাকিং সক্রিয় রাখুন';

  @override
  String get pauseOnTabUnfocusTitle => 'ট্যাব পরিবর্তন বা আনফোকাসে বিরতি দিন';

  @override
  String get pauseOnTabUnfocusDescription =>
      'ট্যাব নিষ্ক্রিয় বা ব্যাকগ্রাউন্ডে থাকলে ট্র্যাকিং বিরতি দিন';

  @override
  String get idleTimeoutTitle => 'নিষ্ক্রিয় সময়সীমা';

  @override
  String idleTimeoutDescription(String timeout) {
    return 'নিষ্ক্রিয় বিবেচনা করার আগে সময় ($timeout)';
  }

  @override
  String get advancedWarning =>
      'উন্নত বৈশিষ্ট্যগুলি সম্পদের ব্যবহার বাড়াতে পারে। শুধুমাত্র প্রয়োজন হলে সক্ষম করুন।';

  @override
  String get monitorAudioTitle => 'সিস্টেম অডিও মনিটর করুন';

  @override
  String get monitorAudioDescription =>
      'অডিও প্লেব্যাক থেকে কার্যকলাপ সনাক্ত করুন';

  @override
  String get audioSensitivityTitle => 'অডিও সংবেদনশীলতা';

  @override
  String audioSensitivityDescription(String value) {
    return 'সনাক্তকরণ থ্রেশহোল্ড ($value)';
  }

  @override
  String get monitorControllersTitle => 'গেম কন্ট্রোলার মনিটর করুন';

  @override
  String get monitorControllersDescription =>
      'Xbox/XInput কন্ট্রোলার সনাক্ত করুন';

  @override
  String get monitorHIDTitle => 'HID ডিভাইস মনিটর করুন';

  @override
  String get monitorHIDDescription =>
      'হুইল, ট্যাবলেট, কাস্টম ডিভাইস সনাক্ত করুন';

  @override
  String get setIdleTimeoutTitle => 'নিষ্ক্রিয় সময়সীমা সেট করুন';

  @override
  String get idleTimeoutDialogDescription =>
      'আপনাকে নিষ্ক্রিয় বিবেচনা করার আগে কতক্ষণ অপেক্ষা করতে হবে তা চয়ন করুন:';

  @override
  String get seconds30 => '30 সেকেন্ড';

  @override
  String get minute1 => '1 মিনিট';

  @override
  String get minutes2 => '2 মিনিট';

  @override
  String get minutes5 => '5 মিনিট';

  @override
  String get minutes10 => '10 মিনিট';

  @override
  String get customOption => 'কাস্টম';

  @override
  String get customDurationTitle => 'কাস্টম সময়কাল';

  @override
  String get minutesLabel => 'মিনিট';

  @override
  String get secondsLabel => 'সেকেন্ড';

  @override
  String get minAbbreviation => 'মি';

  @override
  String get secAbbreviation => 'সে';

  @override
  String totalLabel(String duration) {
    return 'মোট: $duration';
  }

  @override
  String minimumError(String value) {
    return 'সর্বনিম্ন হল $value';
  }

  @override
  String maximumError(String value) {
    return 'সর্বোচ্চ হল $value';
  }

  @override
  String rangeInfo(String min, String max) {
    return 'পরিসীমা: $min - $max';
  }

  @override
  String get saveButton => 'সংরক্ষণ করুন';

  @override
  String timeFormatSeconds(int seconds) {
    return '$secondsসে';
  }

  @override
  String get timeFormatMinute => '1 মিনিট';

  @override
  String timeFormatMinutes(int minutes) {
    return '$minutes মিনিট';
  }

  @override
  String timeFormatMinutesSeconds(int minutes, int seconds) {
    return '$minutes মি $secondsসে';
  }

  @override
  String get themeLight => 'হালকা';

  @override
  String get themeDark => 'গাঢ়';

  @override
  String get themeSystem => 'সিস্টেম';

  @override
  String get themeTitle => 'থিম';

  @override
  String get themeDescription => 'অ্যাপ্লিকেশনের রঙের থিম';

  @override
  String get voiceGenderTitle => 'ভয়েস লিঙ্গ';

  @override
  String get voiceGenderDescription =>
      'টাইমার বিজ্ঞপ্তির জন্য ভয়েসের লিঙ্গ নির্বাচন করুন';

  @override
  String get voiceGenderMale => 'পুরুষ';

  @override
  String get voiceGenderFemale => 'মহিলা';

  @override
  String get alertsLimitsSubtitle =>
      'আপনার স্ক্রিন টাইম সীমা এবং বিজ্ঞপ্তিগুলি পরিচালনা করুন';

  @override
  String get applicationsSubtitle =>
      'আপনার ট্র্যাক করা অ্যাপ্লিকেশনগুলি পরিচালনা করুন';

  @override
  String applicationCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি অ্যাপ্লিকেশন',
      one: '1টি অ্যাপ্লিকেশন',
    );
    return '$_temp0';
  }

  @override
  String get noApplicationsFound => 'কোনো অ্যাপ্লিকেশন পাওয়া যায়নি';

  @override
  String get tryAdjustingFilters => 'আপনার ফিল্টার সামঞ্জস্য করার চেষ্টা করুন';

  @override
  String get configureAppSettings => 'অ্যাপ্লিকেশন সেটিংস কনফিগার করুন';

  @override
  String get behaviorSection => 'আচরণ';

  @override
  String helpSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '7টি বিভাগে $countটি প্রশ্ন',
      one: '7টি বিভাগে 1টি প্রশ্ন',
    );
    return '$_temp0';
  }

  @override
  String get searchForHelp => 'সাহায্য খুঁজুন...';

  @override
  String get quickNavGeneral => 'সাধারণ';

  @override
  String get quickNavApps => 'অ্যাপস';

  @override
  String get quickNavReports => 'রিপোর্ট';

  @override
  String get quickNavFocus => 'ফোকাস';

  @override
  String get noResultsFound => 'কোনো ফলাফল পাওয়া যায়নি';

  @override
  String get tryDifferentKeywords =>
      'বিভিন্ন কীওয়ার্ড দিয়ে খোঁজার চেষ্টা করুন';

  @override
  String get clearSearch => 'অনুসন্ধান সাফ করুন';

  @override
  String get greetingMorning =>
      'সুপ্রভাত! এখানে আপনার কার্যকলাপের সারাংশ রয়েছে।';

  @override
  String get greetingAfternoon =>
      'শুভ বিকাল! এখানে আপনার কার্যকলাপের সারাংশ রয়েছে।';

  @override
  String get greetingEvening =>
      'শুভ সন্ধ্যা! এখানে আপনার কার্যকলাপের সারাংশ রয়েছে।';

  @override
  String get screenTimeProgress => 'স্ক্রীন\nসময়';

  @override
  String get productiveScoreProgress => 'উৎপাদনশীল\nস্কোর';

  @override
  String get focusModeSubtitle => 'মনোযোগী থাকুন, উৎপাদনশীল হন';

  @override
  String get thisWeek => 'এই সপ্তাহ';

  @override
  String get sessions => 'সেশন';

  @override
  String get totalTime => 'মোট সময়';

  @override
  String get avgLength => 'গড় দৈর্ঘ্য';

  @override
  String get focusTime => 'ফোকাস টাইম';

  @override
  String get paused => 'বিরতি দেওয়া হয়েছে';

  @override
  String get shortBreakStatus => 'সংক্ষিপ্ত বিরতি';

  @override
  String get longBreakStatus => 'দীর্ঘ বিরতি';

  @override
  String get readyToFocus => 'ফোকাস করার জন্য প্রস্তুত';

  @override
  String get focus => 'ফোকাস';

  @override
  String get restartSession => 'সেশন পুনরায় শুরু করুন';

  @override
  String get skipToNext => 'পরবর্তীতে যান';

  @override
  String get settings => 'সেটিংস';

  @override
  String sessionsCompleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি সেশন সম্পন্ন',
      one: '1টি সেশন সম্পন্ন',
    );
    return '$_temp0';
  }

  @override
  String get focusModePreset => 'ফোকাস মোড প্রিসেট';

  @override
  String get focusDuration => 'ফোকাস সময়কাল';

  @override
  String minutesFormat(int minutes) {
    return '$minutes মিনিট';
  }

  @override
  String get shortBreakDuration => 'সংক্ষিপ্ত বিরতি';

  @override
  String get longBreakDuration => 'দীর্ঘ বিরতি';

  @override
  String get enableSounds => 'শব্দ সক্ষম করুন';

  @override
  String get focus_mode_this_week => 'এই সপ্তাহ';

  @override
  String get focus_mode_best_day => 'সেরা দিন';

  @override
  String focus_mode_sessions_count(int count) {
    return '$countটি সেশন';
  }

  @override
  String get focus_mode_no_data_yet => 'এখনও কোনো ডেটা নেই';

  @override
  String get chart_current => 'বর্তমান';

  @override
  String get chart_previous => 'পূর্ববর্তী';

  @override
  String get permission_error => 'অনুমতি ত্রুটি';

  @override
  String get notification_permission_denied => 'বিজ্ঞপ্তি অনুমতি প্রত্যাখ্যাত';

  @override
  String get notification_permission_denied_message =>
      'ScreenTime আপনাকে সতর্কতা এবং অনুস্মারক পাঠাতে বিজ্ঞপ্তি অনুমতির প্রয়োজন।\n\nআপনি কি বিজ্ঞপ্তি সক্ষম করতে সিস্টেম সেটিংস খুলতে চান?';

  @override
  String get notification_permission_denied_hint =>
      'ScreenTime এর জন্য বিজ্ঞপ্তি সক্ষম করতে সিস্টেম সেটিংস খুলুন।';

  @override
  String get notification_permission_required => 'বিজ্ঞপ্তি অনুমতি প্রয়োজন';

  @override
  String get notification_permission_required_message =>
      'ScreenTime আপনাকে বিজ্ঞপ্তি পাঠাতে অনুমতির প্রয়োজন।';

  @override
  String get open_settings => 'সেটিংস খুলুন';

  @override
  String get allow_notifications => 'বিজ্ঞপ্তি অনুমতি দিন';

  @override
  String get permission_allowed => 'অনুমোদিত';

  @override
  String get permission_denied => 'প্রত্যাখ্যাত';

  @override
  String get permission_not_set => 'সেট করা নেই';

  @override
  String get on => 'চালু';

  @override
  String get off => 'বন্ধ';

  @override
  String get enable_notification_permission_hint =>
      'সতর্কতা পেতে বিজ্ঞপ্তি অনুমতি সক্ষম করুন';

  @override
  String minutes_format(int minutes) {
    return '$minutes মিনিট';
  }

  @override
  String get chart_average => 'গড়';

  @override
  String get chart_peak => 'সর্বোচ্চ';

  @override
  String get chart_lowest => 'সর্বনিম্ন';

  @override
  String get active => 'সক্রিয়';

  @override
  String get disabled => 'নিষ্ক্রিয়';

  @override
  String get advanced_options => 'উন্নত বিকল্পসমূহ';

  @override
  String get sync_ready => 'সিঙ্ক প্রস্তুত';

  @override
  String get success => 'সফলতা';

  @override
  String get destructive_badge => 'ধ্বংসাত্মক';

  @override
  String get recommended_badge => 'প্রস্তাবিত';

  @override
  String get safe_badge => 'নিরাপদ';

  @override
  String get overview => 'সংক্ষিপ্ত বিবরণ';

  @override
  String get patterns => 'প্যাটার্ন';

  @override
  String get apps => 'অ্যাপ্স';

  @override
  String get sortAscending => 'ঊর্ধ্বক্রমে সাজান';

  @override
  String get sortDescending => 'অবরোহক্রমে সাজান';

  @override
  String applicationsShowing(int count) {
    return '$countটি অ্যাপ্লিকেশন দেখানো হচ্ছে';
  }

  @override
  String valueLabel(String value) {
    return 'মান: $value';
  }

  @override
  String appsCount(int count) {
    return '$countটি অ্যাপ';
  }

  @override
  String categoriesCount(int count) {
    return '$countটি বিভাগ';
  }

  @override
  String get systemNotificationsDisabled =>
      'সিস্টেম বিজ্ঞপ্তি নিষ্ক্রিয়। ফোকাস সতর্কতার জন্য সিস্টেম সেটিংসে সেগুলি সক্ষম করুন।';

  @override
  String get openSystemSettings => 'সিস্টেম সেটিংস খুলুন';

  @override
  String get appNotificationsDisabled =>
      'অ্যাপ সেটিংসে বিজ্ঞপ্তি নিষ্ক্রিয়। ফোকাস সতর্কতা পেতে সেগুলি সক্ষম করুন।';

  @override
  String get goToSettings => 'সেটিংসে যান';

  @override
  String get focusModeNotificationsDisabled =>
      'ফোকাস মোড বিজ্ঞপ্তি নিষ্ক্রিয়। সেশন সতর্কতা পেতে সেগুলি সক্ষম করুন।';

  @override
  String get notificationsDisabled => 'বিজ্ঞপ্তি নিষ্ক্রিয়';

  @override
  String get dontShowAgain => 'আবার দেখাবেন না';

  @override
  String get systemSettingsRequired => 'সিস্টেম সেটিংস প্রয়োজন';

  @override
  String get notificationsDisabledSystemLevel =>
      'সিস্টেম স্তরে বিজ্ঞপ্তি নিষ্ক্রিয়। সক্ষম করতে:';

  @override
  String get step1OpenSystemSettings =>
      '1. সিস্টেম সেটিংস খুলুন (সিস্টেম পছন্দসমূহ)';

  @override
  String get step2GoToNotifications => '2. বিজ্ঞপ্তিতে যান';

  @override
  String get step3FindApp => '3. Scolect খুঁজুন এবং নির্বাচন করুন';

  @override
  String get step4EnableNotifications =>
      '4. \"বিজ্ঞপ্তির অনুমতি দিন\" সক্ষম করুন';

  @override
  String get returnToAppMessage =>
      'তারপর এই অ্যাপে ফিরে আসুন এবং বিজ্ঞপ্তি কাজ করবে।';

  @override
  String get gotIt => 'বুঝেছি';

  @override
  String get noSessionsYet => 'এখনও কোনো সেশন নেই';

  @override
  String applicationsTracked(int count) {
    return '$countটি অ্যাপ্লিকেশন ট্র্যাক করা হয়েছে';
  }

  @override
  String get applicationHeader => 'অ্যাপ্লিকেশন';

  @override
  String get currentUsageHeader => 'বর্তমান ব্যবহার';

  @override
  String get dailyLimitHeader => 'দৈনিক সীমা';

  @override
  String get edit => 'সম্পাদনা করুন';

  @override
  String get showPopupNotifications => 'পপআপ বিজ্ঞপ্তি দেখান';

  @override
  String get moreFrequentReminders => 'আরও ঘন ঘন অনুস্মারক';

  @override
  String get playSoundWithAlerts => 'সতর্কতার সাথে শব্দ বাজান';

  @override
  String get systemTrayNotifications => 'সিস্টেম ট্রে বিজ্ঞপ্তি';

  @override
  String screenTimeUsed(String current, String limit) {
    return '$current / $limit ব্যবহৃত';
  }

  @override
  String get todaysScreenTime => 'আজকের স্ক্রিন টাইম';

  @override
  String get activeLimits => 'সক্রিয় সীমা';

  @override
  String get nearLimit => 'সীমার কাছে';

  @override
  String get colorPickerSpectrum => 'বর্ণালী';

  @override
  String get colorPickerPresets => 'প্রিসেট';

  @override
  String get colorPickerSliders => 'স্লাইডার';

  @override
  String get colorPickerBasicColors => 'মৌলিক রং';

  @override
  String get colorPickerExtendedPalette => 'বর্ধিত প্যালেট';

  @override
  String get colorPickerRed => 'লাল';

  @override
  String get colorPickerGreen => 'সবুজ';

  @override
  String get colorPickerBlue => 'নীল';

  @override
  String get colorPickerHue => 'রঙের ছটা';

  @override
  String get colorPickerSaturation => 'সম্পৃক্ততা';

  @override
  String get colorPickerBrightness => 'উজ্জ্বলতা';

  @override
  String get colorPickerHexColor => 'হেক্স রং';

  @override
  String get colorPickerHexPlaceholder => 'RRGGBB';

  @override
  String get colorPickerRGB => 'RGB';

  @override
  String get select => 'নির্বাচন করুন';

  @override
  String get themeCustomization => 'থিম কাস্টমাইজেশন';

  @override
  String get chooseThemePreset => 'একটি থিম প্রিসেট চয়ন করুন';

  @override
  String get yourCustomThemes => 'আপনার কাস্টম থিম';

  @override
  String get createCustomTheme => 'কাস্টম থিম তৈরি করুন';

  @override
  String get designOwnColorScheme => 'আপনার নিজস্ব রঙ পরিকল্পনা ডিজাইন করুন';

  @override
  String get newTheme => 'নতুন থিম';

  @override
  String get editCurrentTheme => 'বর্তমান থিম সম্পাদনা করুন';

  @override
  String customizeColorsFor(String themeName) {
    return '$themeName এর জন্য রং কাস্টমাইজ করুন';
  }

  @override
  String customThemeNumber(int number) {
    return 'কাস্টম থিম $number';
  }

  @override
  String get deleteCustomTheme => 'কাস্টম থিম মুছুন';

  @override
  String confirmDeleteTheme(String themeName) {
    return 'আপনি কি নিশ্চিত যে আপনি \"$themeName\" মুছতে চান?';
  }

  @override
  String get delete => 'মুছুন';

  @override
  String get customizeTheme => 'থিম কাস্টমাইজ করুন';

  @override
  String get preview => 'প্রিভিউ';

  @override
  String get themeName => 'থিমের নাম';

  @override
  String get brandColors => 'ব্র্যান্ড রং';

  @override
  String get lightTheme => 'হালকা থিম';

  @override
  String get darkTheme => 'গাঢ় থিম';

  @override
  String get reset => 'রিসেট করুন';

  @override
  String get saveTheme => 'থিম সংরক্ষণ করুন';

  @override
  String get customTheme => 'কাস্টম থিম';

  @override
  String get primaryColors => 'প্রাথমিক রং';

  @override
  String get primaryColorsDesc => 'পুরো অ্যাপ জুড়ে ব্যবহৃত মূল উচ্চারণ রং';

  @override
  String get primaryAccent => 'প্রাথমিক উচ্চারণ';

  @override
  String get primaryAccentDesc => 'মূল ব্র্যান্ড রং, বোতাম, লিংক';

  @override
  String get secondaryAccent => 'গৌণ উচ্চারণ';

  @override
  String get secondaryAccentDesc => 'গ্রেডিয়েন্টের জন্য পরিপূরক উচ্চারণ';

  @override
  String get semanticColors => 'অর্থগত রং';

  @override
  String get semanticColorsDesc => 'অর্থ এবং অবস্থা প্রকাশ করে এমন রং';

  @override
  String get successColor => 'সফলতার রং';

  @override
  String get successColorDesc => 'ইতিবাচক ক্রিয়া, নিশ্চিতকরণ';

  @override
  String get warningColor => 'সতর্কতার রং';

  @override
  String get warningColorDesc => 'সতর্কতা, মুলতুবি অবস্থা';

  @override
  String get errorColor => 'ত্রুটির রং';

  @override
  String get errorColorDesc => 'ত্রুটি, ধ্বংসাত্মক ক্রিয়া';

  @override
  String get backgroundColors => 'পটভূমির রং';

  @override
  String get backgroundColorsLightDesc => 'হালকা মোডের জন্য মূল পটভূমি পৃষ্ঠ';

  @override
  String get backgroundColorsDarkDesc => 'গাঢ় মোডের জন্য মূল পটভূমি পৃষ্ঠ';

  @override
  String get background => 'পটভূমি';

  @override
  String get backgroundDesc => 'মূল অ্যাপ পটভূমি';

  @override
  String get surface => 'পৃষ্ঠ';

  @override
  String get surfaceDesc => 'কার্ড, ডায়ালগ, উঁচু পৃষ্ঠ';

  @override
  String get surfaceSecondary => 'গৌণ পৃষ্ঠ';

  @override
  String get surfaceSecondaryDesc => 'গৌণ কার্ড, সাইডবার';

  @override
  String get border => 'সীমানা';

  @override
  String get borderDesc => 'বিভাজক, কার্ড সীমানা';

  @override
  String get textColors => 'টেক্সট রং';

  @override
  String get textColorsLightDesc => 'হালকা মোডের জন্য টাইপোগ্রাফি রং';

  @override
  String get textColorsDarkDesc => 'গাঢ় মোডের জন্য টাইপোগ্রাফি রং';

  @override
  String get textPrimary => 'প্রাথমিক টেক্সট';

  @override
  String get textPrimaryDesc => 'শিরোনাম, গুরুত্বপূর্ণ টেক্সট';

  @override
  String get textSecondary => 'গৌণ টেক্সট';

  @override
  String get textSecondaryDesc => 'বিবরণ, ক্যাপশন';

  @override
  String previewMode(String mode) {
    return 'প্রিভিউ: $mode মোড';
  }

  @override
  String get dark => 'গাঢ়';

  @override
  String get light => 'হালকা';

  @override
  String get sampleCardTitle => 'নমুনা কার্ড শিরোনাম';

  @override
  String get sampleSecondaryText => 'এটি নীচে প্রদর্শিত গৌণ টেক্সট।';

  @override
  String get primary => 'প্রাথমিক';

  @override
  String get secondary => 'গৌণ';

  @override
  String get warning => 'সতর্কতা';

  @override
  String get launchAtStartupTitle => 'স্টার্টআপে চালু করুন';

  @override
  String get launchAtStartupDescription =>
      'আপনার কম্পিউটারে লগ ইন করার সময় স্বয়ংক্রিয়ভাবে Scolect শুরু করুন';

  @override
  String get inputMonitoringPermissionTitle => 'কীবোর্ড মনিটরিং উপলব্ধ নয়';

  @override
  String get inputMonitoringPermissionDescription =>
      'কীবোর্ড কার্যকলাপ ট্র্যাক করতে ইনপুট মনিটরিং অনুমতি সক্রিয় করুন। বর্তমানে শুধুমাত্র মাউস ইনপুট মনিটর করা হচ্ছে।';

  @override
  String get openSettings => 'সেটিংস খুলুন';

  @override
  String get permissionGrantedTitle => 'অনুমতি দেওয়া হয়েছে';

  @override
  String get permissionGrantedDescription =>
      'ইনপুট মনিটরিং কার্যকর করতে অ্যাপটি পুনরায় চালু করতে হবে।';

  @override
  String get continueButton => 'চালিয়ে যান';

  @override
  String get restartRequiredTitle => 'পুনরায় চালু প্রয়োজন';

  @override
  String get restartRequiredDescription =>
      'কীবোর্ড মনিটরিং সক্ষম করতে অ্যাপটি পুনরায় চালু করা প্রয়োজন। এটি macOS দ্বারা প্রয়োজনীয়।';

  @override
  String get restartNote =>
      'পুনরায় চালু হওয়ার পর অ্যাপটি স্বয়ংক্রিয়ভাবে আবার খুলবে।';

  @override
  String get restartNow => 'এখনই পুনরায় চালু করুন';

  @override
  String get restartLater => 'পরে পুনরায় চালু করুন';

  @override
  String get restartFailedTitle => 'পুনরায় চালু ব্যর্থ';

  @override
  String get restartFailedMessage =>
      'অ্যাপটি স্বয়ংক্রিয়ভাবে পুনরায় চালু করা যায়নি। অনুগ্রহ করে বের হয়ে (Cmd+Q) ম্যানুয়ালি আবার চালু করুন।';

  @override
  String get exportAnalyticsReport => 'বিশ্লেষণ প্রতিবেদন রপ্তানি করুন';

  @override
  String get chooseExportFormat => 'রপ্তানি ফর্ম্যাট নির্বাচন করুন:';

  @override
  String get beautifulExcelReport => 'সুন্দর এক্সেল প্রতিবেদন';

  @override
  String get beautifulExcelReportDescription =>
      'চার্ট, ইমোজি এবং অন্তর্দৃষ্টি সহ চমৎকার, রঙিন স্প্রেডশীট ✨';

  @override
  String get excelReportIncludes => 'এক্সেল প্রতিবেদনে অন্তর্ভুক্ত:';

  @override
  String get summarySheetDescription =>
      '📊 সারাংশ শীট - প্রবণতা সহ মূল মেট্রিক্স';

  @override
  String get dailyBreakdownDescription =>
      '📅 দৈনিক বিশ্লেষণ - ভিজ্যুয়াল ব্যবহার প্যাটার্ন';

  @override
  String get appsSheetDescription =>
      '📱 অ্যাপস শীট - বিস্তারিত অ্যাপ র‍্যাংকিং';

  @override
  String get insightsDescription => '💡 অন্তর্দৃষ্টি - স্মার্ট সুপারিশ';

  @override
  String get beautifulExcelExportSuccess =>
      'সুন্দর এক্সেল প্রতিবেদন সফলভাবে রপ্তানি হয়েছে! 🎉';

  @override
  String failedToExportReport(String error) {
    return 'প্রতিবেদন রপ্তানি করতে ব্যর্থ: $error';
  }

  @override
  String get exporting => 'রপ্তানি হচ্ছে...';

  @override
  String get exportExcel => 'এক্সেল রপ্তানি করুন';

  @override
  String get saveAnalyticsReport => 'বিশ্লেষণ প্রতিবেদন সংরক্ষণ করুন';

  @override
  String analyticsReportFileName(String timestamp) {
    return 'বিশ্লেষণ_প্রতিবেদন_$timestamp.xlsx';
  }

  @override
  String get usageAnalyticsReportTitle => 'ব্যবহার বিশ্লেষণ প্রতিবেদন';

  @override
  String get generated => 'তৈরি করা হয়েছে:';

  @override
  String get period => 'সময়কাল:';

  @override
  String dateRangeValue(String startDate, String endDate) {
    return '$startDate থেকে $endDate';
  }

  @override
  String get keyMetrics => 'মূল মেট্রিক্স';

  @override
  String get metric => 'মেট্রিক';

  @override
  String get value => 'মান';

  @override
  String get change => 'পরিবর্তন';

  @override
  String get trend => 'প্রবণতা';

  @override
  String get productivityRate => 'উৎপাদনশীলতা হার';

  @override
  String get trendUp => 'বৃদ্ধি';

  @override
  String get trendDown => 'হ্রাস';

  @override
  String get trendExcellent => 'চমৎকার';

  @override
  String get trendGood => 'ভালো';

  @override
  String get trendNeedsImprovement => 'উন্নতি প্রয়োজন';

  @override
  String get trendActive => 'সক্রিয়';

  @override
  String get trendNone => 'কিছু নেই';

  @override
  String get trendTop => 'শীর্ষ';

  @override
  String get category => 'বিভাগ';

  @override
  String get percentage => 'শতাংশ';

  @override
  String get visual => 'ভিজ্যুয়াল';

  @override
  String get statistics => 'পরিসংখ্যান';

  @override
  String get averageDaily => 'দৈনিক গড়';

  @override
  String get highestDay => 'সর্বোচ্চ দিন';

  @override
  String get lowestDay => 'সর্বনিম্ন দিন';

  @override
  String get day => 'দিন';

  @override
  String get applicationUsageDetails => 'অ্যাপ্লিকেশন ব্যবহারের বিবরণ';

  @override
  String get totalApps => 'মোট অ্যাপ:';

  @override
  String get productiveApps => 'উৎপাদনশীল অ্যাপ:';

  @override
  String get rank => 'র‍্যাংক';

  @override
  String get application => 'অ্যাপ্লিকেশন';

  @override
  String get time => 'সময়';

  @override
  String get percentOfTotal => 'মোটের %';

  @override
  String get type => 'ধরন';

  @override
  String get usageLevel => 'ব্যবহার স্তর';

  @override
  String get leisure => 'বিনোদন';

  @override
  String get usageLevelVeryHigh => 'অত্যন্ত বেশি ||||||||';

  @override
  String get usageLevelHigh => 'বেশি ||||||';

  @override
  String get usageLevelMedium => 'মাঝারি ||||';

  @override
  String get usageLevelLow => 'কম ||';

  @override
  String get keyInsightsTitle => 'মূল অন্তর্দৃষ্টি ও সুপারিশ';

  @override
  String get personalizedRecommendations => 'ব্যক্তিগত সুপারিশ';

  @override
  String insightHighDailyUsage(String hours) {
    return 'উচ্চ দৈনিক ব্যবহার: আপনি প্রতিদিন গড়ে $hours ঘন্টা স্ক্রিন সময় ব্যবহার করছেন';
  }

  @override
  String insightLowDailyUsage(String hours) {
    return 'কম দৈনিক ব্যবহার: আপনি প্রতিদিন গড়ে $hours ঘন্টা - দারুণ ভারসাম্য!';
  }

  @override
  String insightModerateUsage(String hours) {
    return 'মাঝারি ব্যবহার: প্রতিদিন গড়ে $hours ঘন্টা স্ক্রিন সময়';
  }

  @override
  String insightExcellentProductivity(String percentage) {
    return 'চমৎকার উৎপাদনশীলতা: আপনার স্ক্রিন সময়ের $percentage% উৎপাদনশীল কাজ!';
  }

  @override
  String insightGoodProductivity(String percentage) {
    return 'ভালো উৎপাদনশীলতা: আপনার স্ক্রিন সময়ের $percentage% উৎপাদনশীল';
  }

  @override
  String insightLowProductivity(String percentage) {
    return 'কম উৎপাদনশীলতা সতর্কতা: শুধুমাত্র $percentage% স্ক্রিন সময় উৎপাদনশীল';
  }

  @override
  String insightFocusSessions(int count, String avgPerDay) {
    return 'ফোকাস সেশন: $countটি সেশন সম্পন্ন (গড়ে প্রতিদিন $avgPerDayটি)';
  }

  @override
  String insightGreatFocusHabit(int count) {
    return 'দারুণ ফোকাস অভ্যাস: আপনি $countটি সম্পন্ন সেশনের সাথে একটি দুর্দান্ত ফোকাস রুটিন তৈরি করেছেন!';
  }

  @override
  String get insightNoFocusSessions =>
      'কোনো ফোকাস সেশন নেই: উৎপাদনশীলতা বাড়াতে ফোকাস মোড ব্যবহার করার কথা ভাবুন';

  @override
  String insightScreenTimeTrend(String direction, String percentage) {
    return 'স্ক্রিন সময় প্রবণতা: আগের সময়কালের তুলনায় আপনার ব্যবহার $percentage% $direction';
  }

  @override
  String insightProductiveTimeTrend(String direction, String percentage) {
    return 'উৎপাদনশীল সময় প্রবণতা: আগের সময়কালের তুলনায় আপনার উৎপাদনশীল সময় $percentage% $direction';
  }

  @override
  String get directionIncreased => 'বেড়েছে';

  @override
  String get directionDecreased => 'কমেছে';

  @override
  String insightTopCategory(String category, String percentage) {
    return 'শীর্ষ বিভাগ: $category আপনার মোট সময়ের $percentage% দখল করে';
  }

  @override
  String insightMostUsedApp(
      String appName, String percentage, String duration) {
    return 'সবচেয়ে বেশি ব্যবহৃত অ্যাপ: $appName আপনার সময়ের $percentage% ($duration)';
  }

  @override
  String insightUsageVaries(String highDay, String multiplier, String lowDay) {
    return 'ব্যবহার উল্লেখযোগ্যভাবে ভিন্ন: $highDay-এ $lowDay-এর চেয়ে ${multiplier}x বেশি ব্যবহার ছিল';
  }

  @override
  String get insightNoInsights => 'কোনো উল্লেখযোগ্য অন্তর্দৃষ্টি নেই';

  @override
  String get recScheduleFocusSessions =>
      'উৎপাদনশীলতা বাড়াতে সারাদিনে আরও ফোকাস সেশন সময়সূচী করার চেষ্টা করুন';

  @override
  String get recSetAppLimits =>
      'বিনোদন অ্যাপ্লিকেশনগুলিতে সীমা নির্ধারণ করার কথা ভাবুন';

  @override
  String get recAimForFocusSessions =>
      'ধারাবাহিক অভ্যাস গড়ে তুলতে প্রতিদিন অন্তত ১-২টি ফোকাস সেশনের লক্ষ্য রাখুন';

  @override
  String get recTakeBreaks =>
      'আপনার দৈনিক স্ক্রিন সময় বেশ বেশি। ২০-২০-২০ নিয়ম ব্যবহার করে নিয়মিত বিরতি নেওয়ার চেষ্টা করুন';

  @override
  String get recSetDailyGoals =>
      'ধীরে ধীরে ব্যবহার কমাতে দৈনিক স্ক্রিন সময় লক্ষ্য নির্ধারণ করার কথা ভাবুন';

  @override
  String get recBalanceEntertainment =>
      'বিনোদন অ্যাপ আপনার সময়ের বড় অংশ নেয়। আরও উৎপাদনশীল কার্যকলাপের সাথে ভারসাম্য রাখার কথা ভাবুন';

  @override
  String get recReviewUsagePatterns =>
      'আপনার স্ক্রিন সময় উল্লেখযোগ্যভাবে বেড়েছে। আপনার ব্যবহার প্যাটার্ন পর্যালোচনা করুন এবং সীমা নির্ধারণ করুন';

  @override
  String get recScheduleFocusedWork =>
      'আপনার উৎপাদনশীল সময় কমেছে। আপনার ক্যালেন্ডারে ফোকাসড কাজের ব্লক সময়সূচী করার চেষ্টা করুন';

  @override
  String get recKeepUpGreatWork =>
      'দুর্দান্ত কাজ চালিয়ে যান! আপনার স্ক্রিন সময় অভ্যাস স্বাস্থ্যকর দেখাচ্ছে';

  @override
  String get recContinueFocusSessions =>
      'উৎপাদনশীলতা বজায় রাখতে ফোকাস সেশন ব্যবহার চালিয়ে যান';

  @override
  String get sheetSummary => 'সারাংশ';

  @override
  String get sheetDailyBreakdown => 'দৈনিক বিশ্লেষণ';

  @override
  String get sheetApps => 'অ্যাপস';

  @override
  String get sheetInsights => 'অন্তর্দৃষ্টি';

  @override
  String get statusHeader => 'অবস্থা';

  @override
  String workSessions(int count) {
    return '$countটি কাজের সেশন';
  }

  @override
  String get complete => 'সম্পূর্ণ';

  @override
  String get inProgress => 'চলমান';

  @override
  String get workTime => 'কাজের সময়';

  @override
  String get breakTime => 'বিরতির সময়';

  @override
  String get phasesCompleted => 'সম্পন্ন ধাপ';

  @override
  String hourMinuteFormat(String hours, String minutes) {
    return '$hours ঘণ্টা $minutes মিনিট';
  }

  @override
  String hourOnlyFormat(String hours) {
    return '$hours ঘণ্টা';
  }

  @override
  String minuteFormat(String minutes) {
    return '$minutes মিনিট';
  }

  @override
  String sessionsCount(int count) {
    return '$countটি সেশন';
  }

  @override
  String get workPhases => 'কাজের ধাপ';

  @override
  String get averageLength => 'গড় সময়কাল';

  @override
  String get mostProductive => 'সবচেয়ে উৎপাদনশীল';

  @override
  String get work => 'কাজ';

  @override
  String get breaks => 'বিরতি';

  @override
  String get none => 'কিছু নেই';

  @override
  String minuteShortFormat(String minutes) {
    return '$minutesমি';
  }

  @override
  String get importTheme => 'থিম আমদানি করুন';

  @override
  String get exportTheme => 'থিম রপ্তানি করুন';

  @override
  String get import => 'আমদানি';

  @override
  String get export => 'রপ্তানি';

  @override
  String get chooseExportMethod => 'আপনার থিম রপ্তানি করার পদ্ধতি বেছে নিন:';

  @override
  String get saveAsFile => 'ফাইল হিসাবে সংরক্ষণ করুন';

  @override
  String get saveThemeAsJSONFile =>
      'আপনার ডিভাইসে JSON ফাইল হিসাবে থিম সংরক্ষণ করুন';

  @override
  String get copyToClipboard => 'ক্লিপবোর্ডে কপি করুন';

  @override
  String get copyThemeJSONToClipboard => 'থিম ডেটা ক্লিপবোর্ডে কপি করুন';

  @override
  String get share => 'শেয়ার করুন';

  @override
  String get shareThemeViaSystemSheet =>
      'সিস্টেম শেয়ার শীট ব্যবহার করে থিম শেয়ার করুন';

  @override
  String get chooseImportMethod => 'থিম আমদানি করার পদ্ধতি বেছে নিন:';

  @override
  String get loadFromFile => 'ফাইল থেকে লোড করুন';

  @override
  String get selectJSONFileFromDevice =>
      'আপনার ডিভাইস থেকে একটি JSON থিম ফাইল নির্বাচন করুন';

  @override
  String get pasteFromClipboard => 'ক্লিপবোর্ড থেকে পেস্ট করুন';

  @override
  String get importFromClipboardJSON =>
      'ক্লিপবোর্ড JSON ডেটা থেকে থিম আমদানি করুন';

  @override
  String get importFromFile => 'একটি ফাইল থেকে থিম আমদানি করুন';

  @override
  String get clipboardImportTitle => 'ক্লিপবোর্ড থেকে আমদানি করুন';

  @override
  String get clipboardImportDescription =>
      'নিচে থিম JSON ডেটা পেস্ট করুন বা সম্পাদনা করুন:';

  @override
  String get clipboardImportPlaceholder => 'এখানে থিম JSON পেস্ট করুন...';

  @override
  String clipboardImportErrorLoadFailed(String error) {
    return 'ক্লিপবোর্ড লোড করতে ব্যর্থ: $error';
  }

  @override
  String get clipboardImportErrorNotJsonObject =>
      'একটি JSON অবজেক্ট প্রত্যাশিত';

  @override
  String clipboardImportErrorMissingField(String field) {
    return 'প্রয়োজনীয় ফিল্ড অনুপস্থিত: $field';
  }

  @override
  String get clipboardImportErrorInvalidJson => 'অবৈধ JSON ফরম্যাট';

  @override
  String get clipboardImportValidData => 'বৈধ থিম ডেটা';

  @override
  String get themeCreatedSuccessfully => 'থিম সফলভাবে তৈরি হয়েছে!';

  @override
  String get themeUpdatedSuccessfully => 'থিম সফলভাবে আপডেট হয়েছে!';

  @override
  String get themeDeletedSuccessfully => 'থিম সফলভাবে মুছে ফেলা হয়েছে!';

  @override
  String get themeExportedSuccessfully => 'থিম সফলভাবে রপ্তানি হয়েছে!';

  @override
  String get themeCopiedToClipboard => 'থিম ক্লিপবোর্ডে কপি করা হয়েছে!';

  @override
  String themeImportedSuccessfully(String themeName) {
    return 'থিম \"$themeName\" সফলভাবে আমদানি হয়েছে!';
  }

  @override
  String get noThemeDataFound => 'কোনো থিম ডেটা পাওয়া যায়নি';

  @override
  String get invalidThemeFormat =>
      'অবৈধ থিম ফরম্যাট। অনুগ্রহ করে JSON ডেটা পরীক্ষা করুন।';

  @override
  String get trackingModeTitle => 'ট্র্যাকিং মোড';

  @override
  String get trackingModeDescription =>
      'অ্যাপ ব্যবহার কীভাবে ট্র্যাক করা হবে তা বেছে নিন';

  @override
  String get trackingModePolling => 'স্ট্যান্ডার্ড (কম রিসোর্স)';

  @override
  String get trackingModePrecise => 'সুনির্দিষ্ট (উচ্চ নির্ভুলতা)';

  @override
  String get trackingModePollingHint =>
      'প্রতি মিনিটে পরীক্ষা করে - কম রিসোর্স ব্যবহার';

  @override
  String get trackingModePreciseHint =>
      'রিয়েল-টাইম ট্র্যাকিং - উচ্চ নির্ভুলতা, বেশি রিসোর্স';

  @override
  String get trackingModeChangeError =>
      'ট্র্যাকিং মোড পরিবর্তন করতে ব্যর্থ। অনুগ্রহ করে আবার চেষ্টা করুন।';

  @override
  String get errorTitle => 'ত্রুটি';

  @override
  String get monitorKeyboardTitle => 'কীবোর্ড পর্যবেক্ষণ';

  @override
  String get monitorKeyboardDescription =>
      'ব্যবহারকারীর উপস্থিতি শনাক্ত করতে কীবোর্ডের কার্যকলাপ ট্র্যাক করুন';

  @override
  String get changelogWhatsNew => 'নতুন কী আছে';

  @override
  String changelogReleasedOn(String date) {
    return '$date তারিখে প্রকাশিত';
  }

  @override
  String get changelogNoContent => 'এই সংস্করণের জন্য কোনো চেঞ্জলগ উপলব্ধ নেই।';

  @override
  String get changelogUnableToLoad => 'চেঞ্জলগ লোড করা যায়নি';

  @override
  String get changelogErrorDescription =>
      'এই সংস্করণের চেঞ্জলগ পুনরুদ্ধার করা যায়নি। অনুগ্রহ করে আপনার ইন্টারনেট সংযোগ পরীক্ষা করুন অথবা GitHub রিলিজ পেজ দেখুন।';

  @override
  String get allTracking => 'সব অ্যাপ';

  @override
  String get notTracking => 'ট্র্যাক করা নয়';

  @override
  String get allVisibility => 'সব';

  @override
  String get visible => 'দৃশ্যমান';

  @override
  String get hidden => 'লুকানো';

  @override
  String get todaysLimitUsage => 'আজকের সীমা ব্যবহার';

  @override
  String get thisWeekAtAGlance => 'এই সপ্তাহের সংক্ষিপ্ত বিবরণ';

  @override
  String get hourlyActivityHeatmap => 'ঘণ্টাভিত্তিক কার্যকলাপ হিটম্যাপ';

  @override
  String get productivityScore => 'উৎপাদনশীলতা স্কোর';

  @override
  String get streaks => 'ধারাবাহিকতা';

  @override
  String get weekOverWeek => 'সপ্তাহ তুলনা';

  @override
  String get sameAsLastWeek => 'গত সপ্তাহের মতো';

  @override
  String moreUsageThanLastWeek(String percent) {
    return 'গত সপ্তাহের চেয়ে $percent% বেশি';
  }

  @override
  String lessUsageThanLastWeek(String percent) {
    return 'গত সপ্তাহের চেয়ে $percent% কম';
  }

  @override
  String limitExceededBy(String duration) {
    return 'সীমা $duration অতিক্রম করেছে';
  }

  @override
  String timeRemaining(String duration) {
    return '$duration বাকি আছে';
  }

  @override
  String get totalSessions => 'মোট সেশন';

  @override
  String get avgSession => 'গড় সেশন';

  @override
  String get mostActive => 'সবচেয়ে সক্রিয়';

  @override
  String get peakUsage => 'সর্বোচ্চ ব্যবহার';

  @override
  String get dailyAverage => 'দৈনিক গড়';

  @override
  String get daysUsedInARow => 'পরপর ব্যবহারের দিন';

  @override
  String get daysSingular => 'দিন';

  @override
  String get daysPlural => 'দিন';

  @override
  String get daysOverLimitInARow => 'পরপর সীমা অতিক্রমের দিন';

  @override
  String get withinLimitAllWeek => 'সারা সপ্তাহ সীমার মধ্যে';

  @override
  String get productivityScoreGreat => 'দারুণ';

  @override
  String get productivityScoreModerate => 'মাঝামাঝি';

  @override
  String get productivityScoreNeedsAttention => 'মনোযোগ প্রয়োজন';

  @override
  String get productiveAppMotivation => 'উৎপাদনশীল অ্যাপ — চালিয়ে যান';

  @override
  String get nonProductiveAppSuggestion => 'অনুৎপাদনশীল — কমানোর কথা ভাবুন';

  @override
  String get legendUsage => 'ব্যবহার';

  @override
  String get legendAverage => 'গড়';

  @override
  String get legendLimit => 'সীমা';

  @override
  String get chartPeak => 'শীর্ষ';

  @override
  String overLimitBy(String duration) {
    return '+$duration সীমা অতিক্রম';
  }

  @override
  String get noData => 'কোনো তথ্য নেই';

  @override
  String get yesterday => 'গতকাল';

  @override
  String get changelog => 'পরিবর্তনের তালিকা';

  @override
  String get exportingLabel => 'রপ্তানি করা হচ্ছে...';

  @override
  String get exportExcelLabel => 'Excel রপ্তানি করুন';

  @override
  String get dailyResetTimeTitle => 'দৈনিক রিসেট সময়';

  @override
  String get dailyResetTimeDescription =>
      'আপনার স্ক্রীন টাইম কাউন্টারটি নতুন দিনে রিসেট হওয়ার সময় সেট করুন।';

  @override
  String narrativeTodaySpent(String timeStr) {
    return 'আজ আপনি আপনার কম্পিউটারে $timeStr ব্যয় করেছেন।';
  }

  @override
  String narrativeMostFocused(String start, String end) {
    return 'আপনার সর্বাধিক মনোযোগের সময় ছিল $start – $end।';
  }

  @override
  String narrativeFocusSessions(
      int focusSessions, int focusSessionsCount, int fsMinutes) {
    String _temp0 = intl.Intl.pluralLogic(
      focusSessionsCount,
      locale: localeName,
      other: 'সেশন',
      one: 'সেশন',
    );
    return 'আপনি মোট ${fsMinutes}m এ $focusSessions ফোকাস $_temp0 সম্পন্ন করেছেন।';
  }

  @override
  String narrativeCheckedAppShort(String topAppName, int topAppOpenCount) {
    return 'আপনি $topAppName $topAppOpenCount বার দেখেছেন কিন্তু প্রতিটি ভিজিট ছোট রেখেছেন।';
  }

  @override
  String narrativeCheckedAppLong(
      String topAppName, int topAppOpenCount, int topAppOpenCountPlural) {
    String _temp0 = intl.Intl.pluralLogic(
      topAppOpenCountPlural,
      locale: localeName,
      other: 'সেশনে',
      one: 'সেশনে',
    );
    return 'আপনার বেশিরভাগ সময় $topAppName এ মাত্র $topAppOpenCount $_temp0 কেটেছে।';
  }

  @override
  String get narrativeToneSolid => 'কঠিন দিন।';

  @override
  String get narrativeToneDecent => 'ভাল অগ্রগতি।';

  @override
  String get narrativeToneLight => 'হালকা দিন — এতে কোনো ভুল নেই।';

  @override
  String get narrativeToneImprove => 'আগামীকাল উন্নতির জায়গা আছে।';

  @override
  String get habitDnaTitle => 'আপনার অভ্যাস DNA';

  @override
  String habitDnaAnalyzed(int daysAnalyzed) {
    return '${daysAnalyzed}d বিশ্লেষণ করা হয়েছে';
  }

  @override
  String get habitDnaChronotype => 'ক্রোনোটাইপ';

  @override
  String get habitDnaWorkStyle => 'কাজের স্টাইল';

  @override
  String get habitDnaPeakFocus => 'শীর্ষ ফোকাস';

  @override
  String get habitDnaAvgSession => 'গড় সেশন';

  @override
  String get habitDnaBestDay => 'সেরা দিন';

  @override
  String get habitDnaRoughDay => 'কঠিন দিন';

  @override
  String habitDnaKryptonite(String appName) {
    return 'শীর্ষ বিভ্রান্তি: $appName';
  }

  @override
  String get chronotypeMorning => 'সকালের মানুষ';

  @override
  String get chronotypeAfternoon => 'বিকেলের শীর্ষ';

  @override
  String get chronotypeNight => 'রাতের পেঁচা';

  @override
  String get chronotypeMixed => 'মিশ্র';

  @override
  String get workStyleDeep => 'গভীর ফোকাস';

  @override
  String get workStyleSwitcher => 'টাস্ক সুইচার';

  @override
  String get workStyleBalanced => 'ভারসাম্যপূর্ণ';

  @override
  String timeFormatAm(int hour) {
    return '$hour AM';
  }

  @override
  String timeFormatPm(int hour) {
    return '$hour PM';
  }

  @override
  String get timeFormatMidnight => 'মধ্যরাত';

  @override
  String get timeFormatNoon => 'দুপুর';

  @override
  String get weeklyStoryTitle => 'এই সপ্তাহ';

  @override
  String weeklyStoryWeekNumber(int weekNumber) {
    return 'সপ্তাহ $weekNumber';
  }

  @override
  String weeklyStoryHeadline(int weekNumber, String timeStr) {
    return 'সপ্তাহ $weekNumber — এ পর্যন্ত স্ক্রিনে $timeStr।';
  }

  @override
  String weeklyStoryReclaimed(String diff) {
    return 'আপনি সপ্তাহ 1 এর তুলনায় $diff ফিরে পেয়েছেন।';
  }

  @override
  String weeklyStoryUp(String diff) {
    return 'সপ্তাহ 1 থেকে স্ক্রীন সময় $diff বেড়েছে।';
  }

  @override
  String weeklyStoryImprovementArea(String timeLabel, String worstCat) {
    return 'এখনও কাজ করা হচ্ছে: $worstCat এ $timeLabel।';
  }

  @override
  String get weekdayNameMonday => 'সোমবার';

  @override
  String get weekdayNameTuesday => 'মঙ্গলবার';

  @override
  String get weekdayNameWednesday => 'বুধবার';

  @override
  String get weekdayNameThursday => 'বৃহস্পতিবার';

  @override
  String get weekdayNameFriday => 'শুক্রবার';

  @override
  String get weekdayNameSaturday => 'শনিবার';

  @override
  String get weekdayNameSunday => 'রবিবার';

  @override
  String get weekdayNameUnknown => 'সেই দিন';

  @override
  String get browserTitle => 'ব্রাউজার';

  @override
  String get browserWebsiteTracking => 'ওয়েবসাইট ট্র্যাকিং';

  @override
  String get browserSubtitle =>
      'আপনার ওয়েবসাইট ব্যবহার ট্র্যাক করুন এবং পরিচালনা করুন';

  @override
  String get browserToday => 'আজ';

  @override
  String get browserSites => 'সাইট';

  @override
  String get browserSevenDayActivity => '৭-দিনের কার্যকলাপ';

  @override
  String get browserExtensionSettings => 'এক্সটেনশন সেটিংস';

  @override
  String get browserSyncing => 'সিঙ্ক হচ্ছে';

  @override
  String get browserTabOverview => 'সারসংক্ষেপ';

  @override
  String get browserTabWebsites => 'ওয়েবসাইট';

  @override
  String get browserTabCategories => 'বিভাগ';

  @override
  String get browserTabLimits => 'সীমা';

  @override
  String get browserTabHistory => 'ইতিহাস';

  @override
  String get browserHistoryTitle => 'সাপ্তাহিক সারসংক্ষেপ';

  @override
  String get browserHistorySubtitle => 'গত ৭ দিনে আপনার ব্রাউজিং সময়';

  @override
  String get browserHistoryNoData => 'এখনও ব্রাউজিং ডেটা নেই';

  @override
  String get browserHistoryAvgPerDay => 'গড় / দিন';

  @override
  String get browserHistoryPeakDay => 'সর্বোচ্চ দিন';

  @override
  String get browserHistoryTotalWeek => 'এই সপ্তাহে মোট';

  @override
  String get browserHistoryTopSites => 'এই সপ্তাহে শীর্ষ সাইট';

  @override
  String get browserTodayWebTime => 'আজকের ওয়েব সময়';

  @override
  String get browserSitesVisited => 'পরিদর্শিত সাইট';

  @override
  String get browserPageVisits => 'পৃষ্ঠা পরিদর্শন';

  @override
  String get browserTopSitesToday => 'আজকের শীর্ষ সাইট';

  @override
  String get browserViewAll => 'সব দেখুন →';

  @override
  String get browserNoWebActivityTitle => 'আজ এখনও কোনো ওয়েব কার্যকলাপ নেই';

  @override
  String get browserNoActivityWebSubtitle =>
      'আপনার সময় ট্র্যাক শুরু করতে ওয়েব ব্রাউজ করুন';

  @override
  String get browserNoActivityDesktopSubtitle =>
      'ট্র্যাকিং শুরু করতে ব্রাউজার এক্সটেনশন ইনস্টল করুন';

  @override
  String get browserNoCategoriesTitle => 'এখনও কোনো বিভাগ নেই';

  @override
  String get browserNoCategoriesSubtitle =>
      'ওয়েবসাইট ট্র্যাক হলে বিভাগ প্রদর্শিত হবে';

  @override
  String get browserByCategory => 'বিভাগ অনুযায়ী';

  @override
  String browserVisitCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count টি পরিদর্শন',
      one: '১টি পরিদর্শন',
    );
    return '$_temp0';
  }

  @override
  String get browserSearchPlaceholder => 'ওয়েবসাইট বা ডোমেইন খুঁজুন…';

  @override
  String get browserFilterAllTracking => 'সব ট্র্যাকিং';

  @override
  String get browserFilterTracked => 'ট্র্যাক করা';

  @override
  String get browserFilterUntracked => 'ট্র্যাক করা হয়নি';

  @override
  String get browserFilterAllTypes => 'সব ধরন';

  @override
  String get browserFilterUnproductive => 'অনুৎপাদনশীল';

  @override
  String browserWebsiteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count টি ওয়েবসাইট',
      one: '১টি ওয়েবসাইট',
    );
    return '$_temp0';
  }

  @override
  String get browserColumnDomain => 'ডোমেইন';

  @override
  String get browserColumnTimeToday => 'আজকের সময়';

  @override
  String get browserColumnVisits => 'পরিদর্শন';

  @override
  String get browserColumnTracking => 'ট্র্যাকিং';

  @override
  String get browserNoWebsitesTitle => 'কোনো ওয়েবসাইট পাওয়া যায়নি';

  @override
  String get browserNoWebsitesWebSubtitle =>
      'ওয়েব ব্রাউজ করুন — আপনার সাইট এখানে দেখাবে।';

  @override
  String get browserNoWebsitesDesktopSubtitle =>
      'আপনার ফিল্টার পরিবর্তন করুন বা এক্সটেনশনের\nডেটা সিঙ্ক হওয়ার জন্য অপেক্ষা করুন।';

  @override
  String get browserTimeDistribution => 'সময় বিতরণ';

  @override
  String browserSiteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count টি সাইট',
      one: '১টি সাইট',
    );
    return '$_temp0';
  }

  @override
  String get browserActiveLimits => 'সক্রিয় সীমা';

  @override
  String browserActiveLimitsSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count টি ওয়েবসাইটে দৈনিক সীমা আছে',
      one: '১টি ওয়েবসাইটে দৈনিক সীমা আছে',
    );
    return '$_temp0';
  }

  @override
  String get browserNoLimitsTitle => 'কোনো সীমা নির্ধারিত নেই';

  @override
  String get browserNoLimitsSubtitle => 'নিচে দৈনিক সময়সীমা নির্ধারণ করুন';

  @override
  String get browserAllWebsites => 'সব ওয়েবসাইট';

  @override
  String get browserAllWebsitesSubtitle =>
      'দৈনিক সীমা নির্ধারণ বা পরিবর্তন করতে একটি সাইটে ট্যাপ করুন';

  @override
  String get browserAllSitesHaveLimits => 'সব সাইটে সীমা আছে';

  @override
  String browserShowMoreSites(int count, int remaining) {
    return 'আরও $countটি দেখান (বাকি $remainingটি)';
  }

  @override
  String get browserNoWebsitesTrackedTitle =>
      'এখনও কোনো ওয়েবসাইট ট্র্যাক হয়নি';

  @override
  String get browserNoWebsitesTrackedWebSubtitle =>
      'এখানে আপনার সাইট দেখতে ওয়েব ব্রাউজ করুন';

  @override
  String get browserNoWebsitesTrackedDesktopSubtitle =>
      'শুরু করতে এক্সটেনশন ইনস্টল করুন এবং ব্রাউজ করুন';

  @override
  String browserDailyLimitDialog(String domain) {
    return 'দৈনিক সীমা – $domain';
  }

  @override
  String get browserDailyLimitDialogDesc =>
      'প্রতিদিন এই সাইট কতক্ষণ পরিদর্শন করতে পারবেন তা নির্ধারণ করুন।';

  @override
  String get browserHours => 'ঘণ্টা';

  @override
  String get browserRemoveLimit => 'সীমা সরান';

  @override
  String browserTimeUsed(String time) {
    return '$time ব্যবহৃত';
  }

  @override
  String get browserSetLimit => 'সীমা নির্ধারণ করুন';

  @override
  String get browserExtensionMode => 'এক্সটেনশন মোড';

  @override
  String get browserDesktopAppUrl => 'ডেস্কটপ অ্যাপ URL';

  @override
  String get browserDesktopAppUrlDesc =>
      'Scolect ডেস্কটপ অ্যাপ যে URL-এ তার স্থানীয় সার্ভার চালাচ্ছে।';

  @override
  String get browserAbout => 'সম্পর্কে';

  @override
  String get browserAboutExtension => 'এক্সটেনশন';

  @override
  String get browserAboutExtensionValue => 'Scolect – Web Time Tracker';

  @override
  String get browserAboutVersion => 'সংস্করণ';

  @override
  String get browserAboutStorage => 'স্টোরেজ';

  @override
  String get browserAboutStorageValue => 'chrome.storage.local';

  @override
  String get browserAboutHistory => 'ইতিহাস';

  @override
  String get browserAboutHistoryValue => 'শেষ ৩০ দিন সংরক্ষিত';

  @override
  String get browserConnectedBrowsers => 'সংযুক্ত ব্রাউজার';

  @override
  String get browserConnectedBrowsersDesc =>
      'যেসব ব্রাউজার এই ডেস্কটপ অ্যাপে ওয়েবসাইট ডেটা সিঙ্ক করেছে। রেফারেন্সের জন্য এগুলোর নাম পরিবর্তন করুন, অথবা আর ব্যবহার করেন না এমনগুলো সরিয়ে ফেলুন।';

  @override
  String get browserConnectedBrowsersEmpty =>
      'এখনো কোনো ব্রাউজার সংযুক্ত হয়নি।';

  @override
  String get browserSourceAllBrowsers => 'সব ব্রাউজার';

  @override
  String browserSourceDefaultName(int index) {
    return 'ব্রাউজার $index';
  }

  @override
  String get browserSourceLastSeen => 'সর্বশেষ দেখা গেছে';

  @override
  String browserSourceLastSeenDaysAgo(int days) {
    return '$days দিন আগে';
  }

  @override
  String get browserRenameDialogTitle => 'ব্রাউজারের নাম পরিবর্তন করুন';

  @override
  String get browserSourcePingTooltip => 'ব্রাউজার সনাক্ত / পিং করুন';

  @override
  String browserSourcePingSent(String name) {
    return '$name এর কাছে পিং পাঠানো হয়েছে';
  }

  @override
  String get browserSourceRemoveTitle => 'ব্রাউজার সরিয়ে ফেলবেন?';

  @override
  String browserSourceRemoveConfirm(String name) {
    return 'আপনার সংযুক্ত ব্রাউজারগুলো থেকে \"$name\" সরিয়ে ফেলবেন? এর ব্যবহারের ইতিহাস রাখা হবে, তবে আবার সিঙ্ক করতে এটিকে পুনরায় সংযুক্ত হতে হবে।';
  }

  @override
  String get browserLimitsScopeTitle => 'ওয়েবসাইটের সীমার পরিধি';

  @override
  String get browserLimitsScopeSubtitle =>
      'ওয়েবসাইটের সীমা এবং ট্র্যাকিং প্রতিটি ব্রাউজার প্রোফাইলের জন্য নাকি সমস্ত ব্রাউজারে বিশ্বব্যাপী প্রযোজ্য হবে তা চয়ন করুন।';

  @override
  String get browserLimitsScopeScoped =>
      'প্রতিটি ব্রাউজার প্রোফাইল অনুযায়ী (নির্দিষ্ট)';

  @override
  String get browserLimitsScopeScopedDesc =>
      'সীমা শুধুমাত্র সেই নির্দিষ্ট ব্রাউজার প্রোফাইলে প্রযোজ্য হবে যেখানে এটি কনফিগার করা হয়েছে।';

  @override
  String get browserLimitsScopeGlobal => 'সার্বজনীন (সমস্ত ব্রাউজার)';

  @override
  String get browserLimitsScopeGlobalDesc =>
      'সংযুক্ত সমস্ত ব্রাউজারের সম্মিলিত ব্যবহারের উপর সীমা প্রযোজ্য হবে।';

  @override
  String get browserSourceRemoveAction => 'সরিয়ে ফেলুন';

  @override
  String get browserDangerZone => 'বিপজ্জনক অঞ্চল';

  @override
  String get browserClearDataTitle => 'সব ওয়েবসাইট ডেটা মুছুন';

  @override
  String get browserClearDataDesc =>
      'ট্র্যাক করা সমস্ত ওয়েবসাইট ইতিহাস স্থায়ীভাবে মুছে দেয়। এটি পূর্বাবস্থায় ফেরানো যাবে না।';

  @override
  String get browserClearDataButton => 'ডেটা মুছুন';

  @override
  String get browserAreYouSure => 'আপনি কি নিশ্চিত?';

  @override
  String get browserYesDelete => 'হ্যাঁ, মুছুন';

  @override
  String get browserDesktopUrlSaved => 'ডেস্কটপ URL সংরক্ষিত হয়েছে';

  @override
  String get browserDataCleared => 'সব ওয়েবসাইট ডেটা মুছে গেছে';

  @override
  String get browserTrackingActive => 'ট্র্যাকিং সক্রিয়';

  @override
  String get browserTrackingActiveDesc =>
      'আপনার ব্রাউজার কার্যকলাপ ট্র্যাক করা হচ্ছে এবং\nScolect ডেস্কটপ অ্যাপে সিঙ্ক করা হচ্ছে।';

  @override
  String get browserConnectedToDesktop => 'Scolect Desktop-এর সাথে সংযুক্ত';

  @override
  String get browserDesktopNotReachable =>
      'Scolect Desktop নাগাল পাওয়া যাচ্ছে না';

  @override
  String get browserRefreshSyncStatus => 'সিঙ্ক স্থিতি রিফ্রেশ করুন';

  @override
  String get browserSwitchToStandalone => 'স্বতন্ত্র মোডে যান →';

  @override
  String get browserSetupTitle => 'ব্রাউজার এক্সটেনশন সংযুক্ত করুন';

  @override
  String get browserSetupSubtitle =>
      'স্থানীয় সার্ভার চালু করুন যাতে Scolect ব্রাউজার এক্সটেনশন আপনার ওয়েব কার্যকলাপ ডেস্কটপ অ্যাপ্লিকেশনে সিঙ্ক করতে পারে।';

  @override
  String get browserSetupEnableServer => 'এক্সটেনশন সার্ভার চালু করুন';

  @override
  String browserSetupServerRunning(int port) {
    return 'সার্ভার চলছে · পোর্ট $port';
  }

  @override
  String get browserSetupServerOff => 'সার্ভার অক্ষম';

  @override
  String get browserSetupStep1 => 'উপরের টগল দিয়ে সার্ভার চালু করুন';

  @override
  String get browserSetupStep2 =>
      'আপনার ব্রাউজারে Scolect এক্সটেনশন ইনস্টল করুন';

  @override
  String get browserSetupStep3 =>
      'আপনার ব্রাউজার খুলুন এবং যেকোনো সাইট পরিদর্শন করুন';

  @override
  String get browserSetupStep4 =>
      'ওয়েব কার্যকলাপ এখানে স্বয়ংক্রিয়ভাবে প্রদর্শিত হবে';

  @override
  String get browserSetupHowTo => 'কিভাবে শুরু করবেন';

  @override
  String get browserSetupServerActive => 'সার্ভার সক্রিয়';

  @override
  String get browserSetupServerActiveDesc =>
      'আপনার ব্রাউজার এক্সটেনশন এখন সংযুক্ত হতে এবং ডেটা সিঙ্ক করতে পারবে।';

  @override
  String get browserSyncedJustNow => 'এইমাত্র সিঙ্ক হয়েছে';

  @override
  String browserSyncedMinutesAgo(int minutes) {
    return '$minutes মিনিট আগে সিঙ্ক হয়েছে';
  }

  @override
  String browserSyncedHoursAgo(int hours) {
    return '$hours ঘন্টা আগে সিঙ্ক হয়েছে';
  }

  @override
  String get browserNeverSynced => 'এখনও সিঙ্ক হয়নি';

  @override
  String get browserSyncStalled =>
      'সিঙ্ক স্থগিত রয়েছে — এক্সটেনশন পরীক্ষা করুন';

  @override
  String get browserServerPort => 'সার্ভার পোর্ট';

  @override
  String get browserServerPortDesc =>
      'স্থানীয় সার্ভার যে পোর্টে শোনে। পোর্ট 46000 ইতিমধ্যে ব্যবহারে থাকলে এটি পরিবর্তন করুন।';

  @override
  String get browserServerPortSaved =>
      'পোর্ট আপডেট হয়েছে — এক্সটেনশন পুনরায় সংযুক্ত হচ্ছে';

  @override
  String get browserServerPortInvalid =>
      '1024 থেকে 65535-এর মধ্যে একটি পোর্ট দিন';

  @override
  String get browserServerBindFailed =>
      'সার্ভার চালু করা যায়নি — এই পোর্টটি হয়তো ইতিমধ্যে ব্যবহৃত হচ্ছে';

  @override
  String get browserDisableServer => 'এক্সটেনশন সার্ভার অক্ষম করুন';

  @override
  String get browserDesktopClearDataTitle => 'ব্রাউজার ডেটা মুছুন';

  @override
  String get browserDesktopClearDataDescription =>
      'ব্রাউজার এক্সটেনশন থেকে সিঙ্ক করা সমস্ত ওয়েবসাইট ব্যবহারের ইতিহাস এবং সেটিংস মুছে দিন। আপনার নেটিভ অ্যাপ ট্র্যাকিং ডেটা প্রভাবিত হবে না।';

  @override
  String get browserDesktopClearDataButtonLabel => 'ব্রাউজার ডেটা মুছুন';

  @override
  String get browserDesktopClearDataDialogTitle => 'ব্রাউজার ডেটা মুছবেন?';

  @override
  String get browserDesktopClearDataDialogContent =>
      'এটি ব্রাউজার এক্সটেনশন থেকে সিঙ্ক করা সমস্ত ওয়েবসাইট ব্যবহারের ইতিহাস এবং সাইট সেটিংস স্থায়ীভাবে মুছে ফেলবে। আপনার নেটিভ অ্যাপ ট্র্যাকিং ডেটা প্রভাবিত হবে না। আপনি এই ডেটা পুনরুদ্ধার করতে পারবেন না। আপনি কি এগিয়ে যেতে চান?';

  @override
  String get browserEditSiteName => 'প্রদর্শন নাম সম্পাদনা করুন';

  @override
  String get browserSiteNameHint => 'প্রদর্শন নাম (যেমন: YouTube)';

  @override
  String get browserNoDataYet => 'এখনও কোনও ডেটা নেই';

  @override
  String get browserNoProductiveSites => 'কোনও ফলপ্রসূ সাইট সংরক্ষিত নেই';

  @override
  String get browserDays => 'দিন';

  @override
  String browserProductivePercent(int percent) {
    return '$percent% ফলপ্রসূ';
  }

  @override
  String browserLimitsBadge(int count) {
    return '$count টি সীমা';
  }

  @override
  String get browserTopFocus => 'প্রধান ফোকাস';

  @override
  String get browserLimitsHealth => 'সীমার অবস্থা';

  @override
  String get browserAllRespected => 'সব সীমায় রয়েছে';

  @override
  String browserLimitsExceeded(int count) {
    return '$count টি অতিক্রান্ত';
  }

  @override
  String browserLimitsActiveCount(int count) {
    return '$count টি সীমা সক্রিয়';
  }

  @override
  String get browserCategoryShare => 'ক্যাটাগরি ভাগ';

  @override
  String get browserProductiveTime => 'ফলপ্রসূ সময়';

  @override
  String get browserColumnDailyLimit => 'দৈনিক সীমা';

  @override
  String get browserDistracting => 'মনোযোগ বিঘ্নকারী';

  @override
  String get browserClassification => 'শ্রেণীবিভাগ';

  @override
  String get browserPageSessions => 'পৃষ্ঠা সেশন';

  @override
  String get browserTotalTimeToday => 'আজকের মোট সময়';

  @override
  String get browserOpenInBrowser => 'ব্রাউজারে খুলুন';

  @override
  String get browserEditDailyLimit => 'সীমা সম্পাদনা করুন';

  @override
  String get browserSetDailyLimit => 'দৈনিক সীমা নির্ধারণ করুন';

  @override
  String get browserRecommendedLimits => 'প্রস্তাবিত সীমা';

  @override
  String get browserRecommendedLimitsDesc =>
      'সীমাহীন এই সাইটগুলিতে আজ বেশি সময় ব্যয় হয়েছে';

  @override
  String get browserSetOneHourLimit => '১ ঘণ্টার সীমা দিন';

  @override
  String get browserCustom => 'কাস্টম';

  @override
  String get browserPeriodTotal => 'মোট সময়কাল';

  @override
  String get browserActiveDays => 'সক্রিয় দিন';

  @override
  String get browserDayInspector => 'দিনের বিবরণ';

  @override
  String get browserDayInspectorPrompt =>
      'সেই দিনের শীর্ষ ওয়েবসাইটগুলি দেখতে চার্টে ক্লিক করুন।';

  @override
  String browserVsAverage(String percent) {
    return 'গড়ের তুলনায় $percent%';
  }

  @override
  String browserTopSitesOnDate(String date) {
    return '$date তারিখে শীর্ষ সাইটগুলি';
  }

  @override
  String get browserLast7Days => '৭ দিন';

  @override
  String get browserLast14Days => '১৪ দিন';

  @override
  String get browserLast30Days => '৩০ দিন';

  @override
  String get browserLimitsExtensionInfo =>
      'ব্রাউজার সীমা ক্রোম এক্সটেনশন দ্বারা নিয়ন্ত্রিত হয়';

  @override
  String get browserLimitsExtensionInfoDesc =>
      'দৈনিক সীমা অতিক্রম করলে এক্সটেনশন স্বয়ংক্রিয়ভাবে ব্রাউজারে সেই ডোমেইনটি ব্লক করে দেয়।';

  @override
  String browserSevenDayTotalSummary(String time, int visits) {
    return '৭ দিনের মোট: $time · $visits বার পরিদর্শন';
  }

  @override
  String get browserAllSitesHaveLimitsSubtitle =>
      'ট্র্যাক করা সমস্ত ওয়েবসাইটে বর্তমানে সক্রিয় সীমা কনফিগার করা আছে।';

  @override
  String get browserActiveLimitsHealthSafe =>
      'সমস্ত সীমা নিরাপদ সীমার মধ্যে রয়েছে।';

  @override
  String browserActiveLimitsHealthWarning(int count) {
    return '$count টি ওয়েবসাইট দৈনিক সীমা অতিক্রম করেছে!';
  }

  @override
  String browserShareOfWeb(int percent) {
    return 'ওয়েবের $percent%';
  }

  @override
  String get browserLimitEnforced => 'সীমা কার্যকর';

  @override
  String get browserClickToSetLimitPrompt => 'সীমা নির্ধারণ করতে ক্লিক করুন';

  @override
  String get webExportDataDescription =>
      'একটি JSON ব্যাকআপ ফাইল হিসেবে এক্সটেনশনের সমস্ত ডেটা ডাউনলোড করুন';

  @override
  String get webImportDataDescription =>
      'পূর্বে এক্সপোর্ট করা JSON ফাইল থেকে এক্সটেনশন ডেটা রিস্টোর করুন';

  @override
  String get webExportSuccessTitle => 'এক্সপোর্ট সফল হয়েছে';

  @override
  String get webExportSuccessMessage =>
      'আপনার ডেটা একটি JSON ফাইল হিসেবে ডাউনলোড করা হয়েছে।';

  @override
  String get webImportSuccessTitle => 'ইম্পোর্ট সফল হয়েছে';

  @override
  String webImportSuccessMessage(int count) {
    return '$count টি স্টোরেজ কি রিস্টোর করা হয়েছে।';
  }

  @override
  String get webImportConfirmTitle => 'ব্যাকআপ থেকে রিস্টোর করবেন?';

  @override
  String get webImportConfirmMessage =>
      'এটি ব্যাকআপ ফাইলের কন্টেন্ট দিয়ে আপনার বর্তমান এক্সটেনশন ডেটা পরিবর্তন করবে। রিস্টোর করা কি-গুলোর বিদ্যমান ডেটা প্রতিস্থাপিত হবে।';

  @override
  String get webImportConfirmButton => 'রিস্টোর করুন';

  @override
  String get blockOverlayBadge => 'Scolect স্ক্রিন টাইম';

  @override
  String get blockOverlayTitle => 'দৈনিক সীমা পৌঁছেছে';

  @override
  String get blockOverlayTimeSpent => 'ব্যবহৃত সময়';

  @override
  String get blockOverlayDailyLimit => 'দৈনিক সীমা';

  @override
  String get blockOverlayVisitsToday => 'আজকের ভিজিট';

  @override
  String get blockOverlayResetsIn => 'রিসেট হবে';

  @override
  String get blockOverlayGoBack => 'ফিরে যান';

  @override
  String get blockOverlayOpenDashboard => 'ড্যাশবোর্ড খুলুন';

  @override
  String get blockOverlayUnblockToday => 'আজকের জন্য আনব্লক করুন';

  @override
  String blockOverlayUnblockConfirmLabel(String siteName) {
    return 'আজকের বাকি সময়ের জন্য আনব্লক করতে $siteName টাইপ করুন:';
  }

  @override
  String get blockOverlayUnblockButton => 'আনব্লক';

  @override
  String get blockOverlayFooter => 'Scolect · স্ক্রিন টাইম ট্র্যাকার';

  @override
  String get markAsPrivate => 'ব্যক্তিগত';

  @override
  String get privateModeUnlockTitle => 'প্রাইভেট মোড আনলক করুন';

  @override
  String get privateModePasswordPlaceholder => 'পাসওয়ার্ড';

  @override
  String get privateModeConfirmPasswordPlaceholder => 'পাসওয়ার্ড নিশ্চিত করুন';

  @override
  String get privateModeIncorrectPassword => 'ভুল পাসওয়ার্ড';

  @override
  String get privateModeUnlockAction => 'আনলক করুন';

  @override
  String get privateModeShowAction => 'ব্যক্তিগত আইটেম দেখান';

  @override
  String get privateModeHideAction => 'ব্যক্তিগত আইটেম লুকান';

  @override
  String get privateModeLockHint => 'এখনই লক করতে রাইট ক্লিক করুন';

  @override
  String get privateModeShowOnlyDescription =>
      'আপনার দৈনন্দিন দৃশ্যের পরিবর্তে শুধুমাত্র ব্যক্তিগত হিসেবে চিহ্নিত অ্যাপ এবং ওয়েবসাইটগুলি দেখান। শিরোনাম বার থেকেও উপলব্ধ।';

  @override
  String get privateModeSectionTitle => 'প্রাইভেট মোড';

  @override
  String get privateModeSetPasswordTitle => 'পাসওয়ার্ড সেট করুন';

  @override
  String get privateModeChangePasswordTitle => 'পাসওয়ার্ড পরিবর্তন করুন';

  @override
  String get privateModePasswordDescription =>
      'আনলক না করা পর্যন্ত ব্যক্তিগত হিসেবে চিহ্নিত অ্যাপ এবং ওয়েবসাইটগুলি লুকিয়ে রাখতে একটি পাসওয়ার্ড সেট করুন।';

  @override
  String get privateModeSetPasswordAction => 'পাসওয়ার্ড সেট করুন';

  @override
  String get privateModeChangePasswordAction => 'পাসওয়ার্ড পরিবর্তন করুন';

  @override
  String get privateModePasswordEmpty => 'পাসওয়ার্ড খালি রাখা যাবে না';

  @override
  String get privateModePasswordMismatch => 'পাসওয়ার্ড মিলছে না';

  @override
  String get privateModeIncludeInTotalsTitle =>
      'মোট হিসেবে ব্যক্তিগত আইটেম অন্তর্ভুক্ত করুন';

  @override
  String get privateModeIncludeInTotalsDescription =>
      'চালু থাকলে, লুকানো থাকা অবস্থাতেও ব্যক্তিগত অ্যাপ এবং ওয়েবসাইট আপনার দৈনিক মোট হিসেবে গণনা করা হবে।';

  @override
  String get privateModeSessionTimeoutTitle => 'স্বয়ংক্রিয় লক হওয়ার সময়';

  @override
  String get privateModeSessionTimeoutDescription =>
      'নির্দিষ্ট মিনিট পর প্রাইভেট মোড স্বয়ংক্রিয়ভাবে আবার লক হয়ে যাবে।';

  @override
  String get privateModeResetPasswordTitle => 'পাসওয়ার্ড রিসেট করুন';

  @override
  String get privateModeResetPasswordDescription =>
      'আপনার প্রাইভেট মোডের পাসওয়ার্ড মুছে ফেলবে। নতুন পাসওয়ার্ড সেট না করা পর্যন্ত ইতোমধ্যে ব্যক্তিগত চিহ্নিত আইটেমগুলো ব্যক্তিগতই থাকবে — পাসওয়ার্ড পুনরুদ্ধারের কোনো সুযোগ নেই।';

  @override
  String get privateModeResetPasswordAction => 'পাসওয়ার্ড রিসেট করুন';

  @override
  String get privateModeForgotPassword => 'পাসওয়ার্ড ভুলে গেছেন?';

  @override
  String get privateModeRecoveryTitle => 'ব্যক্তিগত মোড পুনরুদ্ধার করুন';

  @override
  String get privateModeRecoveryTabBackupCode => 'ব্যাকআপ কোড';

  @override
  String get privateModeRecoveryTabSecurityQuestion => 'নিরাপত্তা প্রশ্ন';

  @override
  String get privateModeBackupCodePlaceholder => 'XXXX-XXXX-XXXX-XXXX';

  @override
  String get privateModeSecurityAnswerPlaceholder => 'আপনার উত্তর';

  @override
  String get privateModeRecoveryIncorrect =>
      'তা মেলেনি। অনুগ্রহ করে আবার চেষ্টা করুন।';

  @override
  String get privateModeRecoverySuccessTitle => 'পরিচয় যাচাই করা হয়েছে';

  @override
  String get privateModeRecoverySuccessDescription =>
      'আপনার পুরানো পাসওয়ার্ড মুছে ফেলা হয়েছে। এগিয়ে যেতে একটি নতুন পাসওয়ার্ড সেট করুন — আপনি একটি নতুন ব্যাকআপ কোড এবং নিরাপত্তা প্রশ্নও পাবেন।';

  @override
  String get privateModeSetupRecoveryTitle => 'পুনরুদ্ধার সেট আপ করুন';

  @override
  String get privateModeBackupCodeGeneratedTitle => 'আপনার ব্যাকআপ কোড';

  @override
  String get privateModeBackupCodeWarning =>
      'এই কোডটি নিরাপদ কোথাও সংরক্ষণ করুন। এটি কেবল একবার দেখানো হবে এবং আপনি পাসওয়ার্ড ভুলে গেলে এটির প্রয়োজন হবে।';

  @override
  String get privateModeCopyBackupCode => 'কপি করুন';

  @override
  String get privateModeBackupCodeCopied => 'ব্যাকআপ কোড কপি করা হয়েছে';

  @override
  String get privateModeDownloadBackupCode => 'ডাউনলোড করুন';

  @override
  String get privateModeSecurityQuestionLabel => 'নিরাপত্তা প্রশ্ন';

  @override
  String get privateModeSecurityAnswerLabel => 'আপনার উত্তর';

  @override
  String get privateModeSecurityQuestionCustomOption =>
      'আমার নিজস্ব প্রশ্ন লিখুন…';

  @override
  String get privateModeChooseSecurityQuestion =>
      'একটি নিরাপত্তা প্রশ্ন চয়ন করুন';

  @override
  String get privateModeSecurityAnswerEmpty => 'উত্তর খালি রাখা যাবে না';

  @override
  String get privateModeIveSavedThis => 'আমি এই ব্যাকআপ কোডটি সংরক্ষণ করেছি';

  @override
  String get privateModeRecoveryOptionsTitle => 'পুনরুদ্ধার বিকল্পগুলি';

  @override
  String get privateModeRecoveryOptionsDescription =>
      'আপনার পাসওয়ার্ড পরিবর্তন না করে ব্যাকআপ কোড এবং নিরাপত্তা প্রশ্ন পুনরায় তৈরি করুন।';

  @override
  String get privateModeRegenerateRecoveryAction => 'পুনরায় তৈরি করুন';

  @override
  String get privateModeQuestionPetName =>
      'আপনার প্রথম পোষা প্রাণীর নাম কী ছিল?';

  @override
  String get privateModeQuestionBirthCity =>
      'আপনি কোন শহরে জন্মগ্রহণ করেছিলেন?';

  @override
  String get privateModeQuestionFirstSchool =>
      'আপনার প্রথম স্কুলের নাম কী ছিল?';

  @override
  String get privateModeQuestionMotherMaidenName =>
      'আপনার মায়ের বিয়ের আগের পারিবারিক নাম কী?';

  @override
  String get privateModeQuestionFavoriteBook => 'আপনার প্রিয় বই কোনটি?';

  @override
  String get privateModeNotSetUpDescription =>
      'আপনার দৈনন্দিন দৃষ্টির বাইরে সংবেদনশীল অ্যাপ এবং ওয়েবসাইট রাখতে সেটিংসে ব্যক্তিগত মোড সেট আপ করুন।';

  @override
  String get privateModeGoToSettingsAction => 'সেটিংসে যান';

  @override
  String get privateModeLockedDescription =>
      'আপনার ব্যক্তিগত অ্যাপ এবং ওয়েবসাইটগুলি দেখতে আনলক করুন।';

  @override
  String get privateModeUnlockedDescription =>
      'আপনার ব্যক্তিগত চিহ্নিত করা অ্যাপ এবং ওয়েবসাইটগুলি।';

  @override
  String get privateModeNoItemsDescription =>
      'এখনও কোনও ব্যক্তিগত অ্যাপ বা ওয়েবসাইট ট্র্যাক করা হয়নি। এটি এখানে দেখতে এর বিশদ থেকে একটি আইটেমকে ব্যক্তিগত হিসেবে চিহ্নিত করুন।';

  @override
  String get privateModeItemsCount => 'ব্যক্তিগত আইটেম';

  @override
  String get permissionBannerNotificationsDisabled =>
      'বিজ্ঞপ্তি অক্ষম করা হয়েছে';

  @override
  String get permissionBannerSystemDesc =>
      'ফোকাস সেশন সতর্কতা পেতে সিস্টেম সেটিংসে বিজ্ঞপ্তি সক্ষম করুন।';

  @override
  String get permissionBannerOpenSystemSettings => 'সিস্টেম সেটিংস খুলুন';

  @override
  String get permissionBannerAppDesc =>
      'ফোকাস সেশন সতর্কতা পেতে অ্যাপ সেটিংসে বিজ্ঞপ্তি সক্ষম করুন।';

  @override
  String get permissionBannerFocusDisabled =>
      'ফোকাস বিজ্ঞপ্তি অক্ষম করা হয়েছে';

  @override
  String get permissionBannerFocusDesc =>
      'সেশন সতর্কতা পেতে সেটিংসে ফোকাস মোড বিজ্ঞপ্তি সক্ষম করুন।';

  @override
  String get topWebsites => 'শীর্ষ ওয়েবসাইট';

  @override
  String get noWebsitesTrackedYet => 'এখনও কোনও ওয়েবসাইট ট্র্যাক করা হয়নি';

  @override
  String get browserDetailBlockedTooltip =>
      'দৈনিক সীমা পৌঁছেছে – সাইটটি অবরুদ্ধ';

  @override
  String get browserDetailTimeToday => 'আজকের সময়';

  @override
  String get browserDetailVisitsToday => 'আজকের পরিদর্শন';

  @override
  String get browserDetailDailyLimit => 'দৈনিক সীমা';

  @override
  String get browserChartLegendTime => 'সময়';

  @override
  String get browserChartLegendVisits => 'পরিদর্শন';

  @override
  String get blockingBehaviorTitle => 'অবরোধের আচরণ';

  @override
  String get blockingBehaviorNotificationOnlyTitle => 'শুধুমাত্র বিজ্ঞপ্তি';

  @override
  String get blockingBehaviorNotificationOnlySubtitle =>
      'সীমা পৌঁছে গেলে আপনাকে সতর্ক করবে, অন্য কোনো পদক্ষেপ নেই।';

  @override
  String get blockingBehaviorSoftBlockTitle => 'নমনীয় অবরোধ';

  @override
  String get blockingBehaviorSoftBlockSubtitle =>
      'অ্যাপটি ছোট করা, প্রস্থান করা, স্নুজ করা বা আনব্লক করার বিকল্প সহ Scolect সামনে আনুন।';

  @override
  String get blockingBehaviorHardBlockTitle => 'কঠোর অবরোধ';

  @override
  String get blockingBehaviorHardBlockSubtitle =>
      'নমনীয় অবরোধের মতোই, এবং অবিলম্বে আপনার স্ক্রীন থেকে অ্যাপটি লুকিয়ে ফেলে।';

  @override
  String get blockingBehaviorNudgeNote =>
      'দ্রষ্টব্য: অবরোধ একটি মৃদু স্মরণ করিয়ে দেওয়া, স্থায়ী লক নয়। আপনি এখনও ডক বা টাস্কবার থেকে অ্যাপটি পুনরায় খুলতে পারেন।';

  @override
  String get aboutUpdateChecking => 'পরীক্ষা করা হচ্ছে...';

  @override
  String get aboutUpdateCheckButton => 'আপডেট পরীক্ষা করুন';

  @override
  String get aboutUpdateCheckingProgress => 'আপডেটের জন্য পরীক্ষা করা হচ্ছে...';

  @override
  String get aboutUpdateUpToDate => 'আপনার সংস্করণটি আপ টু ডেট';

  @override
  String get aboutUpdateFailed => 'আপডেট পরীক্ষা করা যায়নি';

  @override
  String get aboutUpdateRetryPrompt =>
      'পুনরায় চেষ্টা করতে \"আপডেট পরীক্ষা করুন\" টিপুন';

  @override
  String get aboutUpdateScheduled => 'আপডেট পরীক্ষা নির্ধারিত হয়েছে';

  @override
  String get updatePromptTitle => 'আপডেট উপলব্ধ';

  @override
  String updatePromptVersion(String version) {
    return 'Scolect $version ইনস্টল করার জন্য প্রস্তুত।';
  }

  @override
  String get updatePromptWhatsNew => 'নতুন কী আছে';

  @override
  String get updatePromptUpdateNow => 'এখনই আপডেট করুন';

  @override
  String get updatePromptLater => 'পরে';

  @override
  String get updatePromptDontShowAgain =>
      'পরবর্তী আপডেট পর্যন্ত আবার দেখাবেন না';

  @override
  String get aboutOpenSettingsFailed => 'সিস্টেম সেটিংস খুলতে ব্যর্থ হয়েছে';

  @override
  String get onboardingWelcomeTitle => 'Scolect এ স্বাগতম';

  @override
  String get onboardingWelcomeDesc =>
      'আপনার সময়ের নিয়ন্ত্রণ নিন। Scolect নিঃশব্দে পটভূমিতে চলে — প্রতিটি অ্যাপ, প্রতিটি সেশন, প্রতিটি মিনিট ট্র্যাক করে।';

  @override
  String get onboardingEveryAppTitle => 'প্রতিটি অ্যাপ, স্বয়ংক্রিয়ভাবে';

  @override
  String get onboardingEveryAppDesc =>
      'Scolect সক্রিয় অ্যাপটি পর্যবেক্ষণ করে এবং আপনি প্রতিটিতে কত সময় ব্যয় করেন তা নিঃশব্দে লগ করে — কোনও টাইমার চালু করার দরকার নেই।';

  @override
  String get onboardingSeeTimeTitle => 'আপনার সময় কোথায় যাচ্ছে তা দেখুন';

  @override
  String get onboardingSeeTimeDesc =>
      'সুন্দর দৈনিক এবং সাপ্তাহিক রিপোর্টগুলি আপনার সর্বাধিক ব্যবহৃত অ্যাপ, মোট স্ক্রিন সময় এবং ব্যবহারের প্রবণতা এক নজরে দেখায়।';

  @override
  String get onboardingSmartLimitsTitle => 'স্মার্ট সীমা এবং সতর্কতা';

  @override
  String get onboardingSmartLimitsDesc =>
      'প্রতিটি অ্যাপ বা আপনার মোট স্ক্রীন সময়ের জন্য দৈনিক সময় সীমা নির্ধারণ করুন। সীমা পৌঁছানোর আগেই বিজ্ঞপ্তি পান।';

  @override
  String get onboardingDeepFocusTitle => 'গভীর ফোকাস মোড';

  @override
  String get onboardingDeepFocusDesc =>
      'পোমোডোরো সেশনের সময় বিভ্রান্তিকর অ্যাপগুলি ব্লক করুন। কাস্টম কাজ এবং বিরতির ব্যবধান সহ পরিবেষ্টিত শব্দ আপনাকে মনোযোগী রাখে।';

  @override
  String get onboardingTrackBrowserTitle => 'ব্রাউজারের সময়ও ট্র্যাক করুন';

  @override
  String get onboardingTrackBrowserDesc =>
      'ওয়েবসাইটে ব্যয় করা সময় ক্যাপচার করতে বিনামূল্যে ব্রাউজার এক্সটেনশন ইনস্টল করুন। এক ড্যাশবোর্ডে সম্পূর্ণ চিত্র।';

  @override
  String get onboardingAllSetTitle => 'আপনি প্রস্তুত';

  @override
  String get onboardingAllSetDesc =>
      'Scolect ট্র্যাকিংয়ের জন্য প্রস্তুত। আপনার ডেটা সম্পূর্ণভাবে ডিভাইসেই থাকে — সম্পূর্ণ ব্যক্তিগত, কোথাও আপলোড করা হয় না।';

  @override
  String get onboardingGetStarted => 'শুরু করুন';

  @override
  String get onboardingNext => 'পরবর্তী';

  @override
  String get onboardingGoToDashboard => 'ড্যাশবোর্ডে যান';

  @override
  String get onboardingWorksInBrowserTitle => 'সরাসরি আপনার ব্রাউজারে কাজ করে';

  @override
  String get onboardingWorksInBrowserDesc =>
      'ব্রাউজ করার সময় স্বয়ংক্রিয়ভাবে ওয়েব কার্যকলাপ ট্র্যাক করুন। শুরু করতে কোনও ডেস্কটপ অ্যাপের প্রয়োজন নেই।';

  @override
  String get onboardingUsageRightHereTitle => 'আপনার ব্যবহার, ঠিক এখানেই';

  @override
  String get onboardingUsageRightHereDesc =>
      'পরিচ্ছন্ন এবং স্বজ্ঞাত চার্টে প্রতিটি ওয়েবসাইটে কাটানো সময়ের বিশদ দৈনিক এবং সাপ্তাহিক প্রতিবেদন দেখুন।';

  @override
  String get onboardingSyncWithDesktopTitle =>
      'ডেস্কটপ অ্যাপের সাথে সিঙ্ক করুন';

  @override
  String get onboardingSyncWithDesktopDesc =>
      'দেশীয় অ্যাপ এবং ওয়েবসাইট বিশ্লেষণের জন্য Scolect ডেস্কটপ অ্যাপের সাথে নির্বিঘ্নে সংযুক্ত হন।';

  @override
  String get onboarding100PrivateTitle => '১০০% ব্যক্তিগত';

  @override
  String get onboarding100PrivateDesc =>
      'সমস্ত ট্র্যাকিং ডেটা স্থানীয়ভাবে আপনার ব্রাউজারে এবং আপনার মেশিনে সংরক্ষিত হয়। ক্লাউডে কিছুই পাঠানো হয় না।';

  @override
  String get onboardingBack => 'পেছনে';

  @override
  String get onboardingSkip => 'এড়িয়ে যান';

  @override
  String get extAccessSectionTitle => 'ব্রাউজার এক্সটেনশন অ্যাক্সেস';

  @override
  String get extAccessRequireTitle => 'ব্রাউজারের জন্য অনুমোদন প্রয়োজন';

  @override
  String get extAccessRequireDescription =>
      'ঐচ্ছিক। সক্রিয় থাকলে, সিঙ্ক করার আগে প্রতিটি ব্রাউজার এক্সটেনশন এখানে অনুমোদিত হতে হবে, যাতে এই কম্পিউটারের অন্যান্য প্রোগ্রাম Scolect-এ ডেটা পাঠাতে না পারে। পুরানো এক্সটেনশন সংস্করণগুলি অনুমোদিত হতে পারে না এবং আপডেট না হওয়া পর্যন্ত সিঙ্ক করা বন্ধ থাকবে।';

  @override
  String get extAccessPendingTitle => 'অনুমোদনের অপেক্ষায়';

  @override
  String get extAccessPendingDescription =>
      'এই ব্রাউজারগুলি Scolect-এর সাথে সিঙ্ক করার জন্য অনুরোধ করেছে।';

  @override
  String get extAccessApprovedTitle => 'অনুমোদিত ব্রাউজার';

  @override
  String get extAccessNoneApproved =>
      'এখনও কোনো ব্রাউজার অনুমোদিত হয়নি। এক্সটেনশনটি খুলুন এবং এটি এখানে উপস্থিত হবে।';

  @override
  String get extAccessApprove => 'অনুমোদন করুন';

  @override
  String get extAccessDeny => 'প্রত্যাখ্যান করুন';

  @override
  String get extAccessRevoke => 'প্রত্যাহার করুন';

  @override
  String get extAccessUnknownBrowser => 'অজানা ব্রাউজার';

  @override
  String get extAccessAllowDeniedAgain =>
      'প্রত্যাখ্যাত ব্রাউজারগুলিকে আবার জিজ্ঞাসা করার অনুমতি দিন';

  @override
  String extAccessBlockedNotice(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'চালু করার পর থেকে $countটি অননুমোদিত সিঙ্ক প্রচেষ্টা অবরুদ্ধ করা হয়েছে',
      one: 'চালু করার পর থেকে 1টি অননুমোদিত সিঙ্ক প্রচেষ্টা অবরুদ্ধ করা হয়েছে',
    );
    return '$_temp0';
  }

  @override
  String get extAccessBannerTitle =>
      'একটি ব্রাউজার Scolect-এর সাথে সিঙ্ক করতে চায়';

  @override
  String extAccessBannerBody(String name) {
    return '$name আপনার অনুমোদনের জন্য অপেক্ষা করছে।';
  }

  @override
  String get pfTitle => 'গোপনীয়তা ফিল্টার';

  @override
  String get pfDescription =>
      'বাছাই করা অ্যাপ্লিকেশন এবং ওয়েবসাইটগুলিকে আপনার ট্র্যাক করা ডেটা থেকে বাইরে রাখুন। নিয়মগুলি হলো অ্যাপের নাম এবং ওয়েবসাইটের ডোমেনের সাথে মেলানো রেগুলার এক্সপ্রেশন। ইতিমধ্যে রেকর্ড করা ইতিহাস পরিবর্তন করা হয় না।';

  @override
  String get pfAddRule => 'নিয়ম যোগ করুন';

  @override
  String get pfEditRule => 'নিয়ম সম্পাদনা করুন';

  @override
  String get pfNoRules => 'এখনও কোনো নিয়ম নেই।';

  @override
  String get pfPatternLabel => 'প্যাটার্ন (রেগুলার এক্সপ্রেশন)';

  @override
  String get pfPatternHint => 'যেমন bank|vault';

  @override
  String get pfAppliesTo => 'প্রযোজ্য';

  @override
  String get pfTargetApps => 'অ্যাপ্লিকেশন';

  @override
  String get pfTargetWebsites => 'ওয়েবসাইট';

  @override
  String get pfTargetBoth => 'অ্যাপ্লিকেশন এবং ওয়েবসাইট';

  @override
  String get pfActionLabel => 'পদক্ষেপ';

  @override
  String get pfActionExclude => 'ট্র্যাক করবেন না';

  @override
  String get pfActionRedact => 'অন্য নামে ট্র্যাক করুন';

  @override
  String get pfReplacementLabel => 'বিকল্পে রেকর্ড করার নাম';

  @override
  String get pfReplacementHint => 'সম্পাদিত';

  @override
  String get pfErrorEmpty => 'একটি প্যাটার্ন লিখুন।';

  @override
  String get pfErrorInvalid => 'এটি একটি বৈধ রেগুলার এক্সপ্রেশন নয়।';

  @override
  String get pfErrorTooLong => 'প্যাটার্নটি খুব দীর্ঘ (সর্বোচ্চ ২০০টি অক্ষর)।';

  @override
  String get pfRuleSummaryExclude => 'ট্র্যাক করা হয় না';

  @override
  String pfRuleSummaryRedact(String name) {
    return '\"$name\" হিসাবে রেকর্ড করা হয়েছে';
  }

  @override
  String get crTitle => 'বিভাগের নিয়ম';

  @override
  String get crDescription =>
      'স্বয়ংক্রিয়ভাবে অ্যাপ্লিকেশনগুলিকে বিভাগে সাজান। প্রথম মেলানো নিয়মটি অগ্রাধিকার পায় এবং অন্তর্নির্মিত তালিকাকে অতিক্রম করে। প্যাটার্নগুলি হলো অ্যাপের নামের সাথে মেলানো রেগুলার এক্সপ্রেশন।';

  @override
  String get crCategoryLabel => 'বিভাগ';

  @override
  String get crCategoryHint => 'একটি চয়ন করুন বা আপনার নিজস্ব লিখুন';

  @override
  String get crErrorCategory => 'একটি বিভাগ চয়ন করুন।';

  @override
  String get crApplyExisting => 'বিদ্যমান অ্যাপ্লিকেশনগুলিতে প্রয়োগ করুন';

  @override
  String crApplyResult(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি অ্যাপ্লিকেশন পুনরায় শ্রেণীবদ্ধ করা হয়েছে',
      one: '1টি অ্যাপ্লিকেশন পুনরায় শ্রেণীবদ্ধ করা হয়েছে',
      zero: 'কোনো অ্যাপ্লিকেশনে পরিবর্তনের প্রয়োজন হয়নি',
    );
    return '$_temp0';
  }

  @override
  String get crMoveUp => 'উপরে সরান';

  @override
  String get crMoveDown => 'নিচে সরান';

  @override
  String get crHintTitle => 'আপনার সময়ের অনেকটাই বিভাগহীন';

  @override
  String crHintBody(int percent, String apps) {
    return 'গত ৭ দিনের $percent% সময় বিভাগহীন অ্যাপে কেটেছে, যার বেশিরভাগই $apps। একটি বিভাগের নিয়ম সেগুলি সাজাতে সাহায্য করতে পারে।';
  }

  @override
  String get crHintAction => 'একটি নিয়ম যোগ করুন';

  @override
  String get crHintDismiss => 'খারিজ করুন';

  @override
  String get wtSectionTitle => 'উইন্ডোর শিরোনাম';

  @override
  String get wtToggleTitle => 'উইন্ডোর শিরোনাম রেকর্ড করুন';

  @override
  String get wtToggleDescription =>
      'আপনি কোন উইন্ডোতে সময় ব্যয় করেছেন তা মনে রাখুন, যেমন একটি নথি বা পৃষ্ঠার শিরোনাম, যা প্রতি মিনিটে একবার নমুনা নেওয়া হয়। শিরোনামগুলি এই ডিভাইসে থাকে, আপনার গোপনীয়তা ফিল্টার অনুসরণ করে এবং প্রতি অ্যাপে প্রতিদিন কেবল ১৫টি দীর্ঘতম শিরোনাম রাখা হয়। ডিফল্টভাবে বন্ধ।';

  @override
  String get wtClearTitle => 'সংরক্ষিত শিরোনাম মুছুন';

  @override
  String get wtClearDescription =>
      'প্রতিটি রেকর্ড করা উইন্ডো শিরোনাম মুছে ফেলে। আপনার মোট ব্যবহারের সময় প্রভাবিত হয় না।';

  @override
  String get wtClearAction => 'শিরোনাম মুছুন';

  @override
  String wtCleared(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি রেকর্ড থেকে শিরোনাম সরানো হয়েছে',
      one: '1টি রেকর্ড থেকে শিরোনাম সরানো হয়েছে',
      zero: 'কোনো সংরক্ষিত শিরোনাম পাওয়া যায়নি',
    );
    return '$_temp0';
  }

  @override
  String get wtTopWindows => 'শীর্ষ উইন্ডো (গত ৭ দিন)';

  @override
  String get wtOther => 'অন্যান্য উইন্ডো';

  @override
  String get insTitle => 'অন্তর্দৃষ্টি';

  @override
  String get insTrendsTitle => 'এই সপ্তাহ বনাম গত সপ্তাহ';

  @override
  String get insThisWeek => 'এই সপ্তাহ';

  @override
  String get insLastWeek => 'গত সপ্তাহ';

  @override
  String get insByCategory => 'বিভাগ অনুসারে';

  @override
  String get insBiggestChanges => 'সবচেয়ে বড় পরিবর্তন';

  @override
  String get insNoData => 'এখনও পর্যাপ্ত ডেটা নেই।';

  @override
  String get insHeatmapTitle => 'দৈনিক কার্যকলাপ, গত ২৬ সপ্তাহ';

  @override
  String insHeatmapTip(String date, String time) {
    return '$date: $time';
  }

  @override
  String get insLess => 'কম';

  @override
  String get insMore => 'বেশি';

  @override
  String insLastWeekValue(String time) {
    return 'আগের সপ্তাহ: $time';
  }

  @override
  String get insConsistency => 'ধারাবাহিকতা';

  @override
  String insDaysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count দিন',
      one: '১ দিন',
    );
    return '$_temp0';
  }

  @override
  String insAvgPerActiveDay(String time) {
    return 'গড় $time / সক্রিয় দিন';
  }

  @override
  String get insSelectedDay => 'নির্বাচিত দিন';

  @override
  String insAppsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি অ্যাপ',
      one: '১টি অ্যাপ',
    );
    return '$_temp0';
  }

  @override
  String get insIdle => 'নিষ্ক্রিয়';

  @override
  String get insLive => 'লাইভ';

  @override
  String insTodayValue(String time) {
    return 'আজ: $time';
  }

  @override
  String insActiveDaysSummary(int days, String time) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$daysটি সক্রিয় দিন',
      one: '১টি সক্রিয় দিন',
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
      other: '$countটি মিল থাকা উইন্ডো',
      one: '১টি মিল থাকা উইন্ডো',
    );
    return '$_temp0';
  }

  @override
  String insShowingFirst(int shown, int total) {
    return '$total টির মধ্যে প্রথম $shown টি দেখানো হচ্ছে';
  }

  @override
  String get insHighlightsTitle => 'হাইলাইটস';

  @override
  String insHlWeekUp(int pct) {
    return 'স্ক্রিন টাইম গত সপ্তাহের চেয়ে $pct% বেশি';
  }

  @override
  String insHlWeekDown(int pct) {
    return 'স্ক্রিন টাইম গত সপ্তাহের চেয়ে $pct% কম';
  }

  @override
  String insHlDriver(String app, String delta) {
    return '$app সবচেয়ে বেশি পরিবর্তন এনেছে ($delta)';
  }

  @override
  String insHlStreakGoal(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'দৈনিক সীমার মধ্যে টানা $count দিন',
      one: 'দৈনিক সীমার মধ্যে টানা ১ দিন',
    );
    return '$_temp0';
  }

  @override
  String insHlStreakActive(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'টানা $count দিন কার্যকলাপ রয়েছে',
      one: 'টানা ১ দিন কার্যকলাপ রয়েছে',
    );
    return '$_temp0';
  }

  @override
  String insHlPeak(String hour) {
    return 'আপনি $hour টার দিকে সবচেয়ে বেশি সক্রিয় থাকেন';
  }

  @override
  String insHlWeekday(String weekday) {
    return '$weekday আপনার সবচেয়ে ব্যস্ত দিন';
  }

  @override
  String insHlFocus(int pct) {
    return 'এই সপ্তাহে আপনার সময়ের $pct% উত্পাদনশীল অ্যাপে কেটেছে';
  }

  @override
  String insHlLate(String time) {
    return 'এই সপ্তাহে গভীর রাতে আপনি $time কাটিয়েছেন';
  }

  @override
  String get insPatternTitle => 'সক্রিয় সময়ের ধারা';

  @override
  String get insPeakHour => 'পিক আওয়ার';

  @override
  String get insBusiestWeekday => 'সবচেয়ে ব্যস্ত দিন';

  @override
  String insAvgPerDay(String time) {
    return 'প্রতিদিন গড় $time';
  }

  @override
  String get insRecordsTitle => 'ধারাবাহিকতা ও রেকর্ড';

  @override
  String get insCurrentStreak => 'বর্তমান ধারাবাহিকতা';

  @override
  String get insLongestStreak => 'দীর্ঘতম ধারাবাহিকতা';

  @override
  String get insBusiestDay => 'সবচেয়ে ব্যস্ত দিন';

  @override
  String get insLightestDay => 'সবচেয়ে কম ব্যবহারের দিন';

  @override
  String get insBusiestWeek => 'সবচেয়ে ব্যস্ত সপ্তাহ';

  @override
  String insStreakGoalNote(String time) {
    return 'আপনার দৈনিক $time সীমার নিচে থাকা দিন গণনা করা হচ্ছে।';
  }

  @override
  String get insStreakActiveNote =>
      'যেকোনো কার্যকলাপ থাকা দিন গণনা করা হচ্ছে। লক্ষ্যের অধীনে দিন গণনা করতে সতর্কতা ও সীমায় গিয়ে সামগ্রিক সীমা চালু করুন।';

  @override
  String insGoalProgress(int hit, int total) {
    return 'গত সপ্তাহে $total দিনের মধ্যে $hit দিন সীমার নিচে ছিলেন';
  }

  @override
  String get insFocusTitle => 'ফোকাস বনাম অন্যান্য';

  @override
  String get insProductive => 'উত্পাদনশীল';

  @override
  String get insOtherApps => 'বাকি সবকিছু';

  @override
  String insFocusShare(int pct) {
    return '$pct% উত্পাদনশীল';
  }

  @override
  String get insHabitsTitle => 'ব্যবহারের অভ্যাস';

  @override
  String get insAvgSession => 'প্রতিবার খোলার গড় সময়';

  @override
  String get insOpensPerHour => 'প্রতি সক্রিয় ঘণ্টায় খোলা';

  @override
  String get insLongestBlock => 'দীর্ঘতম একটানা সময়';

  @override
  String insLongestBlockValue(String time, String app) {
    return '$app-এ $time';
  }

  @override
  String get insLateNight => 'গভীর রাত (রাত ১১টা থেকে ভোর ৫টা)';

  @override
  String get insVsLastWeek => 'বনাম গত সপ্তাহ';

  @override
  String get insAppTrendsTitle => 'শীর্ষ অ্যাপস, গত ৪ সপ্তাহ';

  @override
  String insWeeksAgo(int count) {
    return '$count সপ্তাহ আগে';
  }

  @override
  String get insTrackedVsLoggedTitle => 'ট্র্যাক করা বনাম নথিভুক্ত';

  @override
  String get insTracked => 'অ্যাপের সময়';

  @override
  String get insLogged => 'হাতে নথিভুক্ত';

  @override
  String get insNothingLogged => 'গত ৭ দিনে কিছু নথিভুক্ত করা হয়নি।';

  @override
  String get insDevicesTitle => 'ডিভাইস অনুযায়ী';

  @override
  String get insTopWindowsTitle => 'এই সপ্তাহে সবচেয়ে বেশি ব্যবহৃত উইন্ডো';

  @override
  String get insFirstApp => 'দিনের প্রথম অ্যাপ';

  @override
  String get insLastApp => 'দিনের শেষ অ্যাপ';

  @override
  String get insNow => 'এখন';

  @override
  String get insStreakAtRecord => 'আপনি আপনার সেরা ধারাবাহিকতায় আছেন';

  @override
  String insStreakToRecord(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'রেকর্ড ভাঙতে আর $count দিন বাকি',
      one: 'রেকর্ড ভাঙতে আর ১ দিন বাকি',
    );
    return '$_temp0';
  }

  @override
  String get insTimelineTitle => 'দিনের সময়রেখা';

  @override
  String get insTimelineOther => 'অন্যান্য অ্যাপ্লিকেশন';

  @override
  String get insTimelineEmpty =>
      'এই দিনের জন্য কোনো কার্যকলাপ রেকর্ড করা হয়নি।';

  @override
  String get insPrevDay => 'আগের দিন';

  @override
  String get insNextDay => 'পরের দিন';

  @override
  String get insSearchTitle => 'উইন্ডোর শিরোনাম অনুসন্ধান করুন';

  @override
  String get insSearchHint => 'নথি, পৃষ্ঠা বা প্রকল্পের নাম অনুসন্ধান করুন';

  @override
  String get insSearchDisabled =>
      'এখনও কোনো উইন্ডোর শিরোনাম রেকর্ড করা হয়নি। আপনি সেটিংস > উইন্ডোর শিরোনাম-এ রেকর্ডিং চালু করতে পারেন।';

  @override
  String get insSearchNoResults => 'গত ৩০ দিনে কোনো মেলানো উইন্ডো নেই।';

  @override
  String get tlTitle => 'সময় লগ';

  @override
  String get tlHint => 'আপনি কিসের উপর কাজ করছেন?';

  @override
  String get tlStart => 'শুরু করুন';

  @override
  String get tlStop => 'বন্ধ করুন';

  @override
  String get tlDiscard => 'বাতিল করুন';

  @override
  String get tlAddEntry => 'এন্ট্রি যোগ করুন';

  @override
  String get tlToday => 'আজ';

  @override
  String get tlThisWeek => 'এই সপ্তাহ';

  @override
  String get tlNothingToday => 'আজ কিছুই লগ করা হয়নি।';

  @override
  String get tlDescription =>
      'যে সময় স্বয়ংক্রিয়ভাবে ট্র্যাক করা হয় না তা লগ করুন, যেমন মিটিং বা পড়াশোনা। এটি অ্যাপের সময় থেকে আলাদা রাখা হয়, যাতে কোনো কিছুই দুবার গণনা না হয়।';

  @override
  String get tlDurationLabel => 'সময়কাল';

  @override
  String get tlHours => 'ঘন্টা';

  @override
  String get tlMinutes => 'মিনিট';

  @override
  String get tlDateLabel => 'তারিখ';

  @override
  String get tlErrorLabel => 'আপনি কিসের উপর কাজ করেছেন তা লিখুন।';

  @override
  String get tlErrorDuration => 'শূন্যের চেয়ে বেশি সময়কাল লিখুন।';

  @override
  String get clTitle => 'বিভাগের সীমা';

  @override
  String get clDescription =>
      'একটি বিভাগে মিলিত সময় দৈনিক সীমা অতিক্রম করলে একটি সতর্কতা পান। এগুলি কেবল সতর্কতা; অ্যাপ্লিকেশন অবরুদ্ধ করা হয় না।';

  @override
  String get clAdd => 'সীমা যোগ করুন';

  @override
  String get clEdit => 'সীমা সম্পাদনা করুন';

  @override
  String get clLimitLabel => 'দৈনিক সীমা';

  @override
  String get clErrorLimit => 'শূন্যের চেয়ে বেশি একটি সীমা লিখুন।';

  @override
  String get clErrorCategory => 'একটি বিভাগ চয়ন করুন।';

  @override
  String get clActionLabel => 'সীমা পূর্ণ হলে';

  @override
  String get clActionAlert => 'শুধু সতর্কতা';

  @override
  String get clActionSoft => 'নরম ব্লক (বন্ধ করা যাবে)';

  @override
  String get clActionHard => 'কঠোর ব্লক';

  @override
  String get clExcludedLabel => 'বাদ দেওয়া অ্যাপ';

  @override
  String get clExcludedAdd => 'এই সীমা থেকে একটি অ্যাপ বাদ দিন';

  @override
  String get clExcludedHint =>
      'এই অ্যাপগুলো এই সীমায় গণনা হয় না এবং এর দ্বারা কখনও ব্লক হয় না।';

  @override
  String get cvTitle => 'বিভাগের দৃশ্যমানতা';

  @override
  String get cvDescription =>
      'একটি বিভাগের সব অ্যাপ ও সাইট ব্যক্তিগত বা লুকানো করুন। ব্যক্তিগত আইটেম শুধু প্রাইভেট মোড আনলক থাকলে দেখা যায়। লুকানো আইটেম দেখানো বা ট্র্যাক করা হয় না। প্রতিটি আইটেমের নিজস্ব সেটিংস থাকে, তাই স্বাভাবিকে ফিরলে সব আগের মতো হয়।';

  @override
  String get cvNormal => 'স্বাভাবিক';

  @override
  String get cvPrivate => 'ব্যক্তিগত';

  @override
  String get cvHidden => 'লুকানো';

  @override
  String get cvAdd => 'বিভাগ যোগ করুন';

  @override
  String get ddTitle => 'দৈনিক ডাইজেস্ট';

  @override
  String get ddToggleTitle => 'দৈনিক ডাইজেস্ট';

  @override
  String get ddToggleDescription =>
      'নির্বাচিত ঘন্টা পার হয়ে গেলে আপনার দিনের সংক্ষিপ্ত বিবরণ সংবলিত একটি বিজ্ঞপ্তি। ব্যক্তিগত অ্যাপগুলি বাদ দেওয়া হয়।';

  @override
  String get ddHourLabel => 'এর পরে পাঠান';

  @override
  String get dsTitle => 'ডিভাইস সিঙ্ক';

  @override
  String get dsDescription =>
      'Dropbox, iCloud Drive বা Syncthing ইতিমধ্যে সিঙ্কে রাখে এমন একটি ফোল্ডারের মাধ্যমে আপনার অন্যান্য কম্পিউটারের সাথে আপনার ব্যবহার ভাগ করুন। প্রতিটি ডিভাইস কেবল তার নিজস্ব ফাইল লেখে এবং অন্যান্য ডিভাইসের ডেটা আপনার ডেটার সাথে মিশ্রিত না করে অন্তর্দৃষ্টি-তে দেখানো হয়। ব্যক্তিগত অ্যাপ, ওয়েবসাইট এবং উইন্ডোর শিরোনাম কখনোই ভাগ করা হয় না। সিঙ্ক বন্ধ করলে ফোল্ডার থেকে এই ডিভাইসের ফাইল মুছে ফেলা হয়।';

  @override
  String get dsToggle => 'ফোল্ডারের মাধ্যমে সিঙ্ক করুন';

  @override
  String get dsFolder => 'সিঙ্ক ফোল্ডার';

  @override
  String get dsNoFolder => 'কোনো ফোল্ডার বেছে নেওয়া হয়নি';

  @override
  String get dsChooseFolder => 'ফোল্ডার চয়ন করুন';

  @override
  String get dsDeviceName => 'এই ডিভাইসের নাম';

  @override
  String get dsSyncNow => 'এখনই সিঙ্ক করুন';

  @override
  String get dsNeverSynced => 'এখনও সিঙ্ক হয়নি';

  @override
  String dsLastSynced(String time) {
    return 'সর্বশেষ সিঙ্ক হয়েছে $time';
  }

  @override
  String get dsOtherDevices => 'অন্যান্য ডিভাইস';

  @override
  String get dsNoOthers =>
      'এখনও অন্য কোনো ডিভাইস পাওয়া যায়নি। আপনার অন্য কম্পিউটারে সিঙ্ক চালু করুন এবং একই ফোল্ডার বেছে নিন।';

  @override
  String dsPeerUpdated(String name, String time) {
    return '$name · আপডেট হয়েছে $time';
  }

  @override
  String dsError(String error) {
    return 'সিঙ্ক সমস্যা: $error';
  }

  @override
  String get insThisDevice => 'এই ডিভাইস';

  @override
  String get insAllDevices => 'সমস্ত ডিভাইস';

  @override
  String insTimelineUnplaced(String time) {
    return 'এই দিনের $time উপরে দেখানো হয়নি কারণ এর জন্য দিনের কোনো নির্দিষ্ট সময় রেকর্ড করা হয়নি।';
  }

  @override
  String get mcpEnableTitle => 'AI সহকারীদের সংযুক্ত হতে দিন';

  @override
  String mcpStatusError(String error) {
    return 'শুরু করা যায়নি: $error';
  }

  @override
  String get mcpPortTitle => 'পোর্ট';

  @override
  String get mcpPortDescription =>
      'সহকারীরা এই পোর্টে সংযুক্ত হয়। অন্য কোনো প্রোগ্রাম ব্যবহার করলে এটি বদলান।';

  @override
  String get mcpPickFreePort => 'একটি ফাঁকা পোর্ট বেছে নিন';

  @override
  String get mcpAutoOffTitle => 'স্বয়ংক্রিয়ভাবে বন্ধ করুন';

  @override
  String get mcpAutoOffDescription =>
      'কিছুক্ষণ পর সার্ভার বন্ধ করে, যাতে ভুলে চালু না থাকে।';

  @override
  String get mcpAutoOffNever => 'কখনও না';

  @override
  String get mcpAutoOff30m => '৩০ মিনিট পর';

  @override
  String get mcpAutoOff1h => '১ ঘণ্টা পর';

  @override
  String get mcpAutoOff8h => '৮ ঘণ্টা পর';

  @override
  String get mcpClientsTitle => 'সহকারী';

  @override
  String get mcpClientsEmpty =>
      'এখনও কোনো সহকারী নেই। সংযোগ টোকেন পেতে একটি যোগ করুন।';

  @override
  String get mcpAddClient => 'সহকারী যোগ করুন';

  @override
  String mcpClientLastUsed(String when) {
    return 'সর্বশেষ ব্যবহার: $when';
  }

  @override
  String get mcpClientNeverUsed => 'কখনও ব্যবহৃত হয়নি';

  @override
  String get mcpClientLimitReached =>
      'আপনি সর্বোচ্চ ১০টি সহকারী যোগ করতে পারেন।';

  @override
  String get mcpRevoke => 'প্রত্যাহার';

  @override
  String get mcpNewToken => 'নতুন টোকেন';

  @override
  String get mcpCreate => 'তৈরি করুন';

  @override
  String get mcpCancel => 'বাতিল';

  @override
  String get mcpDone => 'সম্পন্ন';

  @override
  String get mcpCopy => 'কপি';

  @override
  String get mcpCopied => 'কপি হয়েছে';

  @override
  String get mcpScopeRangeTitle => 'ইতিহাস';

  @override
  String get mcpScopeRangeDescription => 'সহকারীরা কতদিন পিছনে দেখতে পারে।';

  @override
  String get mcpRange7 => 'গত ৭ দিন';

  @override
  String get mcpRange30 => 'গত ৩০ দিন';

  @override
  String get mcpRange90 => 'গত ৯০ দিন';

  @override
  String get mcpRange365 => 'গত এক বছর';

  @override
  String get mcpRangeAll => 'সম্পূর্ণ ইতিহাস';

  @override
  String get mcpScopeApps => 'অ্যাপ ব্যবহার';

  @override
  String get mcpScopeWebsites => 'ওয়েবসাইট ব্যবহার';

  @override
  String get mcpScopeFocus => 'ফোকাস সেশন';

  @override
  String get mcpScopeLimits => 'সীমা';

  @override
  String get mcpScopeTitles => 'উইন্ডো শিরোনাম';

  @override
  String get mcpScopeTitlesDescription =>
      'শিরোনামে ব্যক্তিগত লেখা থাকতে পারে। উইন্ডো শিরোনাম ট্র্যাকিং চালু থাকতে হবে।';

  @override
  String get mcpScopeHidden => 'লুকানো আইটেম';

  @override
  String get mcpScopeHiddenDescription =>
      'তালিকা থেকে আপনার লুকানো অ্যাপ ও সাইট অন্তর্ভুক্ত করুন।';

  @override
  String get mcpPrivateNote =>
      'আপনি যেসব আইটেম ব্যক্তিগত হিসেবে চিহ্নিত করেছেন তা কখনও সহকারীদের সাথে শেয়ার করা হয় না।';

  @override
  String get mcpToolsTitle => 'টুল';

  @override
  String get mcpToolsDescription =>
      'সহকারীদের যেসব টুল ব্যবহার করতে দিতে চান না সেগুলো বন্ধ করুন। বন্ধ টুল তাদের কাছে লুকানো থাকে।';

  @override
  String get mcpActivityTitle => 'সাম্প্রতিক কার্যকলাপ';

  @override
  String get mcpActivityEmpty => 'এখনও কোনো অনুরোধ নেই।';

  @override
  String get mcpActivityClear => 'মুছুন';

  @override
  String get mcpActivityKeep => 'কার্যকলাপ লগ রাখুন';

  @override
  String get mcpConnectDescription =>
      'একটি সহকারী বেছে নিন, তারপর আপনার টুলের সেটিংস কপি করুন।';

  @override
  String get mcpConnectCodex => 'Codex (config.toml)';

  @override
  String get mcpConnectClaudeCode => 'Claude Code (টার্মিনাল)';

  @override
  String get mcpConnectGeneric => 'অন্যান্য ক্লায়েন্ট (JSON)';

  @override
  String get mcpConnectDesktopNote =>
      'Claude Desktop URL দিয়ে স্থানীয় সার্ভারে পৌঁছাতে পারে না, তাই এটি একটি ছোট এক্সটেনশন ব্যবহার করে। এটি সংরক্ষণ করুন, ইনস্টল করতে ফাইলটি খুলুন এবং চাইলে টোকেন পেস্ট করুন।';

  @override
  String get mcpToolStateOff => 'বন্ধ';

  @override
  String get mcpToolStateAsk => 'আমাকে জিজ্ঞাসা করুন';

  @override
  String get mcpToolStateOn => 'অনুমতি দিন';

  @override
  String get mcpToolsWriteTitle => 'পরিবর্তন করে এমন টুল';

  @override
  String get mcpChangesTitle => 'সহকারীদের করা পরিবর্তন';

  @override
  String get mcpChangesEmpty => 'এখনও কোনো পরিবর্তন নেই।';

  @override
  String get mcpUndo => 'পূর্বাবস্থায় ফেরান';

  @override
  String get mcpUndone => 'ফেরানো হয়েছে';

  @override
  String get mcpApprovalTitle => 'একটি সহকারী পরিবর্তন করতে চায়';

  @override
  String mcpApprovalFrom(String client) {
    return '$client-এর কাছ থেকে';
  }

  @override
  String get mcpApprovalAllowOnce => 'একবার অনুমতি দিন';

  @override
  String get mcpApprovalAllowSession => '৩০ মিনিটের জন্য অনুমতি দিন';

  @override
  String get mcpApprovalDeny => 'প্রত্যাখ্যান';

  @override
  String get mcpOriginsTitle => 'অনুমোদিত ওয়েব অরিজিন';

  @override
  String get mcpOriginsDescription =>
      'উন্নত। ওয়েব পেজ ডিফল্টভাবে অবরুদ্ধ। ব্রাউজার-ভিত্তিক টুলকে সংযুক্ত হতে হলেই কেবল https://example.com-এর মতো অরিজিন যোগ করুন।';

  @override
  String get mcpOriginsInvalid =>
      'https://example.com-এর মতো অরিজিন কমা দিয়ে আলাদা করে লিখুন।';

  @override
  String get mcpBundleSave => 'Claude Desktop এক্সটেনশন সংরক্ষণ করুন';

  @override
  String mcpBundleSaved(String path) {
    return '$path-এ সংরক্ষিত হয়েছে';
  }

  @override
  String mcpBundleFailed(String error) {
    return 'এক্সটেনশন সংরক্ষণ করা যায়নি: $error';
  }

  @override
  String mcpChangeLimit(String name, String limit, String previous) {
    return '“$name”-এর দৈনিক সীমা $limit করুন (এখন: $previous)';
  }

  @override
  String mcpChangeOverall(String limit, String previous) {
    return 'মোট দৈনিক সীমা $limit করুন (এখন: $previous)';
  }

  @override
  String mcpChangeCategory(String name, String from, String to) {
    return '“$name” কে “$from” থেকে “$to”-তে সরান';
  }

  @override
  String mcpChangeRule(String text, String category) {
    return 'নিয়ম যোগ করুন: যে অ্যাপের নামে “$text” আছে সেগুলো “$category”-তে যাবে';
  }

  @override
  String get mcpChangeFocusStart => 'ফোকাস সেশন শুরু করুন';

  @override
  String get mcpChangeFocusPause => 'ফোকাস টাইমার বিরতি দিন';

  @override
  String get mcpChangeFocusResume => 'ফোকাস টাইমার আবার চালু করুন';

  @override
  String get mcpChangeFocusStop => 'ফোকাস সেশন বন্ধ করুন (অগ্রগতি রিসেট হবে)';

  @override
  String get mcpUndoStaleLimit =>
      'এরপর সীমাটি আবার বদলানো হয়েছে, তাই যেমন আছে তেমনই রাখা হয়েছে।';

  @override
  String get mcpUndoStaleCategory =>
      'এরপর বিভাগটি আবার বদলানো হয়েছে, তাই যেমন আছে তেমনই রাখা হয়েছে।';

  @override
  String get mcpUndoRuleGone => 'নিয়মটি আগেই সরানো হয়েছে।';

  @override
  String get mcpUndoFailed => 'এই পরিবর্তন পূর্বাবস্থায় ফেরানো যায়নি।';

  @override
  String get mcpToolGetServerInfo => 'অ্যাক্সেস তথ্য';

  @override
  String get mcpToolGetScreenTimeSummary => 'স্ক্রিন টাইম সারসংক্ষেপ';

  @override
  String get mcpToolGetDailyTotals => 'দৈনিক মোট';

  @override
  String get mcpToolGetTopApps => 'সর্বাধিক ব্যবহৃত অ্যাপ';

  @override
  String get mcpToolGetAppDetails => 'অ্যাপের বিবরণ';

  @override
  String get mcpToolGetTopWebsites => 'সর্বাধিক দেখা সাইট';

  @override
  String get mcpToolGetWebsiteDetails => 'সাইটের বিবরণ';

  @override
  String get mcpToolGetCategoryBreakdown => 'বিভাগ অনুযায়ী বিশ্লেষণ';

  @override
  String get mcpToolComparePeriods => 'আগের সময়ের সাথে তুলনা';

  @override
  String get mcpToolGetLimitsStatus => 'সীমার অবস্থা';

  @override
  String get mcpToolGetFocusStats => 'ফোকাস পরিসংখ্যান';

  @override
  String get mcpToolListCategories => 'বিভাগ';

  @override
  String get mcpToolGetWindowTitles => 'উইন্ডো শিরোনাম';

  @override
  String get mcpToolSetAppLimit => 'অ্যাপের সীমা নির্ধারণ করুন';

  @override
  String get mcpToolSetSiteLimit => 'সাইটের সীমা নির্ধারণ করুন';

  @override
  String get mcpToolSetOverallLimit => 'মোট দৈনিক সীমা নির্ধারণ করুন';

  @override
  String get mcpToolSetCategory => 'বিভাগ পরিবর্তন করুন';

  @override
  String get mcpToolAddCategoryRule => 'বিভাগের নিয়ম যোগ করুন';

  @override
  String get mcpToolControlFocus => 'ফোকাস টাইমার নিয়ন্ত্রণ করুন';

  @override
  String get mcpToolListBrowsers => 'ব্রাউজার';

  @override
  String get mcpToolGetUsagePatterns => 'ব্যবহারের ধরন';

  @override
  String get mcpToolGetFocusStatus => 'ফোকাস টাইমারের অবস্থা';

  @override
  String get mcpToolListCategoryRules => 'বিভাগের নিয়ম';

  @override
  String mcpChangeHide(String name) {
    return '“$name” আপনার তালিকা থেকে লুকান';
  }

  @override
  String get mcpUndoStaleVisibility =>
      'এটি আর লুকানো নেই, তাই কিছু পরিবর্তন করা হয়নি।';

  @override
  String get mcpToolGetStreaks => 'টানা দিন';

  @override
  String get mcpToolHideItem => 'অ্যাপ বা সাইট লুকান';

  @override
  String get mcpToolSearchItems => 'অ্যাপ ও ওয়েবসাইট খুঁজুন';

  @override
  String get mcpToolGetAlertSettings => 'সতর্কতার সেটিংস';

  @override
  String get mcpToolExportUsageCsv => 'ব্যবহার CSV হিসেবে রপ্তানি করুন';

  @override
  String get mcpToolListCategoryLimits => 'বিভাগের সীমা';

  @override
  String get mcpToolGetCategoryVisibility => 'বিভাগের দৃশ্যমানতা';

  @override
  String get mcpToolListPrivacyFilters => 'গোপনীয়তা ফিল্টার';

  @override
  String get mcpToolGetTrackingSettings => 'ট্র্যাকিং সেটিংস';

  @override
  String get mcpToolGetFocusSettings => 'ফোকাস সেটিংস';

  @override
  String get mcpToolGetDailyDigest => 'দৈনিক সারসংক্ষেপ';

  @override
  String get mcpToolGetInsights => 'অন্তর্দৃষ্টি';

  @override
  String get mcpToolGetHabitProfile => 'অভ্যাস প্রোফাইল';

  @override
  String get mcpToolGetWeeklyStory => 'সাপ্তাহিক গল্প';

  @override
  String get mcpToolGetManualLog => 'ম্যানুয়াল সময় লগ';

  @override
  String get mcpToolListDevices => 'অন্যান্য ডিভাইস';

  @override
  String get mcpToolGetDeviceUsage => 'অন্যান্য ডিভাইসে ব্যবহার';

  @override
  String get mcpToolGetExtensionStatus => 'ব্রাউজার এক্সটেনশনের অবস্থা';

  @override
  String get mcpToolListBlockedSites => 'ব্লক করা সাইট';

  @override
  String get mcpToolSetCategoryLimit => 'বিভাগের সীমা নির্ধারণ করুন';

  @override
  String get mcpToolDeleteCategoryLimit => 'বিভাগের সীমা সরান';

  @override
  String get mcpToolExcludeFromCategoryLimit =>
      'বিভাগের সীমা থেকে অ্যাপ বাদ দিন';

  @override
  String get mcpToolAddManualEntry => 'হাতে সময় লগ করুন';

  @override
  String get mcpToolDeleteManualEntry => 'ম্যানুয়াল সময় এন্ট্রি মুছুন';

  @override
  String get mcpToolStartStopwatch => 'স্টপওয়াচ শুরু করুন';

  @override
  String get mcpToolStopStopwatch => 'স্টপওয়াচ বন্ধ করুন';

  @override
  String get mcpToolSetFocusSettings => 'ফোকাস সেটিংস পরিবর্তন করুন';

  @override
  String get mcpToolSetAlertSettings => 'সতর্কতা সেটিংস পরিবর্তন করুন';

  @override
  String get mcpToolSetNotificationTypes => 'বিজ্ঞপ্তির ধরন পরিবর্তন করুন';

  @override
  String get mcpToolSetDailyDigest => 'দৈনিক সারসংক্ষেপ পরিবর্তন করুন';

  @override
  String get mcpToolUpdateCategoryRule => 'বিভাগের নিয়ম সম্পাদনা করুন';

  @override
  String get mcpToolDeleteCategoryRule => 'বিভাগের নিয়ম মুছুন';

  @override
  String get mcpToolMoveCategoryRule => 'বিভাগের নিয়ম পুনর্বিন্যাস করুন';

  @override
  String get mcpToolCreateCategory => 'বিভাগ তৈরি করুন';

  @override
  String get mcpToolRenameItem => 'অ্যাপ বা ওয়েবসাইটের নাম পরিবর্তন করুন';

  @override
  String get mcpToolSetCategoryVisibility => 'বিভাগ ব্যক্তিগত বা লুকানো করুন';

  @override
  String get mcpToolMarkPrivate => 'অ্যাপ বা ওয়েবসাইট ব্যক্তিগত চিহ্নিত করুন';

  @override
  String get mcpToolRenameBrowser => 'ব্রাউজারের নাম পরিবর্তন করুন';

  @override
  String get mcpToolDismissInsight => 'অন্তর্দৃষ্টি বাতিল করুন';

  @override
  String get mcpToolSetBlockingBehavior => 'সীমায় পৌঁছালে কী হবে তা ঠিক করুন';

  @override
  String get mcpToolSetIdleTimeout => 'নিষ্ক্রিয়তার সময়সীমা নির্ধারণ করুন';

  @override
  String mcpChangeCatLimit(String category, String limit, String previous) {
    return '“$category” বিভাগের জন্য দৈনিক $limit সীমা নির্ধারণ করুন (বর্তমান: $previous)';
  }

  @override
  String mcpChangeCatLimitSoft(String category, String limit, String previous) {
    return '“$category” বিভাগের জন্য দৈনিক $limit নরম সীমা নির্ধারণ করুন (বন্ধ করা যায় এমন ওভারলে; বর্তমান: $previous)';
  }

  @override
  String mcpChangeCatLimitDelete(String category) {
    return '“$category” বিভাগের দৈনিক সীমা সরান';
  }

  @override
  String mcpChangeCatLimitExclude(String name, String category) {
    return '“$category” বিভাগের সীমা থেকে “$name” বাদ দিন';
  }

  @override
  String mcpChangeCatLimitInclude(String name, String category) {
    return '“$category” বিভাগের সীমায় আবার “$name” অন্তর্ভুক্ত করুন';
  }

  @override
  String mcpChangeManualAdd(String minutes, String label) {
    return 'ম্যানুয়াল সময় লগে “$label” হিসেবে $minutes যোগ করুন';
  }

  @override
  String mcpChangeManualDelete(String label) {
    return 'ম্যানুয়াল সময় এন্ট্রি “$label” মুছুন';
  }

  @override
  String mcpChangeStopwatchStart(String label) {
    return '“$label” এর জন্য স্টপওয়াচ শুরু করুন';
  }

  @override
  String mcpChangeStopwatchStop(String label) {
    return 'স্টপওয়াচ “$label” বন্ধ করে সময় রেকর্ড করুন';
  }

  @override
  String mcpChangeFocusSettings(String details) {
    return 'ফোকাস সেটিংস পরিবর্তন: $details';
  }

  @override
  String mcpChangeAlertSettings(String details) {
    return 'সতর্কতা সেটিংস পরিবর্তন: $details';
  }

  @override
  String mcpChangeNotificationTypes(String details) {
    return 'বিজ্ঞপ্তি পরিবর্তন: $details';
  }

  @override
  String mcpChangeDigestSet(String hour) {
    return '$hour এ দৈনিক সারসংক্ষেপ চালু করুন';
  }

  @override
  String get mcpChangeDigestOff => 'দৈনিক সারসংক্ষেপ বন্ধ করুন';

  @override
  String mcpChangeIdle(String seconds) {
    return '$seconds ইনপুট না থাকলে আমাকে নিষ্ক্রিয় ধরুন';
  }

  @override
  String get mcpChangeBlockingSoft =>
      'সীমায় পৌঁছালে বন্ধ করা যায় এমন ওভারলে দেখান';

  @override
  String get mcpChangeBlockingNone => 'সীমায় পৌঁছালে শুধু মনে করিয়ে দিন';

  @override
  String mcpChangeRuleUpdate(String text, String category) {
    return '“$text” এর বিভাগ নিয়ম পরিবর্তন: এখন “$category” এ যাবে';
  }

  @override
  String mcpChangeRuleEnable(String text) {
    return '“$text” এর বিভাগ নিয়ম চালু করুন';
  }

  @override
  String mcpChangeRuleDisable(String text) {
    return '“$text” এর বিভাগ নিয়ম বন্ধ করুন';
  }

  @override
  String mcpChangeRuleDelete(String text) {
    return '“$text” এর বিভাগ নিয়ম মুছুন';
  }

  @override
  String mcpChangeRuleMove(String text, String position) {
    return '“$text” এর বিভাগ নিয়ম $position নম্বর অবস্থানে নিন';
  }

  @override
  String mcpChangeCategoryCreate(String name) {
    return '“$name” বিভাগ তৈরি করুন';
  }

  @override
  String mcpChangeItemRename(String name, String newName) {
    return '“$name” এর নাম বদলে “$newName” করুন';
  }

  @override
  String mcpChangeVisibilityPrivate(String category) {
    return '“$category” বিভাগ ব্যক্তিগত করুন';
  }

  @override
  String mcpChangeVisibilityHidden(String category) {
    return '“$category” বিভাগ লুকান';
  }

  @override
  String mcpChangeMarkPrivate(String name) {
    return '“$name” ব্যক্তিগত চিহ্নিত করুন';
  }

  @override
  String mcpChangeBrowserRename(String oldName, String newName) {
    return 'ব্রাউজার “$oldName” এর নাম বদলে “$newName” করুন';
  }

  @override
  String mcpChangeInsightDismiss(String title) {
    return '“$title” অন্তর্দৃষ্টি বাতিল করুন';
  }

  @override
  String get mcpChangeFocusShortBreak => 'একটি ছোট বিরতি শুরু করুন';

  @override
  String get mcpChangeFocusLongBreak => 'একটি দীর্ঘ বিরতি শুরু করুন';

  @override
  String get mcpUndoStaleValue =>
      'এরপর এটি বদলানো হয়েছে, তাই কিছু ফেরানো হয়নি।';

  @override
  String get mcpScopeManual => 'ম্যানুয়াল সময় লগ';

  @override
  String get mcpScopeManualDescription =>
      'আপনার নিজের লগ করা সময়ের জন্য টাইপ করা লেবেল। ডিফল্টভাবে বন্ধ।';

  @override
  String get mcpScopeDevices => 'অন্যান্য ডিভাইস';

  @override
  String get mcpScopeDevicesDescription =>
      'ডিভাইস সিঙ্কের মাধ্যমে আপনার অন্য কম্পিউটারগুলোর শেয়ার করা ব্যবহার। ডিফল্টভাবে বন্ধ।';

  @override
  String get mcpCompactToolsTitle => 'সংক্ষিপ্ত টুল তালিকা';

  @override
  String get mcpCompactToolsDescription =>
      'সব টুলের বদলে সহকারীদের টুল গ্রুপের একটি ছোট তালিকা দেখায়, ফলে অনেক কনটেক্সট বাঁচে। তারা প্রয়োজনীয় টুল খুঁজে নেয়। সহকারী টুল খুঁজে না পেলে বন্ধ করুন।';

  @override
  String mcpRevokeConfirmTitle(String client) {
    return '$client সরাবেন?';
  }

  @override
  String mcpRevokeConfirmBody(String client) {
    return '$client সঙ্গে সঙ্গে অ্যাক্সেস হারাবে এবং এর টোকেন কাজ করবে না।';
  }

  @override
  String mcpNewTokenConfirmTitle(String client) {
    return '$client এর জন্য নতুন টোকেন তৈরি করবেন?';
  }

  @override
  String mcpNewTokenConfirmBody(String client) {
    return 'বর্তমান টোকেন সঙ্গে সঙ্গে কাজ করা বন্ধ করবে। $client কে নতুনটি দিতে হবে।';
  }

  @override
  String mcpApprovalCountdown(int seconds) {
    return '$seconds সেকেন্ডে মেয়াদ শেষ';
  }

  @override
  String mcpApprovalQueue(int current, int total) {
    return 'অনুরোধ $current/$total';
  }

  @override
  String get mcpApprovalSessionNote =>
      '\"৩০ মিনিটের জন্য অনুমতি\" শুধু এই সহকারীর এই ধরনের পরিবর্তনের জন্য প্রযোজ্য।';

  @override
  String get mcpApprovalCareful =>
      'এটি সীমা, ব্লকিং, ট্র্যাকিং বা গোপনীয়তার কাজের ধরন বদলায়। সতর্কভাবে দেখুন।';

  @override
  String get mcpToolOffByDefault =>
      'এটি শুরুতে বন্ধ থাকে কারণ এটি সীমা, ট্র্যাকিং বা গোপনীয়তার কাজের ধরন বদলায়।';

  @override
  String get mcpToolNeedsScope =>
      'উপরে এর ডেটা অ্যাক্সেস বন্ধ থাকলে এটি পাওয়া যাবে না।';

  @override
  String get mcpToolsSearch => 'টুল খুঁজুন';

  @override
  String get mcpToolsNoMatch => 'কোনো টুল মেলেনি।';

  @override
  String get mcpPortInvalid => '১০২৪ থেকে ৬৫৫৩৫ এর মধ্যে একটি পোর্ট লিখুন।';

  @override
  String get mcpPortChangeNote =>
      'পোর্ট বদলালে সহকারীদের সংযোগ বিচ্ছিন্ন হবে। পরে তাদের সংযোগ সেটিংস হালনাগাদ করুন।';

  @override
  String get mcpShowMore => 'আরও দেখুন';

  @override
  String get mcpShowFewer => 'কম দেখুন';

  @override
  String get mcpChangesDescription =>
      '৭ দিন পর্যন্ত এখানে পরিবর্তন পূর্বাবস্থায় ফেরানো যায়।';

  @override
  String get mcpCatOverview => 'সারসংক্ষেপ ও রিপোর্ট';

  @override
  String get mcpCatApps => 'অ্যাপ';

  @override
  String get mcpCatWebsites => 'ওয়েবসাইট ও ব্রাউজার';

  @override
  String get mcpCatLimits => 'সীমা ও সতর্কতা';

  @override
  String get mcpCatFocus => 'ফোকাস টাইমার';

  @override
  String get mcpCatOrganize => 'বিভাগ ও নাম';

  @override
  String get mcpCatPrivacy => 'গোপনীয়তা';

  @override
  String get mcpCatInsights => 'অন্তর্দৃষ্টি';

  @override
  String get mcpCatTimeLog => 'ম্যানুয়াল সময় লগ';

  @override
  String get mcpCatDevices => 'অন্যান্য ডিভাইস';

  @override
  String get mcpCatTracking => 'ট্র্যাকিং';

  @override
  String get mcpConnectTokenHint =>
      'একটি সহকারী বেছে নিলে নিচে তার টোকেন বসে যাবে, কপির জন্য প্রস্তুত। এই আপডেটের আগে তৈরি সহকারীদের জন্য আগে নতুন টোকেন লাগবে।';

  @override
  String get mcpShowToken => 'টোকেন দেখান';

  @override
  String get mcpConnectChoose => 'যে সহকারীর টোকেন বসবে';

  @override
  String get mcpConnectPlaceholder => 'প্লেসহোল্ডার (টোকেন ছাড়া)';

  @override
  String get aiButtonLabel => 'সহকারী';

  @override
  String get aiButtonTooltip => 'AI সহকারী খুলুন';

  @override
  String get aiPageTitle => 'সহকারী';

  @override
  String get aiNewChat => 'নতুন চ্যাট';

  @override
  String get aiHistory => 'চ্যাট';

  @override
  String get aiSettingsButton => 'AI সেটিংস';

  @override
  String get aiChangeModel => 'মডেল পরিবর্তন করুন';

  @override
  String get aiGreeting => 'আপনি কী দেখতে চান?';

  @override
  String get aiGreetingSub =>
      'আপনার স্ক্রিন টাইম সম্পর্কে জিজ্ঞাসা করুন। সহকারী আপনার ব্যবহার পড়ে এবং শুধু আপনার অনুমোদনে সীমা ও সেটিংস পরিবর্তন করে।';

  @override
  String get aiStarterWeekTitle => 'আমার সপ্তাহ কেমন গেল?';

  @override
  String get aiStarterWeekArea => 'সারসংক্ষেপ';

  @override
  String get aiStarterWeekPrompt =>
      'এই সপ্তাহে আমার স্ক্রিন টাইমের একটি সংক্ষিপ্ত পর্যালোচনা দিন: মোট সময়, আমার শীর্ষ অ্যাপ ও ওয়েবসাইট, এবং গত সপ্তাহের সঙ্গে তুলনা।';

  @override
  String get aiStarterDistractTitle =>
      'কোনটি আমাকে সবচেয়ে বেশি বিভ্রান্ত করে?';

  @override
  String get aiStarterDistractArea => 'অ্যাপ ও ওয়েবসাইট';

  @override
  String get aiStarterDistractPrompt =>
      'কোন অ্যাপ ও ওয়েবসাইট উৎপাদনশীল না হয়েও আমার সবচেয়ে বেশি সময় নেয়? সংখ্যা দেখান এবং দিনের সময়ের মতো প্যাটার্ন চিহ্নিত করুন।';

  @override
  String get aiStarterLimitsTitle => 'সুস্থ সীমা প্রস্তাব করুন';

  @override
  String get aiStarterLimitsArea => 'সীমা';

  @override
  String get aiStarterLimitsPrompt =>
      'আমার সাম্প্রতিক ব্যবহার দেখে যেসব অ্যাপ ও ওয়েবসাইটে আমি সবচেয়ে বেশি সময় কাটাই সেগুলোর জন্য যুক্তিসঙ্গত দৈনিক সীমা প্রস্তাব করুন। প্রতিটির কারণ ব্যাখ্যা করুন এবং কিছু সেট করার আগে আমাকে জিজ্ঞাসা করুন।';

  @override
  String get aiStarterFocusTitle => 'আমার ফোকাস সময় পরিকল্পনা করুন';

  @override
  String get aiStarterFocusArea => 'ফোকাস';

  @override
  String get aiStarterFocusPrompt =>
      'আমি সাধারণত কখন সবচেয়ে সক্রিয় থাকি এবং কী আমাকে বিভ্রান্ত করে তার ভিত্তিতে আগামীকালের জন্য একটি ফোকাস সূচি প্রস্তাব করুন।';

  @override
  String get aiComposerHint => 'আপনার স্ক্রিন টাইম সম্পর্কে জিজ্ঞাসা করুন…';

  @override
  String get aiSend => 'পাঠান';

  @override
  String get aiStop => 'থামান';

  @override
  String aiPrivacyRemote(String provider) {
    return 'উত্তর আসে $provider থেকে। সহকারী যে স্ক্রিন টাইম ডেটা পড়ে তা তাদের কাছে পাঠানো হয়।';
  }

  @override
  String get aiPrivacyLocal =>
      'এই কম্পিউটারে চলে। ইন্টারনেটে কিছুই পাঠানো হয় না।';

  @override
  String get aiSetupTitle => 'একটি মডেল সংযুক্ত করুন';

  @override
  String get aiSetupBody =>
      'আপনার নিজের API কী যোগ করুন, অথবা এই কম্পিউটারে চলে এমন মডেল ব্যবহার করুন। আপনি না করা পর্যন্ত কোথাও কিছু পাঠানো হয় না।';

  @override
  String get aiSetupAdd => 'প্রদানকারী যোগ করুন';

  @override
  String get aiSetupLocal => 'লোকাল মডেল ব্যবহার করুন';

  @override
  String get aiSetupLocalMissing =>
      'localhost:11434-এ কোনো লোকাল মডেল সার্ভার পাওয়া যায়নি। Ollama চালু করুন, অথবা হাতে প্রদানকারী যোগ করুন।';

  @override
  String aiSetupLocalFound(int count) {
    return '$countটি মডেলসহ Ollama পাওয়া গেছে।';
  }

  @override
  String get aiNoModelTitle => 'একটি মডেল বেছে নিন';

  @override
  String get aiNoModelBody =>
      'এই প্রদানকারীর জন্য এখনো কোনো মডেল নির্বাচন করা হয়নি। AI সেটিংস খুলে মডেল আনুন বা যোগ করুন।';

  @override
  String aiConsentTitle(String provider) {
    return 'আপনার ডেটা $provider-কে পাঠাবেন?';
  }

  @override
  String aiConsentBody(String provider) {
    return 'উত্তর দিতে সহকারী যা পড়ে (যেমন অ্যাপ ও ওয়েবসাইটের নাম এবং ব্যয় করা সময়) তা $provider-কে পাঠায়। ব্যক্তিগত ও লুকানো আইটেম কখনো অন্তর্ভুক্ত করা হয় না। সে কী পড়তে পারবে তা আপনি AI সেটিংসে ঠিক করেন।';
  }

  @override
  String get aiConsentAllow => 'অনুমতি দিন';

  @override
  String get aiConsentReview => 'সে কী পড়তে পারে তা দেখুন';

  @override
  String aiSteps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি ধাপ',
      one: '১টি ধাপ',
    );
    return '$_temp0';
  }

  @override
  String get aiStepDenied => 'প্রত্যাখ্যাত';

  @override
  String get aiStepFailed => 'ব্যর্থ';

  @override
  String aiStepRunning(String tool) {
    return '$tool চলছে…';
  }

  @override
  String get aiThinking => 'ভাবছে…';

  @override
  String get aiCopy => 'কপি করুন';

  @override
  String get aiCopied => 'কপি হয়েছে';

  @override
  String get aiRegenerate => 'আবার চেষ্টা করুন';

  @override
  String get aiEditMessage => 'সম্পাদনা করুন';

  @override
  String get aiEditSend => 'আবার পাঠান';

  @override
  String get aiCancel => 'বাতিল';

  @override
  String get aiCutOff => 'এই উত্তরটি মাঝপথে কেটে গেছে।';

  @override
  String get aiStoppedNote => 'থামানো হয়েছে।';

  @override
  String get aiChangesNotUndone =>
      'সহকারী যেসব পরিবর্তন ইতিমধ্যে করেছে তা ফেরানো হয় না। আপনি AI সেটিংসে সেগুলো পূর্বাবস্থায় ফেরাতে পারেন।';

  @override
  String get aiRetry => 'আবার চেষ্টা';

  @override
  String aiRetrying(int seconds) {
    return '$seconds সেকেন্ডে আবার চেষ্টা হবে…';
  }

  @override
  String get aiToolsUnsupported =>
      'এই মডেল টুল ব্যবহার করতে পারে না, তাই চ্যাট করতে পারে কিন্তু আপনার ডেটা পড়তে পারে না। সেজন্য অন্য মডেল বেছে নিন।';

  @override
  String get aiErrAuth =>
      'কী প্রত্যাখ্যাত হয়েছে। AI সেটিংসে API কী যাচাই করুন।';

  @override
  String get aiErrRate =>
      'অনেক বেশি অনুরোধ, অথবা ক্রেডিট শেষ। পরে আবার চেষ্টা করুন।';

  @override
  String get aiErrNotFound =>
      'ঠিকানা বা মডেল পাওয়া যায়নি। AI সেটিংসে সেগুলো যাচাই করুন।';

  @override
  String get aiErrContext =>
      'এই কথোপকথন মডেলের জন্য খুব দীর্ঘ। নতুন চ্যাট শুরু করুন।';

  @override
  String aiErrBad(String detail) {
    return 'প্রদানকারী অনুরোধ প্রত্যাখ্যান করেছে: $detail';
  }

  @override
  String get aiErrServer =>
      'প্রদানকারীর একটি সমস্যা হয়েছে। কিছুক্ষণ পরে আবার চেষ্টা করুন।';

  @override
  String get aiErrNetwork =>
      'প্রদানকারীর কাছে পৌঁছানো যায়নি। আপনার সংযোগ ও ঠিকানা যাচাই করুন।';

  @override
  String get aiErrMalformed => 'প্রদানকারী এমন উত্তর পাঠিয়েছে যা পড়া যায়নি।';

  @override
  String get aiErrFiltered => 'মডেল এর উত্তর দিতে অস্বীকার করেছে।';

  @override
  String get aiApprovalTitle => 'সহকারী একটি পরিবর্তন করতে চায়';

  @override
  String get aiHistoryEmpty => 'এখনো কোনো সংরক্ষিত চ্যাট নেই।';

  @override
  String get aiHistoryOff =>
      'চ্যাট সংরক্ষণ করা হচ্ছে না। AI সেটিংসে এটি চালু করতে পারেন।';

  @override
  String get aiHistorySearch => 'চ্যাট খুঁজুন';

  @override
  String get aiHistoryRename => 'নাম পরিবর্তন';

  @override
  String get aiHistoryDelete => 'মুছুন';

  @override
  String get aiDeleteChatTitle => 'এই চ্যাট মুছবেন?';

  @override
  String get aiDeleteChatBody =>
      'এটি এই ডিভাইস থেকে সরানো হবে এবং ফিরিয়ে আনা যাবে না।';

  @override
  String get aiUntitledChat => 'নতুন চ্যাট';

  @override
  String get aiSettingsTitle => 'AI সেটিংস';

  @override
  String get aiSettingsBack => 'চ্যাটে ফিরুন';

  @override
  String get aiTabProviders => 'প্রদানকারী';

  @override
  String get aiTabAssistant => 'সহকারী';

  @override
  String get aiTabAccess => 'ডেটা অ্যাক্সেস';

  @override
  String get aiTabTools => 'টুল';

  @override
  String get aiTabMcp => 'MCP সার্ভার';

  @override
  String get aiProvidersIntro =>
      'যেকোনো প্রদানকারীর সঙ্গে আপনার নিজের অ্যাকাউন্ট ব্যবহার করুন। কী এই ডিভাইসেই থাকে।';

  @override
  String get aiProvidersEmpty => 'এখনো কোনো প্রদানকারী নেই।';

  @override
  String get aiAddProvider => 'প্রদানকারী যোগ করুন';

  @override
  String get aiEditProvider => 'সম্পাদনা';

  @override
  String get aiProviderPreset => 'প্রদানকারী';

  @override
  String get aiProviderName => 'নাম';

  @override
  String get aiProviderType => 'API ধরন';

  @override
  String get aiTypeOpenai => 'OpenAI-সামঞ্জস্যপূর্ণ';

  @override
  String get aiTypeAnthropic => 'Anthropic';

  @override
  String get aiTypeGoogle => 'Google Gemini';

  @override
  String get aiProviderUrl => 'ঠিকানা';

  @override
  String get aiProviderUrlInvalid =>
      'সম্পূর্ণ ঠিকানা লিখুন, যেমন https://api.example.com/v1';

  @override
  String aiProviderFinalUrl(String url) {
    return 'অনুরোধ যায়: $url';
  }

  @override
  String get aiProviderPlainHttp =>
      'এই ঠিকানা এনক্রিপ্টেড নয়। শুধু এই কম্পিউটারের কোনো প্রোগ্রাম বা বিশ্বস্ত নেটওয়ার্কের জন্য ব্যবহার করুন।';

  @override
  String get aiProviderKey => 'API কী';

  @override
  String get aiProviderKeySaved =>
      'একটি কী সংরক্ষিত আছে। বদলাতে নতুন কী লিখুন।';

  @override
  String get aiProviderKeyNone => 'এই প্রদানকারীর জন্য কী লাগে না।';

  @override
  String get aiProviderGetKey => 'কী সংগ্রহ করুন';

  @override
  String get aiProviderKeyChangedNote =>
      'ঠিকানা বদলালে সংরক্ষিত কী মুছে যায়, যাতে তা কখনো অন্য হোস্টে না যায়।';

  @override
  String get aiProviderKeyFailed =>
      'এই কম্পিউটার কী নিরাপদে সংরক্ষণ করতে পারেনি, তাই কিছুই সংরক্ষিত হয়নি।';

  @override
  String get aiProviderTest => 'সংযোগ পরীক্ষা করুন';

  @override
  String get aiProviderTestOk => 'সংযুক্ত হয়েছে।';

  @override
  String get aiProviderFetchModels => 'মডেল আনুন';

  @override
  String aiProviderFetched(int count) {
    return '$countটি মডেল পাওয়া গেছে।';
  }

  @override
  String get aiProviderModels => 'চ্যাটে মডেল';

  @override
  String get aiProviderModelsHint =>
      'চ্যাটে যেসব মডেল থেকে বাছতে চান সেগুলোতে টিক দিন।';

  @override
  String get aiProviderNoModelList =>
      'এই সেবা তার মডেলের তালিকা দেয়নি। নিচে নাম দিয়ে একটি যোগ করুন।';

  @override
  String get aiProviderAddModel => 'নাম দিয়ে মডেল যোগ করুন';

  @override
  String get aiProviderAddModelHint => 'মডেলের নাম';

  @override
  String get aiProviderDefault => 'ডিফল্ট';

  @override
  String get aiProviderLocalBadge => 'এই কম্পিউটারে';

  @override
  String get aiProviderSave => 'সংরক্ষণ';

  @override
  String get aiProviderRemove => 'প্রদানকারী সরান';

  @override
  String aiProviderRemoveConfirm(String name) {
    return '$name সরাবেন? এর সংরক্ষিত কী মুছে যাবে।';
  }

  @override
  String get aiProviderNameRequired => 'প্রদানকারীকে একটি নাম দিন।';

  @override
  String get aiAllowWritesTitle => 'পরিবর্তনের অনুমতি দিন';

  @override
  String get aiAllowWritesDesc =>
      'সহকারীকে সীমা ও সেটিংস পরিবর্তন করতে দিন। প্রতিটি পরিবর্তনের জন্য তবুও আপনার অনুমোদন লাগবে।';

  @override
  String get aiSaveHistoryTitle => 'এই ডিভাইসে চ্যাট সংরক্ষণ করুন';

  @override
  String get aiSaveHistoryDesc =>
      'কথোপকথন রাখুন যাতে আবার খুলতে পারেন। বন্ধ করলে কিছুই রাখা হবে না।';

  @override
  String get aiMaxStepsTitle => 'প্রতি উত্তরে ধাপ';

  @override
  String get aiMaxStepsDesc =>
      'একটি প্রশ্নের জন্য সহকারী কতবার টুল কল করতে পারে।';

  @override
  String get aiInstructionsTitle => 'আপনার নির্দেশনা';

  @override
  String get aiInstructionsDesc =>
      'প্রতিটি চ্যাটে যোগ হয়, যেমন উত্তর কীভাবে লেখা হোক তা আপনার পছন্দ।';

  @override
  String get aiInstructionsHint =>
      'যেমন: উত্তর সংক্ষিপ্ত রাখুন এবং সেকেন্ডের বদলে মিনিট ব্যবহার করুন।';

  @override
  String get aiCompactTitle => 'সংক্ষিপ্ত টুল তালিকা';

  @override
  String get aiCompactDesc =>
      'টুলের একটি ছোট তালিকা পাঠায় এবং বাকিগুলো সহকারী নিজে খুঁজে নেয়। অনেক কম টোকেন লাগে।';

  @override
  String get aiClearChats => 'সব চ্যাট মুছুন';

  @override
  String get aiClearChatsConfirm =>
      'সব সংরক্ষিত চ্যাট মুছবেন? এটি পূর্বাবস্থায় ফেরানো যাবে না।';

  @override
  String get aiClearChatsDone => 'সব চ্যাট মুছে ফেলা হয়েছে।';

  @override
  String get aiAccessIntro =>
      'সহকারী কী পড়তে পারে। অন্য অ্যাপ MCP সার্ভারের মাধ্যমে কী পড়তে পারে তা থেকে এটি আলাদা।';

  @override
  String get aiConsentedTitle =>
      'যেসব প্রদানকারীকে ডেটা পাওয়ার অনুমতি দিয়েছেন';

  @override
  String get aiConsentedNone => 'এখনো কেউ নেই।';

  @override
  String get aiConsentRevoke => 'আবার জিজ্ঞাসা করুন';

  @override
  String get aiToolsIntro =>
      'আলাদা আলাদা টুল বন্ধ করুন, অথবা পরিবর্তনের সময় সবসময় জিজ্ঞাসা করতে বলুন। সংবেদনশীল টুল শুরুতে বন্ধ থাকে।';

  @override
  String get aiToolsNone => 'এখানে কোনো টুল নেই।';

  @override
  String get aiWebReadOnly =>
      'ব্রাউজার এক্সটেনশনে সহকারী ওয়েবসাইটের সময় পড়তে পারে কিন্তু কিছু পরিবর্তন করতে পারে না।';

  @override
  String get aiCardTitle => 'AI সহকারী';

  @override
  String get aiCardDescription =>
      'আপনার নিজের API কী দিয়ে স্ক্রিন টাইম নিয়ে মডেলের সঙ্গে চ্যাট করুন, এবং অন্য অ্যাপকে MCP-র মাধ্যমে সংযুক্ত হতে দিন।';

  @override
  String get aiCardOpen => 'AI সেটিংস খুলুন';

  @override
  String aiCardStatusProvider(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countটি প্রদানকারী সেট করা আছে',
      one: '১টি প্রদানকারী সেট করা আছে',
    );
    return '$_temp0';
  }

  @override
  String get aiCardStatusNone => 'এখনো কোনো প্রদানকারী সেট করা হয়নি';

  @override
  String get aiEffortLabel => 'যুক্তি';

  @override
  String get aiEffortAuto => 'অটো';

  @override
  String get aiEffortOff => 'বন্ধ';

  @override
  String get aiEffortLow => 'কম';

  @override
  String get aiEffortMedium => 'মাঝারি';

  @override
  String get aiEffortHigh => 'বেশি';

  @override
  String get aiEffortHint =>
      'উত্তর দেওয়ার আগে মডেল কতটা ভাবে। যত বেশি, তত ধীর এবং বেশি টোকেন লাগে। সব মডেল এটি সমর্থন করে না।';

  @override
  String get aiProfileTitle => 'আপনার সম্পর্কে';

  @override
  String get aiProfileDesc =>
      'প্রতিটি চ্যাটে সহকারীর সঙ্গে শেয়ার করা হয়, যাতে সে আপনাকে সম্বোধন করতে পারে এবং আপনার মতো করে উত্তর দিতে পারে।';

  @override
  String get aiProfileNameHint => 'সে আপনাকে কী নামে ডাকবে?';

  @override
  String get aiProfileAboutHint =>
      'তার যা জানা উচিত: আপনার লক্ষ্য, রুটিন, কী কমাতে চান।';

  @override
  String get aiMemoryTitle => 'মেমোরি';

  @override
  String get aiMemoryDesc =>
      'ছোট নোট যা সহকারী প্রতিটি চ্যাটে মনে রাখে। এগুলো এই ডিভাইসেই থাকে এবং প্রতিটি বার্তার সঙ্গে আপনার প্রদানকারীর কাছে যায়।';

  @override
  String get aiMemoryEnableTitle => 'মেমোরি ব্যবহার করুন';

  @override
  String get aiMemoryAdd => 'নোট যোগ করুন';

  @override
  String get aiMemoryHint =>
      'যেমন: আমি ৯টা থেকে ১২টা পড়াশোনা করি, সে সময় সীমা প্রস্তাব করো না।';

  @override
  String get aiMemoryEmpty => 'এখনো কোনো নোট নেই।';

  @override
  String get aiMemoryRemove => 'সরান';

  @override
  String get aiMemoryFull => 'মেমোরি ভরে গেছে। নতুন যোগ করতে একটি নোট সরান।';

  @override
  String get aiAutoCompactTitle => 'লম্বা চ্যাটের সারাংশ করুন';

  @override
  String get aiAutoCompactDesc =>
      'চ্যাট লম্বা হলে পুরোনো বার্তা একটি ছোট সারাংশ দিয়ে বদলে যায়, যাতে কথোপকথন চলতে থাকে। সম্পূর্ণ চ্যাট স্ক্রিনে থাকে।';

  @override
  String get aiCompacting => 'আগের কথোপকথনের সারাংশ হচ্ছে…';

  @override
  String get aiRemember => 'এটা মনে রাখুন';

  @override
  String get aiRemembered => 'মেমোরিতে সংরক্ষিত';

  @override
  String get aiConnectLink => 'Claude, ChatGPT বা অন্য অ্যাপ ব্যবহার করুন';

  @override
  String get aiConnectTitle =>
      'আপনার নিজের AI অ্যাপ Scolect-এর সঙ্গে ব্যবহার করুন';

  @override
  String get aiConnectIntro =>
      'আপনি কি ইতিমধ্যে Claude, ChatGPT বা Cursor-এর মতো AI অ্যাপ ব্যবহার করেন? আপনার স্ক্রিন টাইম দেখতে দিতে পারেন, যাতে এখানে না করে সেখানেই প্রশ্ন করতে পারেন। প্রায় এক মিনিট লাগে।';

  @override
  String get aiConnectStep1Title =>
      'এই কম্পিউটারের অন্য অ্যাপগুলোকে অনুমতি দিন';

  @override
  String get aiConnectStep1Body =>
      'এটি শুধু এই কম্পিউটারেই একটি স্থানীয় সংযোগ খোলে, তাই আপনি যে অ্যাপগুলো সেট আপ করবেন শুধু তারাই Scolect-এর কাছে আপনার ব্যবহার চাইতে পারে। Scolect নিজে ইন্টারনেটে কিছু পাঠায় না; আপনার যুক্ত করা অ্যাপটি যা পড়ে তা তার নিজের AI প্রোভাইডারের সঙ্গে শেয়ার করতে পারে। আপনি যেকোনো সময় এটি বন্ধ করতে পারেন।';

  @override
  String get aiConnectStep2Title => 'আপনার অ্যাপ বেছে সেটআপ কপি করুন';

  @override
  String get aiConnectStep2Body =>
      'তালিকা থেকে আপনার অ্যাপ বেছে নিন। কী কপি করবেন আর কোথায় পেস্ট করবেন তা Scolect ঠিক দেখিয়ে দেয়।';

  @override
  String get aiConnectStep3Title => 'পেস্ট করে অ্যাপ আবার চালু করুন';

  @override
  String get aiConnectStep3Body =>
      'তারপর জিজ্ঞাসা করুন, যেমন \"এই সপ্তাহে YouTube-এ আমি কত সময় কাটিয়েছি?\"';

  @override
  String get aiConnectStep4Title => 'নিয়ন্ত্রণ আপনার হাতে';

  @override
  String get aiConnectStep4Body =>
      'অ্যাপ শুধু আপনার অনুমতি দেওয়া জিনিস পড়তে পারে, আর কিছু বদলানোর আগে Scolect আপনাকে জিজ্ঞাসা করে।';

  @override
  String get aiConnectOn => 'অন্য অ্যাপগুলো সংযোগ করতে পারে';

  @override
  String get aiConnectOff => 'অন্য অ্যাপগুলো সংযোগ করতে পারে না';

  @override
  String get aiConnectOpenSetup => 'আমার অ্যাপ বেছে সেটআপ কপি করুন';

  @override
  String get aiConnectClose => 'বন্ধ করুন';

  @override
  String get aiSetupConnectChip => 'মডেল সংযুক্ত করুন';

  @override
  String get aiToolHelp => 'সহায়তা গাইড দেখেছে';

  @override
  String get aiToolRemember => 'মেমোরিতে একটি নোট সংরক্ষণ করেছে';

  @override
  String get aiToolForget => 'মেমোরি থেকে একটি নোট সরিয়েছে';

  @override
  String get aiCodeCopy => 'কোড কপি করুন';

  @override
  String get aiPrivateChat => 'ব্যক্তিগত চ্যাট (সংরক্ষিত হবে না)';

  @override
  String get aiPrivateBanner => 'ব্যক্তিগত চ্যাট: এই কথোপকথন সংরক্ষিত হবে না।';

  @override
  String get aiMoreMenu => 'আরও';

  @override
  String get aiCopyChat => 'চ্যাট Markdown হিসেবে কপি করুন';

  @override
  String get aiChatCopied => 'চ্যাট কপি হয়েছে';

  @override
  String get aiWhatIsSent => 'কী পাঠানো হয়';

  @override
  String get aiSentTitle => 'মডেল কী পায়';

  @override
  String get aiSentBody =>
      'প্রতিটি বার্তার সাথে আপনার বেছে নেওয়া প্রদানকারী নিচের নির্দেশ, এ পর্যন্ত কথোপকথন এবং ব্যবহৃত টুলের ফলাফল পায়। এর বাইরে আর কিছুই আপনার কম্পিউটার ছাড়ে না।';

  @override
  String get aiSentNothing => 'কী পাঠানো হয় দেখতে আগে একটি বার্তা পাঠান।';

  @override
  String aiSentTools(int count) {
    return 'দেওয়া টুল ($count)';
  }

  @override
  String get aiSentSystem => 'নির্দেশ';

  @override
  String aiTokensUsed(String amount) {
    return 'এই চ্যাটে $amountটি টোকেন ব্যবহৃত হয়েছে';
  }

  @override
  String get aiAutoDeleteTitle => 'পুরোনো চ্যাট মুছুন';

  @override
  String get aiAutoDeleteDesc =>
      'এর চেয়ে পুরোনো সংরক্ষিত চ্যাট নিজে থেকেই মুছে যায়। পিন করা চ্যাট থাকে।';

  @override
  String get aiAutoDeleteNever => 'কখনো না';

  @override
  String aiAutoDeleteDays(int count) {
    return '$count দিন পর';
  }

  @override
  String get aiWizardStart => 'গাইডসহ সেট আপ করুন';

  @override
  String aiWizardStep(int step, int total) {
    return 'ধাপ $step/$total';
  }

  @override
  String get aiWizardPickTitle => 'আপনি কোন মডেল ব্যবহার করতে চান?';

  @override
  String get aiWizardPickBody =>
      'অ্যাসিস্ট্যান্টের ভাবার জন্য একটি মডেল দরকার। একটি বেছে নিন; যেকোনো সময় বদলাতে পারবেন।';

  @override
  String get aiWizardLocalName => 'এই কম্পিউটারে';

  @override
  String get aiWizardLocalDesc =>
      'Ollama দিয়ে আপনার কম্পিউটারে চলে। ব্যক্তিগত, অ্যাকাউন্ট বা কী ছাড়াই।';

  @override
  String get aiWizardCloudDesc =>
      'কোম্পানির ক্লাউড থেকে। অ্যাকাউন্ট ও কী লাগে; ব্যবহারে খরচ হতে পারে।';

  @override
  String get aiWizardOther => 'অন্য কিছু…';

  @override
  String aiWizardKeyTitle(String name) {
    return 'আপনার $name কী যোগ করুন';
  }

  @override
  String aiWizardKeyBody(String name) {
    return 'কী হলো পাসওয়ার্ডের মতো, যা Scolect-কে আপনার হয়ে $name-এর সাথে কথা বলতে দেয়। তাদের ওয়েবসাইটে তৈরি করে এখানে পেস্ট করুন।';
  }

  @override
  String aiWizardGetKey(String name) {
    return '$name-এর কী পেজ খুলুন';
  }

  @override
  String get aiWizardKeyHint => 'এখানে আপনার কী পেস্ট করুন';

  @override
  String get aiWizardKeyStays =>
      'আপনার কী এই কম্পিউটারে নিরাপদে রাখা হয় এবং শুধু এই কোম্পানিকেই পাঠানো হয়।';

  @override
  String get aiWizardLocalBody =>
      'আগে Ollama ইনস্টল করে চালু করুন, তারপর পরবর্তী চাপুন। Scolect এটি এই কম্পিউটারেই খুঁজবে।';

  @override
  String get aiWizardNext => 'পরবর্তী';

  @override
  String get aiWizardBack => 'পিছনে';

  @override
  String get aiWizardModelsTitle => 'আপনার মডেল বেছে নিন';

  @override
  String get aiWizardModelsBody =>
      'এক বা একাধিক টিক দিন। চ্যাটে এগুলোর মধ্যে বদলাতে পারবেন।';

  @override
  String aiWizardPrivacy(String name) {
    return 'আপনি প্রশ্ন করলে প্রয়োজনীয় ডেটা (যেমন অ্যাপের নাম ও সময়) $name-কে পাঠানো হয়। অ্যাসিস্ট্যান্টের সেটিংসে কী পড়তে পারবে তা সীমিত করতে পারেন।';
  }

  @override
  String get aiWizardFinish => 'চ্যাট শুরু করুন';

  @override
  String get aiWizardNoModels =>
      'সংযুক্ত হয়েছে, কিন্তু কোনো মডেল তালিকাভুক্ত হয়নি। এটি বন্ধ করে সেটিংসে হাতে যোগ করুন।';

  @override
  String get aiWizardKeyMissing => 'আগে আপনার কী পেস্ট করুন।';

  @override
  String get aiHistoryPin => 'পিন করুন';

  @override
  String get aiHistoryUnpin => 'পিন সরান';

  @override
  String get aiDisclaimerTitle => 'নিজের AI মডেল ব্যবহার করুন';

  @override
  String get aiDisclaimerBody =>
      'Scolect ওপেন সোর্স সফটওয়্যার এবং কোনো AI মডেল বা ইনফারেন্স প্রদান করে না। সহায়ক ব্যবহার করতে আপনার নিজের প্রোভাইডার ও API কী যুক্ত করুন। আপনি যা ব্যবহার করেন সবই আপনার বেছে নেওয়া প্রোভাইডারে পাঠানো হয়, সহ আপনার বার্তা, প্রোফাইল, মেমরি ও টুলের ফলাফল। আমরা আপনার ডেটা সংগ্রহ করি না এবং তা আপনার ডিভাইসেই থাকে, তবে প্রোভাইডার উত্তর দেওয়ার জন্য প্রয়োজনীয় তথ্য পায়।';

  @override
  String get aiDisclaimerDismiss => 'বুঝেছি';

  @override
  String get aiAgentTitle => 'সহায়কের ব্যক্তিত্ব';

  @override
  String get aiAgentDesc =>
      'সহায়ককে একটি নাম দিন এবং সে কীভাবে কথা বলে ও আচরণ করে তা বেছে নিন।';

  @override
  String get aiAgentNameHint => 'সে নিজেকে কী বলে ডাকবে?';

  @override
  String get aiPersonaLabel => 'ব্যক্তিত্ব';

  @override
  String get aiPersonaBalanced => 'ভারসাম্যপূর্ণ';

  @override
  String get aiPersonaFriendly => 'বন্ধুসুলভ';

  @override
  String get aiPersonaConcise => 'সংক্ষিপ্ত';

  @override
  String get aiPersonaCoach => 'কোচ';

  @override
  String get aiPersonaDirect => 'সোজাসাপ্টা';

  @override
  String get aiPersonaCustomHint =>
      'সে কীভাবে কথা বলবে ও আচরণ করবে তা লিখুন। যেমন: ধৈর্যশীল, সহজ ভাষা ব্যবহার করে, একবারে একটি প্রশ্ন করে।';

  @override
  String get aiDisplayTitle => 'চ্যাট প্রদর্শন';

  @override
  String get aiShowToolsTitle => 'টুল কল দেখান';

  @override
  String get aiShowToolsDesc =>
      'সহায়ক যে ধাপগুলো চালিয়েছে এবং কোন টুল ব্যবহার করেছে তা দেখান।';

  @override
  String get aiShowThinkingTitle => 'অগ্রগতি দেখান';

  @override
  String get aiShowThinkingDesc =>
      'সহায়ক উত্তর দেওয়ার সময় চিন্তা, পুনঃপ্রচেষ্টা ও টুল চালানোর অবস্থা দেখান।';

  @override
  String get aiShowTokensTitle => 'টোকেন সংখ্যা দেখান';

  @override
  String get aiShowTokensDesc => 'এই চ্যাট কত টোকেন ব্যবহার করেছে তা দেখান।';

  @override
  String get aiShowStartersTitle => 'নতুন চ্যাটে সাজেশন দেখান';

  @override
  String get aiShowStartersDesc => 'চ্যাট খালি থাকলে উদাহরণ প্রশ্ন দেখান।';

  @override
  String get aiShowFollowUpsTitle => 'অনুসরণ প্রশ্ন দেখান';

  @override
  String get aiShowFollowUpsDesc =>
      'উত্তরের নিচে পরবর্তী প্রশ্নের সাজেশন দেখান।';

  @override
  String get aiContextTitle => 'কনটেক্সট সীমা';

  @override
  String get aiContextDesc =>
      'মডেল একবারে কত কথা ধরে রাখতে পারে। স্বয়ংক্রিয় মডেলের পরিচিত সীমা ব্যবহার করে।';

  @override
  String get aiContextAuto => 'স্বয়ংক্রিয়';

  @override
  String get countBackgroundAudioTitle =>
      'অন্য ট্যাবে শব্দ চালানো সাইট গণনা করুন';

  @override
  String get countBackgroundAudioDescription =>
      'আপনি যে ট্যাব দেখছেন না তাতে অডিও বা ভিডিও চালানো সাইটের সময়ও গণনা করুন, যেমন কাজের সময় শোনা গান বা ভিডিও। ডিফল্টভাবে বন্ধ।';

  @override
  String get guardianSectionTitle => 'অভিভাবকীয় নিয়ন্ত্রণ';

  @override
  String get guardianStatusOff => 'বন্ধ';

  @override
  String get guardianStatusLocked => 'চালু, লক করা';

  @override
  String get guardianStatusUnlocked => 'চালু, আনলক করা';

  @override
  String get guardianIntro =>
      'অভিভাবক PIN দিয়ে সীমা, ব্লকিং ও ট্র্যাকিং লক করুন। PIN ছাড়া কেউ সীমা বাড়াতে বা সরাতে, ব্যবহার লুকাতে, ব্যাকআপ পুনরুদ্ধার করতে বা কোনো সহকারীকে সেটিংস বদলাতে দিতে পারবে না।';

  @override
  String get guardianAdminNote =>
      'এটি কেবল সাধারণ (অ্যাডমিন নয় এমন) অ্যাকাউন্টে কার্যকর। অ্যাডমিন অধিকার থাকলে যে কেউ তবুও Scolect বন্ধ বা মুছে ফেলতে পারে; এমন চেষ্টা নিচের লগে লেখা থাকে।';

  @override
  String get guardianEnableTitle => 'অভিভাবকীয় নিয়ন্ত্রণ চালু করুন';

  @override
  String get guardianEnableDescription =>
      'একটি PIN বেছে নিন এবং পুনরুদ্ধার কোডটি শিশুর নাগালের বাইরে রাখুন।';

  @override
  String get guardianEnableAction => 'সেট আপ করুন';

  @override
  String get guardianDisableTitle => 'অভিভাবকীয় নিয়ন্ত্রণ বন্ধ করুন';

  @override
  String get guardianDisableDescription =>
      'PIN মুছে দেয় এবং সব সেটিংস আনলক করে।';

  @override
  String get guardianDisableAction => 'বন্ধ করুন';

  @override
  String get guardianUnlockTitle => 'সেটিংস আনলক করুন';

  @override
  String get guardianUnlockDescription =>
      'সীমা, ব্লকিং, ট্র্যাকিং ও সহকারী বদলাতে প্রয়োজন।';

  @override
  String get guardianUnlockAction => 'আনলক করুন';

  @override
  String get guardianLockNow => 'এখনই লক করুন';

  @override
  String get guardianLockedTitle => 'অভিভাবক PIN প্রয়োজন';

  @override
  String get guardianLockedDescription =>
      'অভিভাবকীয় নিয়ন্ত্রণ চালু আছে। চালিয়ে যেতে অভিভাবক PIN দিন।';

  @override
  String get guardianPinPlaceholder => 'অভিভাবক PIN';

  @override
  String get guardianPinWrong => 'ভুল PIN।';

  @override
  String guardianPinLockedOut(int minutes) {
    return 'অনেকবার চেষ্টা করা হয়েছে। $minutes মিনিট পরে আবার চেষ্টা করুন।';
  }

  @override
  String get guardianForgotPin => 'PIN ভুলে গেছেন?';

  @override
  String get guardianNewPinPlaceholder => 'নতুন PIN (কমপক্ষে ৪টি অক্ষর)';

  @override
  String get guardianConfirmPinPlaceholder => 'PIN আবার দিন';

  @override
  String get guardianPinTooShort => 'কমপক্ষে ৪টি অক্ষর ব্যবহার করুন।';

  @override
  String get guardianPinMismatch => 'দুটি PIN মিলছে না।';

  @override
  String get guardianChangePinTitle => 'PIN পরিবর্তন করুন';

  @override
  String get guardianChangePinDescription => 'বর্তমান PIN প্রয়োজন।';

  @override
  String get guardianCurrentPinPlaceholder => 'বর্তমান PIN';

  @override
  String get guardianRecoveryTitle => 'আপনার পুনরুদ্ধার কোড সংরক্ষণ করুন';

  @override
  String get guardianRecoveryDescription =>
      'PIN ভুলে গেলে এই কোড দিয়ে রিসেট করা যায়। এটি কেবল একবার দেখানো হয়। PIN ও কোড দুটোই হারালে একমাত্র উপায় Scolect-এর ডেটা রিসেট করা।';

  @override
  String get guardianRecoverySaved => 'আমি কোডটি সংরক্ষণ করেছি';

  @override
  String get guardianRecoveryEnterCode => 'পুনরুদ্ধার কোড';

  @override
  String get guardianRecoveryAction => 'PIN রিসেট করুন';

  @override
  String get guardianRecoveryWrong => 'কোডটি সঠিক নয়।';

  @override
  String get guardianDoneAction => 'সম্পন্ন';

  @override
  String get guardianBlockingNote =>
      'ব্লকিং কঠোর করা হয়েছে, যাতে সীমা শুধু জানানো না হয়ে কার্যকর হয়।';

  @override
  String get guardianDowntimeTitle => 'ডাউনটাইম';

  @override
  String get guardianDowntimeDescription =>
      'নিচের সময়সীমাগুলোতে অনুমোদিত অ্যাপ ছাড়া সব অ্যাপ ব্লক করুন, যেমন রাতে বা স্কুলের সময়ে।';

  @override
  String get guardianDowntimeAddWindow => 'সময়সীমা যোগ করুন';

  @override
  String get guardianDowntimeEditWindow => 'সময়সীমা সম্পাদনা করুন';

  @override
  String get guardianDowntimeName => 'নাম';

  @override
  String get guardianDowntimeDays => 'দিন';

  @override
  String get guardianDowntimeFrom => 'থেকে';

  @override
  String get guardianDowntimeTo => 'পর্যন্ত';

  @override
  String get guardianDowntimeNoWindows => 'এখনও কোনো ডাউনটাইম সময়সীমা নেই।';

  @override
  String get guardianDowntimeNameDefault => 'ডাউনটাইম';

  @override
  String get guardianAllowedAppsTitle => 'সর্বদা অনুমোদিত অ্যাপ';

  @override
  String get guardianAllowedAppsDescription =>
      'ডাউনটাইমে ব্যবহারযোগ্য অ্যাপের নাম বা আইডি, কমা দিয়ে আলাদা করে লিখুন। Finder, Explorer ও Scolect সবসময় অনুমোদিত।';

  @override
  String get guardianSave => 'সংরক্ষণ করুন';

  @override
  String get guardianDelete => 'মুছুন';

  @override
  String get guardianDayMon => 'সোম';

  @override
  String get guardianDayTue => 'মঙ্গল';

  @override
  String get guardianDayWed => 'বুধ';

  @override
  String get guardianDayThu => 'বৃহঃ';

  @override
  String get guardianDayFri => 'শুক্র';

  @override
  String get guardianDaySat => 'শনি';

  @override
  String get guardianDaySun => 'রবি';

  @override
  String get guardianRequestsTitle => 'অতিরিক্ত সময়ের অনুরোধ';

  @override
  String get guardianRequestsEmpty => 'কোনো অনুরোধ অপেক্ষায় নেই।';

  @override
  String guardianRequestWants(String app) {
    return '$app আরও সময় চায়।';
  }

  @override
  String get guardianGrant15 => '১৫ মিনিট';

  @override
  String get guardianGrant60 => '১ ঘণ্টা';

  @override
  String get guardianGrantToday => 'আজকের বাকি সময়';

  @override
  String get guardianDeny => 'প্রত্যাখ্যান করুন';

  @override
  String get guardianRequestSent => 'অভিভাবকের কাছে আরও সময় চাওয়া হয়েছে।';

  @override
  String get guardianLogTitle => 'কার্যকলাপ লগ';

  @override
  String get guardianLogDescription =>
      'লক করা সেটিংস বদলানোর চেষ্টা ও অন্যান্য ঘটনা, নতুনগুলো আগে।';

  @override
  String get guardianLogEmpty => 'এখনও কিছু নেই।';

  @override
  String get guardianLogClear => 'লগ মুছুন';

  @override
  String get guardianLogWrongPin => 'ভুল PIN দেওয়া হয়েছে';

  @override
  String guardianLogBlocked(String what) {
    return 'পরিবর্তন আটকানো হয়েছে: $what';
  }

  @override
  String guardianLogClockBack(String amount) {
    return 'ঘড়ি $amount পিছিয়ে দেওয়া হয়েছিল';
  }

  @override
  String get guardianLogPolicyEdited =>
      'লক করা সেটিংস অ্যাপের বাইরে বদলানো হয়েছিল এবং পুনরুদ্ধার করা হয়েছে';

  @override
  String guardianLogGap(String amount) {
    return 'Scolect $amount ধরে চালু ছিল না';
  }

  @override
  String get guardianLogPinChanged => 'PIN পরিবর্তন করা হয়েছে';

  @override
  String get guardianLogEnabled => 'অভিভাবকীয় নিয়ন্ত্রণ চালু করা হয়েছে';

  @override
  String get guardianLogDisabled => 'অভিভাবকীয় নিয়ন্ত্রণ বন্ধ করা হয়েছে';

  @override
  String get guardianLogRecovered =>
      'পুনরুদ্ধার কোড দিয়ে PIN রিসেট করা হয়েছে';

  @override
  String guardianLogOverride(String what) {
    return 'অতিরিক্ত সময় দেওয়া হয়েছে: $what';
  }

  @override
  String get guardianClockTitle => 'ঘড়ি সংশোধন';

  @override
  String get guardianClockDescription =>
      'Scolect লক্ষ্য করেছে যে সিস্টেম ঘড়ি পিছিয়ে দেওয়া হয়েছে, তাই আগের জায়গা থেকেই হিসাব রাখছে। সত্যিই ভুল থাকা ঘড়ি ঠিক করার পরে রিসেট করুন।';

  @override
  String get guardianClockReset => 'রিসেট করুন';

  @override
  String get guardianSessionTitle => 'যতক্ষণ আনলক থাকবে';

  @override
  String get guardianSessionDescription =>
      'PIN দেওয়ার পরে সেটিংস কতক্ষণ আনলক থাকে।';

  @override
  String get guardianExitTitle => 'Scolect বন্ধ করবেন?';

  @override
  String get guardianExitDescription =>
      'অভিভাবকীয় নিয়ন্ত্রণ চালু আছে। বন্ধ করলে সীমা ও ব্লকিং থেমে যায়; চালিয়ে যেতে অভিভাবক PIN দিন।';

  @override
  String get guardianAssistantLocked =>
      'অভিভাবকীয় নিয়ন্ত্রণ চালু আছে, তাই সহকারীরা আপনার ব্যবহার পড়তে পারে কিন্তু কিছু বদলাতে পারে না।';

  @override
  String get guardianLogQuit => 'ট্রে মেনু থেকে Scolect বন্ধ করা হয়েছে';

  @override
  String guardianUnlockedRetry(int minutes) {
    return '$minutes মিনিটের জন্য আনলক করা হয়েছে। পরিবর্তনটি আবার করুন।';
  }

  @override
  String get guardianAskMoreTimeTitle => 'আরও সময় চান';

  @override
  String get guardianAskMoreTimeDescription =>
      'এইমাত্র ব্লক হওয়া অ্যাপের জন্য অনুরোধ পাঠায়। অভিভাবক PIN দিয়ে অতিরিক্ত সময় দিতে পারেন।';

  @override
  String get guardianAskMoreTimeAction => 'চান';

  @override
  String get guardianAskMoreTimeNone => 'সম্প্রতি কিছু ব্লক করা হয়নি।';

  @override
  String guardianLogClockRestored(String amount) {
    return 'ঘড়ি আবার ঠিক করা হয়েছে ($amount)';
  }

  @override
  String guardianLogBlockedSync(String what) {
    return 'একটি ব্রাউজার এক্সটেনশন সীমা শিথিল করার চেষ্টা করেছে: $what';
  }

  @override
  String get trayClickTitle => 'ক্লিক';

  @override
  String get trayClickDescription => 'ট্রে আইকনে বাঁ-ক্লিক করলে কী হবে।';

  @override
  String get trayClickQuickView => 'দ্রুত ভিউ দেখান';

  @override
  String get trayClickOpenApp => 'Scolect খুলুন';

  @override
  String get traySectionTitle => 'ট্রে আইকন';

  @override
  String get trayPopupTitle => 'দ্রুত ভিউ পপআপ';

  @override
  String get trayPopupDescription =>
      'আজকের সংক্ষিপ্ত সারাংশ, যা ট্রে আইকন থেকে খোলে।';

  @override
  String get trayDoubleClickTitle => 'ডাবল ক্লিক';

  @override
  String get trayDoubleClickDescription => 'দ্রুত দুবার বাঁ-ক্লিক করলে কী হবে।';

  @override
  String get trayActionMenu => 'মেনু দেখান';

  @override
  String get trayActionNone => 'কিছু করবেন না';

  @override
  String get trayOptions => 'বিকল্প';

  @override
  String get trayRightClickTitle => 'ডান ক্লিক';

  @override
  String get trayRightClickDescription =>
      'মেনু বা দ্রুত ভিউ যেকোনো একটি ক্লিকে থাকে, যাতে আপনি সবসময় বন্ধ করতে পারেন।';

  @override
  String get mcpToolGetTraySettings => 'ট্রে আইকন সেটিংস';

  @override
  String get mcpToolSetTraySettings => 'ট্রে আইকন সেটিংস পরিবর্তন';

  @override
  String mcpChangeTraySettings(String details) {
    return 'ট্রে আইকন সেটিংস পরিবর্তন করুন: $details';
  }

  @override
  String trayUpdateTo(String version) {
    return '$version এ আপডেট করুন';
  }

  @override
  String get mcpUxTitle =>
      'আপনার AI অ্যাপকে স্ক্রিন টাইম সম্পর্কে জিজ্ঞাসা করুন';

  @override
  String get mcpUxIntro =>
      'Claude, Codex বা Cursor-এর মতো অ্যাপ যুক্ত করুন, তারপর জিজ্ঞাসা করুন “এই সপ্তাহে আমি YouTube-এ কত সময় কাটিয়েছি?”';

  @override
  String get mcpUxEnableDescription =>
      'শুধু এই কম্পিউটারে আপনার সেট করা অ্যাপগুলোই যুক্ত হতে পারে। Scolect ইন্টারনেটে কিছু পাঠায় না, তবে যুক্ত অ্যাপ যা পড়ে তা তার AI কোম্পানির সাথে শেয়ার করতে পারে।';

  @override
  String get mcpUxOn => 'চালু আছে। AI অ্যাপ ব্যবহারের সময় Scolect খোলা রাখুন।';

  @override
  String get mcpUxOff => 'বন্ধ আছে। কোনো অ্যাপ কিছু পড়তে পারবে না।';

  @override
  String get mcpUxStartFailed =>
      'Scolect সংযোগ চালু করতে পারেনি। সম্ভবত অন্য কোনো প্রোগ্রাম বাধা দিচ্ছে।';

  @override
  String get mcpUxFix => 'ঠিক করুন';

  @override
  String get mcpUxConnectTitle => '১. আপনার AI অ্যাপ যুক্ত করুন';

  @override
  String get mcpUxConnectHint =>
      'আপনার অ্যাপ বেছে নিন। Scolect ধাপে ধাপে দেখাবে।';

  @override
  String get mcpUxOtherApp => 'অন্য অ্যাপ';

  @override
  String get mcpUxAppNameHint => 'অ্যাপের নাম, যেমন Cursor';

  @override
  String get mcpUxNotUsedYet => 'এখনও যুক্ত হয়নি';

  @override
  String get mcpUxSetup => 'সেটআপের ধাপ';

  @override
  String get mcpUxRemove => 'সরান';

  @override
  String get mcpUxSeeTitle => '২. সে কী দেখতে পারবে বেছে নিন';

  @override
  String get mcpUxAppsHint => 'কোন অ্যাপ কতক্ষণ ব্যবহার করেন।';

  @override
  String get mcpUxWebsitesHint => 'কোন ওয়েবসাইটে কতক্ষণ থাকেন।';

  @override
  String get mcpUxFocusHint => 'আপনার ফোকাস টাইমার সেশন।';

  @override
  String get mcpUxLimitsHint => 'আপনার ঠিক করা দৈনিক সীমা।';

  @override
  String get mcpUxMorePrivate =>
      'আরও ব্যক্তিগত তথ্য। আপনি চালু না করলে বন্ধ থাকে।';

  @override
  String get mcpUxChangeTitle => '৩. সে কি কিছু বদলাতে পারবে?';

  @override
  String get mcpUxViewOnly => 'না, শুধু দেখতে পারবে';

  @override
  String get mcpUxViewOnlyHint => 'প্রশ্নের উত্তর দেয়, কিন্তু কিছু বদলায় না।';

  @override
  String get mcpUxAskFirst => 'হ্যাঁ, তবে আগে আমাকে জিজ্ঞাসা করবে';

  @override
  String get mcpUxAskFirstHint =>
      'সীমা ঠিক করা, ক্যাটাগরি গোছানো বা ফোকাস টাইমার চালাতে পারে। আপনি Scolect-এ অনুমোদন দেন এবং বেশিরভাগ ফিরিয়ে নিতে পারেন।';

  @override
  String get mcpUxAdvanced => 'উন্নত সেটিংস';

  @override
  String get mcpUxAdvancedHint => 'সাধারণ ব্যবহারে এগুলো লাগে না।';

  @override
  String get mcpUxManual => 'ম্যানুয়াল সেটআপ';

  @override
  String mcpUxDialogTitle(String app) {
    return '$app যুক্ত করুন';
  }

  @override
  String get mcpUxDesktop1 => 'Scolect অ্যাড-অন সেভ করুন।';

  @override
  String get mcpUxSaveAddon => 'অ্যাড-অন সেভ করুন';

  @override
  String get mcpUxDesktop2 =>
      'সেভ করা ফাইলটি খুলুন। Claude Desktop ইনস্টল করতে বলবে।';

  @override
  String get mcpUxDesktop3 =>
      'Scolect টোকেন চাইলে আপনার অ্যাক্সেস কোড পেস্ট করুন।';

  @override
  String mcpUxDesktopPort(String port) {
    return 'পোর্টে $port লিখুন।';
  }

  @override
  String get mcpUxCopyCode => 'অ্যাক্সেস কোড কপি করুন';

  @override
  String get mcpUxTerm1 => 'সেটআপ কমান্ড কপি করুন।';

  @override
  String get mcpUxCopyCommand => 'কমান্ড কপি করুন';

  @override
  String get mcpUxTerm2 => 'টার্মিনাল খুলে পেস্ট করুন ও Enter চাপুন।';

  @override
  String get mcpUxCopyStep => 'সেটিংস কপি করুন।';

  @override
  String get mcpUxCopySettings => 'সেটিংস কপি করুন';

  @override
  String get mcpUxCodex2 =>
      'প্রথম অংশটি হোম ফোল্ডারের .codex/config.toml ফাইলে যোগ করুন। শেষ লাইনটি টার্মিনালে চালান।';

  @override
  String get mcpUxOther2 =>
      'আপনার অ্যাপে MCP সার্ভার সেটিংস খুলে সার্ভার যোগ করে পেস্ট করুন।';

  @override
  String mcpUxRestart(String app) {
    return '$app বন্ধ করে আবার খুলুন।';
  }

  @override
  String get mcpUxTry => 'তারপর জিজ্ঞাসা করুন: “আজ আমার স্ক্রিন টাইম কত?”';

  @override
  String get mcpUxPrivate => 'অ্যাক্সেস কোড পাসওয়ার্ডের মতো। শেয়ার করবেন না।';

  @override
  String get mcpUxShowDetails => 'কী কপি হয় দেখুন';

  @override
  String get mcpUxWaiting => 'আপনার অ্যাপ যুক্ত হওয়ার অপেক্ষা…';

  @override
  String get mcpUxSuccess =>
      'যুক্ত হয়েছে! Scolect আপনার অ্যাপের সাড়া পেয়েছে।';

  @override
  String get mcpUxNewCode => 'নতুন কোড তৈরি করুন';

  @override
  String get exportIncludePrivateTitle =>
      'ব্যক্তিগত অ্যাপ ও ওয়েবসাইট অন্তর্ভুক্ত করুন';

  @override
  String get exportIncludePrivateOffDescription =>
      'ব্যক্তিগত আইটেমগুলো তালিকা ও মোট হিসাব থেকে বাদ থাকে।';

  @override
  String get exportIncludePrivateWarning =>
      'ফাইলটি পাসওয়ার্ড দিয়ে সুরক্ষিত নয়। যে কেউ এটি খুললে আপনার ব্যক্তিগত আইটেম দেখতে পাবে।';

  @override
  String get exportIncludePrivateSetupHint =>
      'ব্যক্তিগত আইটেম অন্তর্ভুক্ত করতে সেটিংসে প্রাইভেট মোড পাসওয়ার্ড সেট করুন।';

  @override
  String get exportPrivateOnlyNote =>
      'আপনি ব্যক্তিগত আইটেম দেখছেন, তাই এই ফাইলে শুধু সেগুলোই থাকবে।';
}
