// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appWindowTitle => 'Scolect - स्क्रीन टाइम और ऐप उपयोग ट्रैक करें';

  @override
  String get appName => 'Scolect';

  @override
  String get appTitle => 'उत्पादक स्क्रीनटाइम';

  @override
  String get sidebarTitle => 'स्क्रीनटाइम';

  @override
  String get sidebarSubtitle => 'ओपन सोर्स';

  @override
  String get startupDataStoreWarningTitle =>
      'आपका उपयोग डेटा लोड नहीं किया जा सका';

  @override
  String startupDataStoreWarningBody(String path) {
    return 'Scolect अपना डेटा स्टोरेज नहीं खोल सका, इसलिए स्क्रीन टाइम रिकॉर्ड नहीं किया जा रहा है। विवरण $path में सहेजे गए।';
  }

  @override
  String get trayShowWindow => 'विंडो दिखाएं';

  @override
  String get trayStartFocusMode => 'फोकस मोड शुरू करें';

  @override
  String get trayStopFocusMode => 'फोकस मोड बंद करें';

  @override
  String get trayReports => 'रिपोर्ट';

  @override
  String get trayAlertsLimits => 'अलर्ट और सीमाएं';

  @override
  String get trayApplications => 'एप्लिकेशन';

  @override
  String get trayDisableNotifications => 'नोटिफिकेशन बंद करें';

  @override
  String get trayEnableNotifications => 'नोटिफिकेशन चालू करें';

  @override
  String get trayVersionPrefix => 'संस्करण: ';

  @override
  String trayVersion(String version) {
    return 'संस्करण: $version';
  }

  @override
  String get trayExit => 'बाहर निकलें';

  @override
  String get navOverview => 'अवलोकन';

  @override
  String get navApplications => 'एप्लिकेशन';

  @override
  String get navAlertsLimits => 'अलर्ट और सीमाएं';

  @override
  String get navReports => 'रिपोर्ट';

  @override
  String get navFocusMode => 'फोकस मोड';

  @override
  String get navBrowser => 'ब्राउज़र';

  @override
  String get navSettings => 'सेटिंग्स';

  @override
  String get navHelp => 'मदद';

  @override
  String get navPrivate => 'निजी';

  @override
  String get helpTitle => 'मदद';

  @override
  String get faqCategoryGeneral => 'सामान्य प्रश्न';

  @override
  String get faqCategoryApplications => 'एप्लिकेशन प्रबंधन';

  @override
  String get faqCategoryReports => 'उपयोग विश्लेषण और रिपोर्ट';

  @override
  String get faqCategoryAlerts => 'अलर्ट और सीमाएं';

  @override
  String get faqCategoryFocusMode => 'फोकस मोड और पोमोडोरो टाइमर';

  @override
  String get faqCategorySettings => 'सेटिंग्स और अनुकूलन';

  @override
  String get faqCategoryBrowser => 'ब्राउज़र एक्सटेंशन';

  @override
  String get faqCategoryTroubleshooting => 'समस्या निवारण';

  @override
  String get faqGeneralQ1 => 'यह ऐप स्क्रीन टाइम कैसे ट्रैक करता है?';

  @override
  String get faqGeneralA1 =>
      'ऐप आपके डिवाइस के उपयोग को रियल-टाइम में मॉनिटर करता है, विभिन्न एप्लिकेशन पर बिताए गए समय को ट्रैक करता है। यह आपकी डिजिटल आदतों के बारे में व्यापक जानकारी प्रदान करता है, जिसमें कुल स्क्रीन टाइम, उत्पादक समय और एप्लिकेशन-विशिष्ट उपयोग शामिल है।';

  @override
  String get faqGeneralQ2 => 'किसी ऐप को \'उत्पादक\' क्या बनाता है?';

  @override
  String get faqGeneralA2 =>
      'आप \'एप्लिकेशन\' सेक्शन में ऐप्स को मैन्युअल रूप से उत्पादक के रूप में चिह्नित कर सकते हैं। उत्पादक ऐप्स आपके उत्पादकता स्कोर में योगदान करते हैं, जो काम से संबंधित या लाभदायक एप्लिकेशन पर बिताए गए स्क्रीन टाइम का प्रतिशत गणना करता है।';

  @override
  String get faqGeneralQ3 => 'स्क्रीन टाइम ट्रैकिंग कितनी सटीक है?';

  @override
  String get faqGeneralA3 =>
      'ऐप आपके डिवाइस उपयोग का सटीक माप प्रदान करने के लिए सिस्टम-लेवल ट्रैकिंग का उपयोग करता है। यह न्यूनतम बैटरी प्रभाव के साथ प्रत्येक एप्लिकेशन के फोरग्राउंड समय को कैप्चर करता है।';

  @override
  String get faqGeneralQ4 =>
      'क्या मैं अपनी ऐप श्रेणीकरण को अनुकूलित कर सकता हूं?';

  @override
  String get faqGeneralA4 =>
      'बिल्कुल! आप कस्टम श्रेणियां बना सकते हैं, ऐप्स को विशिष्ट श्रेणियों में असाइन कर सकते हैं, और \'एप्लिकेशन\' सेक्शन में इन असाइनमेंट को आसानी से संशोधित कर सकते हैं। यह अधिक सार्थक उपयोग विश्लेषण बनाने में मदद करता है।';

  @override
  String get faqGeneralQ5 => 'मुझे इस ऐप से कौन सी जानकारी मिल सकती है?';

  @override
  String get faqGeneralA5 =>
      'ऐप व्यापक जानकारी प्रदान करता है जिसमें उत्पादकता स्कोर, दिन के समय के अनुसार उपयोग पैटर्न, विस्तृत एप्लिकेशन उपयोग, फोकस सेशन ट्रैकिंग, और आपकी डिजिटल आदतों को समझने और सुधारने में मदद करने के लिए ग्राफ और पाई चार्ट जैसे विजुअल एनालिटिक्स शामिल हैं।';

  @override
  String get faqGeneralQ6 =>
      'कौन-सी भाषाएं समर्थित हैं और मैं भाषा कैसे बदलूं?';

  @override
  String get faqGeneralA6 =>
      'भाषा सेटिंग्स के सामान्य अनुभाग में बदली जा सकती है — सभी उपलब्ध भाषाएं वहीं सूचीबद्ध हैं। अनुवाद अंग्रेज़ी से AI द्वारा बनाए गए हैं, इसलिए कुछ अनुवाद अपूर्ण हो सकते हैं। यदि आपको कोई त्रुटि दिखे, तो सेटिंग्स में बग रिपोर्ट करें बटन से उसकी सूचना दें या GitHub पर issue खोलें। अनुवाद में योगदान का स्वागत है!';

  @override
  String get faqAppsQ1 => 'मैं विशिष्ट ऐप्स को ट्रैकिंग से कैसे छिपाऊं?';

  @override
  String get faqAppsA1 =>
      '\'एप्लिकेशन\' सेक्शन में, आप ऐप्स की दृश्यता को टॉगल कर सकते हैं।';

  @override
  String get faqAppsQ2 => 'क्या मैं अपने एप्लिकेशन खोज और फिल्टर कर सकता हूं?';

  @override
  String get faqAppsA2 =>
      'हां, एप्लिकेशन सेक्शन में सर्च फंक्शनालिटी और फिल्टरिंग ऑप्शन शामिल हैं। आप श्रेणी, उत्पादकता स्थिति, ट्रैकिंग स्थिति और दृश्यता के आधार पर ऐप्स फिल्टर कर सकते हैं।';

  @override
  String get faqAppsQ3 => 'एप्लिकेशन के लिए कौन से एडिटिंग विकल्प उपलब्ध हैं?';

  @override
  String get faqAppsA3 =>
      'प्रत्येक एप्लिकेशन के लिए, आप एडिट कर सकते हैं: श्रेणी असाइनमेंट, उत्पादकता स्थिति, उपयोग ट्रैकिंग, रिपोर्ट में दृश्यता, और व्यक्तिगत दैनिक समय सीमा सेट करें।';

  @override
  String get faqAppsQ4 => 'एप्लिकेशन श्रेणियां कैसे निर्धारित होती हैं?';

  @override
  String get faqAppsA4 =>
      'प्रारंभिक श्रेणियां सिस्टम-सुझाई गई हैं, लेकिन आपके पास अपने वर्कफ्लो और प्राथमिकताओं के आधार पर कस्टम श्रेणियां बनाने, संशोधित करने और असाइन करने का पूर्ण नियंत्रण है।';

  @override
  String get faqAppsQ5 => 'कोई ऐप बहुत कम या शून्य समय क्यों दिखा रहा है?';

  @override
  String get faqAppsA5 =>
      'ट्रैकिंग उस क्षण से शुरू होती है जब ऐप पहली बार अग्रभूमि में पाया जाता है। यदि आपने अभी Scolect इंस्टॉल किया है, तो पिछला उपयोग डेटा उपलब्ध नहीं होता — केवल आगे का समय रिकॉर्ड होता है। बहुत कम समय का आमतौर पर मतलब होता है कि आप थोड़ी देर के लिए उस ऐप पर गए और फिर हट गए।';

  @override
  String get faqReportsQ1 => 'किस प्रकार की रिपोर्ट उपलब्ध हैं?';

  @override
  String get faqReportsA1 =>
      'रिपोर्ट में शामिल हैं: कुल स्क्रीन टाइम, उत्पादक समय, सबसे अधिक उपयोग किए गए ऐप्स, फोकस सेशन, दैनिक स्क्रीन टाइम ग्राफ, श्रेणी ब्रेकडाउन पाई चार्ट, विस्तृत एप्लिकेशन उपयोग, साप्ताहिक उपयोग ट्रेंड, और दिन के समय के अनुसार उपयोग पैटर्न विश्लेषण।';

  @override
  String get faqReportsQ2 => 'एप्लिकेशन उपयोग रिपोर्ट कितनी विस्तृत हैं?';

  @override
  String get faqReportsA2 =>
      'विस्तृत एप्लिकेशन उपयोग रिपोर्ट दिखाती हैं: ऐप नाम, श्रेणी, बिताया गया कुल समय, उत्पादकता स्थिति, और उपयोग सारांश, दैनिक सीमाएं, उपयोग ट्रेंड, और उत्पादकता मेट्रिक्स जैसी गहरी जानकारी के साथ \'एक्शन\' सेक्शन प्रदान करती हैं।';

  @override
  String get faqReportsQ3 =>
      'क्या मैं समय के साथ अपने उपयोग ट्रेंड का विश्लेषण कर सकता हूं?';

  @override
  String get faqReportsA3 =>
      'हां! ऐप सप्ताह-दर-सप्ताह तुलना प्रदान करता है, पिछले हफ्तों के उपयोग के ग्राफ, औसत दैनिक उपयोग, सबसे लंबे सेशन, और साप्ताहिक कुल दिखाता है ताकि आप अपनी डिजिटल आदतों को ट्रैक कर सकें।';

  @override
  String get faqReportsQ4 => '\'उपयोग पैटर्न\' विश्लेषण क्या है?';

  @override
  String get faqReportsA4 =>
      'उपयोग पैटर्न आपके स्क्रीन टाइम को सुबह, दोपहर, शाम और रात के खंडों में विभाजित करता है। यह आपको समझने में मदद करता है कि आप अपने डिवाइस पर कब सबसे अधिक सक्रिय हैं और सुधार के संभावित क्षेत्रों की पहचान करता है।';

  @override
  String get faqAlertsQ1 => 'स्क्रीन टाइम सीमाएं कितनी विस्तृत हैं?';

  @override
  String get faqAlertsA1 =>
      'आप समग्र दैनिक स्क्रीन टाइम सीमाएं और व्यक्तिगत ऐप सीमाएं सेट कर सकते हैं। सीमाएं घंटों और मिनटों में कॉन्फ़िगर की जा सकती हैं, आवश्यकतानुसार रीसेट या समायोजित करने के विकल्पों के साथ।';

  @override
  String get faqAlertsQ2 => 'कौन से नोटिफिकेशन विकल्प उपलब्ध हैं?';

  @override
  String get faqAlertsA2 =>
      'ऐप कई प्रकार के नोटिफिकेशन प्रदान करता है: स्क्रीन टाइम पार करने पर सिस्टम अलर्ट, अनुकूलन योग्य अंतराल (1, 5, 15, 30, या 60 मिनट) पर बार-बार अलर्ट, और फोकस मोड, स्क्रीन टाइम, और एप्लिकेशन-विशिष्ट नोटिफिकेशन के लिए टॉगल।';

  @override
  String get faqAlertsQ3 => 'क्या मैं सीमा अलर्ट को अनुकूलित कर सकता हूं?';

  @override
  String get faqAlertsA3 =>
      'हां, आप अलर्ट की आवृत्ति को अनुकूलित कर सकते हैं, विशिष्ट प्रकार के अलर्ट को सक्षम/अक्षम कर सकते हैं, और समग्र स्क्रीन टाइम और व्यक्तिगत एप्लिकेशन के लिए अलग-अलग सीमाएं सेट कर सकते हैं।';

  @override
  String get faqAlertsQ4 =>
      'क्या मैं अलग-अलग ऐप्स के लिए अलग-अलग सीमाएं सेट कर सकता हूं?';

  @override
  String get faqAlertsA4 =>
      'हां। एप्लिकेशन अनुभाग में किसी भी ऐप का संपादन पैनल खोलें और उसके लिए प्रतिदिन की अलग सीमा सेट करें। आप अलर्ट और सीमाएं अनुभाग से भी सीधे सीमाएं सेट कर सकते हैं। प्रत्येक ऐप की अपनी स्वतंत्र सीमा और रीसेट चक्र होता है।';

  @override
  String get faqFocusQ1 => 'किस प्रकार के फोकस मोड उपलब्ध हैं?';

  @override
  String get faqFocusA1 =>
      'उपलब्ध मोड में डीप वर्क (लंबे फोकस्ड सेशन), क्विक टास्क (काम के छोटे बर्स्ट), और रीडिंग मोड शामिल हैं। प्रत्येक मोड आपके काम और ब्रेक टाइम को प्रभावी ढंग से संरचित करने में मदद करता है।';

  @override
  String get faqFocusQ2 => 'पोमोडोरो टाइमर कितना लचीला है?';

  @override
  String get faqFocusA2 =>
      'टाइमर अत्यधिक अनुकूलन योग्य है। आप काम की अवधि, छोटे ब्रेक की लंबाई, और लंबे ब्रेक की अवधि समायोजित कर सकते हैं। अतिरिक्त विकल्पों में अगले सेशन के लिए ऑटो-स्टार्ट और नोटिफिकेशन सेटिंग्स शामिल हैं।';

  @override
  String get faqFocusQ3 => 'फोकस मोड हिस्ट्री क्या दिखाती है?';

  @override
  String get faqFocusA3 =>
      'फोकस मोड हिस्ट्री दैनिक फोकस सेशन को ट्रैक करती है, प्रति दिन सेशन की संख्या, ट्रेंड ग्राफ, औसत सेशन अवधि, कुल फोकस समय, और वर्क सेशन, शॉर्ट ब्रेक, और लॉन्ग ब्रेक को विभाजित करने वाला टाइम डिस्ट्रीब्यूशन पाई चार्ट दिखाती है।';

  @override
  String get faqFocusQ4 =>
      'क्या मैं अपने फोकस सेशन प्रोग्रेस को ट्रैक कर सकता हूं?';

  @override
  String get faqFocusA4 =>
      'ऐप में प्ले/पॉज़, रीलोड, और सेटिंग्स बटन के साथ एक सर्कुलर टाइमर UI है। आप सहज नियंत्रणों के साथ अपने फोकस सेशन को आसानी से ट्रैक और प्रबंधित कर सकते हैं।';

  @override
  String get faqSettingsQ1 => 'कौन से अनुकूलन विकल्प उपलब्ध हैं?';

  @override
  String get faqSettingsA1 =>
      'अनुकूलन में थीम चयन (सिस्टम, लाइट, डार्क), भाषा सेटिंग्स, स्टार्टअप व्यवहार, व्यापक नोटिफिकेशन नियंत्रण, और डेटा क्लियर करने या सेटिंग्स रीसेट करने जैसे डेटा प्रबंधन विकल्प शामिल हैं।';

  @override
  String get faqSettingsQ2 =>
      'मैं फीडबैक कैसे दूं या समस्याएं कैसे रिपोर्ट करूं?';

  @override
  String get faqSettingsA2 =>
      'सेटिंग्स सेक्शन के नीचे, आपको बग रिपोर्ट करने, फीडबैक सबमिट करने, या सपोर्ट से संपर्क करने के बटन मिलेंगे। ये आपको उचित सपोर्ट चैनलों पर रीडायरेक्ट करेंगे।';

  @override
  String get faqSettingsQ3 =>
      'जब मैं अपना डेटा क्लियर करता हूं तो क्या होता है?';

  @override
  String get faqSettingsA3 =>
      'डेटा क्लियर करने से आपके सभी उपयोग आंकड़े, फोकस सेशन हिस्ट्री, और कस्टम सेटिंग्स रीसेट हो जाएंगी। यह फ्रेश स्टार्ट या समस्या निवारण के लिए उपयोगी है।';

  @override
  String get faqSettingsQ4 => 'मैं बग कैसे रिपोर्ट करूं या फीडबैक कैसे भेजूं?';

  @override
  String get faqSettingsA4 =>
      'सेटिंग्स अनुभाग के सबसे नीचे स्क्रॉल करें — वहां आपको बग रिपोर्ट करें, प्रतिक्रिया सबमिट करें और सपोर्ट से संपर्क करें बटन मिलेंगे। ये संबंधित लिंक आपके ब्राउज़र में खोलते हैं। आप सीधे Scolect के GitHub रिपॉज़िटरी में भी issue खोल सकते हैं।';

  @override
  String get faqBrowserQ1 => 'ब्राउज़र एक्सटेंशन क्या ट्रैक करता है?';

  @override
  String get faqBrowserA1 =>
      'एक्सटेंशन आपके द्वारा देखी गई हर वेबसाइट का डोमेन और उस पर बिताया गया समय ट्रैक करता है, जिसमें प्रति डोमेन प्रति दिन विज़िट की संख्या भी शामिल है। सारा डेटा आपके ब्राउज़र के स्टोरेज में स्थानीय रूप से सहेजा जाता है — कुछ भी आपके डिवाइस से बाहर नहीं जाता।';

  @override
  String get faqBrowserQ2 =>
      'एक्सटेंशन के मोड (स्टैंडअलोन, केवल ट्रैकर, हाइब्रिड) क्या हैं?';

  @override
  String get faqBrowserA2 =>
      'स्टैंडअलोन मोड में एक्सटेंशन अपने डैशबोर्ड के साथ स्वतंत्र रूप से चलता है और डेस्कटॉप ऐप से जुड़ा नहीं होता। केवल ट्रैकर मोड आपके ब्राउज़र उपयोग का डेटा Scolect डेस्कटॉप ऐप को भेजता है ताकि वह नेटिव ऐप ट्रैकिंग के साथ मिल सके, लेकिन एक्सटेंशन डैशबोर्ड का उपयोग नहीं होता। हाइब्रिड मोड दोनों करता है — एक्सटेंशन का अपना डैशबोर्ड होता है और वह डेटा को डेस्कटॉप ऐप के साथ सिंक भी करता है।';

  @override
  String get faqBrowserQ3 => 'एक्सटेंशन डेस्कटॉप ऐप से कैसे जुड़ता है?';

  @override
  String get faqBrowserA3 =>
      'डेस्कटॉप ऐप पोर्ट 46000 पर एक स्थानीय HTTP सर्वर चलाता है (सेटिंग्स में बदला जा सकता है)। जब एक्सटेंशन केवल ट्रैकर या हाइब्रिड मोड में होता है, तो वह समय-समय पर आपका ब्राउज़िंग डेटा उस पते पर भेजता है। दोनों ऐप्स का एक ही मशीन पर चलना ज़रूरी है। यदि डेस्कटॉप ऐप खुला नहीं है, तो एक्सटेंशन स्थानीय रूप से ट्रैक करता रहता है और अगली बार कनेक्शन बनने पर सिंक करेगा।';

  @override
  String get faqBrowserQ4 => 'कोई वेबसाइट ब्लॉक क्यों हो रही है?';

  @override
  String get faqBrowserA4 =>
      'कोई साइट तब ब्लॉक होती है जब वह अपनी दैनिक समय सीमा तक पहुंच जाती है और उस सीमा के लिए ब्लॉकिंग चालू होती है। आपको एक ब्लॉक पेज दिखेगा जिसमें आधी रात तक का काउंटडाउन होगा, जब सीमा रीसेट होती है। तुरंत अनब्लॉक करने के लिए डेस्कटॉप ऐप में अलर्ट और सीमाएं पर जाएं और उस साइट की सीमा बढ़ाएं या हटाएं, या ब्लॉकिंग बंद करें।';

  @override
  String get faqBrowserQ5 =>
      'क्या एक्सटेंशन इन्कॉग्निटो / प्राइवेट मोड में ट्रैक करता है?';

  @override
  String get faqBrowserA5 =>
      'नहीं। डिफ़ॉल्ट रूप से Chrome एक्सटेंशन के पास इन्कॉग्निटो टैब की पहुंच नहीं होती। यदि आप Chrome की एक्सटेंशन सेटिंग्स में एक्सटेंशन को इन्कॉग्निटो की पहुंच स्पष्ट रूप से देते हैं, तो वह उन टैब को भी ट्रैक करेगा — लेकिन आपकी गोपनीयता का सम्मान करने के लिए यह डिफ़ॉल्ट रूप से बंद रहता है।';

  @override
  String get faqBrowserQ6 =>
      'मैं अपनी वेबसाइट उपयोग का डेटा कहां देख सकता हूं?';

  @override
  String get faqBrowserA6 =>
      'ब्राउज़र टूलबार में Scolect आइकन पर क्लिक करके डैशबोर्ड खोलें चुनकर, या एक्सटेंशन के इंडेक्स पेज पर जाकर एक्सटेंशन डैशबोर्ड खोलें। वेबसाइटें टैब सभी ट्रैक किए गए डोमेन को बिताए गए समय, विज़िट की संख्या और प्रत्येक साइट के 7-दिन के इतिहास चार्ट के साथ दिखाता है। आप इस डेटा को Excel में भी एक्सपोर्ट कर सकते हैं।';

  @override
  String get faqTroubleQ1 => 'डेटा नहीं दिख रहा, hive नहीं खुल रहा एरर';

  @override
  String get faqTroubleA1 =>
      'यह समस्या ज्ञात है, अस्थायी समाधान है सेटिंग्स के माध्यम से डेटा क्लियर करना और अगर यह काम नहीं करता है तो Documents में जाएं और यदि वे मौजूद हैं तो निम्नलिखित फाइलें हटाएं - harman_screentime_app_usage_box.hive और harman_screentime_app_usage.lock, आपको ऐप को नवीनतम संस्करण में अपडेट करने का भी सुझाव दिया जाता है।';

  @override
  String get faqTroubleQ2 => 'ऐप हर स्टार्टअप पर खुलता है, क्या करें?';

  @override
  String get faqTroubleA2 =>
      'यह एक ज्ञात समस्या है जो Windows 10 पर होती है, अस्थायी समाधान है सेटिंग्स में Launch as Minimized को सक्षम करना ताकि यह Minimized के रूप में लॉन्च हो।';

  @override
  String get faqTroubleQ3 =>
      'ब्राउज़र एक्सटेंशन कोई वेबसाइट डेटा नहीं दिखा रहा है';

  @override
  String get faqTroubleA3 =>
      'सुनिश्चित करें कि एक्सटेंशन इंस्टॉल करने के बाद आपने कम से कम एक वेबसाइट देखी है — इंस्टॉल से पहले का कोई ऐतिहासिक डेटा नहीं होता। जांचें कि एक्सटेंशन के पास आवश्यक अनुमतियां हैं (समय ट्रैक करने के लिए उसे सभी URL तक पहुंच चाहिए)। यदि डैशबोर्ड खुला है लेकिन खाली है, तो डैशबोर्ड टैब को बंद करके दोबारा खोलकर देखें। समस्या बनी रहे तो एक्सटेंशन को हटाकर दोबारा इंस्टॉल करें।';

  @override
  String get faqTroubleQ4 => 'एक्सटेंशन और डेस्कटॉप ऐप सिंक नहीं हो रहे हैं';

  @override
  String get faqTroubleA4 =>
      'सुनिश्चित करें कि डेस्कटॉप ऐप चल रहा है और एक्सटेंशन मोड केवल ट्रैकर या हाइब्रिड पर सेट है (स्टैंडअलोन नहीं)। दोनों जगह पोर्ट नंबर जांचें — डेस्कटॉप ऐप की सेटिंग्स और एक्सटेंशन की सेटिंग्स में एक ही पोर्ट दिखना चाहिए (डिफ़ॉल्ट 46000)। फ़ायरवॉल या एंटीवायरस स्थानीय कनेक्शन को ब्लॉक कर सकते हैं; जांचने के लिए उन्हें अस्थायी रूप से बंद करके देखें। सिंक सक्रिय होने पर एक्सटेंशन एक कनेक्शन संकेतक दिखाएगा।';

  @override
  String get usageAnalytics => 'उपयोग विश्लेषण';

  @override
  String get last7Days => 'पिछले 7 दिन';

  @override
  String get lastMonth => 'पिछला महीना';

  @override
  String get last3Months => 'पिछले 3 महीने';

  @override
  String get lifetime => 'लाइफटाइम';

  @override
  String get custom => 'कस्टम';

  @override
  String get loadingAnalyticsData => 'विश्लेषण डेटा लोड हो रहा है...';

  @override
  String get tryAgain => 'पुनः प्रयास करें';

  @override
  String get failedToInitialize =>
      'विश्लेषण प्रारंभ करने में विफल। कृपया एप्लिकेशन को पुनरारंभ करें।';

  @override
  String unexpectedError(String error) {
    return 'एक अप्रत्याशित त्रुटि हुई: $error। कृपया बाद में पुनः प्रयास करें।';
  }

  @override
  String errorLoadingAnalytics(String error) {
    return 'विश्लेषण डेटा लोड करने में त्रुटि: $error। कृपया अपना कनेक्शन जांचें और पुनः प्रयास करें।';
  }

  @override
  String get customDialogTitle => 'कस्टम';

  @override
  String get dateRange => 'तारीख सीमा:';

  @override
  String get specificDate => 'विशिष्ट तिथि';

  @override
  String get startDate => 'प्रारंभ तिथि: ';

  @override
  String get endDate => 'समाप्ति तिथि: ';

  @override
  String get date => 'तारीख';

  @override
  String get cancel => 'रद्द करें';

  @override
  String get apply => 'लागू करें';

  @override
  String get ok => 'ठीक है';

  @override
  String get invalidDateRange => 'अमान्य तिथि सीमा';

  @override
  String get startDateBeforeEndDate =>
      'प्रारंभ तिथि समाप्ति तिथि से पहले या बराबर होनी चाहिए।';

  @override
  String get totalScreenTime => 'कुल स्क्रीन समय';

  @override
  String get productiveTime => 'उत्पादक समय';

  @override
  String get mostUsedApp => 'सबसे अधिक उपयोग किया गया ऐप';

  @override
  String get focusSessions => 'फोकस सत्र';

  @override
  String positiveComparison(String percent) {
    return '+$percent% पिछली अवधि की तुलना में';
  }

  @override
  String negativeComparison(String percent) {
    return '$percent% पिछली अवधि की तुलना में';
  }

  @override
  String iconLabel(String title) {
    return '$title आइकन';
  }

  @override
  String get dailyScreenTime => 'दैनिक स्क्रीन समय';

  @override
  String get categoryBreakdown => 'श्रेणी विवरण';

  @override
  String get noDataAvailable => 'कोई डेटा उपलब्ध नहीं';

  @override
  String sectionLabel(String title) {
    return '$title अनुभाग';
  }

  @override
  String get detailedApplicationUsage => 'विस्तृत एप्लिकेशन उपयोग';

  @override
  String get searchApplications => 'एप्लिकेशन खोजें';

  @override
  String get nameHeader => 'नाम';

  @override
  String get categoryHeader => 'श्रेणी';

  @override
  String get totalTimeHeader => 'कुल समय';

  @override
  String get productivityHeader => 'उत्पादकता';

  @override
  String get actionsHeader => 'क्रियाएं';

  @override
  String sortByOption(String option) {
    return 'क्रमबद्ध करें: $option';
  }

  @override
  String get sortByName => 'नाम';

  @override
  String get sortByCategory => 'श्रेणी';

  @override
  String get sortByUsage => 'उपयोग';

  @override
  String get productive => 'उत्पादक';

  @override
  String get nonProductive => 'गैर-उत्पादक';

  @override
  String get noApplicationsMatch =>
      'आपके खोज मानदंडों से कोई एप्लिकेशन मेल नहीं खाता';

  @override
  String get viewDetails => 'विवरण देखें';

  @override
  String get usageSummary => 'उपयोग सारांश';

  @override
  String get usageOverPastWeek => 'पिछले सप्ताह का उपयोग';

  @override
  String get usagePatternByTimeOfDay => 'दिन के समय के अनुसार उपयोग पैटर्न';

  @override
  String get patternAnalysis => 'पैटर्न विश्लेषण';

  @override
  String get today => 'आज';

  @override
  String get dailyLimit => 'दैनिक सीमा';

  @override
  String get noLimit => 'कोई सीमा नहीं';

  @override
  String get usageTrend => 'उपयोग ट्रेंड';

  @override
  String get productivity => 'उत्पादकता';

  @override
  String get increasing => 'बढ़ रहा है';

  @override
  String get decreasing => 'घट रहा है';

  @override
  String get stable => 'स्थिर';

  @override
  String get avgDailyUsage => 'औसत दैनिक उपयोग';

  @override
  String get longestSession => 'सबसे लंबा सत्र';

  @override
  String get weeklyTotal => 'साप्ताहिक कुल';

  @override
  String get noHistoricalData => 'कोई ऐतिहासिक डेटा उपलब्ध नहीं';

  @override
  String get morning => 'सुबह (6-12)';

  @override
  String get afternoon => 'दोपहर (12-5)';

  @override
  String get evening => 'शाम (5-9)';

  @override
  String get night => 'रात (9-6)';

  @override
  String get usageInsights => 'उपयोग अंतर्दृष्टि';

  @override
  String get limitStatus => 'सीमा स्थिति';

  @override
  String get close => 'बंद करें';

  @override
  String primaryUsageTime(String appName, String timeOfDay) {
    return 'आप मुख्य रूप से $appName का उपयोग $timeOfDay के दौरान करते हैं।';
  }

  @override
  String significantIncrease(String percentage) {
    return 'आपका उपयोग पिछली अवधि की तुलना में काफी बढ़ा है ($percentage%)।';
  }

  @override
  String get trendingUpward =>
      'आपका उपयोग पिछली अवधि की तुलना में ऊपर की ओर ट्रेंड कर रहा है।';

  @override
  String significantDecrease(String percentage) {
    return 'आपका उपयोग पिछली अवधि की तुलना में काफी घटा है ($percentage%)।';
  }

  @override
  String get trendingDownward =>
      'आपका उपयोग पिछली अवधि की तुलना में नीचे की ओर ट्रेंड कर रहा है।';

  @override
  String get consistentUsage =>
      'आपका उपयोग पिछली अवधि की तुलना में सुसंगत रहा है।';

  @override
  String get markedAsProductive =>
      'यह आपकी सेटिंग्स में एक उत्पादक ऐप के रूप में चिह्नित है।';

  @override
  String get markedAsNonProductive =>
      'यह आपकी सेटिंग्स में एक गैर-उत्पादक ऐप के रूप में चिह्नित है।';

  @override
  String mostActiveTime(String time) {
    return 'आपका सबसे सक्रिय समय लगभग $time है।';
  }

  @override
  String get noLimitSet =>
      'इस एप्लिकेशन के लिए कोई उपयोग सीमा सेट नहीं की गई है।';

  @override
  String get limitReached =>
      'आपने इस एप्लिकेशन के लिए अपनी दैनिक सीमा तक पहुंच गई है।';

  @override
  String aboutToReachLimit(String remainingTime) {
    return 'आप अपनी दैनिक सीमा तक पहुंचने वाले हैं, केवल $remainingTime शेष है।';
  }

  @override
  String percentOfLimitUsed(int percent, String remainingTime) {
    return 'आपने अपनी दैनिक सीमा का $percent% उपयोग किया है, $remainingTime शेष है।';
  }

  @override
  String remainingTime(String time) {
    return 'आपके पास अपनी दैनिक सीमा में से $time शेष है।';
  }

  @override
  String get todayChart => 'आज';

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
    return '$hoursघं $minutesमि';
  }

  @override
  String durationMinutesOnly(int minutes) {
    return '$minutesमि';
  }

  @override
  String get alertsLimitsTitle => 'अलर्ट और सीमाएं';

  @override
  String get notificationsSettings => 'नोटिफिकेशन सेटिंग्स';

  @override
  String get overallScreenTimeLimit => 'समग्र स्क्रीन टाइम सीमा';

  @override
  String get applicationLimits => 'एप्लिकेशन सीमाएं';

  @override
  String get popupAlerts => 'पॉप-अप अलर्ट';

  @override
  String get frequentAlerts => 'बार-बार अलर्ट';

  @override
  String get soundAlerts => 'ध्वनि अलर्ट';

  @override
  String get systemAlerts => 'सिस्टम अलर्ट';

  @override
  String get dailyTotalLimit => 'दैनिक कुल सीमा: ';

  @override
  String get hours => 'घंटे';

  @override
  String get minutes => 'मिनट';

  @override
  String get currentUsage => 'वर्तमान उपयोग: ';

  @override
  String get tableName => 'नाम';

  @override
  String get tableCategory => 'श्रेणी';

  @override
  String get tableDailyLimit => 'दैनिक सीमा';

  @override
  String get tableCurrentUsage => 'वर्तमान उपयोग';

  @override
  String get tableStatus => 'स्थिति';

  @override
  String get tableActions => 'क्रियाएं';

  @override
  String get addLimit => 'सीमा जोड़ें';

  @override
  String get noApplicationsToDisplay =>
      'प्रदर्शित करने के लिए कोई एप्लिकेशन नहीं';

  @override
  String get statusActive => 'सक्रिय';

  @override
  String get statusOff => 'बंद';

  @override
  String get durationNone => 'कोई नहीं';

  @override
  String get addApplicationLimit => 'एप्लिकेशन सीमा जोड़ें';

  @override
  String get selectApplication => 'एप्लिकेशन चुनें';

  @override
  String get selectApplicationPlaceholder => 'एक एप्लिकेशन चुनें';

  @override
  String get enableLimit => 'सीमा सक्षम करें: ';

  @override
  String editLimitTitle(String appName) {
    return 'सीमा संपादित करें: $appName';
  }

  @override
  String failedToLoadData(String error) {
    return 'डेटा लोड करने में विफल: $error';
  }

  @override
  String get resetSettingsTitle => 'सेटिंग्स रीसेट करें?';

  @override
  String get resetSettingsContent =>
      'यदि आप सेटिंग्स रीसेट करते हैं, तो आप इसे पुनर्प्राप्त नहीं कर पाएंगे। क्या आप इसे रीसेट करना चाहते हैं?';

  @override
  String get resetAll => 'सब रीसेट करें';

  @override
  String get refresh => 'रीफ्रेश करें';

  @override
  String get save => 'सहेजें';

  @override
  String get add => 'जोड़ें';

  @override
  String get error => 'त्रुटि';

  @override
  String get retry => 'पुनः प्रयास करें';

  @override
  String get applicationsTitle => 'एप्लिकेशन';

  @override
  String get searchApplication => 'एप्लिकेशन खोजें';

  @override
  String get tracking => 'ट्रैक किए गए';

  @override
  String get hiddenVisible => 'छिपा/दृश्यमान';

  @override
  String get selectCategory => 'एक श्रेणी चुनें';

  @override
  String get allCategories => 'सभी';

  @override
  String get tableScreenTime => 'स्क्रीन टाइम';

  @override
  String get tableTracking => 'ट्रैकिंग';

  @override
  String get tableHidden => 'छिपा';

  @override
  String get tableEdit => 'संपादित करें';

  @override
  String editAppTitle(String appName) {
    return '$appName संपादित करें';
  }

  @override
  String get categorySection => 'श्रेणी';

  @override
  String get customCategory => 'कस्टम';

  @override
  String get customCategoryPlaceholder => 'कस्टम श्रेणी नाम दर्ज करें';

  @override
  String get uncategorized => 'अवर्गीकृत';

  @override
  String get isProductive => 'उत्पादक है';

  @override
  String get trackUsage => 'उपयोग ट्रैक करें';

  @override
  String get visibleInReports => 'रिपोर्ट में दृश्यमान';

  @override
  String get timeLimitsSection => 'समय सीमाएं';

  @override
  String get enableDailyLimit => 'दैनिक सीमा सक्षम करें';

  @override
  String get setDailyTimeLimit => 'दैनिक समय सीमा सेट करें:';

  @override
  String get saveChanges => 'परिवर्तन सहेजें';

  @override
  String errorLoadingData(String error) {
    return 'अवलोकन डेटा लोड करने में त्रुटि: $error';
  }

  @override
  String get focusModeTitle => 'फोकस मोड';

  @override
  String get historySection => 'इतिहास';

  @override
  String get trendsSection => 'ट्रेंड';

  @override
  String get timeDistributionSection => 'समय वितरण';

  @override
  String get sessionHistorySection => 'सेशन इतिहास';

  @override
  String get workSession => 'कार्य सेशन';

  @override
  String get shortBreak => 'छोटा ब्रेक';

  @override
  String get longBreak => 'लंबा ब्रेक';

  @override
  String get dateHeader => 'तिथि';

  @override
  String get durationHeader => 'अवधि';

  @override
  String get monday => 'सोमवार';

  @override
  String get tuesday => 'मंगलवार';

  @override
  String get wednesday => 'बुधवार';

  @override
  String get thursday => 'गुरुवार';

  @override
  String get friday => 'शुक्रवार';

  @override
  String get saturday => 'शनिवार';

  @override
  String get sunday => 'रविवार';

  @override
  String get focusModeSettingsTitle => 'फोकस मोड सेटिंग्स';

  @override
  String get modeCustom => 'कस्टम';

  @override
  String get modeDeepWork => 'डीप वर्क (60 मिनट)';

  @override
  String get modeQuickTasks => 'क्विक टास्क (25 मिनट)';

  @override
  String get modeReading => 'रीडिंग (45 मिनट)';

  @override
  String workDurationLabel(int minutes) {
    return 'कार्य अवधि: $minutes मिनट';
  }

  @override
  String shortBreakLabel(int minutes) {
    return 'छोटा ब्रेक';
  }

  @override
  String longBreakLabel(int minutes) {
    return 'लंबा ब्रेक';
  }

  @override
  String get autoStartNextSession => 'अगला सेशन ऑटो-स्टार्ट करें';

  @override
  String get blockDistractions => 'फोकस मोड के दौरान विचलन को ब्लॉक करें';

  @override
  String get enableNotifications => 'नोटिफिकेशन सक्षम करें';

  @override
  String get saved => 'सहेजा गया';

  @override
  String errorLoadingFocusModeData(String error) {
    return 'फोकस मोड डेटा लोड करने में त्रुटि: $error';
  }

  @override
  String get overviewTitle => 'आज का अवलोकन';

  @override
  String get startFocusMode => 'फोकस मोड शुरू करें';

  @override
  String get loadingProductivityData => 'आपका उत्पादकता डेटा लोड हो रहा है...';

  @override
  String get noActivityDataAvailable =>
      'अभी तक कोई गतिविधि डेटा उपलब्ध नहीं है';

  @override
  String get startUsingApplications =>
      'स्क्रीन टाइम और उत्पादकता ट्रैक करने के लिए अपने एप्लिकेशन का उपयोग शुरू करें।';

  @override
  String get refreshData => 'डेटा रीफ्रेश करें';

  @override
  String get topApplications => 'शीर्ष एप्लिकेशन';

  @override
  String get noAppUsageDataAvailable =>
      'अभी तक कोई एप्लिकेशन उपयोग डेटा उपलब्ध नहीं है';

  @override
  String get noApplicationDataAvailable => 'कोई एप्लिकेशन डेटा उपलब्ध नहीं है';

  @override
  String get noCategoryDataAvailable => 'कोई श्रेणी डेटा उपलब्ध नहीं है';

  @override
  String get noApplicationLimitsSet =>
      'कोई एप्लिकेशन सीमाएं सेट नहीं की गई हैं';

  @override
  String get screenLabel => 'स्क्रीन';

  @override
  String get timeLabel => 'समय';

  @override
  String get productiveLabel => 'उत्पादक';

  @override
  String get scoreLabel => 'स्कोर';

  @override
  String get defaultNone => 'कोई नहीं';

  @override
  String get defaultTime => '0घं 0मि';

  @override
  String get defaultCount => '0';

  @override
  String get unknownApp => 'अज्ञात';

  @override
  String get settingsTitle => 'सेटिंग्स';

  @override
  String get generalSection => 'सामान्य';

  @override
  String get notificationsSection => 'नोटिफिकेशन';

  @override
  String get dataSection => 'डेटा';

  @override
  String get versionSection => 'संस्करण';

  @override
  String get languageTitle => 'भाषा';

  @override
  String get languageDescription => 'एप्लिकेशन की भाषा';

  @override
  String get startupBehaviourTitle => 'स्टार्टअप व्यवहार';

  @override
  String get startupBehaviourDescription => 'OS स्टार्टअप पर लॉन्च करें';

  @override
  String get launchMinimizedTitle => 'मिनिमाइज़ के रूप में लॉन्च करें';

  @override
  String get launchMinimizedDescription =>
      'एप्लिकेशन को सिस्टम ट्रे में शुरू करें (Windows 10 के लिए अनुशंसित)';

  @override
  String get browserExtensionTitle => 'ब्राउज़र एक्सटेंशन';

  @override
  String get browserExtensionDescription =>
      'Scolect ब्राउज़र एक्सटेंशन को वेबसाइट उपयोग डेटा कनेक्ट और सिंक करने की अनुमति दें';

  @override
  String get crashReportingTitle => 'क्रैश रिपोर्टिंग';

  @override
  String get crashReportingDescription =>
      'Scolect को बेहतर बनाने में मदद करने के लिए अनाम क्रैश रिपोर्ट भेजें। इसमें कोई व्यक्तिगत डेटा या उपयोग इतिहास शामिल नहीं है।';

  @override
  String get notificationsTitle => 'नोटिफिकेशन';

  @override
  String get notificationsAllDescription => 'एप्लिकेशन की सभी नोटिफिकेशन';

  @override
  String get focusModeNotificationsTitle => 'फोकस मोड';

  @override
  String get focusModeNotificationsDescription =>
      'फोकस मोड के लिए सभी नोटिफिकेशन';

  @override
  String get screenTimeNotificationsTitle => 'स्क्रीन टाइम';

  @override
  String get screenTimeNotificationsDescription =>
      'स्क्रीन टाइम प्रतिबंध के लिए सभी नोटिफिकेशन';

  @override
  String get appScreenTimeNotificationsTitle => 'एप्लिकेशन स्क्रीन टाइम';

  @override
  String get appScreenTimeNotificationsDescription =>
      'एप्लिकेशन स्क्रीन टाइम प्रतिबंध के लिए सभी नोटिफिकेशन';

  @override
  String get frequentAlertsTitle => 'बार-बार अलर्ट अंतराल';

  @override
  String get frequentAlertsDescription =>
      'बार-बार नोटिफिकेशन के लिए अंतराल सेट करें (मिनट)';

  @override
  String get clearDataTitle => 'डेटा साफ़ करें';

  @override
  String get clearDataDescription =>
      'सभी इतिहास और अन्य संबंधित डेटा साफ़ करें';

  @override
  String get resetSettingsTitle2 => 'सेटिंग्स रीसेट करें';

  @override
  String get resetSettingsDescription => 'सभी सेटिंग्स रीसेट करें';

  @override
  String get versionTitle => 'संस्करण';

  @override
  String get versionDescription => 'ऐप का वर्तमान संस्करण';

  @override
  String get contactButton => 'संपर्क';

  @override
  String get reportBugButton => 'बग रिपोर्ट करें';

  @override
  String get submitFeedbackButton => 'प्रतिक्रिया सबमिट करें';

  @override
  String get githubButton => 'Github';

  @override
  String get clearDataDialogTitle => 'डेटा साफ़ करें?';

  @override
  String get clearDataDialogContent =>
      'यह सभी इतिहास और संबंधित डेटा साफ़ कर देगा। आप इसे पुनर्प्राप्त नहीं कर पाएंगे। क्या आप आगे बढ़ना चाहते हैं?';

  @override
  String get clearDataButtonLabel => 'डेटा साफ़ करें';

  @override
  String get resetSettingsDialogTitle => 'सेटिंग्स रीसेट करें?';

  @override
  String get resetSettingsDialogContent =>
      'यह सभी सेटिंग्स को उनके डिफ़ॉल्ट मानों पर रीसेट कर देगा। क्या आप आगे बढ़ना चाहते हैं?';

  @override
  String get resetButtonLabel => 'रीसेट';

  @override
  String get cancelButton => 'रद्द करें';

  @override
  String couldNotLaunchUrl(String url) {
    return '$url लॉन्च नहीं किया जा सका';
  }

  @override
  String errorMessage(String message) {
    return 'त्रुटि: $message';
  }

  @override
  String get chart_focusTrends => 'फोकस ट्रेंड';

  @override
  String get chart_sessionCount => 'सेशन गिनती';

  @override
  String get chart_avgDuration => 'औसत अवधि';

  @override
  String get chart_totalFocus => 'कुल फोकस';

  @override
  String get chart_yAxis_sessions => 'सेशन';

  @override
  String get chart_yAxis_minutes => 'मिनट';

  @override
  String get chart_yAxis_value => 'मान';

  @override
  String get chart_monthOverMonthChange => 'महीने-दर-महीने परिवर्तन: ';

  @override
  String get chart_customRange => 'कस्टम रेंज';

  @override
  String get day_monday => 'सोमवार';

  @override
  String get day_mondayShort => 'सोम';

  @override
  String get day_mondayAbbr => 'सो';

  @override
  String get day_tuesday => 'मंगलवार';

  @override
  String get day_tuesdayShort => 'मंग';

  @override
  String get day_tuesdayAbbr => 'मं';

  @override
  String get day_wednesday => 'बुधवार';

  @override
  String get day_wednesdayShort => 'बुध';

  @override
  String get day_wednesdayAbbr => 'बु';

  @override
  String get day_thursday => 'गुरुवार';

  @override
  String get day_thursdayShort => 'गुरु';

  @override
  String get day_thursdayAbbr => 'गु';

  @override
  String get day_friday => 'शुक्रवार';

  @override
  String get day_fridayShort => 'शुक्र';

  @override
  String get day_fridayAbbr => 'शु';

  @override
  String get day_saturday => 'शनिवार';

  @override
  String get day_saturdayShort => 'शनि';

  @override
  String get day_saturdayAbbr => 'श';

  @override
  String get day_sunday => 'रविवार';

  @override
  String get day_sundayShort => 'रवि';

  @override
  String get day_sundayAbbr => 'र';

  @override
  String time_hours(int count) {
    return '$countघं';
  }

  @override
  String time_hoursMinutes(int hours, int minutes) {
    return '$hoursघं $minutesमि';
  }

  @override
  String time_minutesFormat(String count) {
    return '$count मिनट';
  }

  @override
  String tooltip_dateScreenTime(String date, int hours, int minutes) {
    return '$date: $hoursघं $minutesमि';
  }

  @override
  String tooltip_hoursFormat(String count) {
    return '$count घंटे';
  }

  @override
  String get month_january => 'जनवरी';

  @override
  String get month_januaryShort => 'जन';

  @override
  String get month_february => 'फरवरी';

  @override
  String get month_februaryShort => 'फर';

  @override
  String get month_march => 'मार्च';

  @override
  String get month_marchShort => 'मार्च';

  @override
  String get month_april => 'अप्रैल';

  @override
  String get month_aprilShort => 'अप्रै';

  @override
  String get month_may => 'मई';

  @override
  String get month_mayShort => 'मई';

  @override
  String get month_june => 'जून';

  @override
  String get month_juneShort => 'जून';

  @override
  String get month_july => 'जुलाई';

  @override
  String get month_julyShort => 'जुला';

  @override
  String get month_august => 'अगस्त';

  @override
  String get month_augustShort => 'अग';

  @override
  String get month_september => 'सितंबर';

  @override
  String get month_septemberShort => 'सित';

  @override
  String get month_october => 'अक्टूबर';

  @override
  String get month_octoberShort => 'अक्टू';

  @override
  String get month_november => 'नवंबर';

  @override
  String get month_novemberShort => 'नव';

  @override
  String get month_december => 'दिसंबर';

  @override
  String get month_decemberShort => 'दिस';

  @override
  String get categoryAll => 'सभी';

  @override
  String get categoryProductivity => 'उत्पादकता';

  @override
  String get categoryDevelopment => 'विकास';

  @override
  String get categorySocialMedia => 'सोशल मीडिया';

  @override
  String get categoryEntertainment => 'मनोरंजन';

  @override
  String get categoryGaming => 'गेमिंग';

  @override
  String get categoryCommunication => 'संचार';

  @override
  String get categoryWebBrowsing => 'वेब ब्राउज़िंग';

  @override
  String get categoryCreative => 'क्रिएटिव';

  @override
  String get categoryEducation => 'शिक्षा';

  @override
  String get categoryUtility => 'उपयोगिता';

  @override
  String get categoryUncategorized => 'अवर्गीकृत';

  @override
  String get categoryNews => 'समाचार';

  @override
  String get categoryShopping => 'खरीदारी';

  @override
  String get categoryFinance => 'वित्त';

  @override
  String get categoryHealthFitness => 'स्वास्थ्य और फिटनेस';

  @override
  String get categoryTravel => 'यात्रा';

  @override
  String get categoryMusic => 'संगीत';

  @override
  String get categorySports => 'खेल';

  @override
  String get categoryFoodDrink => 'खान-पान';

  @override
  String get categoryReference => 'संदर्भ';

  @override
  String get categorySearch => 'खोज';

  @override
  String get categorySecurity => 'सुरक्षा';

  @override
  String get categoryAITools => 'एआई टूल्स';

  @override
  String get categoryBusiness => 'व्यवसाय';

  @override
  String get categoryAdult => 'वयस्क';

  @override
  String get categoryDating => 'डेटिंग';

  @override
  String get categoryGambling => 'जुआ';

  @override
  String get categoryBlogsPublishing => 'ब्लॉग और प्रकाशन';

  @override
  String get categoryJobsCareers => 'नौकरी और करियर';

  @override
  String get categoryGovernment => 'सरकार';

  @override
  String get categoryBooksReading => 'पुस्तकें और पठन';

  @override
  String get categorySystem => 'सिस्टम';

  @override
  String get categoryLifestyle => 'जीवनशैली';

  @override
  String get categoryRealEstate => 'रियल एस्टेट';

  @override
  String get categoryPhotography => 'फ़ोटोग्राफ़ी';

  @override
  String get appMicrosoftWord => 'Microsoft Word';

  @override
  String get appExcel => 'Excel';

  @override
  String get appPowerPoint => 'PowerPoint';

  @override
  String get appGoogleDocs => 'Google Docs';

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
  String get appGoogleCalendar => 'Google Calendar';

  @override
  String get appAppleCalendar => 'Calendar';

  @override
  String get appVisualStudioCode => 'Visual Studio Code';

  @override
  String get appTerminal => 'Terminal';

  @override
  String get appCommandPrompt => 'Command Prompt';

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
  String get appCalculator => 'कैलकुलेटर';

  @override
  String get appNotes => 'नोट्स';

  @override
  String get appSystemPreferences => 'सिस्टम प्राथमिकताएं';

  @override
  String get appTaskManager => 'टास्क मैनेजर';

  @override
  String get appFileExplorer => 'फाइल एक्सप्लोरर';

  @override
  String get appDropbox => 'Dropbox';

  @override
  String get appGoogleDrive => 'Google Drive';

  @override
  String get loadingApplication => 'एप्लिकेशन लोड हो रहा है...';

  @override
  String get loadingData => 'डेटा लोड हो रहा है...';

  @override
  String get reportsError => 'त्रुटि';

  @override
  String get reportsRetry => 'पुनः प्रयास करें';

  @override
  String get backupRestoreSection => 'बैकअप और पुनर्स्थापना';

  @override
  String get backupRestoreTitle => 'बैकअप और पुनर्स्थापना';

  @override
  String get exportDataTitle => 'डेटा निर्यात करें';

  @override
  String get exportDataDescription => 'अपने सभी डेटा का बैकअप बनाएं';

  @override
  String get importDataTitle => 'डेटा आयात करें';

  @override
  String get importDataDescription => 'बैकअप फाइल से पुनर्स्थापित करें';

  @override
  String get exportButton => 'निर्यात';

  @override
  String get importButton => 'आयात';

  @override
  String get closeButton => 'बंद करें';

  @override
  String get noButton => 'नहीं';

  @override
  String get shareButton => 'शेयर करें';

  @override
  String get exportStarting => 'निर्यात शुरू हो रहा है...';

  @override
  String get exportSuccessful => 'निर्यात सफल';

  @override
  String get exportFailed => 'निर्यात विफल';

  @override
  String get exportComplete => 'निर्यात पूर्ण';

  @override
  String get shareFailed => 'फ़ाइल साझा करने में विफल';

  @override
  String get shareBackupQuestion => 'क्या आप बैकअप फाइल शेयर करना चाहेंगे?';

  @override
  String get importStarting => 'आयात शुरू हो रहा है...';

  @override
  String get importSuccessful => 'आयात सफल!';

  @override
  String get importFailed => 'आयात विफल';

  @override
  String get importOptionsTitle => 'आयात विकल्प';

  @override
  String get importOptionsQuestion => 'आप डेटा कैसे आयात करना चाहेंगे?';

  @override
  String get replaceModeTitle => 'प्रतिस्थापित करें';

  @override
  String get replaceModeDescription => 'सभी मौजूदा डेटा प्रतिस्थापित करें';

  @override
  String get mergeModeTitle => 'मर्ज करें';

  @override
  String get mergeModeDescription => 'मौजूदा डेटा के साथ जोड़ें';

  @override
  String get appendModeTitle => 'जोड़ें';

  @override
  String get appendModeDescription => 'केवल नए रिकॉर्ड जोड़ें';

  @override
  String get warningTitle => '⚠️ चेतावनी';

  @override
  String get replaceWarningMessage =>
      'यह आपके सभी मौजूदा डेटा को प्रतिस्थापित कर देगा। क्या आप वाकई जारी रखना चाहते हैं?';

  @override
  String get replaceAllButton => 'सभी प्रतिस्थापित करें';

  @override
  String get fileLabel => 'फाइल';

  @override
  String get sizeLabel => 'आकार';

  @override
  String get recordsLabel => 'रिकॉर्ड';

  @override
  String get usageRecordsLabel => 'उपयोग रिकॉर्ड';

  @override
  String get focusSessionsLabel => 'फोकस सेशन';

  @override
  String get appMetadataLabel => 'ऐप मेटाडेटा';

  @override
  String get updatedLabel => 'अपडेट किया गया';

  @override
  String get skippedLabel => 'छोड़ा गया';

  @override
  String get activityTrackingSection => 'गतिविधि ट्रैकिंग';

  @override
  String get idleDetectionTitle => 'निष्क्रिय पहचान';

  @override
  String get idleDetectionDescription => 'निष्क्रिय होने पर ट्रैकिंग बंद करें';

  @override
  String get keepActiveDuringMediaTitle =>
      'मीडिया प्लेबैक के दौरान सक्रिय रखें';

  @override
  String get keepActiveDuringMediaDescription =>
      'वीडियो या ऑडियो चलते समय निष्क्रियता रोक को अनदेखा करें (जैसे YouTube, Netflix)';

  @override
  String get pauseOnWindowBlurTitle => 'विंडो फोकस हटने पर रोकें';

  @override
  String get pauseOnWindowBlurDescription =>
      'ब्राउज़र विंडो का फोकस हटने पर ट्रैकिंग रोकें';

  @override
  String get ignoreWindowBlurOnMediaTitle =>
      'मीडिया के दौरान विंडो फोकस हटना अनदेखा करें';

  @override
  String get ignoreWindowBlurOnMediaDescription =>
      'वीडियो या ऑडियो चलते समय स्क्रीन बदलते भी ट्रैकिंग सक्रिय रखें';

  @override
  String get pauseOnTabUnfocusTitle => 'टैब बदलने या अनफोकस होने पर रोकें';

  @override
  String get pauseOnTabUnfocusDescription =>
      'टैब के निष्क्रिय या बैकग्राउंड में होने पर ट्रैकिंग रोकें';

  @override
  String get idleTimeoutTitle => 'निष्क्रिय समय सीमा';

  @override
  String idleTimeoutDescription(String timeout) {
    return 'निष्क्रिय मानने से पहले का समय ($timeout)';
  }

  @override
  String get advancedWarning =>
      'उन्नत सुविधाएं संसाधन उपयोग बढ़ा सकती हैं। केवल आवश्यकता होने पर सक्षम करें।';

  @override
  String get monitorAudioTitle => 'सिस्टम ऑडियो मॉनिटर करें';

  @override
  String get monitorAudioDescription => 'ऑडियो प्लेबैक से गतिविधि का पता लगाएं';

  @override
  String get audioSensitivityTitle => 'ऑडियो संवेदनशीलता';

  @override
  String audioSensitivityDescription(String value) {
    return 'पता लगाने की सीमा ($value)';
  }

  @override
  String get monitorControllersTitle => 'गेम कंट्रोलर मॉनिटर करें';

  @override
  String get monitorControllersDescription =>
      'Xbox/XInput कंट्रोलर का पता लगाएं';

  @override
  String get monitorHIDTitle => 'HID उपकरण मॉनिटर करें';

  @override
  String get monitorHIDDescription =>
      'व्हील, टैबलेट, कस्टम उपकरणों का पता लगाएं';

  @override
  String get setIdleTimeoutTitle => 'निष्क्रिय समय सीमा सेट करें';

  @override
  String get idleTimeoutDialogDescription =>
      'आपको निष्क्रिय मानने से पहले कितनी देर प्रतीक्षा करनी है चुनें:';

  @override
  String get seconds30 => '30 सेकंड';

  @override
  String get minute1 => '1 मिनट';

  @override
  String get minutes2 => '2 मिनट';

  @override
  String get minutes5 => '5 मिनट';

  @override
  String get minutes10 => '10 मिनट';

  @override
  String get customOption => 'कस्टम';

  @override
  String get customDurationTitle => 'कस्टम अवधि';

  @override
  String get minutesLabel => 'मिनट';

  @override
  String get secondsLabel => 'सेकंड';

  @override
  String get minAbbreviation => 'मि';

  @override
  String get secAbbreviation => 'से';

  @override
  String totalLabel(String duration) {
    return 'कुल: $duration';
  }

  @override
  String minimumError(String value) {
    return 'न्यूनतम $value है';
  }

  @override
  String maximumError(String value) {
    return 'अधिकतम $value है';
  }

  @override
  String rangeInfo(String min, String max) {
    return 'सीमा: $min - $max';
  }

  @override
  String get saveButton => 'सहेजें';

  @override
  String timeFormatSeconds(int seconds) {
    return '$secondsसे';
  }

  @override
  String get timeFormatMinute => '1 मिनट';

  @override
  String timeFormatMinutes(int minutes) {
    return '$minutes मिनट';
  }

  @override
  String timeFormatMinutesSeconds(int minutes, int seconds) {
    return '$minutes मि $secondsसे';
  }

  @override
  String get themeLight => 'हल्का';

  @override
  String get themeDark => 'गहरा';

  @override
  String get themeSystem => 'सिस्टम';

  @override
  String get themeTitle => 'थीम';

  @override
  String get themeDescription => 'एप्लिकेशन की रंग थीम';

  @override
  String get voiceGenderTitle => 'आवाज़ का लिंग';

  @override
  String get voiceGenderDescription =>
      'टाइमर सूचनाओं के लिए आवाज़ का लिंग चुनें';

  @override
  String get voiceGenderMale => 'पुरुष';

  @override
  String get voiceGenderFemale => 'महिला';

  @override
  String get alertsLimitsSubtitle =>
      'अपने स्क्रीन टाइम की सीमा और सूचनाओं को प्रबंधित करें';

  @override
  String get applicationsSubtitle =>
      'अपने ट्रैक किए गए एप्लिकेशन प्रबंधित करें';

  @override
  String applicationCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count एप्लिकेशन',
      one: '1 एप्लिकेशन',
    );
    return '$_temp0';
  }

  @override
  String get noApplicationsFound => 'कोई एप्लिकेशन नहीं मिला';

  @override
  String get tryAdjustingFilters => 'अपने फ़िल्टर समायोजित करने का प्रयास करें';

  @override
  String get configureAppSettings => 'एप्लिकेशन सेटिंग्स कॉन्फ़िगर करें';

  @override
  String get behaviorSection => 'व्यवहार';

  @override
  String helpSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '7 श्रेणियों में $count प्रश्न',
      one: '7 श्रेणियों में 1 प्रश्न',
    );
    return '$_temp0';
  }

  @override
  String get searchForHelp => 'सहायता खोजें...';

  @override
  String get quickNavGeneral => 'सामान्य';

  @override
  String get quickNavApps => 'ऐप्स';

  @override
  String get quickNavReports => 'रिपोर्ट';

  @override
  String get quickNavFocus => 'फोकस';

  @override
  String get noResultsFound => 'कोई परिणाम नहीं मिला';

  @override
  String get tryDifferentKeywords =>
      'विभिन्न कीवर्ड के साथ खोजने का प्रयास करें';

  @override
  String get clearSearch => 'खोज साफ़ करें';

  @override
  String get greetingMorning => 'सुप्रभात! यह आपकी गतिविधि का सारांश है।';

  @override
  String get greetingAfternoon => 'शुभ दोपहर! यह आपकी गतिविधि का सारांश है।';

  @override
  String get greetingEvening => 'शुभ संध्या! यह आपकी गतिविधि का सारांश है।';

  @override
  String get screenTimeProgress => 'स्क्रीन\nटाइम';

  @override
  String get productiveScoreProgress => 'उत्पादक\nस्कोर';

  @override
  String get focusModeSubtitle => 'केंद्रित रहें, उत्पादक बनें';

  @override
  String get thisWeek => 'इस सप्ताह';

  @override
  String get sessions => 'सत्र';

  @override
  String get totalTime => 'कुल समय';

  @override
  String get avgLength => 'औसत अवधि';

  @override
  String get focusTime => 'फोकस समय';

  @override
  String get paused => 'रोका गया';

  @override
  String get shortBreakStatus => 'छोटा ब्रेक';

  @override
  String get longBreakStatus => 'लंबा ब्रेक';

  @override
  String get readyToFocus => 'फोकस के लिए तैयार';

  @override
  String get focus => 'फोकस';

  @override
  String get restartSession => 'सत्र पुनः प्रारंभ करें';

  @override
  String get skipToNext => 'अगले पर जाएं';

  @override
  String get settings => 'सेटिंग्स';

  @override
  String sessionsCompleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count सत्र पूर्ण',
      one: '1 सत्र पूर्ण',
    );
    return '$_temp0';
  }

  @override
  String get focusModePreset => 'फोकस मोड प्रीसेट';

  @override
  String get focusDuration => 'फोकस अवधि';

  @override
  String minutesFormat(int minutes) {
    return '$minutes मिनट';
  }

  @override
  String get shortBreakDuration => 'छोटा ब्रेक';

  @override
  String get longBreakDuration => 'लंबा ब्रेक';

  @override
  String get enableSounds => 'ध्वनि सक्षम करें';

  @override
  String get focus_mode_this_week => 'इस सप्ताह';

  @override
  String get focus_mode_best_day => 'सर्वश्रेष्ठ दिन';

  @override
  String focus_mode_sessions_count(int count) {
    return '$count सत्र';
  }

  @override
  String get focus_mode_no_data_yet => 'अभी तक कोई डेटा नहीं';

  @override
  String get chart_current => 'वर्तमान';

  @override
  String get chart_previous => 'पिछला';

  @override
  String get permission_error => 'अनुमति त्रुटि';

  @override
  String get notification_permission_denied => 'सूचना अनुमति अस्वीकृत';

  @override
  String get notification_permission_denied_message =>
      'ScreenTime को आपको अलर्ट और रिमाइंडर भेजने के लिए सूचना अनुमति की आवश्यकता है।\n\nक्या आप सूचनाओं को सक्षम करने के लिए सिस्टम सेटिंग्स खोलना चाहेंगे?';

  @override
  String get notification_permission_denied_hint =>
      'ScreenTime के लिए सूचनाओं को सक्षम करने के लिए सिस्टम सेटिंग्स खोलें।';

  @override
  String get notification_permission_required => 'सूचना अनुमति आवश्यक';

  @override
  String get notification_permission_required_message =>
      'ScreenTime को आपको सूचनाएं भेजने के लिए अनुमति की आवश्यकता है।';

  @override
  String get open_settings => 'सेटिंग्स खोलें';

  @override
  String get allow_notifications => 'सूचनाओं की अनुमति दें';

  @override
  String get permission_allowed => 'अनुमत';

  @override
  String get permission_denied => 'अस्वीकृत';

  @override
  String get permission_not_set => 'सेट नहीं';

  @override
  String get on => 'चालू';

  @override
  String get off => 'बंद';

  @override
  String get enable_notification_permission_hint =>
      'अलर्ट प्राप्त करने के लिए सूचना अनुमति सक्षम करें';

  @override
  String minutes_format(int minutes) {
    return '$minutes मिनट';
  }

  @override
  String get chart_average => 'औसत';

  @override
  String get chart_peak => 'चरम';

  @override
  String get chart_lowest => 'सबसे कम';

  @override
  String get active => 'सक्रिय';

  @override
  String get disabled => 'अक्षम';

  @override
  String get advanced_options => 'उन्नत विकल्प';

  @override
  String get sync_ready => 'सिंक तैयार';

  @override
  String get success => 'सफलता';

  @override
  String get destructive_badge => 'विनाशकारी';

  @override
  String get recommended_badge => 'अनुशंसित';

  @override
  String get safe_badge => 'सुरक्षित';

  @override
  String get overview => 'अवलोकन';

  @override
  String get patterns => 'पैटर्न';

  @override
  String get apps => 'ऐप्स';

  @override
  String get sortAscending => 'आरोही क्रम में क्रमबद्ध करें';

  @override
  String get sortDescending => 'अवरोही क्रम में क्रमबद्ध करें';

  @override
  String applicationsShowing(int count) {
    return '$count एप्लिकेशन दिखाई जा रही हैं';
  }

  @override
  String valueLabel(String value) {
    return 'मान: $value';
  }

  @override
  String appsCount(int count) {
    return '$count ऐप्स';
  }

  @override
  String categoriesCount(int count) {
    return '$count श्रेणियाँ';
  }

  @override
  String get systemNotificationsDisabled =>
      'सिस्टम सूचनाएं अक्षम हैं। फोकस अलर्ट के लिए उन्हें सिस्टम सेटिंग्स में सक्षम करें।';

  @override
  String get openSystemSettings => 'सिस्टम सेटिंग्स खोलें';

  @override
  String get appNotificationsDisabled =>
      'ऐप सेटिंग्स में सूचनाएं अक्षम हैं। फोकस अलर्ट प्राप्त करने के लिए उन्हें सक्षम करें।';

  @override
  String get goToSettings => 'सेटिंग्स पर जाएं';

  @override
  String get focusModeNotificationsDisabled =>
      'फोकस मोड सूचनाएं अक्षम हैं। सत्र अलर्ट प्राप्त करने के लिए उन्हें सक्षम करें।';

  @override
  String get notificationsDisabled => 'सूचनाएं अक्षम';

  @override
  String get dontShowAgain => 'फिर से न दिखाएं';

  @override
  String get systemSettingsRequired => 'सिस्टम सेटिंग्स आवश्यक';

  @override
  String get notificationsDisabledSystemLevel =>
      'सिस्टम स्तर पर सूचनाएं अक्षम हैं। सक्षम करने के लिए:';

  @override
  String get step1OpenSystemSettings =>
      '1. सिस्टम सेटिंग्स खोलें (सिस्टम प्रेफरेंस)';

  @override
  String get step2GoToNotifications => '2. सूचनाओं पर जाएं';

  @override
  String get step3FindApp => '3. Scolect ढूंढें और चुनें';

  @override
  String get step4EnableNotifications =>
      '4. \"सूचनाओं की अनुमति दें\" सक्षम करें';

  @override
  String get returnToAppMessage => 'फिर इस ऐप पर लौटें और सूचनाएं काम करेंगी।';

  @override
  String get gotIt => 'समझ गया';

  @override
  String get noSessionsYet => 'अभी तक कोई सत्र नहीं';

  @override
  String applicationsTracked(int count) {
    return '$count एप्लिकेशन ट्रैक किए गए';
  }

  @override
  String get applicationHeader => 'एप्लिकेशन';

  @override
  String get currentUsageHeader => 'वर्तमान उपयोग';

  @override
  String get dailyLimitHeader => 'दैनिक सीमा';

  @override
  String get edit => 'संपादित करें';

  @override
  String get showPopupNotifications => 'पॉपअप सूचनाएं दिखाएं';

  @override
  String get moreFrequentReminders => 'अधिक बार अनुस्मारक';

  @override
  String get playSoundWithAlerts => 'अलर्ट के साथ ध्वनि बजाएं';

  @override
  String get systemTrayNotifications => 'सिस्टम ट्रे सूचनाएं';

  @override
  String screenTimeUsed(String current, String limit) {
    return '$current / $limit उपयोग किया गया';
  }

  @override
  String get todaysScreenTime => 'आज का स्क्रीन समय';

  @override
  String get activeLimits => 'सक्रिय सीमाएं';

  @override
  String get nearLimit => 'सीमा के पास';

  @override
  String get colorPickerSpectrum => 'स्पेक्ट्रम';

  @override
  String get colorPickerPresets => 'प्रीसेट';

  @override
  String get colorPickerSliders => 'स्लाइडर';

  @override
  String get colorPickerBasicColors => 'बुनियादी रंग';

  @override
  String get colorPickerExtendedPalette => 'विस्तारित पैलेट';

  @override
  String get colorPickerRed => 'लाल';

  @override
  String get colorPickerGreen => 'हरा';

  @override
  String get colorPickerBlue => 'नीला';

  @override
  String get colorPickerHue => 'रंगत';

  @override
  String get colorPickerSaturation => 'संतृप्ति';

  @override
  String get colorPickerBrightness => 'चमक';

  @override
  String get colorPickerHexColor => 'हेक्स रंग';

  @override
  String get colorPickerHexPlaceholder => 'RRGGBB';

  @override
  String get colorPickerRGB => 'RGB';

  @override
  String get select => 'चुनें';

  @override
  String get themeCustomization => 'थीम अनुकूलन';

  @override
  String get chooseThemePreset => 'थीम प्रीसेट चुनें';

  @override
  String get yourCustomThemes => 'आपकी कस्टम थीम';

  @override
  String get createCustomTheme => 'कस्टम थीम बनाएं';

  @override
  String get designOwnColorScheme => 'अपनी खुद की रंग योजना डिज़ाइन करें';

  @override
  String get newTheme => 'नई थीम';

  @override
  String get editCurrentTheme => 'वर्तमान थीम संपादित करें';

  @override
  String customizeColorsFor(String themeName) {
    return '$themeName के लिए रंग अनुकूलित करें';
  }

  @override
  String customThemeNumber(int number) {
    return 'कस्टम थीम $number';
  }

  @override
  String get deleteCustomTheme => 'कस्टम थीम हटाएं';

  @override
  String confirmDeleteTheme(String themeName) {
    return 'क्या आप वाकई \"$themeName\" को हटाना चाहते हैं?';
  }

  @override
  String get delete => 'हटाएं';

  @override
  String get customizeTheme => 'थीम अनुकूलित करें';

  @override
  String get preview => 'पूर्वावलोकन';

  @override
  String get themeName => 'थीम का नाम';

  @override
  String get brandColors => 'ब्रांड रंग';

  @override
  String get lightTheme => 'हल्की थीम';

  @override
  String get darkTheme => 'गहरी थीम';

  @override
  String get reset => 'रीसेट करें';

  @override
  String get saveTheme => 'थीम सहेजें';

  @override
  String get customTheme => 'कस्टम थीम';

  @override
  String get primaryColors => 'प्राथमिक रंग';

  @override
  String get primaryColorsDesc =>
      'पूरे ऐप में उपयोग किए जाने वाले मुख्य उच्चारण रंग';

  @override
  String get primaryAccent => 'प्राथमिक उच्चारण';

  @override
  String get primaryAccentDesc => 'मुख्य ब्रांड रंग, बटन, लिंक';

  @override
  String get secondaryAccent => 'द्वितीयक उच्चारण';

  @override
  String get secondaryAccentDesc => 'ग्रेडिएंट के लिए पूरक उच्चारण';

  @override
  String get semanticColors => 'अर्थ संबंधी रंग';

  @override
  String get semanticColorsDesc => 'अर्थ और स्थिति व्यक्त करने वाले रंग';

  @override
  String get successColor => 'सफलता का रंग';

  @override
  String get successColorDesc => 'सकारात्मक क्रियाएं, पुष्टिकरण';

  @override
  String get warningColor => 'चेतावनी का रंग';

  @override
  String get warningColorDesc => 'सावधानी, लंबित स्थिति';

  @override
  String get errorColor => 'त्रुटि का रंग';

  @override
  String get errorColorDesc => 'त्रुटियां, विनाशकारी क्रियाएं';

  @override
  String get backgroundColors => 'पृष्ठभूमि रंग';

  @override
  String get backgroundColorsLightDesc =>
      'हल्के मोड के लिए मुख्य पृष्ठभूमि सतह';

  @override
  String get backgroundColorsDarkDesc => 'गहरे मोड के लिए मुख्य पृष्ठभूमि सतह';

  @override
  String get background => 'पृष्ठभूमि';

  @override
  String get backgroundDesc => 'मुख्य ऐप पृष्ठभूमि';

  @override
  String get surface => 'सतह';

  @override
  String get surfaceDesc => 'कार्ड, डायलॉग, उभरी हुई सतहें';

  @override
  String get surfaceSecondary => 'द्वितीयक सतह';

  @override
  String get surfaceSecondaryDesc => 'द्वितीयक कार्ड, साइडबार';

  @override
  String get border => 'सीमा';

  @override
  String get borderDesc => 'विभाजक, कार्ड सीमाएं';

  @override
  String get textColors => 'पाठ रंग';

  @override
  String get textColorsLightDesc => 'हल्के मोड के लिए टाइपोग्राफी रंग';

  @override
  String get textColorsDarkDesc => 'गहरे मोड के लिए टाइपोग्राफी रंग';

  @override
  String get textPrimary => 'प्राथमिक पाठ';

  @override
  String get textPrimaryDesc => 'शीर्षक, महत्वपूर्ण पाठ';

  @override
  String get textSecondary => 'द्वितीयक पाठ';

  @override
  String get textSecondaryDesc => 'विवरण, कैप्शन';

  @override
  String previewMode(String mode) {
    return 'पूर्वावलोकन: $mode मोड';
  }

  @override
  String get dark => 'गहरा';

  @override
  String get light => 'हल्का';

  @override
  String get sampleCardTitle => 'नमूना कार्ड शीर्षक';

  @override
  String get sampleSecondaryText => 'यह नीचे दिखाई देने वाला द्वितीयक पाठ है।';

  @override
  String get primary => 'प्राथमिक';

  @override
  String get secondary => 'द्वितीयक';

  @override
  String get warning => 'चेतावनी';

  @override
  String get launchAtStartupTitle => 'स्टार्टअप पर लॉन्च करें';

  @override
  String get launchAtStartupDescription =>
      'जब आप अपने कंप्यूटर में लॉग इन करें तो स्वचालित रूप से Scolect प्रारंभ करें';

  @override
  String get inputMonitoringPermissionTitle =>
      'कीबोर्ड मॉनिटरिंग उपलब्ध नहीं है';

  @override
  String get inputMonitoringPermissionDescription =>
      'कीबोर्ड गतिविधि ट्रैक करने के लिए इनपुट मॉनिटरिंग अनुमति सक्षम करें। फिलहाल केवल माउस इनपुट मॉनिटर किया जा रहा है।';

  @override
  String get openSettings => 'सेटिंग्स खोलें';

  @override
  String get permissionGrantedTitle => 'अनुमति प्रदान की गई';

  @override
  String get permissionGrantedDescription =>
      'इनपुट मॉनिटरिंग लागू करने के लिए ऐप को पुनः प्रारंभ करना होगा।';

  @override
  String get continueButton => 'जारी रखें';

  @override
  String get restartRequiredTitle => 'पुनः प्रारंभ आवश्यक';

  @override
  String get restartRequiredDescription =>
      'कीबोर्ड मॉनिटरिंग सक्षम करने के लिए ऐप को पुनः प्रारंभ करना आवश्यक है। यह macOS द्वारा आवश्यक है।';

  @override
  String get restartNote => 'पुनः प्रारंभ के बाद ऐप स्वतः फिर से खुलेगा।';

  @override
  String get restartNow => 'अभी पुनः प्रारंभ करें';

  @override
  String get restartLater => 'बाद में पुनः प्रारंभ करें';

  @override
  String get restartFailedTitle => 'पुनः प्रारंभ विफल';

  @override
  String get restartFailedMessage =>
      'ऐप स्वतः पुनः प्रारंभ नहीं हो सका। कृपया बाहर निकलें (Cmd+Q) और मैन्युअल रूप से फिर से खोलें।';

  @override
  String get exportAnalyticsReport => 'एनालिटिक्स रिपोर्ट निर्यात करें';

  @override
  String get chooseExportFormat => 'निर्यात प्रारूप चुनें:';

  @override
  String get beautifulExcelReport => 'सुंदर एक्सेल रिपोर्ट';

  @override
  String get beautifulExcelReportDescription =>
      'चार्ट, इमोजी और अंतर्दृष्टि के साथ शानदार, रंगीन स्प्रेडशीट ✨';

  @override
  String get excelReportIncludes => 'एक्सेल रिपोर्ट में शामिल है:';

  @override
  String get summarySheetDescription =>
      '📊 सारांश शीट - प्रमुख मेट्रिक्स और रुझान';

  @override
  String get dailyBreakdownDescription => '📅 दैनिक विवरण - दृश्य उपयोग पैटर्न';

  @override
  String get appsSheetDescription => '📱 ऐप्स शीट - विस्तृत ऐप रैंकिंग';

  @override
  String get insightsDescription => '💡 अंतर्दृष्टि - स्मार्ट सिफारिशें';

  @override
  String get beautifulExcelExportSuccess =>
      'सुंदर एक्सेल रिपोर्ट सफलतापूर्वक निर्यात हुई! 🎉';

  @override
  String failedToExportReport(String error) {
    return 'रिपोर्ट निर्यात करने में विफल: $error';
  }

  @override
  String get exporting => 'निर्यात हो रहा है...';

  @override
  String get exportExcel => 'एक्सेल निर्यात करें';

  @override
  String get saveAnalyticsReport => 'एनालिटिक्स रिपोर्ट सहेजें';

  @override
  String analyticsReportFileName(String timestamp) {
    return 'एनालिटिक्स_रिपोर्ट_$timestamp.xlsx';
  }

  @override
  String get usageAnalyticsReportTitle => 'उपयोग विश्लेषण रिपोर्ट';

  @override
  String get generated => 'जेनरेट किया गया:';

  @override
  String get period => 'अवधि:';

  @override
  String dateRangeValue(String startDate, String endDate) {
    return '$startDate से $endDate';
  }

  @override
  String get keyMetrics => 'मुख्य मेट्रिक्स';

  @override
  String get metric => 'मेट्रिक';

  @override
  String get value => 'मूल्य';

  @override
  String get change => 'परिवर्तन';

  @override
  String get trend => 'रुझान';

  @override
  String get productivityRate => 'उत्पादकता दर';

  @override
  String get trendUp => 'ऊपर';

  @override
  String get trendDown => 'नीचे';

  @override
  String get trendExcellent => 'उत्कृष्ट';

  @override
  String get trendGood => 'अच्छा';

  @override
  String get trendNeedsImprovement => 'सुधार की आवश्यकता';

  @override
  String get trendActive => 'सक्रिय';

  @override
  String get trendNone => 'कोई नहीं';

  @override
  String get trendTop => 'शीर्ष';

  @override
  String get category => 'श्रेणी';

  @override
  String get percentage => 'प्रतिशत';

  @override
  String get visual => 'दृश्य';

  @override
  String get statistics => 'आंकड़े';

  @override
  String get averageDaily => 'दैनिक औसत';

  @override
  String get highestDay => 'सबसे अधिक दिन';

  @override
  String get lowestDay => 'सबसे कम दिन';

  @override
  String get day => 'दिन';

  @override
  String get applicationUsageDetails => 'एप्लिकेशन उपयोग विवरण';

  @override
  String get totalApps => 'कुल ऐप्स:';

  @override
  String get productiveApps => 'उत्पादक ऐप्स:';

  @override
  String get rank => 'रैंक';

  @override
  String get application => 'एप्लिकेशन';

  @override
  String get time => 'समय';

  @override
  String get percentOfTotal => 'कुल का %';

  @override
  String get type => 'प्रकार';

  @override
  String get usageLevel => 'उपयोग स्तर';

  @override
  String get leisure => 'मनोरंजन';

  @override
  String get usageLevelVeryHigh => 'बहुत अधिक ||||||||';

  @override
  String get usageLevelHigh => 'अधिक ||||||';

  @override
  String get usageLevelMedium => 'मध्यम ||||';

  @override
  String get usageLevelLow => 'कम ||';

  @override
  String get keyInsightsTitle => 'मुख्य अंतर्दृष्टि और सिफारिशें';

  @override
  String get personalizedRecommendations => 'व्यक्तिगत सिफारिशें';

  @override
  String insightHighDailyUsage(String hours) {
    return 'उच्च दैनिक उपयोग: आप प्रतिदिन औसतन $hours घंटे स्क्रीन उपयोग कर रहे हैं';
  }

  @override
  String insightLowDailyUsage(String hours) {
    return 'कम दैनिक उपयोग: आप प्रतिदिन औसतन $hours घंटे - बढ़िया संतुलन!';
  }

  @override
  String insightModerateUsage(String hours) {
    return 'मध्यम उपयोग: प्रतिदिन औसतन $hours घंटे स्क्रीन समय';
  }

  @override
  String insightExcellentProductivity(String percentage) {
    return 'उत्कृष्ट उत्पादकता: आपके स्क्रीन समय का $percentage% उत्पादक कार्य है!';
  }

  @override
  String insightGoodProductivity(String percentage) {
    return 'अच्छी उत्पादकता: आपके स्क्रीन समय का $percentage% उत्पादक है';
  }

  @override
  String insightLowProductivity(String percentage) {
    return 'कम उत्पादकता चेतावनी: केवल $percentage% स्क्रीन समय उत्पादक है';
  }

  @override
  String insightFocusSessions(int count, String avgPerDay) {
    return 'फोकस सत्र: $count सत्र पूरे किए (औसतन प्रतिदिन $avgPerDay)';
  }

  @override
  String insightGreatFocusHabit(int count) {
    return 'बढ़िया फोकस आदत: आपने $count पूर्ण सत्रों के साथ एक शानदार फोकस दिनचर्या बनाई है!';
  }

  @override
  String get insightNoFocusSessions =>
      'कोई फोकस सत्र नहीं: उत्पादकता बढ़ाने के लिए फोकस मोड का उपयोग करने पर विचार करें';

  @override
  String insightScreenTimeTrend(String direction, String percentage) {
    return 'स्क्रीन समय रुझान: पिछली अवधि की तुलना में आपका उपयोग $percentage% $direction';
  }

  @override
  String insightProductiveTimeTrend(String direction, String percentage) {
    return 'उत्पादक समय रुझान: पिछली अवधि की तुलना में आपका उत्पादक समय $percentage% $direction';
  }

  @override
  String get directionIncreased => 'बढ़ा';

  @override
  String get directionDecreased => 'घटा';

  @override
  String insightTopCategory(String category, String percentage) {
    return 'शीर्ष श्रेणी: $category आपके कुल समय का $percentage% है';
  }

  @override
  String insightMostUsedApp(
      String appName, String percentage, String duration) {
    return 'सबसे अधिक उपयोग किया गया ऐप: $appName आपके समय का $percentage% ($duration) है';
  }

  @override
  String insightUsageVaries(String highDay, String multiplier, String lowDay) {
    return 'उपयोग में महत्वपूर्ण अंतर: $highDay का उपयोग $lowDay से ${multiplier}x अधिक था';
  }

  @override
  String get insightNoInsights => 'कोई महत्वपूर्ण अंतर्दृष्टि उपलब्ध नहीं';

  @override
  String get recScheduleFocusSessions =>
      'उत्पादकता बढ़ाने के लिए पूरे दिन में अधिक फोकस सत्र शेड्यूल करने का प्रयास करें';

  @override
  String get recSetAppLimits => 'मनोरंजन ऐप्स पर सीमाएं लगाने पर विचार करें';

  @override
  String get recAimForFocusSessions =>
      'निरंतर आदत बनाने के लिए प्रतिदिन कम से कम 1-2 फोकस सत्र का लक्ष्य रखें';

  @override
  String get recTakeBreaks =>
      'आपका दैनिक स्क्रीन समय काफी अधिक है। 20-20-20 नियम का उपयोग करके नियमित ब्रेक लें';

  @override
  String get recSetDailyGoals =>
      'धीरे-धीरे उपयोग कम करने के लिए दैनिक स्क्रीन समय लक्ष्य निर्धारित करने पर विचार करें';

  @override
  String get recBalanceEntertainment =>
      'मनोरंजन ऐप्स आपके समय का बड़ा हिस्सा लेते हैं। अधिक उत्पादक गतिविधियों के साथ संतुलन बनाने पर विचार करें';

  @override
  String get recReviewUsagePatterns =>
      'आपका स्क्रीन समय काफी बढ़ गया है। अपने उपयोग पैटर्न की समीक्षा करें और सीमाएं निर्धारित करें';

  @override
  String get recScheduleFocusedWork =>
      'आपका उत्पादक समय कम हो गया है। अपने कैलेंडर में फोकस कार्य ब्लॉक शेड्यूल करने का प्रयास करें';

  @override
  String get recKeepUpGreatWork =>
      'बढ़िया काम जारी रखें! आपकी स्क्रीन समय आदतें स्वस्थ दिखती हैं';

  @override
  String get recContinueFocusSessions =>
      'उत्पादकता बनाए रखने के लिए फोकस सत्र का उपयोग जारी रखें';

  @override
  String get sheetSummary => 'सारांश';

  @override
  String get sheetDailyBreakdown => 'दैनिक विवरण';

  @override
  String get sheetApps => 'ऐप्स';

  @override
  String get sheetInsights => 'अंतर्दृष्टि';

  @override
  String get statusHeader => 'स्थिति';

  @override
  String workSessions(int count) {
    return '$count कार्य सत्र';
  }

  @override
  String get complete => 'पूर्ण';

  @override
  String get inProgress => 'प्रगति में';

  @override
  String get workTime => 'कार्य समय';

  @override
  String get breakTime => 'विराम समय';

  @override
  String get phasesCompleted => 'पूर्ण चरण';

  @override
  String hourMinuteFormat(String hours, String minutes) {
    return '$hours घंटा $minutes मिनट';
  }

  @override
  String hourOnlyFormat(String hours) {
    return '$hours घंटा';
  }

  @override
  String minuteFormat(String minutes) {
    return '$minutes मिनट';
  }

  @override
  String sessionsCount(int count) {
    return '$count सत्र';
  }

  @override
  String get workPhases => 'कार्य चरण';

  @override
  String get averageLength => 'औसत अवधि';

  @override
  String get mostProductive => 'सबसे उत्पादक';

  @override
  String get work => 'कार्य';

  @override
  String get breaks => 'विराम';

  @override
  String get none => 'कोई नहीं';

  @override
  String minuteShortFormat(String minutes) {
    return '$minutesमि';
  }

  @override
  String get importTheme => 'थीम आयात करें';

  @override
  String get exportTheme => 'थीम निर्यात करें';

  @override
  String get import => 'आयात करें';

  @override
  String get export => 'निर्यात करें';

  @override
  String get chooseExportMethod => 'अपनी थीम निर्यात करने का तरीका चुनें:';

  @override
  String get saveAsFile => 'फ़ाइल के रूप में सहेजें';

  @override
  String get saveThemeAsJSONFile =>
      'थीम को अपने डिवाइस पर JSON फ़ाइल के रूप में सहेजें';

  @override
  String get copyToClipboard => 'क्लिपबोर्ड पर कॉपी करें';

  @override
  String get copyThemeJSONToClipboard => 'थीम डेटा को क्लिपबोर्ड पर कॉपी करें';

  @override
  String get share => 'साझा करें';

  @override
  String get shareThemeViaSystemSheet =>
      'सिस्टम शेयर शीट का उपयोग करके थीम साझा करें';

  @override
  String get chooseImportMethod => 'थीम आयात करने का तरीका चुनें:';

  @override
  String get loadFromFile => 'फ़ाइल से लोड करें';

  @override
  String get selectJSONFileFromDevice => 'अपने डिवाइस से JSON थीम फ़ाइल चुनें';

  @override
  String get pasteFromClipboard => 'क्लिपबोर्ड से पेस्ट करें';

  @override
  String get importFromClipboardJSON => 'क्लिपबोर्ड JSON डेटा से थीम आयात करें';

  @override
  String get importFromFile => 'फ़ाइल से थीम आयात करें';

  @override
  String get clipboardImportTitle => 'क्लिपबोर्ड से आयात करें';

  @override
  String get clipboardImportDescription =>
      'नीचे थीम JSON डेटा पेस्ट करें या संपादित करें:';

  @override
  String get clipboardImportPlaceholder => 'यहां थीम JSON पेस्ट करें...';

  @override
  String clipboardImportErrorLoadFailed(String error) {
    return 'क्लिपबोर्ड लोड करने में विफल: $error';
  }

  @override
  String get clipboardImportErrorNotJsonObject =>
      'एक JSON ऑब्जेक्ट अपेक्षित था';

  @override
  String clipboardImportErrorMissingField(String field) {
    return 'आवश्यक फ़ील्ड गायब है: $field';
  }

  @override
  String get clipboardImportErrorInvalidJson => 'अमान्य JSON प्रारूप';

  @override
  String get clipboardImportValidData => 'मान्य थीम डेटा';

  @override
  String get themeCreatedSuccessfully => 'थीम सफलतापूर्वक बनाई गई!';

  @override
  String get themeUpdatedSuccessfully => 'थीम सफलतापूर्वक अपडेट की गई!';

  @override
  String get themeDeletedSuccessfully => 'थीम सफलतापूर्वक हटाई गई!';

  @override
  String get themeExportedSuccessfully => 'थीम सफलतापूर्वक निर्यात की गई!';

  @override
  String get themeCopiedToClipboard => 'थीम क्लिपबोर्ड पर कॉपी की गई!';

  @override
  String themeImportedSuccessfully(String themeName) {
    return 'थीम \"$themeName\" सफलतापूर्वक आयात की गई!';
  }

  @override
  String get noThemeDataFound => 'कोई थीम डेटा नहीं मिला';

  @override
  String get invalidThemeFormat =>
      'अमान्य थीम प्रारूप। कृपया JSON डेटा जांचें।';

  @override
  String get trackingModeTitle => 'ट्रैकिंग मोड';

  @override
  String get trackingModeDescription =>
      'चुनें कि ऐप उपयोग को कैसे ट्रैक किया जाए';

  @override
  String get trackingModePolling => 'मानक (कम संसाधन)';

  @override
  String get trackingModePrecise => 'सटीक (उच्च सटीकता)';

  @override
  String get trackingModePollingHint =>
      'हर मिनट जाँच करता है - कम संसाधन उपयोग';

  @override
  String get trackingModePreciseHint =>
      'रीयल-टाइम ट्रैकिंग - उच्च सटीकता, अधिक संसाधन';

  @override
  String get trackingModeChangeError =>
      'ट्रैकिंग मोड बदलने में विफल। कृपया पुनः प्रयास करें।';

  @override
  String get errorTitle => 'त्रुटि';

  @override
  String get monitorKeyboardTitle => 'कीबोर्ड की निगरानी करें';

  @override
  String get monitorKeyboardDescription =>
      'उपयोगकर्ता की उपस्थिति का पता लगाने के लिए कीबोर्ड गतिविधि ट्रैक करें';

  @override
  String get changelogWhatsNew => 'नया क्या है';

  @override
  String changelogReleasedOn(String date) {
    return '$date को जारी किया गया';
  }

  @override
  String get changelogNoContent =>
      'इस संस्करण के लिए कोई चेंजलॉग उपलब्ध नहीं है।';

  @override
  String get changelogUnableToLoad => 'चेंजलॉग लोड नहीं किया जा सका';

  @override
  String get changelogErrorDescription =>
      'इस संस्करण का चेंजलॉग प्राप्त नहीं किया जा सका। कृपया अपना इंटरनेट कनेक्शन जांचें या GitHub रिलीज़ पेज पर जाएं।';

  @override
  String get allTracking => 'सभी ऐप्स';

  @override
  String get notTracking => 'ट्रैक नहीं किए गए';

  @override
  String get allVisibility => 'सभी';

  @override
  String get visible => 'दृश्यमान';

  @override
  String get hidden => 'छिपे हुए';

  @override
  String get todaysLimitUsage => 'आज की सीमा उपयोग';

  @override
  String get thisWeekAtAGlance => 'इस सप्ताह की एक झलक';

  @override
  String get hourlyActivityHeatmap => 'प्रति घंटा गतिविधि हीटमैप';

  @override
  String get productivityScore => 'उत्पादकता स्कोर';

  @override
  String get streaks => 'लगातार दिन';

  @override
  String get weekOverWeek => 'सप्ताह दर सप्ताह';

  @override
  String get sameAsLastWeek => 'पिछले सप्ताह जैसा ही';

  @override
  String moreUsageThanLastWeek(String percent) {
    return 'पिछले सप्ताह से $percent% अधिक';
  }

  @override
  String lessUsageThanLastWeek(String percent) {
    return 'पिछले सप्ताह से $percent% कम';
  }

  @override
  String limitExceededBy(String duration) {
    return 'सीमा $duration से अधिक';
  }

  @override
  String timeRemaining(String duration) {
    return '$duration शेष';
  }

  @override
  String get totalSessions => 'कुल सत्र';

  @override
  String get avgSession => 'औसत सत्र';

  @override
  String get mostActive => 'सबसे सक्रिय';

  @override
  String get peakUsage => 'अधिकतम उपयोग';

  @override
  String get dailyAverage => 'दैनिक औसत';

  @override
  String get daysUsedInARow => 'लगातार उपयोग के दिन';

  @override
  String get daysSingular => 'दिन';

  @override
  String get daysPlural => 'दिन';

  @override
  String get daysOverLimitInARow => 'लगातार सीमा से अधिक दिन';

  @override
  String get withinLimitAllWeek => 'पूरे सप्ताह सीमा के भीतर';

  @override
  String get productivityScoreGreat => 'बढ़िया';

  @override
  String get productivityScoreModerate => 'मध्यम';

  @override
  String get productivityScoreNeedsAttention => 'ध्यान देने की आवश्यकता';

  @override
  String get productiveAppMotivation => 'उत्पादक ऐप — ऐसे ही जारी रखें';

  @override
  String get nonProductiveAppSuggestion => 'अनुत्पादक — कम करने पर विचार करें';

  @override
  String get legendUsage => 'उपयोग';

  @override
  String get legendAverage => 'औसत';

  @override
  String get legendLimit => 'सीमा';

  @override
  String get chartPeak => 'शीर्ष';

  @override
  String overLimitBy(String duration) {
    return '+$duration सीमा से अधिक';
  }

  @override
  String get noData => 'कोई डेटा नहीं';

  @override
  String get yesterday => 'कल';

  @override
  String get changelog => 'परिवर्तन लॉग';

  @override
  String get exportingLabel => 'निर्यात किया जा रहा है...';

  @override
  String get exportExcelLabel => 'Excel निर्यात करें';

  @override
  String get dailyResetTimeTitle => 'दैनिक रीसेट समय';

  @override
  String get dailyResetTimeDescription =>
      'वह समय निर्धारित करें जब आपका स्क्रीन टाइम काउंटर एक नए दिन के लिए रीसेट हो जाएगा।';

  @override
  String narrativeTodaySpent(String timeStr) {
    return 'आज आपने अपने कंप्यूटर पर $timeStr बिताए।';
  }

  @override
  String narrativeMostFocused(String start, String end) {
    return 'आपका सबसे अधिक ध्यान केंद्रित समय $start – $end था।';
  }

  @override
  String narrativeFocusSessions(
      int focusSessions, int focusSessionsCount, int fsMinutes) {
    String _temp0 = intl.Intl.pluralLogic(
      focusSessionsCount,
      locale: localeName,
      other: 'सत्र',
      one: 'सत्र',
    );
    return 'आपने कुल ${fsMinutes}m में $focusSessions फोकस $_temp0 पूरे किए।';
  }

  @override
  String narrativeCheckedAppShort(String topAppName, int topAppOpenCount) {
    return 'आपने $topAppName को $topAppOpenCount बार देखा लेकिन हर विज़िट को छोटा रखा।';
  }

  @override
  String narrativeCheckedAppLong(
      String topAppName, int topAppOpenCount, int topAppOpenCountPlural) {
    String _temp0 = intl.Intl.pluralLogic(
      topAppOpenCountPlural,
      locale: localeName,
      other: 'सत्रों',
      one: 'सत्र',
    );
    return 'आपका अधिकांश समय $topAppName पर केवल $topAppOpenCount $_temp0 में बीता।';
  }

  @override
  String get narrativeToneSolid => 'ठोस दिन।';

  @override
  String get narrativeToneDecent => 'सभ्य प्रगति।';

  @override
  String get narrativeToneLight => 'हल्का दिन — इसमें कुछ भी गलत नहीं है।';

  @override
  String get narrativeToneImprove => 'कल सुधार की गुंजाइश है।';

  @override
  String get habitDnaTitle => 'आपका हैबिट DNA';

  @override
  String habitDnaAnalyzed(int daysAnalyzed) {
    return '${daysAnalyzed}d विश्लेषण किया गया';
  }

  @override
  String get habitDnaChronotype => 'क्रोनोटाइप';

  @override
  String get habitDnaWorkStyle => 'कार्य शैली';

  @override
  String get habitDnaPeakFocus => 'पीक फोकस';

  @override
  String get habitDnaAvgSession => 'औसत सत्र';

  @override
  String get habitDnaBestDay => 'सबसे अच्छा दिन';

  @override
  String get habitDnaRoughDay => 'कठिन दिन';

  @override
  String habitDnaKryptonite(String appName) {
    return 'शीर्ष व्याकुलता: $appName';
  }

  @override
  String get chronotypeMorning => 'सुबह का व्यक्ति';

  @override
  String get chronotypeAfternoon => 'दोपहर का शिखर';

  @override
  String get chronotypeNight => 'रात का उल्लू';

  @override
  String get chronotypeMixed => 'मिश्रित';

  @override
  String get workStyleDeep => 'गहरा फोकस';

  @override
  String get workStyleSwitcher => 'टास्क स्विचर';

  @override
  String get workStyleBalanced => 'संतुलित';

  @override
  String timeFormatAm(int hour) {
    return '$hour AM';
  }

  @override
  String timeFormatPm(int hour) {
    return '$hour PM';
  }

  @override
  String get timeFormatMidnight => 'मध्यरात्रि';

  @override
  String get timeFormatNoon => 'दोपहर';

  @override
  String get weeklyStoryTitle => 'इस सप्ताह';

  @override
  String weeklyStoryWeekNumber(int weekNumber) {
    return 'सप्ताह $weekNumber';
  }

  @override
  String weeklyStoryHeadline(int weekNumber, String timeStr) {
    return 'सप्ताह $weekNumber — अब तक स्क्रीन पर $timeStr।';
  }

  @override
  String weeklyStoryReclaimed(String diff) {
    return 'आपने सप्ताह 1 की तुलना में $diff वापस पा लिया है।';
  }

  @override
  String weeklyStoryUp(String diff) {
    return 'सप्ताह 1 से स्क्रीन समय $diff बढ़ गया है।';
  }

  @override
  String weeklyStoryImprovementArea(String timeLabel, String worstCat) {
    return 'अभी भी काम कर रहा है: $worstCat में $timeLabel।';
  }

  @override
  String get weekdayNameMonday => 'सोमवार';

  @override
  String get weekdayNameTuesday => 'मंगलवार';

  @override
  String get weekdayNameWednesday => 'बुधवार';

  @override
  String get weekdayNameThursday => 'गुरुवार';

  @override
  String get weekdayNameFriday => 'शुक्रवार';

  @override
  String get weekdayNameSaturday => 'शनिवार';

  @override
  String get weekdayNameSunday => 'रविवार';

  @override
  String get weekdayNameUnknown => 'उस दिन';

  @override
  String get browserTitle => 'ब्राउज़र';

  @override
  String get browserWebsiteTracking => 'वेबसाइट ट्रैकिंग';

  @override
  String get browserSubtitle => 'अपनी वेबसाइट उपयोग को ट्रैक और प्रबंधित करें';

  @override
  String get browserToday => 'आज';

  @override
  String get browserSites => 'साइटें';

  @override
  String get browserSevenDayActivity => '7-दिन की गतिविधि';

  @override
  String get browserExtensionSettings => 'एक्सटेंशन सेटिंग्स';

  @override
  String get browserSyncing => 'सिंक हो रहा है';

  @override
  String get browserTabOverview => 'अवलोकन';

  @override
  String get browserTabWebsites => 'वेबसाइटें';

  @override
  String get browserTabCategories => 'श्रेणियाँ';

  @override
  String get browserTabLimits => 'सीमाएँ';

  @override
  String get browserTabHistory => 'इतिहास';

  @override
  String get browserHistoryTitle => 'साप्ताहिक अवलोकन';

  @override
  String get browserHistorySubtitle => 'पिछले 7 दिनों में आपका ब्राउज़िंग समय';

  @override
  String get browserHistoryNoData => 'अभी तक कोई ब्राउज़िंग डेटा नहीं';

  @override
  String get browserHistoryAvgPerDay => 'औसत / दिन';

  @override
  String get browserHistoryPeakDay => 'सर्वाधिक दिन';

  @override
  String get browserHistoryTotalWeek => 'इस सप्ताह कुल';

  @override
  String get browserHistoryTopSites => 'इस सप्ताह शीर्ष साइटें';

  @override
  String get browserTodayWebTime => 'आज का वेब समय';

  @override
  String get browserSitesVisited => 'विज़िट की गई साइटें';

  @override
  String get browserPageVisits => 'पेज विज़िट';

  @override
  String get browserTopSitesToday => 'आज की शीर्ष साइटें';

  @override
  String get browserViewAll => 'सभी देखें →';

  @override
  String get browserNoWebActivityTitle => 'आज अभी तक कोई वेब गतिविधि नहीं';

  @override
  String get browserNoActivityWebSubtitle =>
      'अपना समय ट्रैक करना शुरू करने के लिए वेब ब्राउज़ करें';

  @override
  String get browserNoActivityDesktopSubtitle =>
      'ट्रैकिंग शुरू करने के लिए ब्राउज़र एक्सटेंशन इंस्टॉल करें';

  @override
  String get browserNoCategoriesTitle => 'अभी तक कोई श्रेणी नहीं';

  @override
  String get browserNoCategoriesSubtitle =>
      'वेबसाइटें ट्रैक होने के बाद श्रेणियाँ दिखाई देंगी';

  @override
  String get browserByCategory => 'श्रेणी के अनुसार';

  @override
  String browserVisitCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count विज़िट',
      one: '1 विज़िट',
    );
    return '$_temp0';
  }

  @override
  String get browserSearchPlaceholder => 'वेबसाइट या डोमेन खोजें…';

  @override
  String get browserFilterAllTracking => 'सभी ट्रैकिंग';

  @override
  String get browserFilterTracked => 'ट्रैक किया गया';

  @override
  String get browserFilterUntracked => 'ट्रैक नहीं किया गया';

  @override
  String get browserFilterAllTypes => 'सभी प्रकार';

  @override
  String get browserFilterUnproductive => 'अनुत्पादक';

  @override
  String browserWebsiteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count वेबसाइटें',
      one: '1 वेबसाइट',
    );
    return '$_temp0';
  }

  @override
  String get browserColumnDomain => 'डोमेन';

  @override
  String get browserColumnTimeToday => 'आज का समय';

  @override
  String get browserColumnVisits => 'विज़िट';

  @override
  String get browserColumnTracking => 'ट्रैकिंग';

  @override
  String get browserNoWebsitesTitle => 'कोई वेबसाइट नहीं मिली';

  @override
  String get browserNoWebsitesWebSubtitle =>
      'वेब ब्राउज़ करें — आपकी साइटें यहाँ दिखाई देंगी।';

  @override
  String get browserNoWebsitesDesktopSubtitle =>
      'अपने फ़िल्टर समायोजित करें या एक्सटेंशन के\nडेटा सिंक करने की प्रतीक्षा करें।';

  @override
  String get browserTimeDistribution => 'समय वितरण';

  @override
  String browserSiteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count साइटें',
      one: '1 साइट',
    );
    return '$_temp0';
  }

  @override
  String get browserActiveLimits => 'सक्रिय सीमाएँ';

  @override
  String browserActiveLimitsSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count वेबसाइटों की दैनिक सीमाएँ',
      one: '1 वेबसाइट की दैनिक सीमाएँ',
    );
    return '$_temp0';
  }

  @override
  String get browserNoLimitsTitle => 'कोई सीमा निर्धारित नहीं';

  @override
  String get browserNoLimitsSubtitle => 'नीचे दैनिक समय सीमाएँ निर्धारित करें';

  @override
  String get browserAllWebsites => 'सभी वेबसाइटें';

  @override
  String get browserAllWebsitesSubtitle =>
      'दैनिक सीमा सेट या बदलने के लिए किसी साइट पर टैप करें';

  @override
  String get browserAllSitesHaveLimits => 'सभी साइटों की सीमाएँ हैं';

  @override
  String browserShowMoreSites(int count, int remaining) {
    return '$count और दिखाएं ($remaining शेष)';
  }

  @override
  String get browserNoWebsitesTrackedTitle =>
      'अभी तक कोई वेबसाइट ट्रैक नहीं हुई';

  @override
  String get browserNoWebsitesTrackedWebSubtitle =>
      'अपनी साइटें यहाँ देखने के लिए वेब ब्राउज़ करें';

  @override
  String get browserNoWebsitesTrackedDesktopSubtitle =>
      'शुरू करने के लिए एक्सटेंशन इंस्टॉल करें और ब्राउज़ करें';

  @override
  String browserDailyLimitDialog(String domain) {
    return 'दैनिक सीमा – $domain';
  }

  @override
  String get browserDailyLimitDialogDesc =>
      'निर्धारित करें कि आप प्रतिदिन इस साइट पर कितना समय बिता सकते हैं।';

  @override
  String get browserHours => 'घंटे';

  @override
  String get browserRemoveLimit => 'सीमा हटाएँ';

  @override
  String browserTimeUsed(String time) {
    return '$time उपयोग किया गया';
  }

  @override
  String get browserSetLimit => 'सीमा निर्धारित करें';

  @override
  String get browserExtensionMode => 'एक्सटेंशन मोड';

  @override
  String get browserDesktopAppUrl => 'डेस्कटॉप ऐप URL';

  @override
  String get browserDesktopAppUrlDesc =>
      'वह URL जहाँ Scolect डेस्कटॉप ऐप अपना स्थानीय सर्वर चला रहा है।';

  @override
  String get browserAbout => 'के बारे में';

  @override
  String get browserAboutExtension => 'एक्सटेंशन';

  @override
  String get browserAboutExtensionValue => 'Scolect – Web Time Tracker';

  @override
  String get browserAboutVersion => 'संस्करण';

  @override
  String get browserAboutStorage => 'संग्रहण';

  @override
  String get browserAboutStorageValue => 'chrome.storage.local';

  @override
  String get browserAboutHistory => 'इतिहास';

  @override
  String get browserAboutHistoryValue => 'अंतिम 30 दिन सुरक्षित';

  @override
  String get browserConnectedBrowsers => 'कनेक्टेड ब्राउज़र';

  @override
  String get browserConnectedBrowsersDesc =>
      'वे ब्राउज़र जिन्होंने इस डेस्कटॉप ऐप के साथ वेबसाइट डेटा सिंक किया है। संदर्भ के लिए उनका नाम बदलें, या जिनका अब उपयोग नहीं करते उन्हें हटाएं।';

  @override
  String get browserConnectedBrowsersEmpty =>
      'अभी तक कोई ब्राउज़र कनेक्ट नहीं हुआ है।';

  @override
  String get browserSourceAllBrowsers => 'सभी ब्राउज़र';

  @override
  String browserSourceDefaultName(int index) {
    return 'ब्राउज़र $index';
  }

  @override
  String get browserSourceLastSeen => 'अंतिम बार देखा गया';

  @override
  String browserSourceLastSeenDaysAgo(int days) {
    return '$days दिन पहले';
  }

  @override
  String get browserRenameDialogTitle => 'ब्राउज़र का नाम बदलें';

  @override
  String get browserSourcePingTooltip => 'ब्राउज़र का पता लगाएं / पिंग करें';

  @override
  String browserSourcePingSent(String name) {
    return '$name को पिंग भेजा गया';
  }

  @override
  String get browserSourceRemoveTitle => 'ब्राउज़र हटाएं?';

  @override
  String browserSourceRemoveConfirm(String name) {
    return 'क्या आप अपने कनेक्टेड ब्राउज़र से \"$name\" हटाना चाहते हैं? इसका उपयोग इतिहास सुरक्षित रहेगा, लेकिन दोबारा सिंक करने के लिए इसे फिर से कनेक्ट करना होगा।';
  }

  @override
  String get browserLimitsScopeTitle => 'वेबसाइट सीमा का दायरा';

  @override
  String get browserLimitsScopeSubtitle =>
      'चुनें कि वेबसाइट सीमाएं और ट्रैकिंग प्रति ब्राउज़र प्रोफ़ाइल लागू हों या सभी ब्राउज़रों पर वैश्विक रूप से।';

  @override
  String get browserLimitsScopeScoped => 'प्रति ब्राउज़र प्रोफ़ाइल (विशिष्ट)';

  @override
  String get browserLimitsScopeScopedDesc =>
      'सीमाएं केवल उसी विशिष्ट ब्राउज़र प्रोफ़ाइल पर लागू होती हैं जहां उन्हें कॉन्फ़िगर किया गया है।';

  @override
  String get browserLimitsScopeGlobal => 'वैश्विक (सभी ब्राउज़रों में)';

  @override
  String get browserLimitsScopeGlobalDesc =>
      'सीमाएं सभी जुड़े हुए ब्राउज़रों पर संयुक्त रूप से लागू होती हैं।';

  @override
  String get browserSourceRemoveAction => 'हटाएं';

  @override
  String get browserDangerZone => 'खतरा क्षेत्र';

  @override
  String get browserClearDataTitle => 'सभी वेबसाइट डेटा साफ़ करें';

  @override
  String get browserClearDataDesc =>
      'सभी ट्रैक किए गए वेबसाइट इतिहास को स्थायी रूप से हटाता है। इसे पूर्ववत नहीं किया जा सकता।';

  @override
  String get browserClearDataButton => 'डेटा साफ़ करें';

  @override
  String get browserAreYouSure => 'क्या आप सुनिश्चित हैं?';

  @override
  String get browserYesDelete => 'हाँ, हटाएँ';

  @override
  String get browserDesktopUrlSaved => 'डेस्कटॉप URL सहेजा गया';

  @override
  String get browserDataCleared => 'सभी वेबसाइट डेटा साफ़ किया गया';

  @override
  String get browserTrackingActive => 'ट्रैकिंग सक्रिय';

  @override
  String get browserTrackingActiveDesc =>
      'आपकी ब्राउज़र गतिविधि ट्रैक की जा रही है और\nScolect डेस्कटॉप ऐप के साथ सिंक हो रही है।';

  @override
  String get browserConnectedToDesktop => 'Scolect डेस्कटॉप से जुड़ा हुआ';

  @override
  String get browserDesktopNotReachable => 'Scolect डेस्कटॉप पहुँच योग्य नहीं';

  @override
  String get browserRefreshSyncStatus => 'सिंक स्थिति रीफ्रेश करें';

  @override
  String get browserSwitchToStandalone => 'स्टैंडअलोन मोड पर स्विच करें →';

  @override
  String get browserSetupTitle => 'ब्राउज़र एक्सटेंशन कनेक्ट करें';

  @override
  String get browserSetupSubtitle =>
      'स्थानीय सर्वर सक्षम करें ताकि Scolect ब्राउज़र एक्सटेंशन आपकी वेब गतिविधि को डेस्कटॉप एप्लिकेशन के साथ सिंक कर सके।';

  @override
  String get browserSetupEnableServer => 'एक्सटेंशन सर्वर सक्षम करें';

  @override
  String browserSetupServerRunning(int port) {
    return 'सर्वर चल रहा है · पोर्ट $port';
  }

  @override
  String get browserSetupServerOff => 'सर्वर अक्षम';

  @override
  String get browserSetupStep1 => 'ऊपर दिए टॉगल से सर्वर सक्षम करें';

  @override
  String get browserSetupStep2 =>
      'अपने ब्राउज़र में Scolect एक्सटेंशन इंस्टॉल करें';

  @override
  String get browserSetupStep3 =>
      'अपना ब्राउज़र खोलें और कोई भी साइट विज़िट करें';

  @override
  String get browserSetupStep4 => 'वेब गतिविधि यहाँ स्वचालित रूप से दिखाई देगी';

  @override
  String get browserSetupHowTo => 'शुरू कैसे करें';

  @override
  String get browserSetupServerActive => 'सर्वर सक्रिय';

  @override
  String get browserSetupServerActiveDesc =>
      'आपका ब्राउज़र एक्सटेंशन अब कनेक्ट और डेटा सिंक कर सकता है।';

  @override
  String get browserSyncedJustNow => 'अभी-अभी समन्वयित हुआ';

  @override
  String browserSyncedMinutesAgo(int minutes) {
    return '$minutes मिनट पहले समन्वयित हुआ';
  }

  @override
  String browserSyncedHoursAgo(int hours) {
    return '$hours घंटे पहले समन्वयित हुआ';
  }

  @override
  String get browserNeverSynced => 'अभी तक समन्वयित नहीं हुआ';

  @override
  String get browserSyncStalled => 'सिंक रुक गया है — एक्सटेंशन जांचें';

  @override
  String get browserServerPort => 'सर्वर पोर्ट';

  @override
  String get browserServerPortDesc =>
      'स्थानीय सर्वर जिस पोर्ट पर सुनता है। यदि पोर्ट 46000 पहले से उपयोग में है तो इसे बदलें।';

  @override
  String get browserServerPortSaved =>
      'पोर्ट अपडेट किया गया — एक्सटेंशन पुनः कनेक्ट हो रहा है';

  @override
  String get browserServerPortInvalid => '1024 और 65535 के बीच पोर्ट दर्ज करें';

  @override
  String get browserServerBindFailed =>
      'सर्वर शुरू नहीं हो सका — यह पोर्ट पहले से उपयोग में हो सकता है';

  @override
  String get browserDisableServer => 'एक्सटेंशन सर्वर अक्षम करें';

  @override
  String get browserDesktopClearDataTitle => 'ब्राउज़र डेटा हटाएं';

  @override
  String get browserDesktopClearDataDescription =>
      'ब्राउज़र एक्सटेंशन से सिंक किए गए सभी वेबसाइट उपयोग इतिहास और सेटिंग्स हटाएं। आपके नेटिव ऐप ट्रैकिंग डेटा पर कोई असर नहीं पड़ेगा।';

  @override
  String get browserDesktopClearDataButtonLabel => 'ब्राउज़र डेटा हटाएं';

  @override
  String get browserDesktopClearDataDialogTitle => 'ब्राउज़र डेटा हटाएं?';

  @override
  String get browserDesktopClearDataDialogContent =>
      'इससे ब्राउज़र एक्सटेंशन से सिंक किया गया सभी वेबसाइट उपयोग इतिहास और साइट सेटिंग्स स्थायी रूप से हटा दी जाएंगी। आपके नेटिव ऐप ट्रैकिंग डेटा पर कोई असर नहीं पड़ेगा। आप इस डेटा को पुनर्प्राप्त नहीं कर पाएंगे। क्या आप आगे बढ़ना चाहते हैं?';

  @override
  String get browserEditSiteName => 'प्रदर्शन नाम संपादित करें';

  @override
  String get browserSiteNameHint => 'प्रदर्शन नाम (जैसे YouTube)';

  @override
  String get browserNoDataYet => 'अभी कोई डेटा नहीं है';

  @override
  String get browserNoProductiveSites => 'कोई उत्पादक साइट दर्ज नहीं है';

  @override
  String get browserDays => 'दिन';

  @override
  String browserProductivePercent(int percent) {
    return '$percent% उत्पादक';
  }

  @override
  String browserLimitsBadge(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count सीमाएं',
      one: '1 सीमा',
    );
    return '$_temp0';
  }

  @override
  String get browserTopFocus => 'मुख्य फोकस';

  @override
  String get browserLimitsHealth => 'सीमा स्थिति';

  @override
  String get browserAllRespected => 'सभी सुरक्षित';

  @override
  String browserLimitsExceeded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count पार',
      one: '1 पार',
    );
    return '$_temp0';
  }

  @override
  String browserLimitsActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count सीमाएं सक्रिय',
      one: '1 सीमा सक्रिय',
    );
    return '$_temp0';
  }

  @override
  String get browserCategoryShare => 'श्रेणी हिस्सा';

  @override
  String get browserProductiveTime => 'उत्पादक समय';

  @override
  String get browserColumnDailyLimit => 'दैनिक सीमा';

  @override
  String get browserDistracting => 'ध्यान भटकाने वाला';

  @override
  String get browserClassification => 'वर्गीकरण';

  @override
  String get browserPageSessions => 'पेज सत्र';

  @override
  String get browserTotalTimeToday => 'आज का कुल समय';

  @override
  String get browserOpenInBrowser => 'ब्राउज़र में खोलें';

  @override
  String get browserEditDailyLimit => 'सीमा संपादित करें';

  @override
  String get browserSetDailyLimit => 'दैनिक सीमा सेट करें';

  @override
  String get browserRecommendedLimits => 'अनुशंसित सीमाएं';

  @override
  String get browserRecommendedLimitsDesc =>
      'बिना सीमा वाली इन साइटों पर आज अधिक उपयोग देखा गया';

  @override
  String get browserSetOneHourLimit => '1 घंटे की सीमा लगाएं';

  @override
  String get browserCustom => 'कस्टम';

  @override
  String get browserPeriodTotal => 'अवधि कुल';

  @override
  String get browserActiveDays => 'सक्रिय दिन';

  @override
  String get browserDayInspector => 'दिन विवरण';

  @override
  String get browserDayInspectorPrompt =>
      'उस दिन सबसे अधिक देखी गई वेबसाइटों को देखने के लिए चार्ट पर क्लिक करें।';

  @override
  String browserVsAverage(String percent) {
    return '$percent% बनाम औसत';
  }

  @override
  String browserTopSitesOnDate(String date) {
    return '$date पर शीर्ष साइटें';
  }

  @override
  String get browserLast7Days => '7 दिन';

  @override
  String get browserLast14Days => '14 दिन';

  @override
  String get browserLast30Days => '30 दिन';

  @override
  String get browserLimitsExtensionInfo =>
      'ब्राउज़र सीमाएं क्रोम एक्सटेंशन द्वारा लागू की जाती हैं';

  @override
  String get browserLimitsExtensionInfoDesc =>
      'जब दैनिक सीमा पूरी हो जाती है, तो एक्सटेंशन स्वचालित रूप से ब्राउज़र में उस डोमेन तक पहुंच को ब्लॉक कर देता है।';

  @override
  String browserSevenDayTotalSummary(String time, int visits) {
    return '7 दिन का कुल: $time · $visits विज़िट';
  }

  @override
  String get browserAllSitesHaveLimitsSubtitle =>
      'सभी ट्रैक की गई वेबसाइटों पर वर्तमान में सक्रिय सीमाएं सेट हैं।';

  @override
  String get browserActiveLimitsHealthSafe =>
      'सभी सीमाएं वर्तमान में सुरक्षित दायरे में हैं।';

  @override
  String browserActiveLimitsHealthWarning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count वेबसाइटों ने दैनिक सीमा पार कर ली है!',
      one: '1 वेबसाइट ने दैनिक सीमा पार कर ली है!',
    );
    return '$_temp0';
  }

  @override
  String browserShareOfWeb(int percent) {
    return 'वेब का $percent%';
  }

  @override
  String get browserLimitEnforced => 'सीमा लागू';

  @override
  String get browserClickToSetLimitPrompt => 'सीमा सेट करने के लिए क्लिक करें';

  @override
  String get webExportDataDescription =>
      'सभी एक्सटेंशन डेटा को JSON बैकअप फ़ाइल के रूप में डाउनलोड करें';

  @override
  String get webImportDataDescription =>
      'पहले से निर्यात की गई JSON फ़ाइल से एक्सटेंशन डेटा पुनर्स्थापित करें';

  @override
  String get webExportSuccessTitle => 'निर्यात सफल रहा';

  @override
  String get webExportSuccessMessage =>
      'आपका डेटा JSON फ़ाइल के रूप में डाउनलोड हो गया है।';

  @override
  String get webImportSuccessTitle => 'आयात सफल रहा';

  @override
  String webImportSuccessMessage(int count) {
    return '$count स्टोरेज कुंजियाँ पुनर्स्थापित की गईं।';
  }

  @override
  String get webImportConfirmTitle => 'बैकअप से पुनर्स्थापित करें?';

  @override
  String get webImportConfirmMessage =>
      'यह आपके वर्तमान एक्सटेंशन डेटा को बैकअप फ़ाइल की सामग्री से बदल देगा। पुनर्स्थापित कुंजियों का मौजूदा डेटा अधिलेखित कर दिया जाएगा।';

  @override
  String get webImportConfirmButton => 'पुनर्स्थापित करें';

  @override
  String get blockOverlayBadge => 'Scolect स्क्रीन टाइम';

  @override
  String get blockOverlayTitle => 'दैनिक सीमा पहुँच गई';

  @override
  String get blockOverlayTimeSpent => 'उपयोग किया गया समय';

  @override
  String get blockOverlayDailyLimit => 'दैनिक सीमा';

  @override
  String get blockOverlayVisitsToday => 'आज की विज़िट';

  @override
  String get blockOverlayResetsIn => 'रीसेट होगा';

  @override
  String get blockOverlayGoBack => 'वापस जाएं';

  @override
  String get blockOverlayOpenDashboard => 'डैशबोर्ड खोलें';

  @override
  String get blockOverlayUnblockToday => 'आज के लिए अनब्लॉक करें';

  @override
  String blockOverlayUnblockConfirmLabel(String siteName) {
    return 'आज के बाकी समय के लिए अनब्लॉक करने हेतु $siteName टाइप करें:';
  }

  @override
  String get blockOverlayUnblockButton => 'अनब्लॉक';

  @override
  String get blockOverlayFooter => 'Scolect · स्क्रीन टाइम ट्रैकर';

  @override
  String get markAsPrivate => 'निजी';

  @override
  String get privateModeUnlockTitle => 'प्राइवेट मोड अनलॉक करें';

  @override
  String get privateModePasswordPlaceholder => 'पासवर्ड';

  @override
  String get privateModeConfirmPasswordPlaceholder => 'पासवर्ड की पुष्टि करें';

  @override
  String get privateModeIncorrectPassword => 'गलत पासवर्ड';

  @override
  String get privateModeUnlockAction => 'अनलॉक करें';

  @override
  String get privateModeShowAction => 'निजी आइटम दिखाएं';

  @override
  String get privateModeHideAction => 'निजी आइटम छिपाएं';

  @override
  String get privateModeLockHint => 'अभी लॉक करने के लिए राइट-क्लिक करें';

  @override
  String get privateModeShowOnlyDescription =>
      'अपने दैनिक दृश्य के स्थान पर केवल निजी के रूप में चिह्नित ऐप्स और वेबसाइटें दिखाएं। शीर्षक पट्टी से भी उपलब्ध है।';

  @override
  String get privateModeSectionTitle => 'प्राइवेट मोड';

  @override
  String get privateModeSetPasswordTitle => 'पासवर्ड सेट करें';

  @override
  String get privateModeChangePasswordTitle => 'पासवर्ड बदलें';

  @override
  String get privateModePasswordDescription =>
      'निजी के रूप में चिह्नित ऐप्स और वेबसाइटों को अनलॉक होने तक छिपाने के लिए पासवर्ड सेट करें।';

  @override
  String get privateModeSetPasswordAction => 'पासवर्ड सेट करें';

  @override
  String get privateModeChangePasswordAction => 'पासवर्ड बदलें';

  @override
  String get privateModePasswordEmpty => 'पासवर्ड खाली नहीं हो सकता';

  @override
  String get privateModePasswordMismatch => 'पासवर्ड मेल नहीं खाते';

  @override
  String get privateModeIncludeInTotalsTitle =>
      'कुल समय में निजी आइटम शामिल करें';

  @override
  String get privateModeIncludeInTotalsDescription =>
      'चालू होने पर, निजी ऐप्स और वेबसाइट छिपे होने पर भी आपके दैनिक कुल समय में गिने जाएंगे।';

  @override
  String get privateModeSessionTimeoutTitle => 'इसके बाद स्वतः लॉक करें';

  @override
  String get privateModeSessionTimeoutDescription =>
      'प्राइवेट मोड इतने मिनटों के बाद अपने आप फिर से लॉक हो जाता है।';

  @override
  String get privateModeResetPasswordTitle => 'पासवर्ड रीसेट करें';

  @override
  String get privateModeResetPasswordDescription =>
      'यह आपका प्राइवेट मोड पासवर्ड हटा देता है। पहले से निजी चिह्नित आइटम नया पासवर्ड सेट करने तक निजी ही रहेंगे — कोई पासवर्ड रिकवरी उपलब्ध नहीं है।';

  @override
  String get privateModeResetPasswordAction => 'पासवर्ड रीसेट करें';

  @override
  String get privateModeForgotPassword => 'पासवर्ड भूल गए?';

  @override
  String get privateModeRecoveryTitle => 'निजी मोड पुनर्प्राप्त करें';

  @override
  String get privateModeRecoveryTabBackupCode => 'बैकअप कोड';

  @override
  String get privateModeRecoveryTabSecurityQuestion => 'सुरक्षा प्रश्न';

  @override
  String get privateModeBackupCodePlaceholder => 'XXXX-XXXX-XXXX-XXXX';

  @override
  String get privateModeSecurityAnswerPlaceholder => 'आपका उत्तर';

  @override
  String get privateModeRecoveryIncorrect =>
      'वह मेल नहीं खाता। कृपया पुन: प्रयास करें।';

  @override
  String get privateModeRecoverySuccessTitle => 'पहचान सत्यापित हुई';

  @override
  String get privateModeRecoverySuccessDescription =>
      'आपका पुराना पासवर्ड हटा दिया गया है। जारी रखने के लिए एक नया पासवर्ड सेट करें — आपको एक नया बैकअप कोड और सुरक्षा प्रश्न भी मिलेगा।';

  @override
  String get privateModeSetupRecoveryTitle => 'पुनर्प्राप्ति सेट करें';

  @override
  String get privateModeBackupCodeGeneratedTitle => 'आपका बैकअप कोड';

  @override
  String get privateModeBackupCodeWarning =>
      'इस कोड को किसी सुरक्षित स्थान पर सहेजें। यह केवल एक बार दिखाया जाएगा, और यदि आप अपना पासवर्ड भूल जाते हैं तो आपको इसकी आवश्यकता होगी।';

  @override
  String get privateModeCopyBackupCode => 'कॉपी करें';

  @override
  String get privateModeBackupCodeCopied => 'बैकअप कोड कॉपी किया गया';

  @override
  String get privateModeDownloadBackupCode => 'डाउनलोड करें';

  @override
  String get privateModeSecurityQuestionLabel => 'सुरक्षा प्रश्न';

  @override
  String get privateModeSecurityAnswerLabel => 'आपका उत्तर';

  @override
  String get privateModeSecurityQuestionCustomOption =>
      'मेरा अपना प्रश्न लिखें…';

  @override
  String get privateModeChooseSecurityQuestion => 'एक सुरक्षा प्रश्न चुनें';

  @override
  String get privateModeSecurityAnswerEmpty => 'उत्तर खाली नहीं हो सकता';

  @override
  String get privateModeIveSavedThis => 'मैंने इस बैकअप कोड को सहेज लिया है';

  @override
  String get privateModeRecoveryOptionsTitle => 'पुनर्प्राप्ति विकल्प';

  @override
  String get privateModeRecoveryOptionsDescription =>
      'अपना पासवर्ड बदले बिना अपना बैकअप कोड और सुरक्षा प्रश्न फिर से बनाएं।';

  @override
  String get privateModeRegenerateRecoveryAction => 'पुनः उत्पन्न करें';

  @override
  String get privateModeQuestionPetName =>
      'आपके पहले पालतू जानवर का क्या नाम था?';

  @override
  String get privateModeQuestionBirthCity => 'आपका जन्म किस शहर में हुआ था?';

  @override
  String get privateModeQuestionFirstSchool =>
      'आपके पहले स्कूल का क्या नाम था?';

  @override
  String get privateModeQuestionMotherMaidenName =>
      'आपकी माँ का विवाह पूर्व उपनाम क्या है?';

  @override
  String get privateModeQuestionFavoriteBook => 'आपकी पसंदीदा किताब कौन सी है?';

  @override
  String get privateModeNotSetUpDescription =>
      'संवेदनशील ऐप्स और वेबसाइटों को अपने दैनिक दृश्य से दूर रखने के लिए सेटिंग्स में निजी मोड सेट करें।';

  @override
  String get privateModeGoToSettingsAction => 'सेटिंग्स पर जाएं';

  @override
  String get privateModeLockedDescription =>
      'अपने निजी ऐप्स और वेबसाइटों को देखने के लिए अनलॉक करें।';

  @override
  String get privateModeUnlockedDescription =>
      'ऐप्स और वेबसाइटें जिन्हें आपने निजी चिह्नित किया है।';

  @override
  String get privateModeNoItemsDescription =>
      'अभी तक किसी भी निजी ऐप या वेबसाइट को ट्रैक नहीं किया गया है। इसे यहां देखने के लिए इसके विवरण से किसी आइटम को निजी के रूप में चिह्नित करें।';

  @override
  String get privateModeItemsCount => 'निजी आइटम';

  @override
  String get permissionBannerNotificationsDisabled => 'सूचनाएं अक्षम हैं';

  @override
  String get permissionBannerSystemDesc =>
      'फ़ोकस सत्र अलर्ट प्राप्त करने के लिए सिस्टम सेटिंग्स में सूचनाएं सक्षम करें।';

  @override
  String get permissionBannerOpenSystemSettings => 'सिस्टम सेटिंग्स खोलें';

  @override
  String get permissionBannerAppDesc =>
      'फ़ोकस सत्र अलर्ट प्राप्त करने के लिए ऐप सेटिंग्स में सूचनाएं सक्षम करें।';

  @override
  String get permissionBannerFocusDisabled => 'फ़ोकस सूचनाएं अक्षम हैं';

  @override
  String get permissionBannerFocusDesc =>
      'सत्र अलर्ट प्राप्त करने के लिए सेटिंग्स में फ़ोकस मोड सूचनाएं सक्षम करें।';

  @override
  String get topWebsites => 'शीर्ष वेबसाइटें';

  @override
  String get noWebsitesTrackedYet => 'अभी तक कोई वेबसाइट ट्रैक नहीं की गई है';

  @override
  String get browserDetailBlockedTooltip =>
      'दैनिक सीमा पूरी हो गई – साइट अवरोधित है';

  @override
  String get browserDetailTimeToday => 'आज का समय';

  @override
  String get browserDetailVisitsToday => 'आज के दौरे';

  @override
  String get browserDetailDailyLimit => 'दैनिक सीमा';

  @override
  String get browserChartLegendTime => 'समय';

  @override
  String get browserChartLegendVisits => 'दौरे';

  @override
  String get blockingBehaviorTitle => 'अवरोधन व्यवहार';

  @override
  String get blockingBehaviorNotificationOnlyTitle => 'केवल सूचना';

  @override
  String get blockingBehaviorNotificationOnlySubtitle =>
      'सीमा पूरी होने पर आपको सचेत करें, कोई अन्य कार्रवाई नहीं।';

  @override
  String get blockingBehaviorSoftBlockTitle => 'सॉफ्ट ब्लॉक';

  @override
  String get blockingBehaviorSoftBlockSubtitle =>
      'ऐप को छोटा करने, छोड़ने, स्नूज़ करने या अनब्लॉक करने के विकल्पों के साथ Scolect को सामने लाएं।';

  @override
  String get blockingBehaviorHardBlockTitle => 'हार्ड ब्लॉक';

  @override
  String get blockingBehaviorHardBlockSubtitle =>
      'सॉफ्ट ब्लॉक के समान, और ऐप को आपकी स्क्रीन से तुरंत छिपा भी देता है।';

  @override
  String get blockingBehaviorNudgeNote =>
      'नोट: अवरोधन एक अनुस्मारक है, कोई स्थायी ताला नहीं। आप अभी भी डॉक या टास्कबार से ऐप को फिर से खोल सकते हैं।';

  @override
  String get aboutUpdateChecking => 'जाँच हो रही है...';

  @override
  String get aboutUpdateCheckButton => 'अपडेट जांचें';

  @override
  String get aboutUpdateCheckingProgress => 'अपडेट की जाँच की जा रही है...';

  @override
  String get aboutUpdateUpToDate => 'आप नवीनतम संस्करण पर हैं';

  @override
  String get aboutUpdateFailed => 'अपडेट की जाँच नहीं की जा सकी';

  @override
  String get aboutUpdateRetryPrompt =>
      'पुनः प्रयास करने के लिए \"अपडेट जांचें\" पर टैप करें';

  @override
  String get aboutUpdateScheduled => 'अपडेट जाँच निर्धारित है';

  @override
  String get updatePromptTitle => 'अपडेट उपलब्ध है';

  @override
  String updatePromptVersion(String version) {
    return 'Scolect $version इंस्टॉल के लिए तैयार है।';
  }

  @override
  String get updatePromptWhatsNew => 'नया क्या है';

  @override
  String get updatePromptUpdateNow => 'अभी अपडेट करें';

  @override
  String get updatePromptLater => 'बाद में';

  @override
  String get updatePromptDontShowAgain => 'अगले अपडेट तक दोबारा न दिखाएँ';

  @override
  String get aboutOpenSettingsFailed => 'सिस्टम सेटिंग्स खोलने में विफल';

  @override
  String get onboardingWelcomeTitle => 'Scolect में आपका स्वागत है';

  @override
  String get onboardingWelcomeDesc =>
      'अपने समय पर नियंत्रण रखें। Scolect पृष्ठभूमि में चुपचाप चलता है — हर ऐप, हर सत्र, हर मिनट को ट्रैक करता है।';

  @override
  String get onboardingEveryAppTitle => 'हर ऐप, स्वचालित रूप से';

  @override
  String get onboardingEveryAppDesc =>
      'Scolect फ़ोरग्राउंड ऐप पर नज़र रखता है और चुपचाप लॉग करता है कि आप प्रत्येक में कितना समय बिताते हैं — कोई टाइमर शुरू करने की आवश्यकता नहीं है।';

  @override
  String get onboardingSeeTimeTitle => 'देखें कि आपका समय कहाँ जाता है';

  @override
  String get onboardingSeeTimeDesc =>
      'सुंदर दैनिक और साप्ताहिक रिपोर्ट आपके सबसे अधिक उपयोग किए जाने वाले ऐप्स, कुल स्क्रीन समय और उपयोग के रुझान एक नज़र में दिखाती हैं।';

  @override
  String get onboardingSmartLimitsTitle => 'स्मार्ट सीमाएं और अलर्ट';

  @override
  String get onboardingSmartLimitsDesc =>
      'प्रति ऐप या अपने कुल स्क्रीन समय के लिए दैनिक समय सीमा निर्धारित करें। सीमा तक पहुँचने से पहले सूचना प्राप्त करें।';

  @override
  String get onboardingDeepFocusTitle => 'गहन फ़ोकस मोड';

  @override
  String get onboardingDeepFocusDesc =>
      'पोमोडोरो सत्र के दौरान विचलित करने वाले ऐप्स को ब्लॉक करें। वैकल्पिक परिवेश ध्वनियों के साथ कस्टम कार्य और ब्रेक अंतराल आपको केंद्रित रखते हैं।';

  @override
  String get onboardingTrackBrowserTitle => 'ब्राउज़र का समय भी ट्रैक करें';

  @override
  String get onboardingTrackBrowserDesc =>
      'वेबसाइटों पर बिताए गए समय को कैप्चर करने के लिए मुफ्त ब्राउज़र एक्सटेंशन इंस्टॉल करें। एक ही डैशबोर्ड में पूरी जानकारी।';

  @override
  String get onboardingAllSetTitle => 'आप पूरी तरह तैयार हैं';

  @override
  String get onboardingAllSetDesc =>
      'Scolect ट्रैक करने के लिए तैयार है। आपका डेटा पूरी तरह से आपके डिवाइस पर रहता है — पूर्णतः निजी, कभी कहीं अपलोड नहीं किया जाता।';

  @override
  String get onboardingGetStarted => 'शुरू करें';

  @override
  String get onboardingNext => 'अगला';

  @override
  String get onboardingGoToDashboard => 'डैशबोर्ड पर जाएं';

  @override
  String get onboardingWorksInBrowserTitle =>
      'सीधे आपके ब्राउज़र में काम करता है';

  @override
  String get onboardingWorksInBrowserDesc =>
      'ब्राउज़ करते समय वेब गतिविधि को स्वचालित रूप से ट्रैक करें। आरंभ करने के लिए किसी डेस्कटॉप ऐप की आवश्यकता नहीं है।';

  @override
  String get onboardingUsageRightHereTitle => 'आपका उपयोग, यहीं पर';

  @override
  String get onboardingUsageRightHereDesc =>
      'स्पष्ट और सहज चार्ट में प्रत्येक वेबसाइट पर बिताए गए समय की विस्तृत दैनिक और साप्ताहिक रिपोर्ट देखें।';

  @override
  String get onboardingSyncWithDesktopTitle =>
      'डेस्कटॉप ऐप के साथ समन्वयित करें';

  @override
  String get onboardingSyncWithDesktopDesc =>
      'देशी ऐप और वेबसाइट एनालिटिक्स के लिए Scolect डेस्कटॉप ऐप के साथ सहजता से जुड़ें।';

  @override
  String get onboarding100PrivateTitle => '100% निजी';

  @override
  String get onboarding100PrivateDesc =>
      'सभी ट्रैकिंग डेटा आपके ब्राउज़र और आपकी मशीन में स्थानीय रूप से संग्रहीत होते हैं। क्लाउड पर कुछ भी नहीं भेजा जाता है।';

  @override
  String get onboardingBack => 'वापस';

  @override
  String get onboardingSkip => 'छोड़ें';

  @override
  String get extAccessSectionTitle => 'ब्राउज़र एक्सटेंशन एक्सेस';

  @override
  String get extAccessRequireTitle => 'ब्राउज़र के लिए स्वीकृति आवश्यक करें';

  @override
  String get extAccessRequireDescription =>
      'वैकल्पिक। चालू होने पर, सिंक करने से पहले प्रत्येक ब्राउज़र एक्सटेंशन को यहां स्वीकृत किया जाना चाहिए, ताकि इस कंप्यूटर के अन्य प्रोग्राम Scolect को डेटा न भेज सकें। पुराने एक्सटेंशन संस्करण स्वीकृत नहीं किए जा सकते और अपडेट होने तक सिंक करना बंद कर देंगे।';

  @override
  String get extAccessPendingTitle => 'स्वीकृति की प्रतीक्षा में';

  @override
  String get extAccessPendingDescription =>
      'इन ब्राउज़रों ने Scolect के साथ सिंक करने का अनुरोध किया है।';

  @override
  String get extAccessApprovedTitle => 'स्वीकृत ब्राउज़र';

  @override
  String get extAccessNoneApproved =>
      'अभी तक कोई ब्राउज़र स्वीकृत नहीं हुआ है। एक्सटेंशन खोलें और यह यहां दिखाई देगा।';

  @override
  String get extAccessApprove => 'स्वीकृत करें';

  @override
  String get extAccessDeny => 'अस्वीकार करें';

  @override
  String get extAccessRevoke => 'रद्द करें';

  @override
  String get extAccessUnknownBrowser => 'अज्ञात ब्राउज़र';

  @override
  String get extAccessAllowDeniedAgain =>
      'अस्वीकृत ब्राउज़रों को दोबारा पूछने की अनुमति दें';

  @override
  String extAccessBlockedNotice(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'लॉन्च के बाद से $count अनधिकृत सिंक प्रयास ब्लॉक किए गए',
      one: 'लॉन्च के बाद से 1 अनधिकृत सिंक प्रयास ब्लॉक किया गया',
    );
    return '$_temp0';
  }

  @override
  String get extAccessBannerTitle =>
      'एक ब्राउज़र Scolect के साथ सिंक करना चाहता है';

  @override
  String extAccessBannerBody(String name) {
    return '$name आपकी स्वीकृति की प्रतीक्षा कर रहा है।';
  }

  @override
  String get pfTitle => 'गोपनीयता फ़िल्टर';

  @override
  String get pfDescription =>
      'चुने गए ऐप्स और वेबसाइटों को अपने ट्रैक किए गए डेटा से बाहर रखें। नियम ऐप के नामों और वेबसाइट डोमेन से मेल खाने वाले रेगुलर एक्सप्रेशन हैं। पहले से रिकॉर्ड किया गया इतिहास नहीं बदला जाता है।';

  @override
  String get pfAddRule => 'नियम जोड़ें';

  @override
  String get pfEditRule => 'नियम संपादित करें';

  @override
  String get pfNoRules => 'अभी कोई नियम नहीं हैं।';

  @override
  String get pfPatternLabel => 'पैटर्न (रेगुलर एक्सप्रेशन)';

  @override
  String get pfPatternHint => 'उदा. bank|vault';

  @override
  String get pfAppliesTo => 'लागू होता है';

  @override
  String get pfTargetApps => 'ऐप्स';

  @override
  String get pfTargetWebsites => 'वेबसाइटें';

  @override
  String get pfTargetBoth => 'ऐप्स और वेबसाइटें';

  @override
  String get pfActionLabel => 'कार्रवाई';

  @override
  String get pfActionExclude => 'ट्रैक न करें';

  @override
  String get pfActionRedact => 'दूसरे नाम से ट्रैक करें';

  @override
  String get pfReplacementLabel => 'इसके स्थान पर रिकॉर्ड करने के लिए नाम';

  @override
  String get pfReplacementHint => 'संपादित';

  @override
  String get pfErrorEmpty => 'एक पैटर्न दर्ज करें।';

  @override
  String get pfErrorInvalid => 'यह एक मान्य रेगुलर एक्सप्रेशन नहीं है।';

  @override
  String get pfErrorTooLong => 'पैटर्न बहुत लंबा है (अधिकतम 200 वर्ण)।';

  @override
  String get pfRuleSummaryExclude => 'ट्रैक नहीं किया गया';

  @override
  String pfRuleSummaryRedact(String name) {
    return '\"$name\" के रूप में रिकॉर्ड किया गया';
  }

  @override
  String get crTitle => 'श्रेणी के नियम';

  @override
  String get crDescription =>
      'ऐप्स को स्वचालित रूप से श्रेणियों में क्रमबद्ध करें। पहला मेल खाने वाला नियम जीतता है और अंतर्निहित सूची से ऊपर रहता है। पैटर्न ऐप के नाम से मेल खाने वाले रेगुलर एक्सप्रेशन हैं।';

  @override
  String get crCategoryLabel => 'श्रेणी';

  @override
  String get crCategoryHint => 'एक चुनें या अपनी खुद की लिखें';

  @override
  String get crErrorCategory => 'एक श्रेणी चुनें।';

  @override
  String get crApplyExisting => 'मौजूदा ऐप्स पर लागू करें';

  @override
  String crApplyResult(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ऐप्स पुनर्वर्गीकृत किए गए',
      one: '1 ऐप पुनर्वर्गीकृत किया गया',
      zero: 'किसी भी ऐप में बदलाव की आवश्यकता नहीं पड़ी',
    );
    return '$_temp0';
  }

  @override
  String get crMoveUp => 'ऊपर ले जाएं';

  @override
  String get crMoveDown => 'नीचे ले जाएं';

  @override
  String get crHintTitle => 'आपका बहुत सारा समय बिना श्रेणी का है';

  @override
  String crHintBody(int percent, String apps) {
    return 'पिछले 7 दिनों का $percent% समय बिना श्रेणी वाले ऐप्स में बीता है, मुख्य रूप से $apps। एक श्रेणी नियम उन्हें आपके लिए क्रमबद्ध कर सकता है।';
  }

  @override
  String get crHintAction => 'एक नियम जोड़ें';

  @override
  String get crHintDismiss => 'खारिज करें';

  @override
  String get wtSectionTitle => 'विंडो शीर्षक';

  @override
  String get wtToggleTitle => 'विंडो शीर्षक रिकॉर्ड करें';

  @override
  String get wtToggleDescription =>
      'याद रखें कि आप किन विंडो में समय बिताते हैं, जैसे दस्तावेज़ या पेज शीर्षक, जिसे लगभग मिनट में एक बार जांचा जाता है। शीर्षक इस डिवाइस पर रहते हैं, आपके गोपनीयता फ़िल्टर का पालन करते हैं, और प्रति ऐप प्रति दिन केवल 15 सबसे लंबे शीर्षक रखे जाते हैं। डिफ़ॉल्ट रूप से बंद।';

  @override
  String get wtClearTitle => 'सहेजे गए शीर्षक हटाएं';

  @override
  String get wtClearDescription =>
      'प्रत्येक रिकॉर्ड किए गए विंडो शीर्षक को हटाता है। आपका कुल उपयोग प्रभावित नहीं होता है।';

  @override
  String get wtClearAction => 'शीर्षक हटाएं';

  @override
  String wtCleared(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count रिकॉर्ड से शीर्षक हटाए गए',
      one: '1 रिकॉर्ड से शीर्षक हटाए गए',
      zero: 'कोई सहेजा गया शीर्षक नहीं मिला',
    );
    return '$_temp0';
  }

  @override
  String get wtTopWindows => 'शीर्ष विंडो (पिछले 7 दिन)';

  @override
  String get wtOther => 'अन्य विंडो';

  @override
  String get insTitle => 'अंतर्दृष्टि';

  @override
  String get insTrendsTitle => 'इस सप्ताह बनाम पिछला सप्ताह';

  @override
  String get insThisWeek => 'इस सप्ताह';

  @override
  String get insLastWeek => 'पिछला सप्ताह';

  @override
  String get insByCategory => 'श्रेणी के अनुसार';

  @override
  String get insBiggestChanges => 'सबसे बड़े बदलाव';

  @override
  String get insNoData => 'अभी पर्याप्त डेटा नहीं है।';

  @override
  String get insHeatmapTitle => 'दैनिक गतिविधि, पिछले 26 सप्ताह';

  @override
  String insHeatmapTip(String date, String time) {
    return '$date: $time';
  }

  @override
  String get insLess => 'कम';

  @override
  String get insMore => 'अधिक';

  @override
  String insLastWeekValue(String time) {
    return 'पिछला: $time';
  }

  @override
  String get insConsistency => 'निरंतरता';

  @override
  String insDaysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count दिन',
      one: '1 दिन',
    );
    return '$_temp0';
  }

  @override
  String insAvgPerActiveDay(String time) {
    return 'औसत $time / सक्रिय दिन';
  }

  @override
  String get insSelectedDay => 'चयनित दिन';

  @override
  String insAppsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ऐप्स',
      one: '1 ऐप',
    );
    return '$_temp0';
  }

  @override
  String get insIdle => 'निष्क्रिय';

  @override
  String get insLive => 'लाइव';

  @override
  String insTodayValue(String time) {
    return 'आज: $time';
  }

  @override
  String insActiveDaysSummary(int days, String time) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days सक्रिय दिन',
      one: '1 सक्रिय दिन',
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
      other: '$count मेल खाती विंडो',
      one: '1 मेल खाती विंडो',
    );
    return '$_temp0';
  }

  @override
  String insShowingFirst(int shown, int total) {
    return '$total में से पहले $shown दिखाए जा रहे हैं';
  }

  @override
  String get insHighlightsTitle => 'मुख्य झलकियां';

  @override
  String insHlWeekUp(int pct) {
    return 'स्क्रीन समय पिछले सप्ताह की तुलना में $pct% अधिक है';
  }

  @override
  String insHlWeekDown(int pct) {
    return 'स्क्रीन समय पिछले सप्ताह की तुलना में $pct% कम है';
  }

  @override
  String insHlDriver(String app, String delta) {
    return '$app में सबसे अधिक बदलाव देखा गया ($delta)';
  }

  @override
  String insHlStreakGoal(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'दैनिक सीमा के तहत लगातार $count दिन',
      one: 'दैनिक सीमा के तहत लगातार 1 दिन',
    );
    return '$_temp0';
  }

  @override
  String insHlStreakActive(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'गतिविधि के साथ लगातार $count दिन',
      one: 'गतिविधि के साथ लगातार 1 दिन',
    );
    return '$_temp0';
  }

  @override
  String insHlPeak(String hour) {
    return 'आप $hour के आसपास सबसे अधिक सक्रिय रहते हैं';
  }

  @override
  String insHlWeekday(String weekday) {
    return '$weekday आपका सबसे व्यस्त दिन है';
  }

  @override
  String insHlFocus(int pct) {
    return 'इस सप्ताह आपका $pct% समय उत्पादक ऐप्स में बीता';
  }

  @override
  String insHlLate(String time) {
    return 'इस सप्ताह आपने देर रात $time बिताए';
  }

  @override
  String get insPatternTitle => 'सक्रिय समय पैटर्न';

  @override
  String get insPeakHour => 'शीर्ष घंटा';

  @override
  String get insBusiestWeekday => 'सबसे व्यस्त दिन';

  @override
  String insAvgPerDay(String time) {
    return 'औसत $time प्रति दिन';
  }

  @override
  String get insRecordsTitle => 'लगातार रिकॉर्ड';

  @override
  String get insCurrentStreak => 'वर्तमान सिलसिला';

  @override
  String get insLongestStreak => 'सबसे लंबा सिलसिला';

  @override
  String get insBusiestDay => 'सबसे व्यस्त दिन';

  @override
  String get insLightestDay => 'सबसे कम उपयोग का दिन';

  @override
  String get insBusiestWeek => 'सबसे व्यस्त सप्ताह';

  @override
  String insStreakGoalNote(String time) {
    return 'आपकी $time दैनिक सीमा के तहत दिनों की गिनती।';
  }

  @override
  String get insStreakActiveNote =>
      'सक्रिय दिनों की गिनती। लक्ष्य अनुसार दिनों को गिनने के लिए अलर्ट और सीमा में कुल सीमा चालू करें।';

  @override
  String insGoalProgress(int hit, int total) {
    return 'पिछले सप्ताह में $total में से $hit दिन सीमा के भीतर रहे';
  }

  @override
  String get insFocusTitle => 'फोकस बनाम अन्य';

  @override
  String get insProductive => 'उत्पादक';

  @override
  String get insOtherApps => 'अन्य सभी';

  @override
  String insFocusShare(int pct) {
    return '$pct% उत्पादक';
  }

  @override
  String get insHabitsTitle => 'उपयोग की आदतें';

  @override
  String get insAvgSession => 'प्रति ओपन औसत समय';

  @override
  String get insOpensPerHour => 'प्रति सक्रिय घंटा ओपन';

  @override
  String get insLongestBlock => 'सबसे लंबा निरंतर उपयोग';

  @override
  String insLongestBlockValue(String time, String app) {
    return '$app में $time';
  }

  @override
  String get insLateNight => 'देर रात (रात 11 बजे से सुबह 5 बजे तक)';

  @override
  String get insVsLastWeek => 'बनाम पिछला सप्ताह';

  @override
  String get insAppTrendsTitle => 'प्रमुख ऐप्स, पिछले 4 सप्ताह';

  @override
  String insWeeksAgo(int count) {
    return '$count सप्ताह पहले';
  }

  @override
  String get insTrackedVsLoggedTitle => 'ट्रैक किया बनाम दर्ज किया';

  @override
  String get insTracked => 'ऐप समय';

  @override
  String get insLogged => 'मैन्युअल दर्ज';

  @override
  String get insNothingLogged => 'पिछले 7 दिनों में कुछ भी दर्ज नहीं किया गया।';

  @override
  String get insDevicesTitle => 'डिवाइस अनुसार';

  @override
  String get insTopWindowsTitle => 'इस सप्ताह सबसे अधिक उपयोग की गई विंडो';

  @override
  String get insFirstApp => 'दिन का पहला ऐप';

  @override
  String get insLastApp => 'दिन का आखिरी ऐप';

  @override
  String get insNow => 'अब';

  @override
  String get insStreakAtRecord => 'आप अपने सबसे लंबे रिकॉर्ड पर हैं';

  @override
  String insStreakToRecord(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'रिकॉर्ड तोड़ने के लिए $count दिन और',
      one: 'रिकॉर्ड तोड़ने के लिए 1 दिन और',
    );
    return '$_temp0';
  }

  @override
  String get insTimelineTitle => 'दिन की समयरेखा';

  @override
  String get insTimelineOther => 'अन्य ऐप्स';

  @override
  String get insTimelineEmpty =>
      'इस दिन के लिए कोई गतिविधि रिकॉर्ड नहीं की गई।';

  @override
  String get insPrevDay => 'पिछला दिन';

  @override
  String get insNextDay => 'अगला दिन';

  @override
  String get insSearchTitle => 'विंडो शीर्षक खोजें';

  @override
  String get insSearchHint => 'दस्तावेज़, पेज या प्रोजेक्ट के नाम खोजें';

  @override
  String get insSearchDisabled =>
      'अभी तक कोई विंडो शीर्षक रिकॉर्ड नहीं किया गया है। आप सेटिंग्स > विंडो शीर्षक में रिकॉर्डिंग चालू कर सकते हैं।';

  @override
  String get insSearchNoResults =>
      'पिछले 30 दिनों में कोई मेल खाने वाली विंडो नहीं मिली।';

  @override
  String get tlTitle => 'समय लॉग';

  @override
  String get tlHint => 'आप किस पर काम कर रहे हैं?';

  @override
  String get tlStart => 'शुरू करें';

  @override
  String get tlStop => 'रोकें';

  @override
  String get tlDiscard => 'खारिज करें';

  @override
  String get tlAddEntry => 'प्रविष्टि जोड़ें';

  @override
  String get tlToday => 'आज';

  @override
  String get tlThisWeek => 'इस सप्ताह';

  @override
  String get tlNothingToday => 'आज कुछ भी लॉग नहीं किया गया।';

  @override
  String get tlDescription =>
      'उस समय को लॉग करें जो स्वचालित रूप से ट्रैक नहीं होता है, जैसे मीटिंग या पढ़ना। इसे ऐप के समय से अलग रखा जाता है, ताकि कुछ भी दो बार न गिना जाए।';

  @override
  String get tlDurationLabel => 'अवधि';

  @override
  String get tlHours => 'घंटे';

  @override
  String get tlMinutes => 'मिनट';

  @override
  String get tlDateLabel => 'तारीख';

  @override
  String get tlErrorLabel => 'दर्ज करें कि आपने किस पर काम किया।';

  @override
  String get tlErrorDuration => 'शून्य से अधिक अवधि दर्ज करें।';

  @override
  String get clTitle => 'श्रेणी सीमाएं';

  @override
  String get clDescription =>
      'जब किसी श्रेणी में संयुक्त समय दैनिक सीमा पार कर जाए तो अलर्ट प्राप्त करें। ये केवल अलर्ट हैं; ऐप्स ब्लॉक नहीं होते हैं।';

  @override
  String get clAdd => 'सीमा जोड़ें';

  @override
  String get clEdit => 'सीमा संपादित करें';

  @override
  String get clLimitLabel => 'दैनिक सीमा';

  @override
  String get clErrorLimit => 'शून्य से अधिक सीमा दर्ज करें।';

  @override
  String get clErrorCategory => 'एक श्रेणी चुनें।';

  @override
  String get clActionLabel => 'सीमा पूरी होने पर';

  @override
  String get clActionAlert => 'केवल अलर्ट';

  @override
  String get clActionSoft => 'सॉफ़्ट ब्लॉक (बंद किया जा सकता है)';

  @override
  String get clActionHard => 'हार्ड ब्लॉक';

  @override
  String get clExcludedLabel => 'बाहर रखे गए ऐप्स';

  @override
  String get clExcludedAdd => 'इस सीमा से कोई ऐप बाहर रखें';

  @override
  String get clExcludedHint =>
      'ये ऐप्स इस सीमा में नहीं गिने जाते और इससे कभी ब्लॉक नहीं होते।';

  @override
  String get cvTitle => 'श्रेणी दृश्यता';

  @override
  String get cvDescription =>
      'किसी श्रेणी के सभी ऐप्स और साइटों को निजी या छिपा हुआ बनाएँ। निजी आइटम तभी दिखते हैं जब निजी मोड अनलॉक हो। छिपे आइटम न दिखाए जाते हैं, न ट्रैक होते हैं। आइटम की अपनी सेटिंग्स सुरक्षित रहती हैं, इसलिए सामान्य पर लौटने से सब पहले जैसा हो जाता है।';

  @override
  String get cvNormal => 'सामान्य';

  @override
  String get cvPrivate => 'निजी';

  @override
  String get cvHidden => 'छिपा हुआ';

  @override
  String get cvAdd => 'श्रेणी जोड़ें';

  @override
  String get ddTitle => 'दैनिक डाइजेस्ट';

  @override
  String get ddToggleTitle => 'दैनिक डाइजेस्ट';

  @override
  String get ddToggleDescription =>
      'चुने गए घंटे के बीत जाने के बाद आपके दिन का सारांश देने वाली एक अधिसूचना। निजी ऐप्स को छोड़ दिया जाता है।';

  @override
  String get ddHourLabel => 'इसके बाद भेजें';

  @override
  String get dsTitle => 'डिवाइस सिंक';

  @override
  String get dsDescription =>
      'अपने अन्य कंप्यूटरों के साथ उस फ़ोल्डर के माध्यम से अपना उपयोग साझा करें जिसे Dropbox, iCloud Drive या Syncthing पहले से सिंक रखता है। प्रत्येक डिवाइस केवल अपनी फ़ाइल लिखता है, और अन्य उपकरणों का डेटा आपके डेटा में मिले बिना अंतर्दृष्टि में दिखाया जाता है। निजी ऐप्स, वेबसाइटें और विंडो शीर्षक कभी साझा नहीं किए जाते हैं। सिंक बंद करने से फ़ोल्डर से इस डिवाइस की फ़ाइल हट जाती है।';

  @override
  String get dsToggle => 'फ़ोल्डर के माध्यम से सिंक करें';

  @override
  String get dsFolder => 'सिंक फ़ोल्डर';

  @override
  String get dsNoFolder => 'कोई फ़ोल्डर नहीं चुना गया';

  @override
  String get dsChooseFolder => 'फ़ोल्डर चुनें';

  @override
  String get dsDeviceName => 'इस डिवाइस का नाम';

  @override
  String get dsSyncNow => 'अभी सिंक करें';

  @override
  String get dsNeverSynced => 'अभी सिंक नहीं हुआ है';

  @override
  String dsLastSynced(String time) {
    return 'अंतिम सिंक $time';
  }

  @override
  String get dsOtherDevices => 'अन्य डिवाइस';

  @override
  String get dsNoOthers =>
      'अभी तक कोई अन्य डिवाइस नहीं मिला। अपने दूसरे कंप्यूटर पर सिंक चालू करें और वही फ़ोल्डर चुनें।';

  @override
  String dsPeerUpdated(String name, String time) {
    return '$name · अपडेट किया गया $time';
  }

  @override
  String dsError(String error) {
    return 'सिंक समस्या: $error';
  }

  @override
  String get insThisDevice => 'यह डिवाइस';

  @override
  String get insAllDevices => 'सभी डिवाइस';

  @override
  String insTimelineUnplaced(String time) {
    return 'इस दिन का $time ऊपर नहीं दिखाया गया है क्योंकि इसके लिए दिन का कोई विशिष्ट समय रिकॉर्ड नहीं किया गया था।';
  }

  @override
  String get mcpEnableTitle => 'AI सहायकों को कनेक्ट होने दें';

  @override
  String mcpStatusError(String error) {
    return 'शुरू नहीं हो सका: $error';
  }

  @override
  String get mcpPortTitle => 'पोर्ट';

  @override
  String get mcpPortDescription =>
      'सहायक इसी पोर्ट से जुड़ते हैं। यदि कोई अन्य प्रोग्राम इसे उपयोग कर रहा है तो इसे बदलें।';

  @override
  String get mcpPickFreePort => 'खाली पोर्ट चुनें';

  @override
  String get mcpAutoOffTitle => 'अपने आप बंद करें';

  @override
  String get mcpAutoOffDescription =>
      'कुछ समय बाद सर्वर बंद कर देता है ताकि वह गलती से चालू न रहे।';

  @override
  String get mcpAutoOffNever => 'कभी नहीं';

  @override
  String get mcpAutoOff30m => '30 मिनट बाद';

  @override
  String get mcpAutoOff1h => '1 घंटे बाद';

  @override
  String get mcpAutoOff8h => '8 घंटे बाद';

  @override
  String get mcpClientsTitle => 'सहायक';

  @override
  String get mcpClientsEmpty =>
      'अभी कोई सहायक नहीं है। कनेक्शन टोकन पाने के लिए एक जोड़ें।';

  @override
  String get mcpAddClient => 'सहायक जोड़ें';

  @override
  String mcpClientLastUsed(String when) {
    return 'अंतिम उपयोग: $when';
  }

  @override
  String get mcpClientNeverUsed => 'कभी उपयोग नहीं हुआ';

  @override
  String get mcpClientLimitReached => 'आप अधिकतम 10 सहायक जोड़ सकते हैं।';

  @override
  String get mcpRevoke => 'रद्द करें';

  @override
  String get mcpNewToken => 'नया टोकन';

  @override
  String get mcpCreate => 'बनाएँ';

  @override
  String get mcpCancel => 'रद्द करें';

  @override
  String get mcpDone => 'हो गया';

  @override
  String get mcpCopy => 'कॉपी करें';

  @override
  String get mcpCopied => 'कॉपी हो गया';

  @override
  String get mcpScopeRangeTitle => 'इतिहास';

  @override
  String get mcpScopeRangeDescription => 'सहायक कितना पीछे तक देख सकते हैं।';

  @override
  String get mcpRange7 => 'पिछले 7 दिन';

  @override
  String get mcpRange30 => 'पिछले 30 दिन';

  @override
  String get mcpRange90 => 'पिछले 90 दिन';

  @override
  String get mcpRange365 => 'पिछला वर्ष';

  @override
  String get mcpRangeAll => 'पूरा इतिहास';

  @override
  String get mcpScopeApps => 'ऐप उपयोग';

  @override
  String get mcpScopeWebsites => 'वेबसाइट उपयोग';

  @override
  String get mcpScopeFocus => 'फ़ोकस सत्र';

  @override
  String get mcpScopeLimits => 'सीमाएँ';

  @override
  String get mcpScopeTitles => 'विंडो शीर्षक';

  @override
  String get mcpScopeTitlesDescription =>
      'शीर्षकों में निजी टेक्स्ट हो सकता है। इसके लिए विंडो शीर्षक ट्रैकिंग चालू होनी चाहिए।';

  @override
  String get mcpScopeHidden => 'छिपे हुए आइटम';

  @override
  String get mcpScopeHiddenDescription =>
      'वे ऐप और साइट शामिल करें जिन्हें आपने सूचियों से छिपाया है।';

  @override
  String get mcpPrivateNote =>
      'जिन आइटम को आपने निजी चिह्नित किया है वे सहायकों के साथ कभी साझा नहीं किए जाते।';

  @override
  String get mcpToolsTitle => 'टूल';

  @override
  String get mcpToolsDescription =>
      'जो टूल आप सहायकों से इस्तेमाल नहीं कराना चाहते उन्हें बंद करें। बंद टूल उनसे छिपे रहते हैं।';

  @override
  String get mcpActivityTitle => 'हाल की गतिविधि';

  @override
  String get mcpActivityEmpty => 'अभी कोई अनुरोध नहीं।';

  @override
  String get mcpActivityClear => 'साफ़ करें';

  @override
  String get mcpActivityKeep => 'गतिविधि लॉग रखें';

  @override
  String get mcpConnectDescription =>
      'एक सहायक चुनें, फिर अपने टूल की सेटिंग कॉपी करें।';

  @override
  String get mcpConnectCodex => 'Codex (config.toml)';

  @override
  String get mcpConnectClaudeCode => 'Claude Code (टर्मिनल)';

  @override
  String get mcpConnectGeneric => 'अन्य क्लाइंट (JSON)';

  @override
  String get mcpConnectDesktopNote =>
      'Claude Desktop URL से स्थानीय सर्वर तक नहीं पहुँच सकता, इसलिए यह एक छोटे एक्सटेंशन का उपयोग करता है। इसे सहेजें, इंस्टॉल करने के लिए फ़ाइल खोलें और माँगे जाने पर टोकन चिपकाएँ।';

  @override
  String get mcpToolStateOff => 'बंद';

  @override
  String get mcpToolStateAsk => 'मुझसे पूछें';

  @override
  String get mcpToolStateOn => 'अनुमति दें';

  @override
  String get mcpToolsWriteTitle => 'बदलाव करने वाले टूल';

  @override
  String get mcpChangesTitle => 'सहायकों द्वारा किए गए बदलाव';

  @override
  String get mcpChangesEmpty => 'अभी कोई बदलाव नहीं।';

  @override
  String get mcpUndo => 'पूर्ववत करें';

  @override
  String get mcpUndone => 'पूर्ववत किया गया';

  @override
  String get mcpApprovalTitle => 'एक सहायक बदलाव करना चाहता है';

  @override
  String mcpApprovalFrom(String client) {
    return '$client की ओर से';
  }

  @override
  String get mcpApprovalAllowOnce => 'एक बार अनुमति दें';

  @override
  String get mcpApprovalAllowSession => '30 मिनट के लिए अनुमति दें';

  @override
  String get mcpApprovalDeny => 'अस्वीकार करें';

  @override
  String get mcpOriginsTitle => 'अनुमत वेब ओरिजिन';

  @override
  String get mcpOriginsDescription =>
      'उन्नत। वेब पेज डिफ़ॉल्ट रूप से अवरुद्ध हैं। केवल तभी https://example.com जैसा ओरिजिन जोड़ें जब किसी ब्राउज़र-आधारित टूल को कनेक्ट होना हो।';

  @override
  String get mcpOriginsInvalid =>
      'https://example.com जैसे ओरिजिन कॉमा से अलग करके लिखें।';

  @override
  String get mcpBundleSave => 'Claude Desktop एक्सटेंशन सहेजें';

  @override
  String mcpBundleSaved(String path) {
    return '$path में सहेजा गया';
  }

  @override
  String mcpBundleFailed(String error) {
    return 'एक्सटेंशन सहेजा नहीं जा सका: $error';
  }

  @override
  String mcpChangeLimit(String name, String limit, String previous) {
    return '“$name” की दैनिक सीमा $limit पर सेट करें (अभी: $previous)';
  }

  @override
  String mcpChangeOverall(String limit, String previous) {
    return 'कुल दैनिक सीमा $limit पर सेट करें (अभी: $previous)';
  }

  @override
  String mcpChangeCategory(String name, String from, String to) {
    return '“$name” को “$from” से “$to” में ले जाएँ';
  }

  @override
  String mcpChangeRule(String text, String category) {
    return 'नियम जोड़ें: जिन ऐप के नाम में “$text” हो वे “$category” में जाएँगे';
  }

  @override
  String get mcpChangeFocusStart => 'फ़ोकस सत्र शुरू करें';

  @override
  String get mcpChangeFocusPause => 'फ़ोकस टाइमर रोकें';

  @override
  String get mcpChangeFocusResume => 'फ़ोकस टाइमर फिर शुरू करें';

  @override
  String get mcpChangeFocusStop =>
      'फ़ोकस सत्र बंद करें (प्रगति रीसेट हो जाएगी)';

  @override
  String get mcpUndoStaleLimit =>
      'इसके बाद सीमा फिर बदली गई, इसलिए उसे जैसा है वैसा छोड़ दिया गया।';

  @override
  String get mcpUndoStaleCategory =>
      'इसके बाद श्रेणी फिर बदली गई, इसलिए उसे जैसा है वैसा छोड़ दिया गया।';

  @override
  String get mcpUndoRuleGone => 'यह नियम पहले ही हटाया जा चुका है।';

  @override
  String get mcpUndoFailed => 'यह बदलाव पूर्ववत नहीं किया जा सका।';

  @override
  String get mcpToolGetServerInfo => 'एक्सेस जानकारी';

  @override
  String get mcpToolGetScreenTimeSummary => 'स्क्रीन टाइम सारांश';

  @override
  String get mcpToolGetDailyTotals => 'दैनिक कुल';

  @override
  String get mcpToolGetTopApps => 'सबसे ज़्यादा उपयोग किए गए ऐप';

  @override
  String get mcpToolGetAppDetails => 'ऐप विवरण';

  @override
  String get mcpToolGetTopWebsites => 'सबसे ज़्यादा देखी गई साइटें';

  @override
  String get mcpToolGetWebsiteDetails => 'साइट विवरण';

  @override
  String get mcpToolGetCategoryBreakdown => 'श्रेणी के अनुसार विवरण';

  @override
  String get mcpToolComparePeriods => 'पिछली अवधि से तुलना';

  @override
  String get mcpToolGetLimitsStatus => 'सीमाओं की स्थिति';

  @override
  String get mcpToolGetFocusStats => 'फ़ोकस आँकड़े';

  @override
  String get mcpToolListCategories => 'श्रेणियाँ';

  @override
  String get mcpToolGetWindowTitles => 'विंडो शीर्षक';

  @override
  String get mcpToolSetAppLimit => 'ऐप की सीमा सेट करें';

  @override
  String get mcpToolSetSiteLimit => 'साइट की सीमा सेट करें';

  @override
  String get mcpToolSetOverallLimit => 'कुल दैनिक सीमा सेट करें';

  @override
  String get mcpToolSetCategory => 'श्रेणी बदलें';

  @override
  String get mcpToolAddCategoryRule => 'श्रेणी नियम जोड़ें';

  @override
  String get mcpToolControlFocus => 'फ़ोकस टाइमर नियंत्रित करें';

  @override
  String get mcpToolListBrowsers => 'ब्राउज़र';

  @override
  String get mcpToolGetUsagePatterns => 'उपयोग के पैटर्न';

  @override
  String get mcpToolGetFocusStatus => 'फ़ोकस टाइमर की स्थिति';

  @override
  String get mcpToolListCategoryRules => 'श्रेणी नियम';

  @override
  String mcpChangeHide(String name) {
    return '“$name” को अपनी सूचियों से छिपाएँ';
  }

  @override
  String get mcpUndoStaleVisibility =>
      'यह अब छिपा हुआ नहीं है, इसलिए कुछ नहीं बदला गया।';

  @override
  String get mcpToolGetStreaks => 'लगातार दिन';

  @override
  String get mcpToolHideItem => 'ऐप या साइट छिपाएँ';

  @override
  String get mcpToolSearchItems => 'ऐप्स और वेबसाइटें खोजें';

  @override
  String get mcpToolGetAlertSettings => 'अलर्ट सेटिंग्स';

  @override
  String get mcpToolExportUsageCsv => 'उपयोग को CSV में निर्यात करें';

  @override
  String get mcpToolListCategoryLimits => 'श्रेणी सीमाएँ';

  @override
  String get mcpToolGetCategoryVisibility => 'श्रेणी दृश्यता';

  @override
  String get mcpToolListPrivacyFilters => 'गोपनीयता फ़िल्टर';

  @override
  String get mcpToolGetTrackingSettings => 'ट्रैकिंग सेटिंग्स';

  @override
  String get mcpToolGetFocusSettings => 'फ़ोकस सेटिंग्स';

  @override
  String get mcpToolGetDailyDigest => 'दैनिक सारांश';

  @override
  String get mcpToolGetInsights => 'इनसाइट्स';

  @override
  String get mcpToolGetHabitProfile => 'आदत प्रोफ़ाइल';

  @override
  String get mcpToolGetWeeklyStory => 'साप्ताहिक कहानी';

  @override
  String get mcpToolGetManualLog => 'मैनुअल समय लॉग';

  @override
  String get mcpToolListDevices => 'अन्य डिवाइस';

  @override
  String get mcpToolGetDeviceUsage => 'अन्य डिवाइस पर उपयोग';

  @override
  String get mcpToolGetExtensionStatus => 'ब्राउज़र एक्सटेंशन की स्थिति';

  @override
  String get mcpToolListBlockedSites => 'ब्लॉक की गई साइटें';

  @override
  String get mcpToolSetCategoryLimit => 'श्रेणी सीमा तय करें';

  @override
  String get mcpToolDeleteCategoryLimit => 'श्रेणी सीमा हटाएँ';

  @override
  String get mcpToolExcludeFromCategoryLimit =>
      'किसी ऐप को श्रेणी सीमा से बाहर करें';

  @override
  String get mcpToolAddManualEntry => 'हाथ से समय दर्ज करें';

  @override
  String get mcpToolDeleteManualEntry => 'मैनुअल समय प्रविष्टि हटाएँ';

  @override
  String get mcpToolStartStopwatch => 'स्टॉपवॉच शुरू करें';

  @override
  String get mcpToolStopStopwatch => 'स्टॉपवॉच रोकें';

  @override
  String get mcpToolSetFocusSettings => 'फ़ोकस सेटिंग्स बदलें';

  @override
  String get mcpToolSetAlertSettings => 'अलर्ट सेटिंग्स बदलें';

  @override
  String get mcpToolSetNotificationTypes => 'सूचना प्रकार बदलें';

  @override
  String get mcpToolSetDailyDigest => 'दैनिक सारांश बदलें';

  @override
  String get mcpToolUpdateCategoryRule => 'श्रेणी नियम संपादित करें';

  @override
  String get mcpToolDeleteCategoryRule => 'श्रेणी नियम हटाएँ';

  @override
  String get mcpToolMoveCategoryRule => 'श्रेणी नियम का क्रम बदलें';

  @override
  String get mcpToolCreateCategory => 'श्रेणी बनाएँ';

  @override
  String get mcpToolRenameItem => 'ऐप या वेबसाइट का नाम बदलें';

  @override
  String get mcpToolSetCategoryVisibility => 'श्रेणी को निजी या छिपा हुआ बनाएँ';

  @override
  String get mcpToolMarkPrivate => 'ऐप या वेबसाइट को निजी चिह्नित करें';

  @override
  String get mcpToolRenameBrowser => 'ब्राउज़र का नाम बदलें';

  @override
  String get mcpToolDismissInsight => 'इनसाइट खारिज करें';

  @override
  String get mcpToolSetBlockingBehavior => 'सीमा पर क्या होगा चुनें';

  @override
  String get mcpToolSetIdleTimeout => 'निष्क्रियता समय सीमा तय करें';

  @override
  String mcpChangeCatLimit(String category, String limit, String previous) {
    return 'श्रेणी “$category” के लिए प्रतिदिन $limit की सीमा तय करें (अभी: $previous)';
  }

  @override
  String mcpChangeCatLimitSoft(String category, String limit, String previous) {
    return 'श्रेणी “$category” के लिए प्रतिदिन $limit की नरम सीमा तय करें (ऐसा ओवरले जिसे आप बंद कर सकते हैं; अभी: $previous)';
  }

  @override
  String mcpChangeCatLimitDelete(String category) {
    return 'श्रेणी “$category” की दैनिक सीमा हटाएँ';
  }

  @override
  String mcpChangeCatLimitExclude(String name, String category) {
    return 'श्रेणी “$category” की सीमा से “$name” को बाहर करें';
  }

  @override
  String mcpChangeCatLimitInclude(String name, String category) {
    return 'श्रेणी “$category” की सीमा में “$name” को फिर शामिल करें';
  }

  @override
  String mcpChangeManualAdd(String minutes, String label) {
    return 'मैनुअल समय लॉग में “$label” के रूप में $minutes दर्ज करें';
  }

  @override
  String mcpChangeManualDelete(String label) {
    return 'मैनुअल समय प्रविष्टि “$label” हटाएँ';
  }

  @override
  String mcpChangeStopwatchStart(String label) {
    return '“$label” के लिए स्टॉपवॉच शुरू करें';
  }

  @override
  String mcpChangeStopwatchStop(String label) {
    return 'स्टॉपवॉच “$label” रोकें और समय दर्ज करें';
  }

  @override
  String mcpChangeFocusSettings(String details) {
    return 'फ़ोकस सेटिंग्स बदलें: $details';
  }

  @override
  String mcpChangeAlertSettings(String details) {
    return 'अलर्ट सेटिंग्स बदलें: $details';
  }

  @override
  String mcpChangeNotificationTypes(String details) {
    return 'सूचनाएँ बदलें: $details';
  }

  @override
  String mcpChangeDigestSet(String hour) {
    return 'दैनिक सारांश $hour पर चालू करें';
  }

  @override
  String get mcpChangeDigestOff => 'दैनिक सारांश बंद करें';

  @override
  String mcpChangeIdle(String seconds) {
    return '$seconds तक इनपुट न होने पर मुझे निष्क्रिय मानें';
  }

  @override
  String get mcpChangeBlockingSoft =>
      'सीमा पूरी होने पर बंद किया जा सकने वाला ओवरले दिखाएँ';

  @override
  String get mcpChangeBlockingNone => 'सीमा पूरी होने पर केवल याद दिलाएँ';

  @override
  String mcpChangeRuleUpdate(String text, String category) {
    return '“$text” का श्रेणी नियम बदलें: अब यह “$category” में जाएगा';
  }

  @override
  String mcpChangeRuleEnable(String text) {
    return '“$text” का श्रेणी नियम चालू करें';
  }

  @override
  String mcpChangeRuleDisable(String text) {
    return '“$text” का श्रेणी नियम बंद करें';
  }

  @override
  String mcpChangeRuleDelete(String text) {
    return '“$text” का श्रेणी नियम हटाएँ';
  }

  @override
  String mcpChangeRuleMove(String text, String position) {
    return '“$text” का श्रेणी नियम स्थान $position पर ले जाएँ';
  }

  @override
  String mcpChangeCategoryCreate(String name) {
    return 'श्रेणी “$name” बनाएँ';
  }

  @override
  String mcpChangeItemRename(String name, String newName) {
    return '“$name” का नाम बदलकर “$newName” करें';
  }

  @override
  String mcpChangeVisibilityPrivate(String category) {
    return 'श्रेणी “$category” को निजी बनाएँ';
  }

  @override
  String mcpChangeVisibilityHidden(String category) {
    return 'श्रेणी “$category” को छिपाएँ';
  }

  @override
  String mcpChangeMarkPrivate(String name) {
    return '“$name” को निजी चिह्नित करें';
  }

  @override
  String mcpChangeBrowserRename(String oldName, String newName) {
    return 'ब्राउज़र “$oldName” का नाम बदलकर “$newName” करें';
  }

  @override
  String mcpChangeInsightDismiss(String title) {
    return 'इनसाइट “$title” खारिज करें';
  }

  @override
  String get mcpChangeFocusShortBreak => 'छोटा ब्रेक शुरू करें';

  @override
  String get mcpChangeFocusLongBreak => 'लंबा ब्रेक शुरू करें';

  @override
  String get mcpUndoStaleValue =>
      'इसके बाद इसे बदल दिया गया है, इसलिए कुछ भी वापस नहीं किया गया।';

  @override
  String get mcpScopeManual => 'मैनुअल समय लॉग';

  @override
  String get mcpScopeManualDescription =>
      'आपके खुद दर्ज किए समय के लिए लिखे लेबल। डिफ़ॉल्ट रूप से बंद।';

  @override
  String get mcpScopeDevices => 'अन्य डिवाइस';

  @override
  String get mcpScopeDevicesDescription =>
      'डिवाइस सिंक के ज़रिए आपके अन्य कंप्यूटरों द्वारा साझा किया गया उपयोग। डिफ़ॉल्ट रूप से बंद।';

  @override
  String get mcpCompactToolsTitle => 'संक्षिप्त टूल सूची';

  @override
  String get mcpCompactToolsDescription =>
      'सहायकों को सभी टूल की जगह टूल समूहों की छोटी सूची दिखाता है, जिससे बहुत सारा संदर्भ बचता है। वे अपने लिए ज़रूरी टूल खुद खोजते हैं। यदि आपका सहायक टूल नहीं ढूँढ पाता तो इसे बंद करें।';

  @override
  String mcpRevokeConfirmTitle(String client) {
    return '$client को हटाएँ?';
  }

  @override
  String mcpRevokeConfirmBody(String client) {
    return '$client की पहुँच तुरंत समाप्त हो जाएगी और उसका टोकन काम करना बंद कर देगा।';
  }

  @override
  String mcpNewTokenConfirmTitle(String client) {
    return '$client के लिए नया टोकन बनाएँ?';
  }

  @override
  String mcpNewTokenConfirmBody(String client) {
    return 'वर्तमान टोकन तुरंत काम करना बंद कर देगा। आपको $client को नया टोकन देना होगा।';
  }

  @override
  String mcpApprovalCountdown(int seconds) {
    return '$seconds सेकंड में समाप्त';
  }

  @override
  String mcpApprovalQueue(int current, int total) {
    return 'अनुरोध $current/$total';
  }

  @override
  String get mcpApprovalSessionNote =>
      '\"30 मिनट के लिए अनुमति\" केवल इस सहायक के इसी प्रकार के बदलाव पर लागू होती है।';

  @override
  String get mcpApprovalCareful =>
      'यह सीमाओं, ब्लॉकिंग, ट्रैकिंग या गोपनीयता के काम करने का तरीका बदलता है। ध्यान से जाँचें।';

  @override
  String get mcpToolOffByDefault =>
      'यह शुरू में बंद रहता है क्योंकि यह सीमाओं, ट्रैकिंग या गोपनीयता के काम करने का तरीका बदलता है।';

  @override
  String get mcpToolNeedsScope =>
      'ऊपर इसका डेटा एक्सेस बंद होने पर उपलब्ध नहीं है।';

  @override
  String get mcpToolsSearch => 'टूल खोजें';

  @override
  String get mcpToolsNoMatch => 'कोई टूल नहीं मिला।';

  @override
  String get mcpPortInvalid => '1024 से 65535 के बीच का पोर्ट दर्ज करें।';

  @override
  String get mcpPortChangeNote =>
      'पोर्ट बदलने से सहायक डिस्कनेक्ट हो जाते हैं। बाद में उनकी कनेक्शन सेटिंग अपडेट करें।';

  @override
  String get mcpShowMore => 'और दिखाएँ';

  @override
  String get mcpShowFewer => 'कम दिखाएँ';

  @override
  String get mcpChangesDescription =>
      'बदलावों को यहाँ 7 दिनों तक पूर्ववत किया जा सकता है।';

  @override
  String get mcpCatOverview => 'अवलोकन और रिपोर्ट';

  @override
  String get mcpCatApps => 'ऐप्स';

  @override
  String get mcpCatWebsites => 'वेबसाइट और ब्राउज़र';

  @override
  String get mcpCatLimits => 'सीमाएँ और अलर्ट';

  @override
  String get mcpCatFocus => 'फ़ोकस टाइमर';

  @override
  String get mcpCatOrganize => 'श्रेणियाँ और नाम';

  @override
  String get mcpCatPrivacy => 'गोपनीयता';

  @override
  String get mcpCatInsights => 'अंतर्दृष्टि';

  @override
  String get mcpCatTimeLog => 'मैन्युअल समय लॉग';

  @override
  String get mcpCatDevices => 'अन्य डिवाइस';

  @override
  String get mcpCatTracking => 'ट्रैकिंग';

  @override
  String get mcpConnectTokenHint =>
      'एक सहायक चुनें और उसका टोकन नीचे भर जाएगा, कॉपी के लिए तैयार। इस अपडेट से पहले बने सहायकों को पहले नया टोकन चाहिए।';

  @override
  String get mcpShowToken => 'टोकन दिखाएँ';

  @override
  String get mcpConnectChoose => 'भरने के लिए सहायक';

  @override
  String get mcpConnectPlaceholder => 'प्लेसहोल्डर (टोकन के बिना)';

  @override
  String get aiButtonLabel => 'सहायक';

  @override
  String get aiButtonTooltip => 'AI सहायक खोलें';

  @override
  String get aiPageTitle => 'सहायक';

  @override
  String get aiNewChat => 'नई चैट';

  @override
  String get aiHistory => 'चैट';

  @override
  String get aiSettingsButton => 'AI सेटिंग';

  @override
  String get aiChangeModel => 'मॉडल बदलें';

  @override
  String get aiGreeting => 'आप क्या देखना चाहते हैं?';

  @override
  String get aiGreetingSub =>
      'अपने स्क्रीन टाइम के बारे में पूछें। सहायक आपका उपयोग पढ़ता है और केवल आपकी मंज़ूरी से सीमाएँ और सेटिंग बदलता है।';

  @override
  String get aiStarterWeekTitle => 'मेरा हफ़्ता कैसा रहा?';

  @override
  String get aiStarterWeekArea => 'सारांश';

  @override
  String get aiStarterWeekPrompt =>
      'इस हफ़्ते के मेरे स्क्रीन टाइम की संक्षिप्त समीक्षा दें: कुल समय, मेरे शीर्ष ऐप और वेबसाइट, और पिछले हफ़्ते से तुलना।';

  @override
  String get aiStarterDistractTitle => 'मुझे सबसे ज़्यादा क्या भटकाता है?';

  @override
  String get aiStarterDistractArea => 'ऐप और वेबसाइट';

  @override
  String get aiStarterDistractPrompt =>
      'कौन-से ऐप और वेबसाइट मेरा सबसे ज़्यादा समय लेते हैं जबकि वे उपयोगी नहीं हैं? आँकड़े दिखाएँ और पैटर्न बताएँ, जैसे दिन का समय।';

  @override
  String get aiStarterLimitsTitle => 'सही सीमाएँ सुझाएँ';

  @override
  String get aiStarterLimitsArea => 'सीमाएँ';

  @override
  String get aiStarterLimitsPrompt =>
      'मेरे हाल के उपयोग को देखकर उन ऐप और वेबसाइट के लिए उचित दैनिक सीमाएँ सुझाएँ जिन पर मैं सबसे ज़्यादा समय बिताता हूँ। हर एक की वजह बताएँ और कुछ भी सेट करने से पहले मुझसे पूछें।';

  @override
  String get aiStarterFocusTitle => 'मेरा फ़ोकस समय योजनाबद्ध करें';

  @override
  String get aiStarterFocusArea => 'फ़ोकस';

  @override
  String get aiStarterFocusPrompt =>
      'मैं आमतौर पर कब सबसे ज़्यादा सक्रिय रहता हूँ और क्या मुझे भटकाता है, इसके आधार पर कल के लिए फ़ोकस शेड्यूल सुझाएँ।';

  @override
  String get aiComposerHint => 'अपने स्क्रीन टाइम के बारे में पूछें…';

  @override
  String get aiSend => 'भेजें';

  @override
  String get aiStop => 'रोकें';

  @override
  String aiPrivacyRemote(String provider) {
    return 'जवाब $provider से आते हैं। सहायक जो स्क्रीन टाइम डेटा पढ़ता है, वह उसे भेजा जाता है।';
  }

  @override
  String get aiPrivacyLocal =>
      'यह इस कंप्यूटर पर चलता है। इंटरनेट पर कुछ नहीं भेजा जाता।';

  @override
  String get aiSetupTitle => 'मॉडल कनेक्ट करें';

  @override
  String get aiSetupBody =>
      'अपनी API कुंजी जोड़ें, या इस कंप्यूटर पर चलने वाला मॉडल उपयोग करें। जब तक आप ऐसा नहीं करते, कहीं कुछ नहीं भेजा जाता।';

  @override
  String get aiSetupAdd => 'प्रदाता जोड़ें';

  @override
  String get aiSetupLocal => 'लोकल मॉडल उपयोग करें';

  @override
  String get aiSetupLocalMissing =>
      'localhost:11434 पर कोई लोकल मॉडल सर्वर नहीं मिला। Ollama शुरू करें या प्रदाता हाथ से जोड़ें।';

  @override
  String aiSetupLocalFound(int count) {
    return 'Ollama मिला, $count मॉडल के साथ।';
  }

  @override
  String get aiNoModelTitle => 'मॉडल चुनें';

  @override
  String get aiNoModelBody =>
      'इस प्रदाता के लिए अभी कोई मॉडल चुना नहीं गया है। AI सेटिंग खोलें और मॉडल प्राप्त करें या जोड़ें।';

  @override
  String aiConsentTitle(String provider) {
    return 'अपना डेटा $provider को भेजें?';
  }

  @override
  String aiConsentBody(String provider) {
    return 'जवाब देने के लिए, सहायक जो पढ़ता है (जैसे ऐप और वेबसाइट के नाम और बिताया गया समय) उसे $provider को भेजता है। निजी और छिपे हुए आइटम कभी शामिल नहीं किए जाते। वह क्या पढ़ सकता है, यह आप AI सेटिंग में तय करते हैं।';
  }

  @override
  String get aiConsentAllow => 'अनुमति दें';

  @override
  String get aiConsentReview => 'देखें कि वह क्या पढ़ सकता है';

  @override
  String aiSteps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count चरण',
      one: '1 चरण',
    );
    return '$_temp0';
  }

  @override
  String get aiStepDenied => 'अस्वीकृत';

  @override
  String get aiStepFailed => 'विफल';

  @override
  String aiStepRunning(String tool) {
    return '$tool चल रहा है…';
  }

  @override
  String get aiThinking => 'सोच रहा है…';

  @override
  String get aiCopy => 'कॉपी करें';

  @override
  String get aiCopied => 'कॉपी हो गया';

  @override
  String get aiRegenerate => 'फिर से कोशिश करें';

  @override
  String get aiEditMessage => 'संपादित करें';

  @override
  String get aiEditSend => 'फिर से भेजें';

  @override
  String get aiCancel => 'रद्द करें';

  @override
  String get aiCutOff => 'यह जवाब बीच में कट गया।';

  @override
  String get aiStoppedNote => 'रोक दिया गया।';

  @override
  String get aiChangesNotUndone =>
      'सहायक द्वारा किए जा चुके बदलाव वापस नहीं होते। आप उन्हें AI सेटिंग में पूर्ववत कर सकते हैं।';

  @override
  String get aiRetry => 'फिर कोशिश करें';

  @override
  String aiRetrying(int seconds) {
    return '$seconds सेकंड में फिर कोशिश होगी…';
  }

  @override
  String get aiToolsUnsupported =>
      'यह मॉडल टूल का उपयोग नहीं कर सकता, इसलिए वह चैट कर सकता है लेकिन आपका डेटा नहीं पढ़ सकता। इसके लिए कोई दूसरा मॉडल चुनें।';

  @override
  String get aiErrAuth =>
      'कुंजी अस्वीकार कर दी गई। AI सेटिंग में API कुंजी जाँचें।';

  @override
  String get aiErrRate =>
      'बहुत ज़्यादा अनुरोध या क्रेडिट खत्म। बाद में कोशिश करें।';

  @override
  String get aiErrNotFound =>
      'पता या मॉडल नहीं मिला। AI सेटिंग में उन्हें जाँचें।';

  @override
  String get aiErrContext =>
      'यह बातचीत मॉडल के लिए बहुत लंबी है। नई चैट शुरू करें।';

  @override
  String aiErrBad(String detail) {
    return 'प्रदाता ने अनुरोध अस्वीकार कर दिया: $detail';
  }

  @override
  String get aiErrServer =>
      'प्रदाता में कोई समस्या आई। थोड़ी देर में फिर कोशिश करें।';

  @override
  String get aiErrNetwork =>
      'प्रदाता तक नहीं पहुँचा जा सका। अपना कनेक्शन और पता जाँचें।';

  @override
  String get aiErrMalformed =>
      'प्रदाता ने ऐसा जवाब भेजा जिसे पढ़ा नहीं जा सका।';

  @override
  String get aiErrFiltered => 'मॉडल ने इसका जवाब देने से मना कर दिया।';

  @override
  String get aiApprovalTitle => 'सहायक एक बदलाव करना चाहता है';

  @override
  String get aiHistoryEmpty => 'अभी कोई सहेजी हुई चैट नहीं है।';

  @override
  String get aiHistoryOff =>
      'चैट सहेजी नहीं जा रहीं। इसे AI सेटिंग में चालू कर सकते हैं।';

  @override
  String get aiHistorySearch => 'चैट खोजें';

  @override
  String get aiHistoryRename => 'नाम बदलें';

  @override
  String get aiHistoryDelete => 'हटाएँ';

  @override
  String get aiDeleteChatTitle => 'यह चैट हटाएँ?';

  @override
  String get aiDeleteChatBody =>
      'यह इस डिवाइस से हटा दी जाएगी और वापस नहीं लाई जा सकती।';

  @override
  String get aiUntitledChat => 'नई चैट';

  @override
  String get aiSettingsTitle => 'AI सेटिंग';

  @override
  String get aiSettingsBack => 'चैट पर वापस जाएँ';

  @override
  String get aiTabProviders => 'प्रदाता';

  @override
  String get aiTabAssistant => 'सहायक';

  @override
  String get aiTabAccess => 'डेटा पहुँच';

  @override
  String get aiTabTools => 'टूल';

  @override
  String get aiTabMcp => 'MCP सर्वर';

  @override
  String get aiProvidersIntro =>
      'किसी भी प्रदाता के साथ अपना खाता उपयोग करें। कुंजियाँ इस डिवाइस पर ही रहती हैं।';

  @override
  String get aiProvidersEmpty => 'अभी कोई प्रदाता नहीं है।';

  @override
  String get aiAddProvider => 'प्रदाता जोड़ें';

  @override
  String get aiEditProvider => 'संपादित करें';

  @override
  String get aiProviderPreset => 'प्रदाता';

  @override
  String get aiProviderName => 'नाम';

  @override
  String get aiProviderType => 'API प्रकार';

  @override
  String get aiTypeOpenai => 'OpenAI-संगत';

  @override
  String get aiTypeAnthropic => 'Anthropic';

  @override
  String get aiTypeGoogle => 'Google Gemini';

  @override
  String get aiProviderUrl => 'पता';

  @override
  String get aiProviderUrlInvalid =>
      'पूरा पता दर्ज करें, जैसे https://api.example.com/v1';

  @override
  String aiProviderFinalUrl(String url) {
    return 'अनुरोध यहाँ जाते हैं: $url';
  }

  @override
  String get aiProviderPlainHttp =>
      'यह पता एन्क्रिप्टेड नहीं है। इसे केवल इस कंप्यूटर के किसी प्रोग्राम या भरोसेमंद नेटवर्क के लिए उपयोग करें।';

  @override
  String get aiProviderKey => 'API कुंजी';

  @override
  String get aiProviderKeySaved =>
      'एक कुंजी सहेजी हुई है। बदलने के लिए नई कुंजी लिखें।';

  @override
  String get aiProviderKeyNone => 'इस प्रदाता के लिए कुंजी की ज़रूरत नहीं है।';

  @override
  String get aiProviderGetKey => 'कुंजी प्राप्त करें';

  @override
  String get aiProviderKeyChangedNote =>
      'पता बदलने पर सहेजी हुई कुंजी हट जाती है, ताकि वह कभी किसी दूसरे होस्ट को न भेजी जाए।';

  @override
  String get aiProviderKeyFailed =>
      'यह कंप्यूटर कुंजी को सुरक्षित रूप से संग्रहीत नहीं कर सका, इसलिए कुछ भी सहेजा नहीं गया।';

  @override
  String get aiProviderTest => 'कनेक्शन जाँचें';

  @override
  String get aiProviderTestOk => 'कनेक्ट हो गया।';

  @override
  String get aiProviderFetchModels => 'मॉडल प्राप्त करें';

  @override
  String aiProviderFetched(int count) {
    return '$count मॉडल मिले।';
  }

  @override
  String get aiProviderModels => 'चैट में मॉडल';

  @override
  String get aiProviderModelsHint =>
      'जिन मॉडल को आप चैट में चुनना चाहते हैं उन पर निशान लगाएँ।';

  @override
  String get aiProviderNoModelList =>
      'इस सेवा ने अपने मॉडल की सूची नहीं दी। नीचे नाम से एक जोड़ें।';

  @override
  String get aiProviderAddModel => 'नाम से मॉडल जोड़ें';

  @override
  String get aiProviderAddModelHint => 'मॉडल का नाम';

  @override
  String get aiProviderDefault => 'डिफ़ॉल्ट';

  @override
  String get aiProviderLocalBadge => 'इस कंप्यूटर पर';

  @override
  String get aiProviderSave => 'सहेजें';

  @override
  String get aiProviderRemove => 'प्रदाता हटाएँ';

  @override
  String aiProviderRemoveConfirm(String name) {
    return '$name हटाएँ? उसकी सहेजी हुई कुंजी मिटा दी जाएगी।';
  }

  @override
  String get aiProviderNameRequired => 'प्रदाता को एक नाम दें।';

  @override
  String get aiAllowWritesTitle => 'बदलाव की अनुमति दें';

  @override
  String get aiAllowWritesDesc =>
      'सहायक को सीमाएँ और सेटिंग बदलने दें। हर बदलाव के लिए फिर भी आपकी मंज़ूरी चाहिए।';

  @override
  String get aiSaveHistoryTitle => 'इस डिवाइस पर चैट सहेजें';

  @override
  String get aiSaveHistoryDesc =>
      'बातचीत रखें ताकि आप उन्हें फिर खोल सकें। बंद करने पर कुछ नहीं सहेजा जाएगा।';

  @override
  String get aiMaxStepsTitle => 'प्रति जवाब चरण';

  @override
  String get aiMaxStepsDesc =>
      'एक सवाल के लिए सहायक कितनी बार टूल कॉल कर सकता है।';

  @override
  String get aiInstructionsTitle => 'आपके निर्देश';

  @override
  String get aiInstructionsDesc =>
      'हर चैट में जोड़े जाते हैं, जैसे आप जवाब किस तरह लिखे जाना पसंद करते हैं।';

  @override
  String get aiInstructionsHint =>
      'उदाहरण: जवाब छोटे रखें और सेकंड के बजाय मिनट में बताएँ।';

  @override
  String get aiCompactTitle => 'संक्षिप्त टूल सूची';

  @override
  String get aiCompactDesc =>
      'टूल की छोटी सूची भेजता है और बाकी सहायक खुद खोजता है। बहुत कम टोकन लगते हैं।';

  @override
  String get aiClearChats => 'सभी चैट हटाएँ';

  @override
  String get aiClearChatsConfirm =>
      'सभी सहेजी हुई चैट हटाएँ? यह पूर्ववत नहीं हो सकता।';

  @override
  String get aiClearChatsDone => 'सभी चैट हटा दी गईं।';

  @override
  String get aiAccessIntro =>
      'सहायक क्या पढ़ सकता है। यह इससे अलग है कि अन्य ऐप MCP सर्वर के ज़रिए क्या पढ़ सकते हैं।';

  @override
  String get aiConsentedTitle =>
      'वे प्रदाता जिन्हें आपने डेटा पाने की अनुमति दी';

  @override
  String get aiConsentedNone => 'अभी कोई नहीं।';

  @override
  String get aiConsentRevoke => 'फिर से पूछें';

  @override
  String get aiToolsIntro =>
      'अलग-अलग टूल बंद करें, या बदलावों के लिए हमेशा पूछना तय करें। संवेदनशील टूल शुरू में बंद रहते हैं।';

  @override
  String get aiToolsNone => 'यहाँ कोई टूल उपलब्ध नहीं है।';

  @override
  String get aiWebReadOnly =>
      'ब्राउज़र एक्सटेंशन में सहायक वेबसाइट का समय पढ़ सकता है लेकिन कुछ बदल नहीं सकता।';

  @override
  String get aiCardTitle => 'AI सहायक';

  @override
  String get aiCardDescription =>
      'अपनी API कुंजी से अपने स्क्रीन टाइम के बारे में मॉडल से चैट करें, और अन्य ऐप को MCP के ज़रिए कनेक्ट होने दें।';

  @override
  String get aiCardOpen => 'AI सेटिंग खोलें';

  @override
  String aiCardStatusProvider(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count प्रदाता सेट हैं',
      one: '1 प्रदाता सेट है',
    );
    return '$_temp0';
  }

  @override
  String get aiCardStatusNone => 'अभी कोई प्रदाता सेट नहीं है';

  @override
  String get aiEffortLabel => 'तर्क';

  @override
  String get aiEffortAuto => 'ऑटो';

  @override
  String get aiEffortOff => 'बंद';

  @override
  String get aiEffortLow => 'कम';

  @override
  String get aiEffortMedium => 'मध्यम';

  @override
  String get aiEffortHigh => 'अधिक';

  @override
  String get aiEffortHint =>
      'जवाब देने से पहले मॉडल कितना सोचता है। जितना ज़्यादा, उतना धीमा और ज़्यादा टोकन लगते हैं। हर मॉडल इसे सपोर्ट नहीं करता।';

  @override
  String get aiProfileTitle => 'आपके बारे में';

  @override
  String get aiProfileDesc =>
      'हर चैट में सहायक के साथ साझा किया जाता है ताकि वह आपको संबोधित कर सके और आपके तरीके से जवाब दे।';

  @override
  String get aiProfileNameHint => 'वह आपको क्या कहकर बुलाए?';

  @override
  String get aiProfileAboutHint =>
      'उसे क्या पता होना चाहिए: आपके लक्ष्य, दिनचर्या, आप क्या कम करना चाहते हैं।';

  @override
  String get aiMemoryTitle => 'मेमोरी';

  @override
  String get aiMemoryDesc =>
      'छोटे नोट जो सहायक हर चैट में याद रखता है। वे इसी डिवाइस पर रहते हैं और हर संदेश के साथ आपके प्रदाता को जाते हैं।';

  @override
  String get aiMemoryEnableTitle => 'मेमोरी इस्तेमाल करें';

  @override
  String get aiMemoryAdd => 'नोट जोड़ें';

  @override
  String get aiMemoryHint =>
      'उदाहरण: मैं 9 से 12 पढ़ाई करता हूँ, उस समय सीमाएँ न सुझाएँ।';

  @override
  String get aiMemoryEmpty => 'अभी कोई नोट नहीं।';

  @override
  String get aiMemoryRemove => 'हटाएँ';

  @override
  String get aiMemoryFull => 'मेमोरी भरी है। नया जोड़ने के लिए कोई नोट हटाएँ।';

  @override
  String get aiAutoCompactTitle => 'लंबी चैट का सारांश बनाएँ';

  @override
  String get aiAutoCompactDesc =>
      'चैट लंबी होने पर पुराने संदेश एक छोटे सारांश से बदल दिए जाते हैं ताकि बातचीत चलती रहे। पूरी चैट स्क्रीन पर बनी रहती है।';

  @override
  String get aiCompacting => 'पिछली बातचीत का सारांश बन रहा है…';

  @override
  String get aiRemember => 'यह याद रखें';

  @override
  String get aiRemembered => 'मेमोरी में सहेजा गया';

  @override
  String get aiConnectLink => 'Claude, ChatGPT या कोई और ऐप इस्तेमाल करें';

  @override
  String get aiConnectTitle => 'अपना AI ऐप Scolect के साथ इस्तेमाल करें';

  @override
  String get aiConnectIntro =>
      'क्या आप पहले से Claude, ChatGPT या Cursor जैसा AI ऐप इस्तेमाल करते हैं? आप उसे अपना स्क्रीन टाइम देखने दे सकते हैं, ताकि यहाँ की बजाय वहीं सवाल पूछ सकें। इसमें करीब एक मिनट लगता है।';

  @override
  String get aiConnectStep1Title => 'इस कंप्यूटर पर अन्य ऐप को अनुमति दें';

  @override
  String get aiConnectStep1Body =>
      'यह केवल इस कंप्यूटर पर एक स्थानीय कनेक्शन खोलता है, ताकि केवल आपके सेट किए ऐप ही Scolect से आपका उपयोग माँग सकें। Scolect खुद इंटरनेट पर कुछ नहीं भेजता; आपका जोड़ा ऐप जो पढ़ता है उसे अपने AI प्रोवाइडर के साथ साझा कर सकता है। आप इसे कभी भी बंद कर सकते हैं।';

  @override
  String get aiConnectStep2Title => 'अपना ऐप चुनें और सेटअप कॉपी करें';

  @override
  String get aiConnectStep2Body =>
      'सूची से अपना ऐप चुनें। Scolect ठीक-ठीक बताता है कि क्या कॉपी करना है और कहाँ चिपकाना है।';

  @override
  String get aiConnectStep3Title => 'इसे चिपकाएँ और अपना ऐप दोबारा शुरू करें';

  @override
  String get aiConnectStep3Body =>
      'फिर उससे कुछ ऐसा पूछें: \"इस हफ़्ते मैंने YouTube पर कितना समय बिताया?\"';

  @override
  String get aiConnectStep4Title => 'नियंत्रण आपके पास है';

  @override
  String get aiConnectStep4Body =>
      'ऐप सिर्फ़ वही पढ़ सकते हैं जो आप अनुमति दें, और कुछ भी बदलने से पहले Scolect आपसे पूछता है।';

  @override
  String get aiConnectOn => 'अन्य ऐप कनेक्ट कर सकते हैं';

  @override
  String get aiConnectOff => 'अन्य ऐप कनेक्ट नहीं कर सकते';

  @override
  String get aiConnectOpenSetup => 'मेरा ऐप चुनें और सेटअप कॉपी करें';

  @override
  String get aiConnectClose => 'बंद करें';

  @override
  String get aiSetupConnectChip => 'मॉडल कनेक्ट करें';

  @override
  String get aiToolHelp => 'मदद गाइड देखी';

  @override
  String get aiToolRemember => 'मेमोरी में एक नोट सहेजा';

  @override
  String get aiToolForget => 'मेमोरी से एक नोट हटाया';

  @override
  String get aiCodeCopy => 'कोड कॉपी करें';

  @override
  String get aiPrivateChat => 'निजी चैट (सहेजी नहीं जाएगी)';

  @override
  String get aiPrivateBanner => 'निजी चैट: यह बातचीत सहेजी नहीं जाएगी।';

  @override
  String get aiMoreMenu => 'और';

  @override
  String get aiCopyChat => 'चैट को Markdown के रूप में कॉपी करें';

  @override
  String get aiChatCopied => 'चैट कॉपी हो गई';

  @override
  String get aiWhatIsSent => 'क्या भेजा जाता है';

  @override
  String get aiSentTitle => 'मॉडल को क्या मिलता है';

  @override
  String get aiSentBody =>
      'हर संदेश के साथ, आपके चुने प्रदाता को नीचे के निर्देश, अब तक की बातचीत और उपयोग किए गए टूल के परिणाम मिलते हैं। इसके अलावा कुछ भी आपके कंप्यूटर से बाहर नहीं जाता।';

  @override
  String get aiSentNothing =>
      'क्या भेजा जाता है यह देखने के लिए पहले एक संदेश भेजें।';

  @override
  String aiSentTools(int count) {
    return 'उपलब्ध टूल ($count)';
  }

  @override
  String get aiSentSystem => 'निर्देश';

  @override
  String aiTokensUsed(String amount) {
    return 'इस चैट में $amount टोकन इस्तेमाल हुए';
  }

  @override
  String get aiAutoDeleteTitle => 'पुरानी चैट हटाएँ';

  @override
  String get aiAutoDeleteDesc =>
      'इससे पुरानी सहेजी गई चैट अपने आप हट जाती हैं। पिन की गई चैट बनी रहती हैं।';

  @override
  String get aiAutoDeleteNever => 'कभी नहीं';

  @override
  String aiAutoDeleteDays(int count) {
    return '$count दिन बाद';
  }

  @override
  String get aiWizardStart => 'गाइड के साथ सेट अप करें';

  @override
  String aiWizardStep(int step, int total) {
    return 'चरण $step/$total';
  }

  @override
  String get aiWizardPickTitle => 'आप कौन सा मॉडल इस्तेमाल करना चाहते हैं?';

  @override
  String get aiWizardPickBody =>
      'असिस्टेंट को सोचने के लिए एक मॉडल चाहिए। एक चुनें; आप इसे कभी भी बदल सकते हैं।';

  @override
  String get aiWizardLocalName => 'इस कंप्यूटर पर';

  @override
  String get aiWizardLocalDesc =>
      'Ollama के साथ आपके कंप्यूटर पर चलता है। निजी, बिना खाते या कुंजी के।';

  @override
  String get aiWizardCloudDesc =>
      'कंपनी के क्लाउड से। खाता और कुंजी चाहिए; इस्तेमाल का शुल्क लग सकता है।';

  @override
  String get aiWizardOther => 'कुछ और…';

  @override
  String aiWizardKeyTitle(String name) {
    return 'अपनी $name कुंजी जोड़ें';
  }

  @override
  String aiWizardKeyBody(String name) {
    return 'कुंजी एक पासवर्ड जैसी है जिससे Scolect आपकी ओर से $name से बात कर सके। उनकी वेबसाइट पर बनाएँ और यहाँ पेस्ट करें।';
  }

  @override
  String aiWizardGetKey(String name) {
    return '$name का कुंजी पेज खोलें';
  }

  @override
  String get aiWizardKeyHint => 'अपनी कुंजी यहाँ पेस्ट करें';

  @override
  String get aiWizardKeyStays =>
      'आपकी कुंजी इस कंप्यूटर पर सुरक्षित रखी जाती है और सिर्फ़ इसी कंपनी को भेजी जाती है।';

  @override
  String get aiWizardLocalBody =>
      'पहले Ollama इंस्टॉल करके चालू करें, फिर आगे दबाएँ। Scolect इसे इसी कंप्यूटर पर खोजेगा।';

  @override
  String get aiWizardNext => 'आगे';

  @override
  String get aiWizardBack => 'पीछे';

  @override
  String get aiWizardModelsTitle => 'अपने मॉडल चुनें';

  @override
  String get aiWizardModelsBody =>
      'एक या अधिक चुनें। चैट में इनके बीच बदल सकते हैं।';

  @override
  String aiWizardPrivacy(String name) {
    return 'जब आप सवाल पूछते हैं, तो ज़रूरी डेटा (जैसे ऐप के नाम और समय) $name को भेजा जाता है। असिस्टेंट की सेटिंग में आप सीमित कर सकते हैं कि वह क्या पढ़े।';
  }

  @override
  String get aiWizardFinish => 'चैट शुरू करें';

  @override
  String get aiWizardNoModels =>
      'कनेक्ट हो गया, पर कोई मॉडल सूचीबद्ध नहीं हुआ। इसे बंद करके सेटिंग में हाथ से जोड़ें।';

  @override
  String get aiWizardKeyMissing => 'पहले अपनी कुंजी पेस्ट करें।';

  @override
  String get aiHistoryPin => 'पिन करें';

  @override
  String get aiHistoryUnpin => 'पिन हटाएँ';

  @override
  String get aiDisclaimerTitle => 'अपना AI मॉडल इस्तेमाल करें';

  @override
  String get aiDisclaimerBody =>
      'Scolect ओपन-सोर्स सॉफ़्टवेयर है और AI मॉडल या इन्फ़रेंस उपलब्ध नहीं कराता। सहायक का उपयोग करने के लिए अपना प्रोवाइडर और API कुंजी जोड़ें। आप जो भी इस्तेमाल करते हैं वह आपके चुने हुए प्रोवाइडर को भेजा जाता है, जिसमें आपके संदेश, प्रोफ़ाइल, स्मृति और टूल के परिणाम शामिल हैं। हम आपका डेटा एकत्र नहीं करते और वह आपके डिवाइस पर रहता है, पर प्रोवाइडर को जवाब देने के लिए ज़रूरी जानकारी मिलती है।';

  @override
  String get aiDisclaimerDismiss => 'समझ गया';

  @override
  String get aiAgentTitle => 'सहायक का व्यक्तित्व';

  @override
  String get aiAgentDesc =>
      'सहायक को एक नाम दें और तय करें कि वह कैसे बोलता और व्यवहार करता है।';

  @override
  String get aiAgentNameHint => 'वह खुद को क्या कहे?';

  @override
  String get aiPersonaLabel => 'व्यक्तित्व';

  @override
  String get aiPersonaBalanced => 'संतुलित';

  @override
  String get aiPersonaFriendly => 'दोस्ताना';

  @override
  String get aiPersonaConcise => 'संक्षिप्त';

  @override
  String get aiPersonaCoach => 'कोच';

  @override
  String get aiPersonaDirect => 'सीधा';

  @override
  String get aiPersonaCustomHint =>
      'लिखें कि वह कैसे बोले और व्यवहार करे। उदाहरण: धैर्यवान, आसान शब्दों का प्रयोग करता है, एक बार में एक सवाल पूछता है।';

  @override
  String get aiDisplayTitle => 'चैट प्रदर्शन';

  @override
  String get aiShowToolsTitle => 'टूल कॉल दिखाएँ';

  @override
  String get aiShowToolsDesc =>
      'सहायक ने जो चरण चलाए और कौन-से टूल इस्तेमाल किए, उन्हें दिखाएँ।';

  @override
  String get aiShowThinkingTitle => 'प्रगति दिखाएँ';

  @override
  String get aiShowThinkingDesc =>
      'सहायक के जवाब देते समय सोच, पुनः प्रयास और टूल चलने की स्थिति दिखाएँ।';

  @override
  String get aiShowTokensTitle => 'टोकन गिनती दिखाएँ';

  @override
  String get aiShowTokensDesc =>
      'इस चैट ने कितने टोकन इस्तेमाल किए, यह दिखाएँ।';

  @override
  String get aiShowStartersTitle => 'नई चैट में सुझाव दिखाएँ';

  @override
  String get aiShowStartersDesc => 'चैट खाली होने पर उदाहरण प्रश्न दिखाएँ।';

  @override
  String get aiShowFollowUpsTitle => 'फ़ॉलो-अप प्रश्न दिखाएँ';

  @override
  String get aiShowFollowUpsDesc => 'जवाब के नीचे अगले सुझाए गए प्रश्न दिखाएँ।';

  @override
  String get aiContextTitle => 'कॉन्टेक्स्ट सीमा';

  @override
  String get aiContextDesc =>
      'मॉडल एक बार में कितनी बातचीत रख सकता है। ऑटो मॉडल की ज्ञात सीमा का उपयोग करता है।';

  @override
  String get aiContextAuto => 'ऑटो';

  @override
  String get countBackgroundAudioTitle =>
      'दूसरे टैब में आवाज़ चला रही साइटें गिनें';

  @override
  String get countBackgroundAudioDescription =>
      'उस साइट का समय भी गिनें जो किसी ऐसे टैब में ऑडियो या वीडियो चला रही है जिसे आप देख नहीं रहे, जैसे काम करते हुए सुना जाने वाला संगीत या वीडियो। डिफ़ॉल्ट रूप से बंद।';

  @override
  String get guardianSectionTitle => 'अभिभावक नियंत्रण';

  @override
  String get guardianStatusOff => 'बंद';

  @override
  String get guardianStatusLocked => 'चालू, लॉक';

  @override
  String get guardianStatusUnlocked => 'चालू, अनलॉक';

  @override
  String get guardianIntro =>
      'सीमाओं, ब्लॉकिंग और ट्रैकिंग को अभिभावक PIN से लॉक करें। PIN के बिना कोई भी सीमा बढ़ा या हटा नहीं सकता, उपयोग छिपा नहीं सकता, बैकअप पुनर्स्थापित नहीं कर सकता और न ही किसी सहायक को सेटिंग्स बदलने दे सकता है।';

  @override
  String get guardianAdminNote =>
      'यह केवल सामान्य (गैर-एडमिन) खाते पर ही कारगर है। एडमिन अधिकार वाला व्यक्ति फिर भी Scolect को बंद या हटा सकता है; ऐसे प्रयास नीचे लॉग में दर्ज होते हैं।';

  @override
  String get guardianEnableTitle => 'अभिभावक नियंत्रण चालू करें';

  @override
  String get guardianEnableDescription =>
      'एक PIN चुनें और रिकवरी कोड ऐसी जगह रखें जहाँ बच्चा न देख सके।';

  @override
  String get guardianEnableAction => 'सेट करें';

  @override
  String get guardianDisableTitle => 'अभिभावक नियंत्रण बंद करें';

  @override
  String get guardianDisableDescription =>
      'PIN हटाता है और हर सेटिंग अनलॉक करता है।';

  @override
  String get guardianDisableAction => 'बंद करें';

  @override
  String get guardianUnlockTitle => 'सेटिंग्स अनलॉक करें';

  @override
  String get guardianUnlockDescription =>
      'सीमाएँ, ब्लॉकिंग, ट्रैकिंग और सहायक बदलने के लिए आवश्यक।';

  @override
  String get guardianUnlockAction => 'अनलॉक करें';

  @override
  String get guardianLockNow => 'अभी लॉक करें';

  @override
  String get guardianLockedTitle => 'अभिभावक PIN आवश्यक है';

  @override
  String get guardianLockedDescription =>
      'अभिभावक नियंत्रण चालू है। जारी रखने के लिए अभिभावक PIN दर्ज करें।';

  @override
  String get guardianPinPlaceholder => 'अभिभावक PIN';

  @override
  String get guardianPinWrong => 'गलत PIN।';

  @override
  String guardianPinLockedOut(int minutes) {
    return 'बहुत अधिक प्रयास। $minutes मिनट बाद फिर कोशिश करें।';
  }

  @override
  String get guardianForgotPin => 'PIN भूल गए?';

  @override
  String get guardianNewPinPlaceholder => 'नया PIN (कम से कम 4 अक्षर)';

  @override
  String get guardianConfirmPinPlaceholder => 'PIN दोबारा दर्ज करें';

  @override
  String get guardianPinTooShort => 'कम से कम 4 अक्षर इस्तेमाल करें।';

  @override
  String get guardianPinMismatch => 'दोनों PIN मेल नहीं खाते।';

  @override
  String get guardianChangePinTitle => 'PIN बदलें';

  @override
  String get guardianChangePinDescription => 'मौजूदा PIN आवश्यक है।';

  @override
  String get guardianCurrentPinPlaceholder => 'मौजूदा PIN';

  @override
  String get guardianRecoveryTitle => 'अपना रिकवरी कोड सहेजें';

  @override
  String get guardianRecoveryDescription =>
      'PIN भूल जाने पर यह कोड उसे रीसेट करता है। इसे केवल एक बार दिखाया जाता है। यदि PIN और कोड दोनों खो जाएँ, तो एकमात्र उपाय Scolect का डेटा रीसेट करना है।';

  @override
  String get guardianRecoverySaved => 'मैंने कोड सहेज लिया है';

  @override
  String get guardianRecoveryEnterCode => 'रिकवरी कोड';

  @override
  String get guardianRecoveryAction => 'PIN रीसेट करें';

  @override
  String get guardianRecoveryWrong => 'यह कोड सही नहीं है।';

  @override
  String get guardianDoneAction => 'हो गया';

  @override
  String get guardianBlockingNote =>
      'ब्लॉकिंग को सख्त कर दिया गया है ताकि सीमाएँ लागू हों, सिर्फ़ सूचित न की जाएँ।';

  @override
  String get guardianDowntimeTitle => 'डाउनटाइम';

  @override
  String get guardianDowntimeDescription =>
      'नीचे दी गई समय-अवधियों में अनुमत ऐप्स को छोड़कर हर ऐप ब्लॉक करें, जैसे रात में या स्कूल के समय।';

  @override
  String get guardianDowntimeAddWindow => 'समय-अवधि जोड़ें';

  @override
  String get guardianDowntimeEditWindow => 'समय-अवधि संपादित करें';

  @override
  String get guardianDowntimeName => 'नाम';

  @override
  String get guardianDowntimeDays => 'दिन';

  @override
  String get guardianDowntimeFrom => 'से';

  @override
  String get guardianDowntimeTo => 'तक';

  @override
  String get guardianDowntimeNoWindows => 'अभी कोई डाउनटाइम अवधि नहीं है।';

  @override
  String get guardianDowntimeNameDefault => 'डाउनटाइम';

  @override
  String get guardianAllowedAppsTitle => 'हमेशा अनुमत ऐप्स';

  @override
  String get guardianAllowedAppsDescription =>
      'डाउनटाइम के दौरान इस्तेमाल हो सकने वाले ऐप्स के नाम या आईडी, कॉमा से अलग करें। Finder, Explorer और Scolect हमेशा अनुमत हैं।';

  @override
  String get guardianSave => 'सहेजें';

  @override
  String get guardianDelete => 'हटाएँ';

  @override
  String get guardianDayMon => 'सोम';

  @override
  String get guardianDayTue => 'मंगल';

  @override
  String get guardianDayWed => 'बुध';

  @override
  String get guardianDayThu => 'गुरु';

  @override
  String get guardianDayFri => 'शुक्र';

  @override
  String get guardianDaySat => 'शनि';

  @override
  String get guardianDaySun => 'रवि';

  @override
  String get guardianRequestsTitle => 'अधिक समय के अनुरोध';

  @override
  String get guardianRequestsEmpty => 'कोई अनुरोध लंबित नहीं।';

  @override
  String guardianRequestWants(String app) {
    return '$app को और समय चाहिए।';
  }

  @override
  String get guardianGrant15 => '15 मिनट';

  @override
  String get guardianGrant60 => '1 घंटा';

  @override
  String get guardianGrantToday => 'आज के बाकी समय';

  @override
  String get guardianDeny => 'अस्वीकार करें';

  @override
  String get guardianRequestSent => 'अभिभावक से और समय माँगा गया है।';

  @override
  String get guardianLogTitle => 'गतिविधि लॉग';

  @override
  String get guardianLogDescription =>
      'लॉक सेटिंग्स बदलने के प्रयास और अन्य घटनाएँ, नवीनतम पहले।';

  @override
  String get guardianLogEmpty => 'अभी कुछ नहीं।';

  @override
  String get guardianLogClear => 'लॉग साफ़ करें';

  @override
  String get guardianLogWrongPin => 'गलत PIN दर्ज किया गया';

  @override
  String guardianLogBlocked(String what) {
    return 'बदलाव रोका गया: $what';
  }

  @override
  String guardianLogClockBack(String amount) {
    return 'घड़ी $amount पीछे की गई';
  }

  @override
  String get guardianLogPolicyEdited =>
      'लॉक सेटिंग्स ऐप के बाहर बदली गई थीं और पुनर्स्थापित कर दी गईं';

  @override
  String guardianLogGap(String amount) {
    return 'Scolect $amount तक नहीं चल रहा था';
  }

  @override
  String get guardianLogPinChanged => 'PIN बदला गया';

  @override
  String get guardianLogEnabled => 'अभिभावक नियंत्रण चालू किया गया';

  @override
  String get guardianLogDisabled => 'अभिभावक नियंत्रण बंद किया गया';

  @override
  String get guardianLogRecovered => 'रिकवरी कोड से PIN रीसेट किया गया';

  @override
  String guardianLogOverride(String what) {
    return 'अतिरिक्त समय दिया गया: $what';
  }

  @override
  String get guardianClockTitle => 'घड़ी सुधार';

  @override
  String get guardianClockDescription =>
      'Scolect ने देखा कि सिस्टम घड़ी पीछे की गई है और वह पहले वाली जगह से गिनती जारी रख रहा है। वाकई गलत घड़ी ठीक करने के बाद रीसेट करें।';

  @override
  String get guardianClockReset => 'रीसेट करें';

  @override
  String get guardianSessionTitle => 'इतनी देर अनलॉक रहे';

  @override
  String get guardianSessionDescription =>
      'PIN दर्ज करने के बाद सेटिंग्स कितनी देर अनलॉक रहती हैं।';

  @override
  String get guardianExitTitle => 'Scolect बंद करें?';

  @override
  String get guardianExitDescription =>
      'अभिभावक नियंत्रण चालू है। बंद करने से सीमाएँ और ब्लॉकिंग रुक जाती हैं; जारी रखने के लिए अभिभावक PIN दर्ज करें।';

  @override
  String get guardianAssistantLocked =>
      'अभिभावक नियंत्रण चालू है, इसलिए सहायक आपका उपयोग पढ़ सकते हैं पर कुछ बदल नहीं सकते।';

  @override
  String get guardianLogQuit => 'Scolect को ट्रे मेनू से बंद किया गया';

  @override
  String guardianUnlockedRetry(int minutes) {
    return '$minutes मिनट के लिए अनलॉक। अपना बदलाव दोबारा करें।';
  }

  @override
  String get guardianAskMoreTimeTitle => 'और समय माँगें';

  @override
  String get guardianAskMoreTimeDescription =>
      'अभी ब्लॉक हुए ऐप के लिए अनुरोध भेजता है। अभिभावक PIN से अतिरिक्त समय दे सकते हैं।';

  @override
  String get guardianAskMoreTimeAction => 'माँगें';

  @override
  String get guardianAskMoreTimeNone => 'हाल में कुछ भी ब्लॉक नहीं हुआ।';

  @override
  String guardianLogClockRestored(String amount) {
    return 'घड़ी वापस सही कर दी गई ($amount)';
  }

  @override
  String guardianLogBlockedSync(String what) {
    return 'एक ब्राउज़र एक्सटेंशन ने सीमा ढीली करने की कोशिश की: $what';
  }

  @override
  String get trayClickTitle => 'क्लिक';

  @override
  String get trayClickDescription =>
      'ट्रे आइकन पर बायाँ क्लिक करने से क्या हो।';

  @override
  String get trayClickQuickView => 'त्वरित दृश्य दिखाएँ';

  @override
  String get trayClickOpenApp => 'Scolect खोलें';

  @override
  String get traySectionTitle => 'ट्रे आइकन';

  @override
  String get trayPopupTitle => 'त्वरित दृश्य पॉपअप';

  @override
  String get trayPopupDescription =>
      'आज का छोटा सारांश, जो ट्रे आइकन से खुलता है।';

  @override
  String get trayDoubleClickTitle => 'डबल क्लिक';

  @override
  String get trayDoubleClickDescription =>
      'जल्दी से दो बार बायाँ क्लिक करने से क्या हो।';

  @override
  String get trayActionMenu => 'मेनू दिखाएँ';

  @override
  String get trayActionNone => 'कुछ न करें';

  @override
  String get trayOptions => 'विकल्प';

  @override
  String get trayRightClickTitle => 'दायाँ क्लिक';

  @override
  String get trayRightClickDescription =>
      'मेनू या त्वरित दृश्य किसी एक क्लिक पर रहता है, ताकि आप हमेशा बंद कर सकें।';

  @override
  String get mcpToolGetTraySettings => 'ट्रे आइकन सेटिंग';

  @override
  String get mcpToolSetTraySettings => 'ट्रे आइकन सेटिंग बदलें';

  @override
  String mcpChangeTraySettings(String details) {
    return 'ट्रे आइकन सेटिंग बदलें: $details';
  }

  @override
  String trayUpdateTo(String version) {
    return '$version पर अपडेट करें';
  }

  @override
  String get mcpUxTitle => 'अपने AI ऐप से अपने स्क्रीन टाइम के बारे में पूछें';

  @override
  String get mcpUxIntro =>
      'Claude, Codex या Cursor जैसा ऐप जोड़ें, फिर पूछें “इस हफ़्ते मैंने YouTube पर कितना समय बिताया?”';

  @override
  String get mcpUxEnableDescription =>
      'केवल वही ऐप जुड़ सकते हैं जिन्हें आपने इस कंप्यूटर पर सेट किया है। Scolect इंटरनेट पर कुछ नहीं भेजता, पर जुड़ा हुआ ऐप पढ़ी गई जानकारी अपनी AI कंपनी से साझा कर सकता है।';

  @override
  String get mcpUxOn => 'चालू है। AI ऐप इस्तेमाल करते समय Scolect खुला रखें।';

  @override
  String get mcpUxOff => 'बंद है। कोई ऐप कुछ नहीं पढ़ सकता।';

  @override
  String get mcpUxStartFailed =>
      'Scolect कनेक्शन शुरू नहीं कर सका। शायद कोई दूसरा प्रोग्राम रुकावट है।';

  @override
  String get mcpUxFix => 'ठीक करें';

  @override
  String get mcpUxConnectTitle => '1. अपना AI ऐप जोड़ें';

  @override
  String get mcpUxConnectHint => 'अपना ऐप चुनें। Scolect आपको हर कदम बताएगा।';

  @override
  String get mcpUxOtherApp => 'कोई और ऐप';

  @override
  String get mcpUxAppNameHint => 'ऐप का नाम, जैसे Cursor';

  @override
  String get mcpUxNotUsedYet => 'अभी जुड़ा नहीं';

  @override
  String get mcpUxSetup => 'सेटअप के कदम';

  @override
  String get mcpUxRemove => 'हटाएँ';

  @override
  String get mcpUxSeeTitle => '2. चुनें कि वह क्या देख सकता है';

  @override
  String get mcpUxAppsHint => 'आप कौन से ऐप कितनी देर इस्तेमाल करते हैं।';

  @override
  String get mcpUxWebsitesHint => 'आप कौन सी वेबसाइट कितनी देर देखते हैं।';

  @override
  String get mcpUxFocusHint => 'आपके फ़ोकस टाइमर सत्र।';

  @override
  String get mcpUxLimitsHint => 'आपकी तय की हुई दैनिक सीमाएँ।';

  @override
  String get mcpUxMorePrivate =>
      'अधिक निजी जानकारी। जब तक आप चालू न करें, बंद रहती है।';

  @override
  String get mcpUxChangeTitle => '3. क्या वह बदलाव कर सकता है?';

  @override
  String get mcpUxViewOnly => 'नहीं, केवल देख सकता है';

  @override
  String get mcpUxViewOnlyHint => 'सवालों के जवाब देता है, पर कुछ नहीं बदलता।';

  @override
  String get mcpUxAskFirst => 'हाँ, पर पहले मुझसे पूछें';

  @override
  String get mcpUxAskFirstHint =>
      'सीमा तय करना, श्रेणियाँ ठीक करना या फ़ोकस टाइमर चलाना। आप Scolect में मंज़ूरी देते हैं और ज़्यादातर बदलाव वापस ले सकते हैं।';

  @override
  String get mcpUxAdvanced => 'उन्नत सेटिंग';

  @override
  String get mcpUxAdvancedHint => 'आम इस्तेमाल के लिए इनकी ज़रूरत नहीं।';

  @override
  String get mcpUxManual => 'मैनुअल सेटअप';

  @override
  String mcpUxDialogTitle(String app) {
    return '$app जोड़ें';
  }

  @override
  String get mcpUxDesktop1 => 'Scolect ऐड-ऑन सहेजें।';

  @override
  String get mcpUxSaveAddon => 'ऐड-ऑन सहेजें';

  @override
  String get mcpUxDesktop2 =>
      'सहेजी फ़ाइल खोलें। Claude Desktop इंस्टॉल करने को पूछेगा।';

  @override
  String get mcpUxDesktop3 => 'जब Scolect टोकन माँगे, अपना एक्सेस कोड चिपकाएँ।';

  @override
  String mcpUxDesktopPort(String port) {
    return 'पोर्ट में $port लिखें।';
  }

  @override
  String get mcpUxCopyCode => 'एक्सेस कोड कॉपी करें';

  @override
  String get mcpUxTerm1 => 'सेटअप कमांड कॉपी करें।';

  @override
  String get mcpUxCopyCommand => 'कमांड कॉपी करें';

  @override
  String get mcpUxTerm2 => 'टर्मिनल खोलें, चिपकाएँ और Enter दबाएँ।';

  @override
  String get mcpUxCopyStep => 'सेटिंग कॉपी करें।';

  @override
  String get mcpUxCopySettings => 'सेटिंग कॉपी करें';

  @override
  String get mcpUxCodex2 =>
      'पहला हिस्सा अपने होम फ़ोल्डर की .codex/config.toml फ़ाइल में जोड़ें। आख़िरी पंक्ति टर्मिनल में चलाएँ।';

  @override
  String get mcpUxOther2 =>
      'अपने ऐप में MCP सर्वर सेटिंग खोलें, सर्वर जोड़ें और चिपकाएँ।';

  @override
  String mcpUxRestart(String app) {
    return '$app बंद करके दोबारा खोलें।';
  }

  @override
  String get mcpUxTry => 'फिर पूछें: “आज मेरा स्क्रीन टाइम कितना रहा?”';

  @override
  String get mcpUxPrivate => 'एक्सेस कोड पासवर्ड जैसा है। इसे साझा न करें।';

  @override
  String get mcpUxShowDetails => 'देखें क्या कॉपी होता है';

  @override
  String get mcpUxWaiting => 'आपके ऐप के जुड़ने का इंतज़ार…';

  @override
  String get mcpUxSuccess => 'जुड़ गया! Scolect को आपके ऐप का संदेश मिला।';

  @override
  String get mcpUxNewCode => 'नया कोड बनाएँ';

  @override
  String get exportIncludePrivateTitle => 'निजी ऐप्स और वेबसाइट शामिल करें';

  @override
  String get exportIncludePrivateOffDescription =>
      'निजी आइटम सूची और कुल योग से बाहर रखे जाते हैं।';

  @override
  String get exportIncludePrivateWarning =>
      'फ़ाइल पासवर्ड से सुरक्षित नहीं है। इसे खोलने वाला कोई भी आपके निजी आइटम देख सकता है।';

  @override
  String get exportIncludePrivateSetupHint =>
      'निजी आइटम शामिल करने के लिए सेटिंग्स में प्राइवेट मोड पासवर्ड सेट करें।';

  @override
  String get exportPrivateOnlyNote =>
      'आप निजी आइटम देख रहे हैं, इसलिए इस फ़ाइल में केवल वही होंगे।';
}
