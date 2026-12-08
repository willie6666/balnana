// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appTitle => 'Balnana';

  @override
  String get commonCancel => 'रद्द करें';

  @override
  String get commonRetry => 'फिर कोशिश करें';

  @override
  String get offlineBar =>
      'ऑफ़लाइन। इस डिवाइस पर सहेजी गई जानकारी दिख रही है; नए खर्च और भुगतान दोबारा कनेक्ट होने पर अपलोड होंगे।';

  @override
  String get getAppBar => 'तेज़ पहुँच और होम स्क्रीन विजेट के लिए Android ऐप पाएँ।';

  @override
  String get getAppAction => 'ऐप पाएँ';

  @override
  String get getAppDismiss => 'बंद करें';

  @override
  String offlinePending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count आइटम अपलोड होने का इंतज़ार कर रहे हैं।',
      one: '1 आइटम अपलोड होने का इंतज़ार कर रहा है।',
    );
    return '$_temp0';
  }

  @override
  String get pendingSaved => 'इस डिवाइस पर सहेजा गया। ऑनलाइन होने पर अपलोड होगा।';

  @override
  String get pendingWaiting => 'अपलोड का इंतज़ार';

  @override
  String pendingRefused(String error) {
    return 'अपलोड नहीं हुआ: $error';
  }

  @override
  String get pendingDiscard => 'हटाएँ';

  @override
  String get offlineNoReceipt =>
      'रसीद की फ़ोटो ऑफ़लाइन सहेजी नहीं जा सकती। खर्च अभी सहेजने के लिए फ़ोटो हटाएँ, या ऑनलाइन होने पर फिर कोशिश करें।';

  @override
  String get commonSave => 'सेव करें';

  @override
  String get commonClear => 'साफ़ करें';

  @override
  String get iconChoose => 'आइकन चुनें';

  @override
  String get iconNone => 'कोई आइकन नहीं';

  @override
  String get iconSearchHint => 'खोजें या कोई इमोजी टाइप करें';

  @override
  String get iconUseTyped => 'यह इमोजी इस्तेमाल करें';

  @override
  String get iconNoMatch => 'कोई आइकन नहीं मिला। इस्तेमाल करने के लिए इमोजी टाइप करें।';

  @override
  String get iconSectionTravel => 'सफ़र और जगहें';

  @override
  String get iconSectionFood => 'खाना-पीना';

  @override
  String get iconSectionActivities => 'गतिविधियाँ';

  @override
  String get iconSectionHome => 'घर और बिल';

  @override
  String get iconSectionPeople => 'लोग';

  @override
  String get iconSectionNature => 'जानवर और प्रकृति';

  @override
  String get iconSectionObjects => 'पैसे और चीज़ें';

  @override
  String get iconSectionSymbols => 'प्रतीक';

  @override
  String get commonRemove => 'हटाएँ';

  @override
  String get commonUndo => 'पहले जैसा करें';

  @override
  String get someone => 'कोई व्यक्ति';

  @override
  String get errorTooLarge => 'यह सर्वर पर भेजने के लिए बहुत बड़ा है।';

  @override
  String get errorBusy => 'सर्वर व्यस्त है। थोड़ी देर बाद फिर कोशिश करें।';

  @override
  String get errorTimeout => 'इसे भेजने में बहुत समय लगा। कनेक्शन जाँचें और फिर कोशिश करें।';

  @override
  String get errorBadOrigin =>
      'सर्वर इस पते से साइन इन स्वीकार नहीं करता। इसे चलाने वाले व्यक्ति को इसका सार्वजनिक URL जाँचना चाहिए।';

  @override
  String get errorInvalidCategory => 'यह श्रेणी इस बीच मिटा दी गई। कोई दूसरी चुनें।';

  @override
  String get errorBuiltinCategory => 'पहले से मौजूद श्रेणियाँ सिर्फ़ छिपाई जा सकती हैं।';

  @override
  String get errorUnknownMember =>
      'इस खर्च में शामिल कोई व्यक्ति अब समूह में नहीं है। फिर से लोड करके कोशिश करें।';

  @override
  String get errorNoPayers => 'किसने पैसे दिए, चुनें।';

  @override
  String get errorPayerTotal => 'सबने जितना दिया है, उसका कुल खर्च की रकम के बराबर होना चाहिए।';

  @override
  String get errorPayerTooSmall =>
      'समूह की मुद्रा में किसी के दिए हुए हिस्से की रकम शून्य हो रही है। रकम जाँचें।';

  @override
  String get errorInvalidNote => 'नोट बहुत लंबा है या इसमें ऐसे अक्षर हैं जिन्हें सेव नहीं किया जा सकता।';

  @override
  String get errorInvalidDate => 'यह तारीख तय सीमा से बाहर है।';

  @override
  String get errorGeneric => 'कुछ गड़बड़ हुई। फिर कोशिश करें।';

  @override
  String get errorNetwork => 'सर्वर से संपर्क नहीं हो पा रहा। अपना कनेक्शन जाँचें।';

  @override
  String get errorNotFound => 'यह अब मौजूद नहीं है।';

  @override
  String get errorRequired => 'ज़रूरी है';

  @override
  String get errorInvalidName => '100 अक्षरों तक का नाम डालें।';

  @override
  String get errorDuplicateName => 'इस समूह में पहले से किसी का यह नाम है।';

  @override
  String get errorTooManyMembers => 'इस समूह में और लोगों को नहीं जोड़ा जा सकता।';

  @override
  String get errorTooManyCategories => 'इस समूह में और श्रेणियाँ नहीं जोड़ी जा सकतीं।';

  @override
  String get errorDuplicateCategory => 'इस समूह में इसी नाम की श्रेणी पहले से है।';

  @override
  String get errorInvalidCurrency => 'तीन अक्षरों वाला मुद्रा कोड डालें, जैसे USD।';

  @override
  String get errorInvalidTitle => '200 अक्षरों तक का शीर्षक डालें।';

  @override
  String get errorInvalidLocation => 'एक पंक्ति में, 200 अक्षरों तक की जगह का नाम डालें।';

  @override
  String get errorInvalidSymbol => '8 अक्षरों तक का चिह्न डालें।';

  @override
  String get errorInvalidEmoji => 'आइकन के लिए एक ही इमोजी चुनें।';

  @override
  String get errorMemberHasBalance => 'इस सदस्य को हटाने से पहले उसका बैलेंस चुकता करें।';

  @override
  String get errorVersionConflict =>
      'आपके बदलाव करते समय किसी और ने यह खर्च बदल दिया। उनके बदलाव देखने के लिए फिर से लोड करें।';

  @override
  String get errorSignInRequired => 'यह करने के लिए साइन इन करें।';

  @override
  String get errorRateLimited => 'बहुत ज़्यादा अनुरोध हुए। एक मिनट रुककर फिर कोशिश करें।';

  @override
  String get errorNotAMember => 'आप अभी इस समूह में नहीं हैं।';

  @override
  String get errorNotAllowed => 'आपको यह करने की अनुमति नहीं है।';

  @override
  String get errorLinkGroupsOff => 'यह सर्वर सिर्फ़ लिंक से समूह खोलने की अनुमति नहीं देता।';

  @override
  String get errorMemberClaimed => 'कोई पहले ही उस व्यक्ति के रूप में समूह में शामिल हो चुका है।';

  @override
  String get errorMemberLeft => 'इस खर्च में शामिल कोई व्यक्ति समूह छोड़ चुका है।';

  @override
  String get errorInvalidEmail => 'ईमेल पता डालें।';

  @override
  String get errorInvalidPassword => '8 से 200 अक्षरों का पासवर्ड इस्तेमाल करें।';

  @override
  String get errorEmailTaken => 'इस ईमेल से पहले से एक खाता है। इसके बजाय साइन इन करें।';

  @override
  String get errorSignupClosed => 'यह सर्वर नए खाते नहीं बना रहा।';

  @override
  String get errorInvalidCredentials => 'यह ईमेल और पासवर्ड मेल नहीं खाते।';

  @override
  String get errorWrongPassword => 'आपका मौजूदा पासवर्ड सही नहीं है।';

  @override
  String get errorAccountsOff => 'यह सर्वर खातों का इस्तेमाल नहीं करता।';

  @override
  String get errorInvalidAmount => 'शून्य से ज़्यादा रकम डालें।';

  @override
  String get errorTooManyDecimals => 'इस मुद्रा के लिए दशमलव के बाद बहुत ज़्यादा अंक हैं।';

  @override
  String get errorAmountTooLarge => 'यह रकम बहुत बड़ी है।';

  @override
  String get errorNoShares => 'खर्च बाँटने के लिए कम से कम एक व्यक्ति चुनें।';

  @override
  String get errorInvalidShare => 'हर हिस्सा एक संख्या होना चाहिए।';

  @override
  String get errorExactTotal => 'रकमों का कुल जोड़ पूरी रकम के बराबर होना चाहिए।';

  @override
  String get errorPayersTotal => 'सबने जितना दिया है, उसका कुल पूरी रकम के बराबर होना चाहिए।';

  @override
  String get categoryFood => 'खाना-पीना';

  @override
  String get categoryGroceries => 'किराने का सामान';

  @override
  String get categoryTransport => 'आना-जाना';

  @override
  String get categoryTravel => 'सफ़र';

  @override
  String get categoryLodging => 'रहने की जगह';

  @override
  String get categoryRent => 'किराया';

  @override
  String get categoryUtilities => 'बिजली-पानी के बिल';

  @override
  String get categoryEntertainment => 'मनोरंजन';

  @override
  String get categoryShopping => 'खरीदारी';

  @override
  String get categoryHealth => 'सेहत';

  @override
  String get categoryGifts => 'तोहफ़े';

  @override
  String get categoryTransfer => 'ट्रांसफ़र';

  @override
  String get categoryOther => 'अन्य';

  @override
  String get groupNew => 'नया समूह';

  @override
  String get groupSwitch => 'समूह बदलें';

  @override
  String get groupReorder => 'क्रम बदलने के लिए खींचें';

  @override
  String get groupCreate => 'समूह बनाएँ';

  @override
  String groupMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count लोग',
      one: '1 व्यक्ति',
      zero: '$count व्यक्ति',
    );
    return '$_temp0';
  }

  @override
  String pillOwed(String amount) {
    return 'आपको $amount मिलने हैं';
  }

  @override
  String pillOwe(String amount) {
    return 'आपको $amount देने हैं';
  }

  @override
  String get pillSettled => 'हिसाब चुकता';

  @override
  String get groupMissingTitle => 'समूह नहीं मिला';

  @override
  String get groupMissingBody =>
      'यह समूह मिटा दिया गया है या इसका लिंक रीसेट हुआ है। समूह में किसी से नया लिंक माँगें।';

  @override
  String get groupLockedTitle => 'यह समूह लॉक है';

  @override
  String get groupLockedBody => 'साइन इन करने या इसका पासवर्ड डालने के लिए इसे खोलें।';

  @override
  String get groupForget => 'इस डिवाइस से हटाएँ';

  @override
  String get groupLinkOtherServer =>
      'यह लिंक किसी दूसरे सर्वर का है। इसे खोलने के लिए उस सर्वर से कनेक्ट करें।';

  @override
  String get openLinkTitle => 'समूह का लिंक खोलें';

  @override
  String get openLinkBody => 'किसी ने अपने समूह में शामिल होने के लिए जो लिंक भेजा है, उसे यहाँ चिपकाएँ।';

  @override
  String get openLinkLabel => 'समूह का लिंक';

  @override
  String get openLinkAction => 'खोलें';

  @override
  String get openLinkInvalid => 'यह Balnana समूह का लिंक नहीं लगता।';

  @override
  String get groupName => 'समूह का नाम';

  @override
  String get groupNameHint => 'लिस्बन की यात्रा';

  @override
  String get groupCurrency => 'मुद्रा';

  @override
  String get groupCurrencyHelp => 'इस समूह के सभी खर्च इसी मुद्रा में होंगे। बाद में इसे बदला नहीं जा सकता।';

  @override
  String groupCurrencyHelpNamed(String name) {
    return '$name। इस समूह के सभी खर्च इसी मुद्रा में होंगे। बाद में इसे बदला नहीं जा सकता।';
  }

  @override
  String get currencyChoose => 'मुद्रा चुनें';

  @override
  String get currencySearchHint => 'कोड या नाम से खोजें';

  @override
  String get currencySuggested => 'सुझाई गई';

  @override
  String get currencyAll => 'सभी मुद्राएँ';

  @override
  String currencyUseTyped(String code) {
    return '$code इस्तेमाल करें';
  }

  @override
  String get currencyNoMatch =>
      'कोई मुद्रा नहीं मिली। इस्तेमाल करने के लिए उसका तीन अक्षरों वाला कोड टाइप करें।';

  @override
  String get groupSymbol => 'चिह्न';

  @override
  String get groupSymbolChoose => 'चिह्न चुनें';

  @override
  String groupSymbolExample(String example) {
    return 'रकम इस तरह दिखेगी: $example';
  }

  @override
  String get groupColor => 'रंग';

  @override
  String colorSwatch(int number, int count) {
    return '$count में से रंग $number';
  }

  @override
  String get groupPeople => 'लोग';

  @override
  String get groupYourName => 'आपका नाम';

  @override
  String groupPersonName(int number) {
    return 'व्यक्ति $number';
  }

  @override
  String get groupAddPerson => 'व्यक्ति जोड़ें';

  @override
  String get groupPeopleHelp => 'आप बाद में और लोगों को जोड़ सकते हैं या वे लिंक से शामिल हो सकते हैं।';

  @override
  String get identityTitle => 'आप कौन हैं?';

  @override
  String get identityBody =>
      'अपना नाम चुनें, ताकि Balnana दिखा सके कि आपको कितना देना है। इसे सिर्फ़ यह डिवाइस याद रखेगा।';

  @override
  String get identityNew => 'मैं नया व्यक्ति हूँ';

  @override
  String get identityNewTitle => 'इस समूह में शामिल हों';

  @override
  String get identityJoin => 'शामिल हों';

  @override
  String get identityChange => 'आप कौन हैं';

  @override
  String get identityNone => 'अभी तक नहीं चुना';

  @override
  String get memberName => 'नाम';

  @override
  String memberYou(String name) {
    return '$name (आप)';
  }

  @override
  String get memberAdd => 'व्यक्ति जोड़ें';

  @override
  String get memberAddTitle => 'किसी को जोड़ें';

  @override
  String get memberRename => 'नाम बदलें';

  @override
  String get paymentDetailCopy => 'कॉपी करें';

  @override
  String get errorNothingOwed => 'अब उन पर आपका कुछ बकाया नहीं है।';

  @override
  String get memberRenameTitle => 'नाम बदलें';

  @override
  String memberRemoveTitle(String name) {
    return '$name को हटाएँ?';
  }

  @override
  String get memberRemoveBody => 'उनके खर्च और बैलेंस समूह में बने रहेंगे।';

  @override
  String get groupLinkCopied => 'लिंक कॉपी हो गया। इसे पाने वाला कोई भी व्यक्ति यह समूह खोल सकता है।';

  @override
  String get groupShare => 'लिंक शेयर करें';

  @override
  String groupShareMessage(String group) {
    return 'साथ में खर्च बाँटने के लिए Balnana पर $group से जुड़ें।';
  }

  @override
  String get groupSettings => 'समूह की सेटिंग';

  @override
  String get groupEdit => 'समूह में बदलाव करें';

  @override
  String get groupSharing => 'शेयर करना';

  @override
  String get groupCopyLink => 'लिंक कॉपी करें';

  @override
  String get groupShareLink => 'समूह का लिंक शेयर करें';

  @override
  String groupQrLabel(String group) {
    return '$group के लिंक का QR कोड';
  }

  @override
  String get groupCopyLinkHelp =>
      'लिंक वाला कोई भी व्यक्ति इस समूह को देख सकता है और इसमें बदलाव कर सकता है।';

  @override
  String get groupCopyLinkHelpAccounts =>
      'लिंक पाने वाले लोग साइन इन करने के बाद शामिल होने का अनुरोध कर सकते हैं।';

  @override
  String get groupLinkClosedHelp => 'लिंक से शामिल होना बंद है। लोगों को ईमेल से आमंत्रित करें।';

  @override
  String get linkAccessTitle => 'लिंक पाने वाला कोई भी व्यक्ति खोल सकता है';

  @override
  String get linkAccessHelp => 'लोग बिना खाते के देख सकते हैं और बदलाव कर सकते हैं';

  @override
  String get linkClosedTitle => 'लिंक से शामिल होना रोकें';

  @override
  String get linkClosedHelp => 'सिर्फ़ मौजूदा सदस्य और ईमेल से आमंत्रित लोग ही अंदर आ सकते हैं';

  @override
  String get groupFeatures => 'सुविधाएँ';

  @override
  String get groupFeaturesHelp =>
      'बंद होने पर इसे खर्चों में नहीं जोड़ा जा सकता। जो पहले से है, वह बना रहता है।';

  @override
  String get groupFeatureForeign => 'अन्य मुद्राएँ';

  @override
  String get groupFeatureForeignHelp => 'समूह की मुद्रा के अलावा किसी और मुद्रा में किए गए खर्च';

  @override
  String get groupFeatureRecurring => 'नियमित खर्च';

  @override
  String get groupFeatureRecurringHelp => 'तय समय पर जोड़े जाते हैं। बंद होने पर शेड्यूल रुके रहते हैं';

  @override
  String get groupFeaturePlaces => 'जगहें';

  @override
  String get groupFeaturePlacesHelp => 'खर्च कहाँ हुआ';

  @override
  String get groupFeatureReceipts => 'रसीदें';

  @override
  String get groupFeatureReceiptsHelp => 'रसीद की फ़ोटो';

  @override
  String get errorFeatureOff => 'इस समूह में यह बंद है। इसे समूह की सेटिंग में फिर से चालू किया जा सकता है।';

  @override
  String get resetLinkTitle => 'लिंक रीसेट करें';

  @override
  String get resetLinkHelp => 'नया लिंक बनाएँ; पुराना काम करना बंद कर देगा';

  @override
  String get resetLinkBody =>
      'मौजूदा लिंक सबके लिए काम करना बंद कर देगा। जिन लोगों को पहुँच देनी है, उन्हें नया लिंक भेजें।';

  @override
  String get resetLinkAction => 'रीसेट करें';

  @override
  String get resetLinkDone => 'लिंक रीसेट हो गया। नया लिंक शेयर करें।';

  @override
  String get groupThisDevice => 'यह डिवाइस';

  @override
  String get groupData => 'डेटा';

  @override
  String get categoriesTitle => 'श्रेणियाँ';

  @override
  String get categoriesHelp => 'अपनी श्रेणियाँ जोड़ें या जिनका इस्तेमाल नहीं करते उन्हें छिपाएँ';

  @override
  String get categoriesOwn => 'इस समूह की';

  @override
  String get categoriesOwnEmpty => 'इस समूह की अभी कोई अपनी श्रेणी नहीं है।';

  @override
  String get categoriesBuiltIn => 'पहले से मौजूद';

  @override
  String get categoriesBuiltInHelp =>
      'छिपी हुई श्रेणियाँ नए खर्चों के लिए नहीं दिखेंगी। जिन खर्चों में वे पहले से हैं, उनमें बनी रहेंगी।';

  @override
  String get categoryAdd => 'श्रेणी जोड़ें';

  @override
  String get categoryEdit => 'श्रेणी में बदलाव करें';

  @override
  String get categoryName => 'नाम';

  @override
  String get categoryDelete => 'श्रेणी मिटाएँ';

  @override
  String categoryDeleteTitle(String name) {
    return '$name मिटाएँ?';
  }

  @override
  String get categoryDeleteBody => 'इस श्रेणी के खर्चों में कोई श्रेणी नहीं रहेगी।';

  @override
  String get categoryDeleteAction => 'मिटाएँ';

  @override
  String get exportCsv => 'CSV के रूप में एक्सपोर्ट करें';

  @override
  String get exportCsvHelp => 'स्प्रेडशीट के लिए सभी खर्च और भुगतान';

  @override
  String get exportCsvDone => 'एक्सपोर्ट हो गया';

  @override
  String get forgetTitle => 'इस डिवाइस से हटाएँ';

  @override
  String get forgetHelp => 'समूह बाकी सभी लोगों के लिए सर्वर पर रहेगा';

  @override
  String get forgetBody => 'आप लिंक से इसे फिर खोल सकते हैं।';

  @override
  String get groupYou => 'आप';

  @override
  String get leaveTitle => 'समूह छोड़ें';

  @override
  String get leaveHelp => 'आपके खर्च बने रहेंगे; लिंक से फिर शामिल हो सकते हैं';

  @override
  String get leaveBody => 'समूह आपकी सूची से हट जाएगा। आपके खर्च और बैलेंस समूह में बने रहेंगे।';

  @override
  String get leaveAction => 'छोड़ें';

  @override
  String get tabExpenses => 'खर्च';

  @override
  String get heroWhoTitle => 'इस समूह में आप कौन हैं?';

  @override
  String get heroWhoBody => 'यह देखने के लिए अपना नाम चुनें कि आपको कितना देना और कितना मिलना है।';

  @override
  String get heroWhoAction => 'चुनें';

  @override
  String get heroJoinTitle => 'आप यह समूह देख रहे हैं';

  @override
  String get heroJoinBody => 'खर्च जोड़ने और अपना बैलेंस देखने के लिए शामिल हों।';

  @override
  String get joinAction => 'शामिल हों';

  @override
  String get heroOwed => 'आपको मिलने हैं';

  @override
  String get heroOwe => 'आपको देने हैं';

  @override
  String get heroSettled => 'आपका हिसाब चुकता है';

  @override
  String heroYouAre(String name) {
    return 'आप $name हैं';
  }

  @override
  String get expenseAdd => 'खर्च जोड़ें';

  @override
  String shortcutAddExpense(String group) {
    return '$group में खर्च जोड़ें';
  }

  @override
  String get widgetPickGroup => 'कौन-सा समूह दिखाएँ?';

  @override
  String get widgetNoGroups => 'पहले Balnana खोलें और एक समूह जोड़ें।';

  @override
  String get expensesEmptyTitle => 'अभी कोई खर्च नहीं';

  @override
  String get expensesEmptyBody => 'पहला खर्च जोड़ें; Balnana हिसाब लगा देगा कि किसे किसको कितना देना है।';

  @override
  String get expensesSearchHint => 'शीर्षक, नोट और जगह खोजें';

  @override
  String get searchClear => 'खोज साफ़ करें';

  @override
  String get expensesNoMatchTitle => 'कुछ नहीं मिला';

  @override
  String get expensesNoMatchBody => 'दूसरे शब्द आज़माएँ या फ़िल्टर कम करें।';

  @override
  String get filterAnyone => 'कोई भी';

  @override
  String get filterAnyCategory => 'कोई भी श्रेणी';

  @override
  String get filterClear => 'फ़िल्टर साफ़ करें';

  @override
  String get periodAll => 'हर समय';

  @override
  String get periodThisMonth => 'इस महीने';

  @override
  String get periodLastMonth => 'पिछले महीने';

  @override
  String get periodThisYear => 'इस साल';

  @override
  String get periodPickDays => 'तारीखें चुनें…';

  @override
  String get statsTitle => 'खर्च का ब्यौरा';

  @override
  String get statsTotal => 'कुल खर्च';

  @override
  String statsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count खर्च',
      one: '1 खर्च',
      zero: '$count खर्च',
    );
    return '$_temp0';
  }

  @override
  String get statsByCategory => 'श्रेणी के अनुसार';

  @override
  String get statsByMember => 'हर व्यक्ति का दिया और हिस्सा';

  @override
  String get statsPaid => 'दिया';

  @override
  String get statsShare => 'हिस्सा';

  @override
  String get statsByMonth => 'महीने के अनुसार';

  @override
  String get statsNoCategory => 'कोई श्रेणी नहीं';

  @override
  String get statsEmptyTitle => 'कोई खर्च नहीं';

  @override
  String get statsEmptyBody => 'इस अवधि में कोई खर्च नहीं है।';

  @override
  String get dateToday => 'आज';

  @override
  String get dateYesterday => 'कल';

  @override
  String expensePaidBy(String name, String amount) {
    return '$name ने $amount दिए';
  }

  @override
  String expensePaidByMany(int count, String amount) {
    return '$count लोगों ने $amount दिए';
  }

  @override
  String expensePaidByName(String name) {
    return '$name ने पैसे दिए';
  }

  @override
  String expensePaidByManyNames(int count) {
    return '$count लोगों ने पैसे दिए';
  }

  @override
  String expenseReceivedBy(String name, String amount) {
    return '$name को $amount मिले';
  }

  @override
  String expenseReceivedByName(String name) {
    return '$name को मिले';
  }

  @override
  String expenseReceivedByManyNames(int count) {
    return '$count लोगों को मिले';
  }

  @override
  String expenseReceivedByMany(int count, String amount) {
    return '$count लोगों को $amount मिले';
  }

  @override
  String get transactionRefund => 'वापसी';

  @override
  String get transactionIncome => 'आमदनी';

  @override
  String expenseDeleted(String title) {
    return '“$title” मिटा दिया';
  }

  @override
  String get expenseNew => 'नया खर्च';

  @override
  String get expenseEdit => 'खर्च में बदलाव करें';

  @override
  String get expenseDelete => 'मिटाएँ';

  @override
  String get expenseAmount => 'रकम';

  @override
  String get expenseTitle => 'किस चीज़ के लिए?';

  @override
  String get expenseTitleHint => 'खाना, टिकट, टैक्सी…';

  @override
  String get expenseAmountFromPayers => 'सबने कुल कितनी रकम दी';

  @override
  String expensePaidIn(String currency) {
    return '$currency में भुगतान';
  }

  @override
  String expenseRate(String from, String to) {
    return '$to में 1 $from';
  }

  @override
  String expenseInGroupCurrency(String currency) {
    return '$currency में कुल रकम';
  }

  @override
  String expenseForeignHelp(String currency) {
    return 'बैलेंस $currency में रहेगा। विनिमय दर या बदली हुई कुल रकम डालें, जैसे कार्ड स्टेटमेंट में दिखती है।';
  }

  @override
  String expenseRateFrom(String source, String date) {
    return 'दर $source से, $date।';
  }

  @override
  String get expenseNote => 'नोट';

  @override
  String get expenseNoteHint => 'वैकल्पिक';

  @override
  String get expenseLocation => 'जगह';

  @override
  String get expenseLocationHint => 'यह कहाँ हुआ? (वैकल्पिक)';

  @override
  String get locationPickOnMap => 'मैप पर चुनें';

  @override
  String get locationUseCurrent => 'मौजूदा जगह इस्तेमाल करें';

  @override
  String get locationFinding => 'आपकी जगह ढूँढ़ रहे हैं…';

  @override
  String get locationChange => 'मैप पर बदलें';

  @override
  String get locationRemovePin => 'पिन हटाएँ';

  @override
  String get locationOpenInMaps => 'मैप में खोलें';

  @override
  String get locationPickTitle => 'जगह चुनें';

  @override
  String get locationPickHint => 'पिन लगाने के लिए मैप पर टैप करें';

  @override
  String get locationPickDone => 'हो गया';

  @override
  String get locationShowMap => 'नक्शा दिखाएँ';

  @override
  String get mapCredits => 'नक्शे का श्रेय';

  @override
  String get locationDenied =>
      'Balnana आपकी जगह इस्तेमाल नहीं कर पा रहा। डिवाइस या ब्राउज़र की सेटिंग में इसकी अनुमति दें।';

  @override
  String get locationOff => 'इस डिवाइस पर लोकेशन बंद है।';

  @override
  String get locationUnavailable => 'आपकी जगह नहीं मिल सकी। फिर कोशिश करें या मैप पर पिन लगाएँ।';

  @override
  String get expenseReceipt => 'रसीद';

  @override
  String get expenseHasReceipt => 'रसीद की फ़ोटो है';

  @override
  String get expenseHasLocation => 'जगह जोड़ी गई है';

  @override
  String get receiptTakePhoto => 'फ़ोटो लें';

  @override
  String get receiptChoose => 'तस्वीर चुनें';

  @override
  String get receiptRemove => 'हटाएँ';

  @override
  String get receiptView => 'रसीद की फ़ोटो';

  @override
  String receiptNotSaved(String reason) {
    return 'खर्च सेव हो गया, लेकिन रसीद की फ़ोटो नहीं। $reason';
  }

  @override
  String get expensePaidByLabel => 'किसने पैसे दिए';

  @override
  String get expenseReceivedForLabel => 'किसके लिए मिले';

  @override
  String get expenseReceivedByLabel => 'किसे पैसे मिले';

  @override
  String get expenseMultiplePayers => 'कई लोगों ने';

  @override
  String get expenseSplit => 'बाँटें';

  @override
  String get splitEqual => 'बराबर';

  @override
  String get splitExact => 'रकम के अनुसार';

  @override
  String get splitShares => 'हिस्सों के अनुसार';

  @override
  String splitLeft(String amount) {
    return 'बाँटने के लिए $amount बाकी';
  }

  @override
  String splitOver(String amount) {
    return '$amount ज़्यादा बाँटे गए';
  }

  @override
  String get conflictTitle => 'कहीं और बदलाव हुआ';

  @override
  String get conflictReload => 'फिर से लोड करें';

  @override
  String get expenseChangedElsewhere =>
      'किसी और ने यह खर्च बदल दिया। फिर से लोड करने पर उनके बदलाव दिखेंगे और आपके बदलाव हट जाएँगे।';

  @override
  String get expenseNewerTitle => 'नए संस्करण से बनाया गया';

  @override
  String get expenseNewerBody => 'इस प्रविष्टि को बदलने के लिए Balnana अपडेट करें।';

  @override
  String get suggestedPayments => 'सुझाए गए भुगतान';

  @override
  String transferYouPay(String name) {
    return 'आप $name को पैसे देंगे';
  }

  @override
  String transferPaysYou(String name) {
    return '$name आपको पैसे देंगे';
  }

  @override
  String transferPays(String from, String to) {
    return '$from, $to को पैसे देंगे';
  }

  @override
  String get recordPayment => 'दर्ज करें';

  @override
  String get remindAction => 'याद दिलाएँ';

  @override
  String remindTitle(String name) {
    return '$name को याद दिलाएँ';
  }

  @override
  String get remindNotify => 'सूचना भेजें';

  @override
  String get remindNeedsPlan => 'इस समूह के प्लान में शामिल नहीं';

  @override
  String get remindShare => 'संदेश साझा करें';

  @override
  String remindSent(String name) {
    return '$name को रिमाइंडर भेजा गया';
  }

  @override
  String remindNoDevices(String name) {
    return '$name को सूचनाएँ नहीं मिलतीं';
  }

  @override
  String get remindCopied => 'रिमाइंडर कॉपी किया गया';

  @override
  String reminderMessage(String payee, String amount, String group) {
    return 'रिमाइंडर: $group में आपको $payee को $amount देने हैं।';
  }

  @override
  String activityGroupCreated(String who, String group) {
    return '$who ने $group बनाया';
  }

  @override
  String activityGroupUpdated(String who) {
    return '$who ने समूह की जानकारी बदली';
  }

  @override
  String activityLinkReset(String who) {
    return '$who ने समूह का लिंक रीसेट किया';
  }

  @override
  String activityLinkClosed(String who) {
    return '$who ने लिंक से शामिल होना बंद किया';
  }

  @override
  String activityLinkOpened(String who) {
    return '$who ने लिंक से शामिल होना चालू किया';
  }

  @override
  String activityMemberAdded(String who, String name) {
    return '$who ने $name को जोड़ा';
  }

  @override
  String activityMemberRenamed(String who, String oldName, String name) {
    return '$who ने $oldName का नाम बदलकर $name किया';
  }

  @override
  String activityMemberRemoved(String who, String name) {
    return '$who ने $name को हटाया';
  }

  @override
  String activityCategoryAdded(String who, String name) {
    return '$who ने $name श्रेणी जोड़ी';
  }

  @override
  String activityCategoryUpdated(String who) {
    return '$who ने श्रेणियाँ बदलीं';
  }

  @override
  String activityCategoryDeleted(String who, String name) {
    return '$who ने $name श्रेणी मिटाई';
  }

  @override
  String activityMemberJoined(String name) {
    return '$name शामिल हुए';
  }

  @override
  String activityExpenseAdded(String who, String title, String amount) {
    return '$who ने “$title” ($amount) जोड़ा';
  }

  @override
  String activityExpenseUpdated(String who, String title, String amount) {
    return '$who ने “$title” ($amount) में बदलाव किया';
  }

  @override
  String activityExpenseDeleted(String who, String title) {
    return '$who ने “$title” मिटाया';
  }

  @override
  String activityExpenseRestored(String who, String title) {
    return '$who ने “$title” वापस लाया';
  }

  @override
  String activityPaymentAdded(String who, String from, String to, String amount) {
    return '$who ने दर्ज किया कि $from ने $to को $amount दिए';
  }

  @override
  String activityPaymentDeleted(String who, String amount) {
    return '$who ने $amount का भुगतान मिटाया';
  }

  @override
  String activityPaymentRestored(String who, String amount) {
    return '$who ने $amount का भुगतान वापस लाया';
  }

  @override
  String activityGroupImported(String who, int count, String source) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count एंट्री',
      one: '1 एंट्री',
      zero: '$count एंट्री',
    );
    return '$who ने $source से $_temp0 इम्पोर्ट की';
  }

  @override
  String activityReceiptAdded(String who, String title) {
    return '$who ने “$title” में रसीद की फ़ोटो जोड़ी';
  }

  @override
  String activityReceiptRemoved(String who, String title) {
    return '$who ने “$title” से रसीद की फ़ोटो हटाई';
  }

  @override
  String activityOther(String who) {
    return '$who ने बदलाव किया';
  }

  @override
  String get navGroups => 'समूह';

  @override
  String get navActivity => 'गतिविधि';

  @override
  String get navSettings => 'सेटिंग';

  @override
  String get groupsEmptyTitle => 'अभी कोई समूह नहीं';

  @override
  String get groupsEmptyBody => 'आपके बनाए या लिंक से खोले गए समूह यहाँ दिखेंगे।';

  @override
  String get groupsNoServerTitle => 'सर्वर से कनेक्ट करें';

  @override
  String get groupsNoServerBody => 'Balnana आपके समूह आपके चुने हुए सर्वर पर रखता है, जैसे आपका अपना सर्वर।';

  @override
  String get groupsNoServerAction => 'सर्वर चुनें';

  @override
  String get groupsUnreachableTitle => 'सर्वर से संपर्क नहीं हो पा रहा';

  @override
  String get groupsUnreachableBody => 'अपना कनेक्शन या सेटिंग में सर्वर का पता जाँचें।';

  @override
  String activityPartial(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count समूह लोड नहीं हो सके, इसलिए उनके बदलाव नहीं दिख रहे।',
      one: 'एक समूह लोड नहीं हो सका, इसलिए उसके बदलाव नहीं दिख रहे।',
      zero: '$count समूह लोड नहीं हो सके, इसलिए उनके बदलाव नहीं दिख रहे।',
    );
    return '$_temp0';
  }

  @override
  String get activityEmptyTitle => 'अभी यहाँ कुछ नहीं';

  @override
  String get activityEmptyBody => 'आपके समूहों में नए खर्च और भुगतान यहाँ दिखेंगे।';

  @override
  String get notFoundTitle => 'पेज नहीं मिला';

  @override
  String get notFoundBody => 'Balnana में इस पते का कोई पेज नहीं है।';

  @override
  String get notFoundAction => 'समूहों पर जाएँ';

  @override
  String get settingsAppearance => 'दिखावट';

  @override
  String get settingsAccount => 'खाता';

  @override
  String get accountRename => 'नाम बदलें';

  @override
  String get passwordChange => 'पासवर्ड बदलें';

  @override
  String get passwordChanged => 'पासवर्ड बदल गया। दूसरे डिवाइस से साइन आउट हो गया है।';

  @override
  String get passwordSet => 'पासवर्ड बनाएँ';

  @override
  String get passwordSetHelp => 'ईमेल या यूज़रनेम और पासवर्ड से भी साइन इन करें';

  @override
  String get passwordSetDone => 'पासवर्ड बन गया। दूसरे डिवाइस से साइन आउट हो गया है।';

  @override
  String get passwordCurrent => 'मौजूदा पासवर्ड';

  @override
  String get passwordNew => 'नया पासवर्ड';

  @override
  String get signOut => 'साइन आउट करें';

  @override
  String get accountOAuthLinked => 'इस खाते में साइन इन करने का तरीका। हटाने के लिए टैप करें।';

  @override
  String get accountOAuthAdd => 'साइन इन का तरीका जोड़ें';

  @override
  String accountOAuthAddTitle(String name) {
    return '$name जोड़ें';
  }

  @override
  String accountOAuthAdded(String name) {
    return 'अब आप $name से साइन इन कर सकते हैं।';
  }

  @override
  String accountOAuthRemoveTitle(String name) {
    return '$name हटाएँ?';
  }

  @override
  String accountOAuthRemoveBody(String name) {
    return 'जब तक आप इसे फिर से नहीं जोड़ेंगे, $name से साइन इन नहीं कर पाएँगे।';
  }

  @override
  String get accountOAuthRemove => 'हटाएँ';

  @override
  String accountOAuthRemoved(String name) {
    return '$name हटा दिया';
  }

  @override
  String get confirmEmailTitle => 'अपने ईमेल की पुष्टि करें';

  @override
  String confirmEmailBody(String email) {
    return 'इस सर्वर पर पुष्टि किया हुआ ईमेल ज़रूरी है। $email पर भेजा गया लिंक खोलें।';
  }

  @override
  String get confirmEmailDone => 'मैंने पुष्टि कर दी';

  @override
  String get confirmEmailResend => 'लिंक फिर भेजें';

  @override
  String get confirmEmailNotYet => 'अभी पुष्टि नहीं हुई। ईमेल में आया लिंक खोलें।';

  @override
  String get settingsTheme => 'थीम';

  @override
  String get themeSystem => 'सिस्टम डिफ़ॉल्ट';

  @override
  String get themeLight => 'हल्की';

  @override
  String get themeDark => 'गहरी';

  @override
  String get settingsDynamicColor => 'वॉलपेपर के रंग';

  @override
  String get settingsDynamicColorSubtitle => 'Balnana के पीले रंग के बजाय अपने डिवाइस के रंग इस्तेमाल करें';

  @override
  String get settingsWallpaperGroups => 'समूहों में वॉलपेपर के रंग';

  @override
  String get settingsWallpaperGroupsSubtitle => 'समूह भी अपने रंगों के बजाय डिवाइस के रंग इस्तेमाल करेंगे';

  @override
  String get settingsPureBlack => 'एकदम काला';

  @override
  String get settingsPureBlackSubtitle => 'OLED स्क्रीन के लिए और गहरी थीम';

  @override
  String get settingsMyShare => 'मेरा हिस्सा दिखाएँ';

  @override
  String get settingsMyShareSubtitle => 'खर्चों में कुल रकम के बजाय दिखाएँ कि आपने कितना उधार दिया या लिया';

  @override
  String get settingsLanguage => 'भाषा';

  @override
  String get languageSystem => 'सिस्टम डिफ़ॉल्ट';

  @override
  String get settingsNotifications => 'सूचनाएँ';

  @override
  String get settingsNotificationsSubtitle => 'जब कोई आपके शामिल खर्च को जोड़े, बदले या मिटाए';

  @override
  String get settingsNotificationsBlocked =>
      'फ़ोन की सेटिंग में बंद है: सूचनाएँ देखने के लिए वहाँ Balnana को अनुमति दें';

  @override
  String get settingsNotificationsBlockedBrowser =>
      'इस ब्राउज़र में अनुमति नहीं है: इन्हें देखने के लिए ब्राउज़र की सेटिंग में इस साइट की सूचनाएँ चालू करें';

  @override
  String get pushChannel => 'खर्च';

  @override
  String get pushChannelDescription => 'जब कोई आपके शामिल खर्च को जोड़े, बदले या मिटाए';

  @override
  String pushExpenseAdded(String who, String title, String amount) {
    return '$who ने $title जोड़ा · $amount';
  }

  @override
  String pushExpenseEdited(String who, String title, String amount) {
    return '$who ने $title बदला · $amount';
  }

  @override
  String pushExpenseDeleted(String who, String title, String amount) {
    return '$who ने $title मिटाया · $amount';
  }

  @override
  String pushExpenseAddedAnon(String title, String amount) {
    return '$title जोड़ा गया · $amount';
  }

  @override
  String pushExpenseEditedAnon(String title, String amount) {
    return '$title बदला गया · $amount';
  }

  @override
  String pushExpenseDeletedAnon(String title, String amount) {
    return '$title मिटाया गया · $amount';
  }

  @override
  String pushReminder(String who, String amount) {
    return '$who याद दिला रहे हैं कि आपको $amount देने हैं';
  }

  @override
  String pushPaymentAdded(String payer, String payee, String amount) {
    return '$payer ने $payee को $amount दिए';
  }

  @override
  String get settingsConnection => 'कनेक्शन';

  @override
  String get settingsServer => 'सर्वर';

  @override
  String get serverNotSet => 'सेट नहीं है';

  @override
  String get settingsAbout => 'जानकारी';

  @override
  String get aboutVersion => 'वर्शन';

  @override
  String get aboutLicenses => 'ओपन सोर्स लाइसेंस';

  @override
  String get aboutSource => 'सोर्स कोड';

  @override
  String get aboutSourceCopied => 'ब्राउज़र नहीं खुला, इसलिए लिंक कॉपी कर दिया';

  @override
  String get serverTitle => 'सर्वर';

  @override
  String get serverIntro =>
      'Balnana सर्वर का पता डालें। कोई भी सर्वर चला सकता है; आमतौर पर इसका web app इसी पते पर खुलता है।';

  @override
  String get serverUrlLabel => 'सर्वर का पता';

  @override
  String get serverUrlHint => 'https://balnana.example.com';

  @override
  String get serverTest => 'कनेक्शन जाँचें';

  @override
  String get serverSaveAnyway => 'फिर भी सेव करें';

  @override
  String get serverReset => 'डिफ़ॉल्ट इस्तेमाल करें';

  @override
  String serverDefault(String url) {
    return 'डिफ़ॉल्ट: $url';
  }

  @override
  String serverConnected(String version) {
    return 'Balnana $version से कनेक्ट है';
  }

  @override
  String get serverModeLink => 'समूह निजी लिंक से शेयर होते हैं। खाते की ज़रूरत नहीं।';

  @override
  String get serverModeAccounts => 'लोग खाते से साइन इन करते हैं।';

  @override
  String get serverInsecure =>
      'यह पता एन्क्रिप्टेड नहीं है (http)। नेटवर्क पर कोई भी आपका डेटा पढ़ सकता है। अपने घर के नेटवर्क के बाहर के सर्वर के लिए https इस्तेमाल करें।';

  @override
  String get serverErrorInvalid => 'वेब पता डालें, जैसे balnana.example.com';

  @override
  String get serverErrorUnreachable => 'कनेक्ट नहीं हो सका। पता सही है और सर्वर चल रहा है या नहीं, जाँचें।';

  @override
  String get serverErrorNotBalnana => 'जवाब तो मिला, लेकिन यह Balnana सर्वर नहीं है।';

  @override
  String get serverSaved => 'सर्वर सेव हो गया';

  @override
  String get signIn => 'साइन इन करें';

  @override
  String get groupSignInTitle => 'यह समूह खोलने के लिए साइन इन करें';

  @override
  String get groupSignInBody =>
      'यह समूह सिर्फ़ इसके सदस्यों के लिए है। इसे देखने या शामिल होने के लिए साइन इन करें।';

  @override
  String get signInTitle => 'वापसी पर आपका स्वागत है';

  @override
  String get signInBody => 'अपने समूह देखने के लिए साइन इन करें।';

  @override
  String get signInNoPassword =>
      'यह सर्वर लोगों को किसी और तरीके से साइन इन करता है। इसे चलाने वाले व्यक्ति से पूछें।';

  @override
  String get registerTitle => 'अपना खाता बनाएँ';

  @override
  String get registerBody => 'अपने समूह हर डिवाइस पर पाएँ।';

  @override
  String get registerAction => 'खाता बनाएँ';

  @override
  String get registerHaveAccount => 'मेरा खाता पहले से है';

  @override
  String get signInNoAccount => 'खाता बनाएँ';

  @override
  String get accountName => 'आपका नाम';

  @override
  String get accountNameHelp => 'आपके समूहों के लोग यह नाम देखेंगे';

  @override
  String get accountEmail => 'ईमेल';

  @override
  String get accountPassword => 'पासवर्ड';

  @override
  String get accountPasswordHelp => 'कम से कम 8 अक्षर';

  @override
  String get passwordShow => 'पासवर्ड दिखाएँ';

  @override
  String get passwordHide => 'पासवर्ड छिपाएँ';

  @override
  String get joinPickName => 'दूसरा नाम चुनें';

  @override
  String joinTitle(String name) {
    return '$name से जुड़ें';
  }

  @override
  String get joinBody => 'क्या आप इनमें से कोई हैं? उनके खर्च संभालने के लिए अपना नाम चुनें।';

  @override
  String get joinBodyNew => 'खर्च जोड़ने और अपना बैलेंस देखने के लिए शामिल हों।';

  @override
  String get joinAsNew => 'मैं नया व्यक्ति हूँ';

  @override
  String joinAsName(String name) {
    return '$name के रूप में शामिल हों';
  }

  @override
  String joinTaken(String names) {
    return 'पहले से शामिल हैं: $names';
  }

  @override
  String joinTakenCount(int count) {
    return '$count लोग पहले ही शामिल हो चुके हैं।';
  }

  @override
  String get commonContinue => 'जारी रखें';

  @override
  String get errorEmailOff => 'यह सर्वर ईमेल नहीं भेजता।';

  @override
  String get errorInvalidToken => 'यह लिंक की समय-सीमा खत्म हो गई है या इसका इस्तेमाल हो चुका है।';

  @override
  String get forgotPasswordTitle => 'पासवर्ड भूल गए?';

  @override
  String get forgotPasswordBody => 'नया पासवर्ड चुनने का लिंक हम आपको ईमेल करेंगे।';

  @override
  String get forgotPasswordAction => 'लिंक भेजें';

  @override
  String get forgotPasswordSent => 'अगर इस पते से कोई खाता है, तो उसका लिंक भेजा जा रहा है।';

  @override
  String get resetPasswordTitle => 'नया पासवर्ड चुनें';

  @override
  String get resetPasswordBody => 'आप हर जगह से साइन आउट हो जाएँगे, फिर नए पासवर्ड से साइन इन कर सकेंगे।';

  @override
  String get resetPasswordAction => 'पासवर्ड सेव करें';

  @override
  String get resetPasswordDone => 'पासवर्ड बदल गया। नए पासवर्ड से साइन इन करें।';

  @override
  String get verifyEmailTitle => 'अपने ईमेल की पुष्टि करें';

  @override
  String get verifyEmailHelp => 'ताकि पासवर्ड भूलने पर आप उसे रीसेट कर सकें';

  @override
  String verifyEmailSent(String email) {
    return 'लिंक के लिए $email देखें।';
  }

  @override
  String get verifyEmailDone => 'ईमेल की पुष्टि हो गई';

  @override
  String get verifyEmailDoneBody => 'शुक्रिया! आपके पते की पुष्टि हो गई।';

  @override
  String get verifyEmailFailed => 'आपके ईमेल की पुष्टि नहीं हो सकी';

  @override
  String get inviteByEmail => 'ईमेल से आमंत्रित करें';

  @override
  String get inviteByEmailHelp => 'किसी को शामिल होने का लिंक भेजें';

  @override
  String get inviteAs => 'किसके रूप में शामिल हों';

  @override
  String get inviteAsHelp => 'वे इस व्यक्ति के खर्च संभाल सकते हैं';

  @override
  String get inviteAsAnyone => 'कोई नया व्यक्ति';

  @override
  String get inviteSend => 'आमंत्रण भेजें';

  @override
  String inviteSent(String email) {
    return '$email को आमंत्रण भेज दिया।';
  }

  @override
  String inviteTitle(String name, String group) {
    return '$name ने आपको $group में आमंत्रित किया';
  }

  @override
  String inviteTitleAnonymous(String group) {
    return 'आपको $group में आमंत्रित किया गया है';
  }

  @override
  String inviteBody(String email) {
    return 'शामिल होने के लिए $email का इस्तेमाल करके खाता बनाएँ, या खाता है तो साइन इन करें।';
  }

  @override
  String get inviteBodySignedIn => 'खर्च जोड़ने और अपना बैलेंस देखने के लिए शामिल हों।';

  @override
  String get inviteAction => 'आमंत्रण खोलें';

  @override
  String get inviteMissingTitle => 'यह आमंत्रण काम नहीं करता';

  @override
  String get inviteMissingBody =>
      'इसकी समय-सीमा खत्म हो गई होगी या इसका इस्तेमाल हो चुका होगा। नया आमंत्रण माँगें।';

  @override
  String get joinInvitedAs => 'आपको इस व्यक्ति के रूप में आमंत्रित किया गया था';

  @override
  String signInWith(String provider) {
    return '$provider से जारी रखें';
  }

  @override
  String get signInOr => 'या';

  @override
  String get oauthFailedTitle => 'आप साइन इन नहीं कर सके';

  @override
  String get oauthPendingTitle => 'इस ईमेल से पहले से एक खाता है';

  @override
  String oauthPendingBody(String provider, String email) {
    return '$provider का कहना है कि $email आपका ईमेल है, लेकिन इस ईमेल वाले खाते की पुष्टि नहीं हुई है। क्या करना है?';
  }

  @override
  String get oauthPendingLink => 'उस खाते में जोड़ें';

  @override
  String get oauthPendingLinkHelp => 'उस खाते का पासवर्ड डालें। उसका पासवर्ड काम करता रहेगा।';

  @override
  String get oauthPendingTakeOver => 'उस खाते का नियंत्रण लें';

  @override
  String get oauthPendingTakeOverHelp =>
      'उस खाते का पासवर्ड और साइन इन के दूसरे तरीके हट जाएँगे, और उससे सभी डिवाइस साइन आउट हो जाएँगे।';

  @override
  String get oauthPendingNew => 'नया खाता बनाएँ';

  @override
  String oauthPendingNewHelp(String email) {
    return 'दूसरे खाते के समूह बने रहेंगे, लेकिन उसमें $email नहीं रहेगा।';
  }

  @override
  String get oauthPendingPassword => 'उस खाते का पासवर्ड';

  @override
  String get oauthPendingWrongPassword => 'यह पासवर्ड सही नहीं है।';

  @override
  String get oauthOtherServer =>
      'यह साइन इन मौजूदा चुने गए सर्वर के बजाय किसी दूसरे सर्वर पर शुरू हुआ था। फिर से साइन इन करें।';

  @override
  String get oauthBackToSignIn => 'साइन इन पर वापस जाएँ';

  @override
  String get errorOAuthFailed => 'साइन इन नहीं हो सका। फिर कोशिश करें।';

  @override
  String get errorEmailHasAccount =>
      'इस ईमेल से पहले से एक खाता है। उसमें साइन इन करें, फिर सेटिंग में साइन इन का यह तरीका जोड़ें।';

  @override
  String get errorIdentityTaken => 'साइन इन का यह तरीका पहले से किसी दूसरे खाते से जुड़ा है।';

  @override
  String get errorLastSignInMethod =>
      'साइन इन का यह आपका एकमात्र तरीका है। पहले पासवर्ड बनाएँ या कोई दूसरा तरीका जोड़ें।';

  @override
  String get errorEmailUnverified => 'पहले अपने ईमेल की पुष्टि करें।';

  @override
  String get errorOAuthCancelled => 'साइन इन रद्द कर दिया गया।';

  @override
  String get importTitle => 'Settle Up से इम्पोर्ट करें';

  @override
  String get importAction => 'इम्पोर्ट करें';

  @override
  String get importIntro =>
      'Settle Up में समूह को CSV फ़ाइल के रूप में एक्सपोर्ट करें, फिर यहाँ फ़ाइल चुनें। खर्च, भुगतान और समूह के सभी लोग साथ आएँगे और बैलेंस वही रहेंगे।';

  @override
  String get importChooseFile => 'CSV फ़ाइल चुनें';

  @override
  String get importChooseOther => 'दूसरी फ़ाइल चुनें';

  @override
  String get importReading => 'फ़ाइल पढ़ी जा रही है…';

  @override
  String importSummary(int expenses, int payments) {
    String _temp0 = intl.Intl.pluralLogic(
      expenses,
      locale: localeName,
      other: '$expenses खर्च',
      one: '1 खर्च',
      zero: '$expenses खर्च',
    );
    String _temp1 = intl.Intl.pluralLogic(
      payments,
      locale: localeName,
      other: '$payments भुगतान',
      one: '1 भुगतान',
      zero: '$payments भुगतान',
    );
    return '$_temp0, $_temp1';
  }

  @override
  String importDates(String from, String to) {
    return '$from से $to तक';
  }

  @override
  String importCurrency(String currency) {
    return 'मुद्रा: $currency। दूसरी मुद्राओं की एंट्री में Settle Up की बदली हुई रकम इस्तेमाल होंगी।';
  }

  @override
  String importSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'शून्य रकम वाली $count एंट्री शामिल नहीं की गईं।',
      one: 'शून्य रकम वाली 1 एंट्री शामिल नहीं की गई।',
      zero: 'शून्य रकम वाली $count एंट्री शामिल नहीं की गई।',
    );
    return '$_temp0';
  }

  @override
  String get importWhoAreYou => 'इनमें से आप कौन हैं?';

  @override
  String get importUntitled => 'बिना शीर्षक';

  @override
  String get errorImportFile => 'यह Settle Up की CSV एक्सपोर्ट फ़ाइल नहीं लगती।';

  @override
  String get errorImportCurrency =>
      'फ़ाइल में विनिमय दर के बिना कोई एंट्री नहीं है, इसलिए समूह की मुद्रा पता नहीं चल सकती।';

  @override
  String get errorImportTooBig => 'यह फ़ाइल इम्पोर्ट करने के लिए बहुत बड़ी है।';

  @override
  String get errorBadImage => 'यह तस्वीर इस्तेमाल नहीं की जा सकती। JPEG, PNG या WebP तस्वीर चुनें।';

  @override
  String get errorReceiptTooBig => 'यह तस्वीर बहुत बड़ी है। 10 MB से छोटी तस्वीर चुनें।';

  @override
  String get errorImportMe => 'चुनें कि आप कौन हैं।';

  @override
  String errorImportRow(int line, String reason) {
    return 'फ़ाइल की $lineवीं पंक्ति इम्पोर्ट नहीं हो सकती: $reason';
  }

  @override
  String get errorImportAmount => 'रकम पढ़ी नहीं जा सकती।';

  @override
  String get errorImportCounts => 'नाम और रकम आपस में मेल नहीं खाते।';

  @override
  String get errorImportDate => 'तारीख पढ़ी नहीं जा सकती।';

  @override
  String get errorImportType => 'यह खर्च, भुगतान या आमदनी नहीं है।';

  @override
  String get errorImportTransfer => 'भुगतान में एक व्यक्ति किसी दूसरे को पैसे देता है।';

  @override
  String get errorImportRowCurrency => 'यह किसी दूसरी मुद्रा में है और इसकी विनिमय दर नहीं है।';

  @override
  String get adminSetupTitle => 'इस सर्वर को सेट अप करें';

  @override
  String get adminSetupBody =>
      'एडमिन के लिए पासवर्ड चुनें। इससे यह पेज सुरक्षित रहता है, जहाँ सर्वर की सेटिंग हैं। यूज़रनेम नहीं है: पासवर्ड जानने वाला कोई भी व्यक्ति सेटिंग बदल सकता है।';

  @override
  String get adminSetupCode => 'सेटअप कोड';

  @override
  String get adminSetupCodeHelp =>
      'इस सर्वर पर पहले से डेटा है, इसलिए शुरू होने पर इसके लॉग में सेटअप कोड दिखा था। Docker में: docker compose logs balnana';

  @override
  String get adminSetupAction => 'पासवर्ड सेट करें';

  @override
  String get adminPassword => 'एडमिन पासवर्ड';

  @override
  String get adminPasswordRepeat => 'पासवर्ड फिर से डालें';

  @override
  String get adminPasswordMismatch => 'पासवर्ड मेल नहीं खाते।';

  @override
  String get adminLoginTitle => 'एडमिन पैनल';

  @override
  String get adminLoginBody => 'इस सर्वर की सेटिंग बदलने के लिए एडमिन पासवर्ड डालें।';

  @override
  String get adminLoginAction => 'साइन इन करें';

  @override
  String get adminSettingsTitle => 'सर्वर की सेटिंग';

  @override
  String get adminSaved => 'सेटिंग सेव हो गईं। वे तुरंत लागू होंगी।';

  @override
  String get adminSaveFailed => 'कुछ भी सेव नहीं हुआ। हाइलाइट की गई सेटिंग जाँचें।';

  @override
  String get adminChangePassword => 'एडमिन पासवर्ड बदलें';

  @override
  String get adminPasswordCurrent => 'मौजूदा पासवर्ड';

  @override
  String get adminPasswordNew => 'नया पासवर्ड';

  @override
  String get adminPasswordChanged => 'पासवर्ड बदल गया। एडमिन के दूसरे सेशन से साइन आउट हो गया है।';

  @override
  String get adminSignOut => 'एडमिन पैनल से साइन आउट करें';

  @override
  String get adminBackHome => 'Balnana पर वापस जाएँ';

  @override
  String get adminRequireEmail => 'ईमेल पता ज़रूरी करें';

  @override
  String get adminRequireEmailHelp =>
      'बंद होने पर लोग यूज़रनेम से खाता बना सकते हैं और ईमेल पता छोड़ सकते हैं। वे इनमें से किसी से भी साइन इन कर सकते हैं।';

  @override
  String get adminRequireEmailUnused =>
      'यह सिर्फ़ ईमेल और पासवर्ड से साइन इन करने पर लागू है, जो अभी बंद है।';

  @override
  String get accountUsername => 'यूज़रनेम';

  @override
  String get accountUsernameHelp => '3 से 32 अक्षर, अंक, बिंदु, डैश या अंडरस्कोर। इसी से साइन इन करें।';

  @override
  String get accountEmailOptional => 'ईमेल (वैकल्पिक)';

  @override
  String get accountEmailOptionalHelp =>
      'इससे आप समूह के आमंत्रण पा सकते हैं और भूला हुआ पासवर्ड रीसेट कर सकते हैं।';

  @override
  String get accountLogin => 'ईमेल या यूज़रनेम';

  @override
  String get errorInvalidUsername =>
      '3 से 32 अक्षर, अंक, बिंदु, डैश या अंडरस्कोर इस्तेमाल करें। शुरुआत अक्षर या अंक से होनी चाहिए।';

  @override
  String get errorUsernameTaken => 'यह यूज़रनेम पहले से किसी ने लिया है।';

  @override
  String get adminDiscardTitle => 'बदलाव छोड़ दें?';

  @override
  String get adminDiscardBody => 'सेटिंग में आपके बदलाव सेव नहीं हुए हैं।';

  @override
  String get adminDiscard => 'छोड़ दें';

  @override
  String adminLocked(String key) {
    return 'सर्वर पर $key के ज़रिए सेट है';
  }

  @override
  String adminDefault(String value) {
    return 'डिफ़ॉल्ट: $value';
  }

  @override
  String get adminSecretSaved => 'सेव हो गया। बदलने के लिए नया मान डालें।';

  @override
  String get adminSecretRemoved => 'सेव करने पर हटा दिया जाएगा।';

  @override
  String get adminSecretRemove => 'सेव किया हुआ मान हटाएँ';

  @override
  String get adminSectionGeneral => 'सामान्य';

  @override
  String get adminSectionAccess => 'पहुँच';

  @override
  String get adminSectionMaps => 'मैप';

  @override
  String get adminSectionAccounts => 'खाते';

  @override
  String get adminSectionAccountsBody => 'ये तब लागू होते हैं जब पहुँच खातों के ज़रिए हो।';

  @override
  String get adminSectionEmail => 'ईमेल (SMTP)';

  @override
  String get adminSectionEmailBody => 'पते की पुष्टि, पासवर्ड रीसेट और आमंत्रण।';

  @override
  String get adminSmtpOn => 'ईमेल भेजें';

  @override
  String get adminSectionGoogle => 'Google से साइन इन';

  @override
  String adminSectionGoogleBody(String url) {
    return 'Google Cloud कंसोल में $url को रीडायरेक्ट URI के रूप में रजिस्टर करें।';
  }

  @override
  String get adminGoogleOn => 'Google से साइन इन का विकल्प दें';

  @override
  String get adminGoogleOnHelp => 'लोग अपने Google खाते से साइन इन करेंगे।';

  @override
  String get adminSectionOidc => 'OpenID Connect से साइन इन';

  @override
  String adminSectionOidcBody(String url) {
    return 'प्रदाता के साथ $url को रीडायरेक्ट URI के रूप में रजिस्टर करें।';
  }

  @override
  String get adminOidcHelp =>
      'कोई भी OpenID Connect प्रदाता, जैसे Authentik, Keycloak या Dex। जितने चाहें जोड़ें।';

  @override
  String get adminOidcAdd => 'प्रदाता जोड़ें';

  @override
  String get adminOidcRemove => 'प्रदाता हटाएँ';

  @override
  String get adminOidcNew => 'नया प्रदाता';

  @override
  String get adminOidcId => 'ID';

  @override
  String get adminOidcIdHelp =>
      'छोटे अक्षर, अंक और डैश। यह रीडायरेक्ट URI का हिस्सा है और बाद में बदला नहीं जा सकता।';

  @override
  String get adminOidcIdInvalid =>
      '32 अक्षरों तक छोटे अक्षर, अंक और डैश इस्तेमाल करें। शुरुआत अक्षर या अंक से होनी चाहिए।';

  @override
  String get adminOidcIdTaken => 'इस ID वाला दूसरा प्रदाता पहले से है।';

  @override
  String get adminTrustEmail => 'इसके ईमेल पर भरोसा करें';

  @override
  String get adminGoogleTrustEmailHelp =>
      'जिस ईमेल से पहले से खाता है, उससे Google साइन इन करने पर उसी खाते में साइन इन होगा। बंद होने पर: लोग पासवर्ड से साइन इन करके सेटिंग में Google जोड़ेंगे।';

  @override
  String get adminOidcTrustEmailHelp =>
      'सिर्फ़ उस प्रदाता के लिए जिसका ईमेल जाँचने पर आपको भरोसा हो। बंद होने पर: खाते वाले लोग पासवर्ड से साइन इन करके उसे सेटिंग में जोड़ेंगे।';

  @override
  String get adminRequireVerified => 'पुष्टि किया हुआ ईमेल ज़रूरी करें';

  @override
  String get adminRequireVerifiedHelp =>
      'ईमेल की पुष्टि होने तक खाते app इस्तेमाल नहीं कर सकते। उसी ईमेल से भरोसेमंद साइन इन, बिना पुष्टि वाले खाते का नियंत्रण ले लेता है। बंद होने पर: लोग तय करेंगे कि क्या करना है।';

  @override
  String get adminRequireVerifiedUnused => 'ईमेल भेजना चालू होना ज़रूरी है।';

  @override
  String get adminSectionAndroid => 'Android app लिंक';

  @override
  String get adminSectionAndroidBody =>
      'इस सर्वर के लिए बनाए गए Android app इसके लिंक खोलते हैं। बिना पूछे लिंक खोलने के लिए उन प्रमाणपत्रों के SHA-256 फ़िंगरप्रिंट की सूची दें जिनसे ये app साइन किए गए हैं।';

  @override
  String get adminPublicUrl => 'सार्वजनिक पता';

  @override
  String get adminPublicUrlHelp =>
      'इस सर्वर तक पहुँचने के लिए लोग जिस पते का इस्तेमाल करते हैं। समूह और ईमेल लिंक इसी से बनते हैं।';

  @override
  String get adminSourceUrl => 'सोर्स कोड का लिंक';

  @override
  String get adminSourceUrlHelp =>
      'बदला हुआ वर्शन चलाने पर लाइसेंस (AGPL-3.0) के अनुसार लोगों को इस सर्वर का सोर्स कोड यहाँ मिलना चाहिए।';

  @override
  String get adminAuthMode => 'पहुँच';

  @override
  String get adminAuthModeLink => 'समूह के लिंक';

  @override
  String get adminAuthModeLinkHelp => 'साइन इन की ज़रूरत नहीं: समूह का निजी लिंक ही काफ़ी है।';

  @override
  String get adminAuthModeAccounts => 'खाते';

  @override
  String get adminAuthModeAccountsHelp =>
      'लोग साइन इन करते हैं और लिंक से सिर्फ़ साइन इन किए हुए लोग समूह में शामिल हो सकते हैं।';

  @override
  String get adminPasswordLogin => 'ईमेल और पासवर्ड से साइन इन';

  @override
  String get adminPasswordForced =>
      'Google या OpenID Connect से साइन इन चालू होने तक यह चालू रहेगा, ताकि साइन इन का एक तरीका हमेशा रहे।';

  @override
  String get adminSignup => 'कौन खाता बना सकता है';

  @override
  String get adminSignupOpen => 'कोई भी';

  @override
  String get adminSignupOpenHelp => 'जो भी इस सर्वर तक पहुँच सकता है, खाता बना सकता है।';

  @override
  String get adminSignupInvite => 'आमंत्रित लोग';

  @override
  String get adminSignupInviteHelp =>
      'सिर्फ़ ईमेल से समूह में आमंत्रित लोग खाता बना सकते हैं, और सिर्फ़ उसी पते से जिस पर आमंत्रण गया। सिर्फ़ समूह के लिंक से कोई शामिल नहीं हो सकता। आमंत्रण के लिए ईमेल चालू होना चाहिए।';

  @override
  String get adminSignupClosed => 'कोई नहीं';

  @override
  String get adminSignupClosedHelp => 'कोई नया खाता नहीं बना सकता। मौजूदा खाते काम करते रहेंगे।';

  @override
  String get adminSignupHelp => 'पहला खाता हमेशा बनाया जा सकता है।';

  @override
  String get adminLinkGroups => 'लिंक से समूह खोलने की अनुमति दें';

  @override
  String get adminLinkGroupsHelp =>
      'समूह के सदस्य बिना साइन इन किए, लिंक पाने वाले किसी भी व्यक्ति को शामिल होने दे सकते हैं।';

  @override
  String get adminSmtpHost => 'मेल सर्वर';

  @override
  String get adminSmtpPort => 'पोर्ट';

  @override
  String get adminSmtpUser => 'यूज़रनेम';

  @override
  String get adminSmtpPassword => 'पासवर्ड';

  @override
  String get adminSmtpFrom => 'भेजने वाला';

  @override
  String get adminSmtpFromHint => 'Balnana <balnana@example.com>';

  @override
  String get adminClientId => 'क्लाइंट ID';

  @override
  String get adminClientSecret => 'क्लाइंट सीक्रेट';

  @override
  String get adminOidcIssuer => 'जारीकर्ता URL';

  @override
  String get adminOidcName => 'बटन का नाम';

  @override
  String get adminOidcNameHelp => 'साइन इन पेज पर “... के साथ जारी रखें” के रूप में दिखता है।';

  @override
  String get adminFingerprints => 'प्रमाणपत्र फ़िंगरप्रिंट';

  @override
  String get adminFingerprintsHelp =>
      'अल्पविराम से अलग किए हुए SHA-256। इन्हें देखने के लिए keytool -list -v और apksigner verify --print-certs चलाएँ।';

  @override
  String get adminInvalidValue => 'यह मान सही नहीं है।';

  @override
  String get adminInvalidUrl => 'https:// या http:// से शुरू होने वाला पूरा पता डालें।';

  @override
  String get adminInvalidFrom =>
      'Balnana <balnana@example.com> जैसा भेजने वाला डालें; इसमें ईमेल होना चाहिए।';

  @override
  String get adminInvalidPort => '1 से 65535 के बीच पोर्ट नंबर डालें।';

  @override
  String get adminInvalidRequired => 'इस साइन इन प्रदाता के लिए यह ज़रूरी है।';

  @override
  String get adminInvalidFingerprint =>
      'SHA-256 फ़िंगरप्रिंट डालें: हर एक में 64 हेक्साडेसिमल अंक, कोलन इस्तेमाल कर सकते हैं।';

  @override
  String get adminNeedsSignIn =>
      'खातों के लिए साइन इन का तरीका ज़रूरी है: ईमेल और पासवर्ड चालू करें या प्रदाता सेट अप करें।';

  @override
  String get errorAdminRequired => 'आपका एडमिन सेशन खत्म हो गया है। फिर से साइन इन करें।';

  @override
  String get errorAdminWrongPassword => 'यह पासवर्ड सही नहीं है।';

  @override
  String get errorInvalidSetupCode => 'यह सेटअप कोड सही नहीं है। इसे सर्वर के लॉग में देखें।';

  @override
  String get errorAlreadySetUp => 'यह सर्वर पहले से सेट अप है। इसके एडमिन पासवर्ड से साइन इन करें।';

  @override
  String get linkOpening => 'लिंक खुल रहा है…';

  @override
  String get linkForeignTitle => 'यह लिंक दूसरे सर्वर का है';

  @override
  String linkForeignBody(String server) {
    return 'यह app $server से कनेक्ट है और लिंक किसी दूसरे सर्वर का है। इसे खोलने के लिए सेटिंग में सर्वर बदलें।';
  }

  @override
  String get linkInvalidTitle => 'यह लिंक नहीं खुल सकता';

  @override
  String get linkInvalidBody => 'यह Balnana का ऐसा लिंक नहीं है जिसे यह app पहचानता हो।';

  @override
  String get linkGoHome => 'समूहों पर जाएँ';

  @override
  String get linkOpenInBrowser => 'ब्राउज़र में खोलें';

  @override
  String get privacyTitle => 'गोपनीयता नीति';

  @override
  String get privacyIntro =>
      'Balnana ओपन सोर्स सॉफ़्टवेयर है। यह app जिस सर्वर से कनेक्ट है, उसे चलाने वाला व्यक्ति (ऑपरेटर) तय करता है कि आपका डेटा कहाँ रखा जाए और उसकी ज़िम्मेदारी उसी की है। इस पेज पर बताया गया है कि सॉफ़्टवेयर खुद क्या सेव करता है और क्या करता है।';

  @override
  String get privacyStoredTitle => 'क्या सेव होता है';

  @override
  String get privacyStoredBody =>
      'आपके बनाए या जिन समूहों में आप शामिल हों, उनकी जानकारी: नाम, सदस्यों के नाम और भुगतान विवरण, खर्च, भुगतान, नोट, रसीद की फ़ोटो और खर्चों में जोड़ी गई जगहें। खाते के साथ आपका नाम, ईमेल पता या यूज़रनेम, पासवर्ड का हैश (पासवर्ड खुद कभी नहीं) और आप किस प्रदाता से साइन इन करते हैं, जैसे Google। सूचनाएँ चालू होने पर आपके डिवाइस की पहचान और इसकी पुश सेवा से मिला पता भी सेव होता है।';

  @override
  String get privacyUseTitle => 'इसका इस्तेमाल कैसे होता है';

  @override
  String get privacyUseBody =>
      'सिर्फ़ app चलाने के लिए: हर समूह को उसके सदस्यों को दिखाने, बैलेंस निकालने और app के लिए ज़रूरी ईमेल व सूचनाएँ भेजने में, जैसे पते की पुष्टि, पासवर्ड रीसेट और आमंत्रण। app में विज्ञापन या एनालिटिक्स नहीं हैं और कुछ बेचा नहीं जाता।';

  @override
  String get privacySharedTitle => 'इसे कौन देख सकता है';

  @override
  String get privacySharedBody =>
      'समूह में हर कोई उसके सदस्यों, खर्चों और इतिहास को देख सकता है। लिंक से खुलने वाले समूह को लिंक पाने वाला कोई भी व्यक्ति खोल सकता है। Google से साइन इन Google के ज़रिए होता है। ऑपरेटर सूचनाएँ चालू करे, तो वे आपके फ़ोन की पुश सेवा से जाती हैं: Google की Firebase Cloud Messaging या आपके इंस्टॉल किए हुए किसी दूसरी UnifiedPush सेवा, जैसे ntfy, से। वेब app में वे आपके ब्राउज़र की पुश सेवा से जाती हैं। सूचना की सामग्री रास्ते में एन्क्रिप्टेड रहती है। मैप की तस्वीरें ऑपरेटर के चुने मैप प्रदाता से आती हैं, आमतौर पर OpenFreeMap से; उसे आपका नेटवर्क पता और आप कौन-सा इलाका देख रहे हैं, पता चलता है। आपकी जगह सिर्फ़ तब पढ़ी जाती है जब आप “मौजूदा जगह इस्तेमाल करें” टैप करते हैं, और सेव सिर्फ़ वही बिंदु होता है जिसे आप बाद में रखते हैं।';

  @override
  String get privacyDeviceTitle => 'इस डिवाइस पर';

  @override
  String get privacyDeviceBody =>
      'app ऑफ़लाइन होने पर काम आए, इसलिए सर्वर का पता, आपकी सेटिंग और समूहों की एक कॉपी इस डिवाइस पर रखता है। app अनइंस्टॉल करने पर ये हट जाते हैं। ऑफ़लाइन जोड़े गए खर्च और भुगतान अपलोड होने तक यहीं रहते हैं।';

  @override
  String get privacyDeleteTitle => 'अपना डेटा मिटाना';

  @override
  String get privacyDeleteBody =>
      'आप सेटिंग में अपना खाता मिटा सकते हैं। आपके समूहों में आपका नाम ऐसे सदस्य के रूप में बना रहेगा जिसका दावा किसी ने नहीं किया, ताकि बैलेंस का जोड़ सही रहे। जिन समूहों तक कोई और नहीं पहुँच सकता, वे भी मिट जाएँगे। समूह का कोई भी सदस्य उसकी सेटिंग में पूरा समूह मिटा सकता है। मिटाए गए समूह और मिटाए गए खर्चों की तस्वीरें 30 दिनों के बाद हमेशा के लिए हटा दी जाती हैं। बाकी किसी बात के लिए सर्वर ऑपरेटर से संपर्क करें।';

  @override
  String get privacyOperatorPolicy => 'ऑपरेटर की गोपनीयता नीति';

  @override
  String get privacyLink => 'गोपनीयता';

  @override
  String get accountEmailAdd => 'ईमेल पता जोड़ें';

  @override
  String get accountEmailChange => 'ईमेल पता बदलें';

  @override
  String get accountEmailNew => 'ईमेल पता';

  @override
  String get accountEmailVerifyNote =>
      'नए पते की पुष्टि के लिए आपको एक लिंक मिलेगा। तब तक आपका मौजूदा पता बना रहेगा।';

  @override
  String get accountEmailPendingTitle => 'अपने नए ईमेल की पुष्टि करें';

  @override
  String accountEmailPendingHelp(String email) {
    return '$email पर भेजा गया लिंक खोलने के बाद यह आपका मौजूदा पता बदल देगा। दोबारा भेजने के लिए टैप करें।';
  }

  @override
  String get accountEmailRemoveNote =>
      'पता हटाने के लिए इसे खाली छोड़ें। आप यूज़रनेम से साइन इन करते रहेंगे।';

  @override
  String get accountEmailSaved => 'ईमेल पता सेव हो गया';

  @override
  String get accountEmailRemoved => 'ईमेल पता हटा दिया गया';

  @override
  String get accountConfirmPassword => 'आपका पासवर्ड';

  @override
  String get accountConfirmPasswordHelp => 'पुष्टि करने के लिए कि यह आप ही हैं।';

  @override
  String get errorEmailNeeded => 'आप ईमेल पते से साइन इन करते हैं, इसलिए इसे हटाया नहीं जा सकता।';

  @override
  String get accountDelete => 'खाता मिटाएँ';

  @override
  String get accountDeleteHelp => 'इस सर्वर से अपना खाता हटाएँ';

  @override
  String get accountDeleteTitle => 'अपना खाता मिटाएँ?';

  @override
  String get accountDeleteBody =>
      'आपका खाता हमेशा के लिए मिट जाएगा और आप साइन आउट हो जाएँगे। आपके समूहों में आपका नाम ऐसे सदस्य के रूप में बना रहेगा जिसका दावा किसी ने नहीं किया, ताकि बैलेंस का जोड़ सही रहे। जिन समूहों में कोई और नहीं है, वे मिट जाएँगे।';

  @override
  String get accountDeleteAction => 'हमेशा के लिए मिटाएँ';

  @override
  String get accountDeleted => 'आपका खाता मिटा दिया गया है।';

  @override
  String get accountDeletePageSignedOut => 'इस सर्वर से अपना खाता मिटाने के लिए साइन इन करें।';

  @override
  String get accountDeletePageLinkMode =>
      'इस सर्वर पर खाते नहीं हैं: समूह का लिंक ही काफ़ी है। किसी समूह और उसकी सारी जानकारी को मिटाने के लिए उसकी सेटिंग खोलें और “समूह मिटाएँ” चुनें।';

  @override
  String get groupDelete => 'समूह मिटाएँ';

  @override
  String get groupDeleteHelp => 'सबके लिए समूह और उसके सभी खर्च मिटाएँ';

  @override
  String groupDeleteTitle(String name) {
    return '$name मिटाएँ?';
  }

  @override
  String get groupDeleteBody =>
      'समूह, उसके सभी खर्च, भुगतान और इतिहास सबके लिए मिट जाएँगे। इसे पहले जैसा नहीं किया जा सकता। पुष्टि के लिए समूह का नाम टाइप करें।';

  @override
  String get groupDeleteName => 'समूह का नाम';

  @override
  String get groupDeleteAction => 'हमेशा के लिए मिटाएँ';

  @override
  String get groupDeleted => 'समूह मिटा दिया गया';

  @override
  String get expenseDiscardTitle => 'बदलाव छोड़ दें?';

  @override
  String get expenseDiscardBody => 'इस खर्च में आपके बदलाव सेव नहीं हुए हैं।';

  @override
  String get expenseDiscard => 'छोड़ दें';

  @override
  String get adminPrivacyUrl => 'गोपनीयता नीति का लिंक';

  @override
  String get adminPrivacyUrlHelp =>
      'आपकी गोपनीयता नीति, जो app store माँगते हैं। खाली छोड़ने पर app Balnana क्या सेव करता है, इसकी सामान्य नीति दिखाता है।';

  @override
  String get adminMapTiles => 'मैप टाइलें';

  @override
  String get adminMapSource => 'मैप का स्रोत';

  @override
  String get adminMapSourceStyle => 'वेक्टर स्टाइल';

  @override
  String get adminMapSourceStyleHelp =>
      'MapLibre स्टाइल से बने मैप, जैसे OpenFreeMap का। यह मुफ़्त है और इसके लिए key की ज़रूरत नहीं।';

  @override
  String get adminMapSourceTiles => 'रास्टर टाइलें';

  @override
  String get adminMapSourceTilesHelp => 'टाइल तस्वीरों से दिखाए गए मैप, जैसे OpenStreetMap के।';

  @override
  String get adminMapSourceOff => 'बंद';

  @override
  String get adminMapSourceOffHelp => 'मैप नहीं दिखेंगे। खर्चों में जगह के नाम और बिंदु फिर भी सेव रहेंगे।';

  @override
  String get adminMapStyle => 'स्टाइल URL';

  @override
  String get adminMapStyleHelp =>
      'MapLibre style.json का पता, जैसे OpenFreeMap का Liberty (डिफ़ॉल्ट), Bright या Positron।';

  @override
  String get adminMapTilesHelp =>
      'घुंघराले कोष्ठकों में z, x और y वाले रास्टर टाइल URL टेम्पलेट का पता, जैसे डिफ़ॉल्ट वाला। OpenStreetMap के अपने सर्वर सिर्फ़ कम इस्तेमाल के लिए हैं; व्यस्त सर्वर को टाइल प्रदाता इस्तेमाल करना चाहिए।';

  @override
  String get adminMapAttribution => 'मैप का श्रेय';

  @override
  String get adminMapAttributionHelp =>
      'मैप प्रदाता के अनुरोध के अनुसार हर मैप पर दिखता है। खाली छोड़ने पर स्टाइल में दिए गए श्रेय दिखते हैं और टाइलों के लिए OpenStreetMap को श्रेय दिया जाता है।';

  @override
  String get adminSectionRates => 'विनिमय दरें';

  @override
  String get adminSectionRatesBody =>
      'जब कोई ख़र्च दूसरी मुद्रा में चुकाया जाता है, तो ऐप सबसे नई दर से शुरू करता है। दरें Frankfurter से आती हैं, जो यूरोपीय सेंट्रल बैंक की मुफ़्त संदर्भ दरें हैं, या ऐप ID होने पर Open Exchange Rates से। सर्वर घंटे में अधिकतम एक बार पूछता है।';

  @override
  String get adminExchangeRates => 'विनिमय दरें खोजें';

  @override
  String get adminExchangeRatesHelp => 'बंद होने पर, लोग हर दर ख़ुद लिखते हैं।';

  @override
  String get adminOxrAppId => 'Open Exchange Rates ऐप ID';

  @override
  String get adminOxrAppIdHelp =>
      'वैकल्पिक। होने पर दरें Open Exchange Rates से आती हैं, जिसमें ज़्यादा मुद्राएँ हैं; उसका मुफ़्त प्लान काफ़ी है। न होने पर Frankfurter से।';

  @override
  String get adminInvalidMapTiles => 'घुंघराले कोष्ठकों में z, x और y वाले http(s) URL टेम्पलेट डालें।';

  @override
  String get adminUsers => 'खाते';

  @override
  String get adminUsersSearch => 'नाम, ईमेल या यूज़रनेम से खोजें';

  @override
  String adminUsersShown(int shown, int total) {
    return 'कुल $total खातों में से $shown';
  }

  @override
  String adminUsersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count खाते',
      one: '1 खाता',
      zero: '$count खाता',
    );
    return '$_temp0';
  }

  @override
  String get adminUsersEmpty => 'कोई मेल खाता नहीं मिला।';

  @override
  String adminUserGroups(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count समूह',
      one: '1 समूह',
      zero: 'कोई समूह नहीं',
    );
    return '$_temp0';
  }

  @override
  String get adminUserUnverified => 'पुष्टि नहीं हुई';

  @override
  String adminUserDeleteTitle(String name) {
    return '$name का खाता मिटाएँ?';
  }

  @override
  String get adminUserDeleteBody =>
      'खाता हमेशा के लिए मिट जाएगा और हर जगह से साइन आउट हो जाएगा। उसका नाम समूहों में ऐसे सदस्य के रूप में बना रहेगा जिसका दावा किसी ने नहीं किया; जिन समूहों में कोई और नहीं है, वे मिट जाएँगे।';

  @override
  String get adminUserDeleted => 'खाता मिटा दिया गया';

  @override
  String get commonDone => 'हो गया';

  @override
  String get crowdSearch => 'लोग खोजें';

  @override
  String get crowdNoMatch => 'कोई मेल नहीं खाता।';

  @override
  String get crowdAll => 'सभी';

  @override
  String get crowdNone => 'कोई नहीं';

  @override
  String crowdChosen(int count, int total) {
    return '$total में से $count चुने गए';
  }

  @override
  String crowdShowMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count और',
      one: '1 और',
      zero: '$count और',
    );
    return '$_temp0';
  }

  @override
  String get crowdShowFewer => 'कम दिखाएँ';

  @override
  String get crowdSort => 'क्रमबद्ध करें';

  @override
  String crowdShowAll(int count) {
    return 'सभी $count दिखाएँ';
  }

  @override
  String get crowdBalances => 'सबका बैलेंस';

  @override
  String get crowdSomeoneElse => 'कोई और';

  @override
  String get crowdChoosePayers => 'पैसे देने वाले चुनें';

  @override
  String get crowdFilterTitle => 'किसके खर्च?';

  @override
  String get myGroupsTitle => 'मेरे समूहों के लिंक';

  @override
  String get myGroupsExport => 'मेरे समूह एक्सपोर्ट करें';

  @override
  String get myGroupsExportHelp =>
      'बैकअप रखने या दूसरे डिवाइस पर ले जाने के लिए अपने समूहों के लिंक कॉपी करें।';

  @override
  String get myGroupsPrivate =>
      'इन लिंक को निजी रखें। इन्हें पाने वाला कोई भी व्यक्ति संबंधित समूह खोल सकता है।';

  @override
  String get myGroupsCopy => 'लिंक कॉपी करें';

  @override
  String get myGroupsImport => 'समूह इम्पोर्ट करें';

  @override
  String get myGroupsImportHelp =>
      'इस सर्वर के समूह लिंक एक-एक करके अलग पंक्ति में चिपकाएँ। मौजूदा समूहों की जगह और पहचान बनी रहेगी।';

  @override
  String get myGroupsLinks => 'समूहों के लिंक';

  @override
  String get myGroupsImportAction => 'लिंक इम्पोर्ट करें';

  @override
  String get myGroupsInvalid => 'हर पंक्ति में समूह का सही लिंक डालें। कुछ भी इम्पोर्ट नहीं हुआ।';

  @override
  String get myGroupsServerChanged =>
      'चुना हुआ सर्वर बदल गया। यह डायलॉग बंद करें और लिंक को उनके अपने सर्वर पर इम्पोर्ट करें।';

  @override
  String myGroupsLimit(int count) {
    return 'हर सर्वर पर ज़्यादा से ज़्यादा $count समूह लिंक रखें। कुछ भी इम्पोर्ट नहीं हुआ।';
  }

  @override
  String myGroupsImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'समूह के $count नए लिंक इम्पोर्ट हुए।',
      one: 'समूह का 1 नया लिंक इम्पोर्ट हुआ।',
      zero: 'ये समूह पहले से सेव हैं।',
    );
    return '$_temp0';
  }

  @override
  String get repeatSection => 'दोहराएँ';

  @override
  String get repeatNever => 'नहीं दोहराएँ';

  @override
  String get repeatDaily => 'हर दिन';

  @override
  String get repeatWeekly => 'हर हफ़्ते';

  @override
  String get repeatMonthly => 'हर महीने';

  @override
  String get repeatYearly => 'हर साल';

  @override
  String get repeatEvery => 'हर';

  @override
  String repeatUnitDay(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'दिन', one: 'दिन', zero: 'दिन');
    return '$_temp0';
  }

  @override
  String repeatUnitWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'हफ़्ते',
      one: 'हफ़्ता',
      zero: 'हफ़्ता',
    );
    return '$_temp0';
  }

  @override
  String repeatUnitMonth(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'महीने',
      one: 'महीना',
      zero: 'महीना',
    );
    return '$_temp0';
  }

  @override
  String repeatUnitYear(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'साल', one: 'साल', zero: 'साल');
    return '$_temp0';
  }

  @override
  String repeatIntervalDay(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'हर $count दिन',
      one: 'हर दिन',
      zero: 'हर $count दिन',
    );
    return '$_temp0';
  }

  @override
  String repeatIntervalWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'हर $count हफ़्ते',
      one: 'हर हफ़्ते',
      zero: 'हर $count हफ़्ते',
    );
    return '$_temp0';
  }

  @override
  String repeatIntervalMonth(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'हर $count महीने',
      one: 'हर महीने',
      zero: 'हर $count महीने',
    );
    return '$_temp0';
  }

  @override
  String repeatIntervalYear(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'हर $count साल',
      one: 'हर साल',
      zero: 'हर $count साल',
    );
    return '$_temp0';
  }

  @override
  String get repeatEndNone => 'समाप्ति की तारीख नहीं';

  @override
  String repeatEndOn(String date) {
    return '$date तक';
  }

  @override
  String get repeatEndClear => 'समाप्ति की तारीख हटाएँ';

  @override
  String get repeatHelp =>
      'ऊपर दी गई तारीख से शुरू करके, हर तारीख पर खर्च अपने आप समूह में जुड़ जाएगा। पिछली तारीखों के खर्च सेव करते समय जुड़ेंगे।';

  @override
  String get repeatCustom => 'कस्टम शेड्यूल';

  @override
  String get repeatDropReceiptTitle => 'रसीद हटाएँ?';

  @override
  String get repeatDropReceiptBody =>
      'बार-बार होने वाले खर्च के साथ रसीद नहीं रखी जा सकती। इसके बजाय उससे जुड़ने वाले हर खर्च में रसीद जोड़ सकते हैं।';

  @override
  String get repeatDropReceiptAction => 'दोहराएँ';

  @override
  String get recurringTitle => 'नियमित खर्च';

  @override
  String get recurringHelp => 'ऐसे खर्च जो तय समय पर अपने आप जुड़ते हैं';

  @override
  String get recurringEmptyTitle => 'अभी कोई नियमित खर्च नहीं';

  @override
  String get recurringEmptyBody =>
      'किराया, सब्सक्रिप्शन और बार-बार होने वाले दूसरे खर्च हर तारीख पर अपने आप जोड़े जा सकते हैं।';

  @override
  String get recurringAdd => 'नियमित खर्च जोड़ें';

  @override
  String get recurringEdit => 'नियमित खर्च में बदलाव करें';

  @override
  String recurringNext(String date) {
    return 'अगली बार $date को';
  }

  @override
  String get recurringPaused => 'रुका हुआ';

  @override
  String get recurringEnded => 'समाप्त';

  @override
  String get recurringPause => 'रोकें';

  @override
  String get recurringResume => 'फिर शुरू करें';

  @override
  String get recurringDelete => 'मिटाएँ';

  @override
  String get recurringDeleteTitle => 'दोहराना बंद करें?';

  @override
  String recurringDeleteBody(String title) {
    return '“$title” अब दोबारा नहीं जुड़ेगा। इससे पहले जोड़े गए खर्च बने रहेंगे।';
  }

  @override
  String get recurringDeleted => 'नियमित खर्च मिटा दिया';

  @override
  String get recurringFromSchedule => 'नियमित खर्च से जोड़ा गया';

  @override
  String get recurringOpen => 'समय-सारणी बदलें';

  @override
  String get recurringMissing => 'नियमित खर्च मिटा दिया गया है या अब उपलब्ध नहीं है।';

  @override
  String get errorTooManyDue => 'शुरू होने की तारीख बहुत पुरानी है: एक साथ 100 से ज़्यादा खर्च जुड़ जाएँगे।';

  @override
  String get errorInvalidEnd => 'समाप्ति की तारीख, शुरू होने की तारीख से पहले नहीं हो सकती।';

  @override
  String get errorInvalidRepeat => 'हर 1 से 999 दिन, हफ़्ते, महीने या साल में दोहराएँ।';

  @override
  String get errorRecurringConflict =>
      'आपके बदलाव करते समय किसी और ने यह नियमित खर्च बदल दिया। उनके बदलाव देखने के लिए फिर से लोड करें।';

  @override
  String activityRecurringCreated(String who, String title) {
    return '$who ने “$title” को दोहराने के लिए सेट किया';
  }

  @override
  String activityRecurringUpdated(String who, String title) {
    return '$who ने नियमित खर्च “$title” बदला';
  }

  @override
  String activityRecurringPaused(String who, String title) {
    return '$who ने नियमित खर्च “$title” रोका';
  }

  @override
  String activityRecurringPausedMemberLeft(String title) {
    return 'नियमित खर्च “$title” रोक दिया गया, क्योंकि इसमें शामिल एक सदस्य ने समूह छोड़ दिया।';
  }

  @override
  String activityRecurringPausedFailed(String title) {
    return 'नियमित खर्च “$title” रोक दिया गया, क्योंकि इसे जोड़ा नहीं जा सका';
  }

  @override
  String activityRecurringResumed(String who, String title) {
    return '$who ने नियमित खर्च “$title” फिर शुरू किया';
  }

  @override
  String activityRecurringDeleted(String who, String title) {
    return '$who ने नियमित खर्च “$title” दोहराना बंद किया';
  }

  @override
  String activityRecurringAdded(String title, String amount) {
    return '“$title” ($amount) अपने आप जोड़ा गया';
  }

  @override
  String get expenseRecurring => 'नियमित खर्च से जोड़ा गया';

  @override
  String get adminPlans => 'प्लान';

  @override
  String get adminPayments => 'भुगतान';

  @override
  String get adminSectionBilling => 'प्लान और भुगतान';

  @override
  String get adminSectionBillingBody =>
      'प्लान इस सर्वर पर रखी जाने वाली चीज़ों की सीमा बढ़ाते हैं। खर्च बाँटना और हिसाब चुकाना मुफ़्त रहता है।';

  @override
  String get adminBillingOn => 'प्लान और सीमाएँ';

  @override
  String get adminBillingOnHelp => 'बंद होने पर यह सर्वर कुछ भी सीमित नहीं करता और कोई प्लान नहीं दिखाता।';

  @override
  String get adminBillingNeedsAccounts => 'प्लान के लिए खाते ज़रूरी हैं: पहले ऐक्सेस मोड को खातों पर बदलें।';

  @override
  String get adminKofiUrl => 'Ko-fi पेज';

  @override
  String get adminKofiUrlHelp =>
      'जहाँ लोग भुगतान करते हैं। बाहरी भुगतान की अनुमति वाले बिल्ड ही यहाँ लिंक करते हैं।';

  @override
  String adminKofiWebhook(String url) {
    return 'Ko-fi पर डालने के लिए webhook URL: $url';
  }

  @override
  String get adminKofiToken => 'Ko-fi सत्यापन टोकन';

  @override
  String get adminKofiTokenHelp =>
      'Ko-fi के webhook पेज पर दिखता है। इसके बिना यह सर्वर Ko-fi को अनदेखा करता है।';

  @override
  String adminUserPlanUntil(String plan, String date) {
    return '$plan, $date तक';
  }

  @override
  String get errorReceiptUploadsDisabled => 'आपका प्लान फ़ोटो अपलोड करने की अनुमति नहीं देता।';

  @override
  String get adminAutomaticPlans => 'स्वचालित प्लान';

  @override
  String get adminAutomaticPlansHelp =>
      'खाते अपने ईमेल की पुष्टि की मौजूदा स्थिति के अनुसार अपने-आप प्लान पाते हैं। ईमेल की पुष्टि होते ही प्लान तुरंत बदल जाता है। भुगतान किए गए या मैन्युअल रूप से दिए गए प्लान को प्राथमिकता मिलती है। अपलोड रोकने के लिए फ़ोटो को 0 पर सेट करें, उन समूहों में भी जिन्हें किसी दूसरे सदस्य का प्लान कवर करता है।';

  @override
  String get adminUnverifiedPlan => 'बिना पुष्टि किए गए ईमेल के';

  @override
  String get adminVerifiedPlan => 'पुष्टि किए गए ईमेल के साथ';

  @override
  String get adminPlansHelp =>
      'नई सीमा आगे जोड़ी जाने वाली चीज़ों पर लागू होती है। जो पहले से है वह बना रहता है। कोई सीमा न रखने के लिए खाली छोड़ें।';

  @override
  String get adminPlanAdd => 'प्लान जोड़ें';

  @override
  String adminPlanDefaultName(String name) {
    return '$name (डिफ़ॉल्ट)';
  }

  @override
  String adminPlanLimit(String label, String value) {
    return '$label: $value';
  }

  @override
  String adminPlanDays(int count) {
    return 'दिन: $count';
  }

  @override
  String get adminProductsSection => 'प्रॉडक्ट';

  @override
  String get adminProductsHelp =>
      'Ko-fi भुगतान उसके शॉप आइटम कोड वाले उत्पाद में जाता है, नहीं तो बिना कोड वाले उस उत्पाद में जिसकी राशि तक वह पहुँचता है। PayPal उत्पाद एक सदस्यता प्लान या एक बार का भुगतान होता है।';

  @override
  String get adminProductAdd => 'प्रॉडक्ट जोड़ें';

  @override
  String get adminProductEdit => 'प्रॉडक्ट बदलें';

  @override
  String adminProductAnyPayment(String amount) {
    return 'कम से कम $amount का कोई भी भुगतान';
  }

  @override
  String get adminProductName => 'शॉप आइटम कोड';

  @override
  String get adminProductNameHelp =>
      'आइटम लिंक का आखिरी हिस्सा, ko-fi.com/s/<कोड>। टिप को राशि से मिलाने के लिए खाली छोड़ें।';

  @override
  String get adminProductPlan => 'प्लान';

  @override
  String get adminProductDays => 'दिन';

  @override
  String get adminProductDaysHelp => 'एक भुगतान कितने समय चलता है। दोबारा भुगतान बचे समय में जुड़ता है।';

  @override
  String get adminProductMinAmount => 'न्यूनतम राशि';

  @override
  String get adminProductCurrency => 'मुद्रा कोड';

  @override
  String get adminPlanId => 'ID';

  @override
  String get adminPlanIdHelp => 'छोटे अंग्रेज़ी अक्षर, अंक और हाइफ़न। इसे बाद में बदला नहीं जा सकता।';

  @override
  String get adminPlanName => 'नाम';

  @override
  String get adminPlanRank => 'रैंक';

  @override
  String get adminPlanRankHelp => 'कई प्लान वाले खाते को सबसे ऊँची रैंक वाला प्लान मिलता है।';

  @override
  String get adminPlanDefault => 'डिफ़ॉल्ट प्लान';

  @override
  String get adminPlanDefaultHelp => 'बिना किसी और प्लान वाले हर खाते के लिए।';

  @override
  String get adminPlanRemindersHelp => 'इस प्लान के समूह सूचना भेजकर भुगतान की याद दिला सकते हैं।';

  @override
  String adminPlanRemoveTitle(String name) {
    return '$name हटाएँ?';
  }

  @override
  String adminPlanRemoveBody(String products) {
    return 'इसके उत्पाद भी साथ में हट जाएँगे और फिर खरीदे नहीं जा सकेंगे: $products';
  }

  @override
  String get adminEntitlementGranted => 'व्यवस्थापक ने दिया';

  @override
  String get adminEntitlementRevoked => 'वापस लिया गया';

  @override
  String get adminEntitlementForever => 'कोई समाप्ति तिथि नहीं';

  @override
  String adminEntitlementUntil(String date) {
    return '$date तक';
  }

  @override
  String adminEntitlementEnded(String date) {
    return '$date को समाप्त';
  }

  @override
  String get adminEntitlementsEmpty => 'इस खाते में अभी कोई प्लान नहीं है।';

  @override
  String get adminEntitlementRevoke => 'वापस लें';

  @override
  String adminEntitlementRevokeTitle(String plan) {
    return '$plan वापस लें?';
  }

  @override
  String adminEntitlementRevokeBody(String user) {
    return '$user यह प्लान तुरंत खो देंगे। इसे पूर्ववत नहीं किया जा सकता।';
  }

  @override
  String get adminEntitlementNote => 'नोट';

  @override
  String get adminEntitlementGrant => 'प्लान दें';

  @override
  String get adminPaymentApplied => 'लागू';

  @override
  String get adminPaymentUnclaimed => 'दावा नहीं किया गया';

  @override
  String get adminPaymentUnmatched => 'मेल नहीं खाया';

  @override
  String get adminPaymentRefunded => 'रिफ़ंड किया गया';

  @override
  String get adminPaymentsAll => 'सभी';

  @override
  String adminPaymentsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count भुगतान',
      one: '$count भुगतान',
    );
    return '$_temp0';
  }

  @override
  String get adminPaymentsEmpty => 'कोई भुगतान नहीं।';

  @override
  String get adminPaymentAssigned => 'खाते को प्लान दे दिया गया।';

  @override
  String get adminPaymentAssign => 'खाते को दें';

  @override
  String get adminPaymentPickUser => 'कोई खाता चुनें।';

  @override
  String get errorBillingOff => 'इस सर्वर पर कोई प्लान नहीं है।';

  @override
  String get errorAlreadySponsored => 'किसी दूसरे सदस्य ने यह समूह पहले ही अपग्रेड कर दिया है।';

  @override
  String get errorPlanInUse => 'कुछ खाते या प्रॉडक्ट अब भी यह प्लान इस्तेमाल कर रहे हैं।';

  @override
  String get errorPaymentApplied => 'यह भुगतान पहले ही लागू हो चुका है।';

  @override
  String get errorPaymentNotFound =>
      'इस आईडी का कोई भुगतान अभी नहीं है। अगर आपने अभी भुगतान किया है, तो एक मिनट बाद फिर कोशिश करें।';

  @override
  String get errorPaymentNoPlan =>
      'यह भुगतान किसी प्लान से मेल नहीं खाता। सर्वर व्यवस्थापक से इसे लागू करने को कहें।';

  @override
  String get errorPaymentRefunded => 'इस भुगतान का रिफ़ंड हो चुका है।';

  @override
  String get errorPayPalSubscribed => 'आपके पास यह सदस्यता पहले से है।';

  @override
  String get errorPayPalUnavailable => 'अभी PayPal तक नहीं पहुँचा जा सकता। बाद में फिर कोशिश करें।';

  @override
  String get errorInvalidPlan => 'प्लान की सेटिंग जाँचें: कुछ मान्य नहीं है।';

  @override
  String errorLimitReceipts(int max) {
    return 'यह समूह $max रसीद फ़ोटो की सीमा तक पहुँच गया है।';
  }

  @override
  String errorLimitRecurring(int max) {
    return 'यह समूह $max नियमित खर्चों की सीमा तक पहुँच गया है।';
  }

  @override
  String errorLimitJoinedGroups(int max) {
    return 'आप $max समूहों की सीमा तक पहुँच गए हैं।';
  }

  @override
  String errorLimitMembers(int max) {
    return 'यह समूह $max लोगों की सीमा तक पहुँच गया है।';
  }

  @override
  String errorLimitSponsored(int max) {
    return 'आपका प्लान ज़्यादा से ज़्यादा $max समूहों को अपग्रेड कर सकता है।';
  }

  @override
  String get errorLimitReminders => 'इस समूह के प्लान में भुगतान रिमाइंडर शामिल नहीं हैं।';

  @override
  String get errorLimitOther => 'आप इस सर्वर की एक सीमा तक पहुँच गए हैं।';

  @override
  String get planTitle => 'प्लान';

  @override
  String get planUnlimited => 'कोई सीमा नहीं';

  @override
  String planUntil(String date) {
    return '$date तक';
  }

  @override
  String get planSettingsHelp => 'यह सर्वर आपके लिए क्या रखता है';

  @override
  String get planIntro =>
      'बाँटना और चुकाना हमेशा मुफ़्त है। प्लान सिर्फ़ यह बदलता है कि यह सर्वर आपके लिए कितना रखता है।';

  @override
  String planUsage(int used, int limit) {
    return '$limit में से $used';
  }

  @override
  String planUsed(int used) {
    return '$used इस्तेमाल हुए';
  }

  @override
  String get planLimits => 'सीमाएँ';

  @override
  String get planLimitReceipts => 'प्रति समूह रसीद फ़ोटो';

  @override
  String get planLimitRecurring => 'प्रति समूह नियमित खर्च';

  @override
  String get planLimitJoinedGroups => 'आप जिन समूहों में हैं';

  @override
  String get planLimitMembers => 'प्रति समूह लोग';

  @override
  String get planLimitSponsored => 'अपग्रेड किए गए समूह';

  @override
  String get planLimitReminders => 'भुगतान रिमाइंडर';

  @override
  String get planIncluded => 'शामिल';

  @override
  String get planNotIncluded => 'शामिल नहीं';

  @override
  String get planGet => 'प्लान पाएँ';

  @override
  String get planKofi => 'Ko-fi';

  @override
  String get planKofiHelp => 'Ko-fi पर प्लान खरीदें, फिर ट्रांज़ैक्शन ID से भुगतान यहाँ जोड़ें।';

  @override
  String get planPaymentClaim => 'Ko-fi भुगतान जोड़ें';

  @override
  String get planPaymentClaimHelp => 'Ko-fi रसीद में दी गई ट्रांज़ैक्शन ID से।';

  @override
  String get planPaymentClaimField => 'लेन-देन आईडी या भुगतान लिंक';

  @override
  String get planPaymentClaimAction => 'भुगतान जोड़ें';

  @override
  String get planPaymentClaimed => 'भुगतान जोड़ा गया';

  @override
  String planPayPalDays(int days) {
    return '$days दिन';
  }

  @override
  String get planPayPalManage => 'PayPal सदस्यता प्रबंधित करें';

  @override
  String get planPayPalManageHelp => 'PayPal पर बदलें या रद्द करें';

  @override
  String get planPayPalDone => 'भुगतान मिल गया। आपका प्लान अपडेट हो गया है।';

  @override
  String get planPayPalPending => 'PayPal अभी भुगतान प्रोसेस कर रहा है। पूरा होते ही आपका प्लान अपडेट होगा।';

  @override
  String get planPayPalCancelled => 'भुगतान रद्द किया गया';

  @override
  String get planPayPalFailed => 'PayPal भुगतान पूरा नहीं हुआ।';

  @override
  String groupSponsor(String plan) {
    return 'इस समूह को $plan में अपग्रेड करें';
  }

  @override
  String groupSponsoredBy(String name) {
    return '$name ने अपग्रेड किया';
  }

  @override
  String get groupPlanReceipts => 'रसीद फ़ोटो';

  @override
  String get accountDeletePlayNote =>
      'Google Play सदस्यता आपके खाते के साथ खत्म नहीं होती। पहले उसे Google Play पर रद्द करें।';

  @override
  String get planPlayManage => 'सदस्यता प्रबंधित करें';

  @override
  String get planPlayManageHelp => 'Google Play पर बदलें या रद्द करें';

  @override
  String get planPlayFailed => 'Google Play खरीदारी पूरी नहीं कर सका।';

  @override
  String get planPlayPending => 'आपका भुगतान अभी प्रोसेस हो रहा है। पूरा होने पर प्लान शुरू होगा।';

  @override
  String get planPlayOnHold =>
      'आपका पिछला भुगतान विफल रहा। यह प्लान बनाए रखने के लिए Google Play पर अपना भुगतान तरीका अपडेट करें।';

  @override
  String get planPlayHeldElsewhere =>
      'इस Google Play खाते में पहले से एक सदस्यता है, जो शायद किसी दूसरे Balnana खाते की हो।';

  @override
  String get planPlayUnavailable => 'Google Play से कनेक्ट नहीं हो सका। बाद में फिर कोशिश करें।';

  @override
  String get errorInvalidPurchase => 'Google Play इस खरीदारी को नहीं पहचानता।';

  @override
  String get errorPlayOtherAccount =>
      'यह सदस्यता किसी दूसरे खाते की है। उस खाते में साइन इन करें या इसे Google Play पर रद्द करें।';

  @override
  String get errorPlayUnavailable => 'Google Play से संपर्क नहीं हो सका। थोड़ी देर में फिर कोशिश करें।';

  @override
  String get adminPlayPackage => 'Google Play पैकेज नाम';

  @override
  String get adminPlayPackageHelp =>
      'Google Play पर ऐप की ID। नीचे दिए सर्विस खाते के साथ यह Google Play सदस्यताएँ चालू करता है।';

  @override
  String get adminPlayServiceAccount => 'Google Play सर्विस खाता';

  @override
  String get adminPlayServiceAccountHelp =>
      'ऐसे सर्विस खाते की JSON कुंजी जो Play Console में ऑर्डर और सदस्यताएँ देख और प्रबंधित कर सके।';

  @override
  String get adminPlayPushAccount => 'Pub/Sub पुश खाता';

  @override
  String get adminPlayPushAccountHelp =>
      'उस सर्विस खाते का ईमेल जिससे Pub/Sub अपनी डिलीवरी पर हस्ताक्षर करता है। इसके बिना नवीनीकरण तभी पहुँचते हैं जब कोई प्लान पेज खोले।';

  @override
  String get adminPayPalClientId => 'PayPal क्लाइंट ID';

  @override
  String get adminPayPalClientIdHelp =>
      'developer.paypal.com पर किसी REST ऐप से। PayPal बंद करने के लिए खाली छोड़ें।';

  @override
  String get adminPayPalSecret => 'PayPal सीक्रेट';

  @override
  String get adminPayPalWebhookId => 'PayPal वेबहुक ID';

  @override
  String adminPayPalWebhook(String url) {
    return 'PayPal ऐप में भुगतान, ऑर्डर और सदस्यता इवेंट के लिए वेबहुक जोड़ें और उसकी ID दर्ज करें: $url';
  }

  @override
  String get adminPayPalSandbox => 'PayPal सैंडबॉक्स';

  @override
  String get adminPayPalSandboxHelp =>
      'PayPal सैंडबॉक्स इस्तेमाल करें, जहाँ असल में कोई भुगतान नहीं होता, सैंडबॉक्स ऐप के क्रेडेंशियल के साथ।';

  @override
  String get adminPayPalRequired => 'PayPal को क्लाइंट ID, सीक्रेट और वेबहुक ID तीनों एक साथ चाहिए।';

  @override
  String adminPlayWebhook(String url) {
    return 'Pub/Sub पुश एंडपॉइंट, और यही ऑडियंस भी: $url';
  }

  @override
  String get adminProductProvider => 'भुगतान का माध्यम';

  @override
  String get adminProductPlayId => 'प्रोडक्ट ID';

  @override
  String get adminProductPlayIdHelp =>
      'जैसा Play Console में लिखा है। हर भुगतान कब खत्म होगा यह Google Play बताता है, इसलिए दिन सेट नहीं करने होते।';

  @override
  String get adminProductPayPalId => 'प्लान ID या नाम';

  @override
  String get adminProductPayPalIdHelp =>
      'PayPal सदस्यता प्लान की ID, जो P- से शुरू होती है। कोई भी दूसरा नाम नीचे दी गई राशि का एक बार का भुगतान है।';

  @override
  String get adminProductWithoutTrial => 'बिना ट्रायल वाली प्लान ID';

  @override
  String get adminProductWithoutTrialHelp =>
      'वैकल्पिक। PayPal हर सदस्यता को प्लान का मुफ़्त ट्रायल देता है, इसलिए जिन खातों को ट्रायल मिल चुका है वे इसकी जगह इस प्लान की सदस्यता लेते हैं: बिना ट्रायल वाला वही प्लान, जो P- से शुरू होता है।';

  @override
  String get adminProductRemoveBody =>
      'इसके भुगतान अब खातों पर लागू नहीं होंगे। पहले से चल रहे प्लान खत्म होने तक बने रहेंगे।';

  @override
  String get errorRecentSignIn =>
      'आपकी सुरक्षा के लिए, साइन आउट करके फिर से साइन इन करें, फिर दोबारा कोशिश करें।';

  @override
  String get errorTooManyGroups => 'एक साथ बहुत सारे समूह हैं।';

  @override
  String get errorInvalidTimeZone => 'इस डिवाइस का समय क्षेत्र पहचाना नहीं गया।';

  @override
  String get errorInvalidColor => 'यह रंग इस्तेमाल नहीं किया जा सकता।';

  @override
  String get errorPushOff => 'यह सर्वर सूचनाएँ नहीं भेजता।';

  @override
  String get refreshFailed => 'अपडेट नहीं हो सका। यह जानकारी पुरानी हो सकती है।';

  @override
  String get sharePlanTitle => 'समूह अपग्रेड';

  @override
  String get sharePlanSettingsHelp => 'चुनें कि अपने प्लान से किन समूहों को अपग्रेड करना है';

  @override
  String get sharePlanHelp => 'अपग्रेड किए गए समूह में सभी को आपके प्लान की सीमाएँ मिलती हैं।';

  @override
  String groupSponsorHelp(String plan) {
    return 'समूह में सभी को आपके $plan प्लान की सीमाएँ मिलती हैं।';
  }

  @override
  String get twoFactorTitle => 'दो-चरणीय साइन-इन';

  @override
  String get twoFactorTotp => 'ऑथेंटिकेटर ऐप';

  @override
  String get twoFactorTotpHelp => 'पासवर्ड से साइन इन करते समय ऑथेंटिकेटर ऐप का कोड भी माँगें';

  @override
  String get twoFactorConfirmBody => 'साइन इन करने का तरीका बदलने के लिए अपना पासवर्ड डालें।';

  @override
  String get twoFactorTotpScan =>
      'इस कोड को अपने ऑथेंटिकेटर ऐप से स्कैन करें, या नीचे दी गई कुंजी उसमें टाइप करें। फिर ऐप में दिखने वाले छह अंक डालें।';

  @override
  String get twoFactorCode => 'कोड';

  @override
  String get twoFactorTurnOn => 'चालू करें';

  @override
  String get twoFactorTurnOff => 'बंद करें';

  @override
  String get twoFactorTotpOffBody =>
      'साइन इन करते समय अब आपके ऐप का कोड नहीं माँगा जाएगा, और आपके रिकवरी कोड काम करना बंद कर देंगे। बंद करने के लिए अपना पासवर्ड डालें।';

  @override
  String get twoFactorRecoveryTitle => 'रिकवरी कोड';

  @override
  String get twoFactorRecoveryBody =>
      'इन्हें सुरक्षित जगह रखें। जब आपके पास ऑथेंटिकेटर ऐप न हो, तो हर कोड से एक बार साइन इन किया जा सकता है। ये दोबारा नहीं दिखाए जाएँगे।';

  @override
  String get twoFactorRecoveryCopied => 'रिकवरी कोड कॉपी किए गए';

  @override
  String get twoFactorEmail => 'ईमेल से कोड';

  @override
  String twoFactorEmailHelp(String email) {
    return 'पासवर्ड से साइन इन करते समय $email पर कोड भेजें';
  }

  @override
  String get signInCodeTotp => 'अपने ऑथेंटिकेटर ऐप का कोड डालें।';

  @override
  String get signInCodeEmail => 'वह कोड डालें जो हमने आपको ईमेल किया है।';

  @override
  String get signInCodeEither => 'अपने ऑथेंटिकेटर ऐप का कोड डालें, या ईमेल से कोड मँगवाएँ।';

  @override
  String get signInCodeRecoveryHelp => 'रिकवरी कोड भी चलेगा।';

  @override
  String get signInCodeSend => 'मुझे ईमेल से कोड भेजें';

  @override
  String get signInCodeResend => 'कोड फिर से भेजें';

  @override
  String get signInCodeSent => 'आपके ईमेल पर कोड भेजा जा रहा है। यह 10 मिनट तक मान्य है।';

  @override
  String get errorInvalidCode => 'यह कोड सही नहीं है या इसकी समय-सीमा खत्म हो गई है।';

  @override
  String get adminSectionEnv => 'एनवायरनमेंट फ़ाइल';

  @override
  String get adminEnvOnly => 'सेटिंग केवल .env से पढ़ें';

  @override
  String get adminEnvOnlyOn =>
      'चालू। सर्वर ये सेटिंग केवल अपनी .env फ़ाइल से पढ़ता है और यहाँ सहेजी गई सेटिंग को अनदेखा करता है। उन्हें उस फ़ाइल में बदलें और सर्वर फिर से शुरू करें।';

  @override
  String get adminEnvOnlyOff =>
      'बंद। सर्वर की .env फ़ाइल में BALNANA_ENV_ONLY=true सेट करें, ताकि सभी सेटिंग वहीं से पढ़ी जाएँ और यहाँ सहेजी गई सेटिंग अनदेखी की जाएँ।';

  @override
  String adminEnvOnlyLocked(String key) {
    return 'इसे केवल सर्वर की .env फ़ाइल में $key बदलता है';
  }

  @override
  String get adminExport => '.env के रूप में एक्सपोर्ट करें';

  @override
  String get adminExportHelp =>
      'यहाँ सहेजी गई सेटिंग को सर्वर की .env फ़ाइल की पंक्तियों के रूप में डाउनलोड करें';

  @override
  String get adminExportBody =>
      'फ़ाइल में पासवर्ड और कुंजियों सहित सभी सहेजी गई सेटिंग होती हैं। डाउनलोड करने के लिए एडमिनिस्ट्रेटर पासवर्ड डालें।';

  @override
  String get adminExportDone => 'सेटिंग एक्सपोर्ट की गईं';

  @override
  String get planCompare => 'प्लान की तुलना करें';

  @override
  String get planCompareHelp => 'हर समूह की सीमाएँ उसे कवर करने वाले प्लान पर निर्भर करती हैं।';

  @override
  String get planCompareFeature => 'सुविधा';

  @override
  String get planCompareScroll => 'सभी प्लान की तुलना करने के लिए बगल में स्वाइप करें।';

  @override
  String get planCurrent => 'मौजूदा प्लान';

  @override
  String get groupPasswordTitle => 'इस ग्रुप में पासवर्ड है';

  @override
  String get groupPasswordBody => 'ग्रुप खोलने के लिए इसे डालें। यह डिवाइस इसे याद रखेगा।';

  @override
  String get groupPasswordLockedHelp => 'इसे खोलें और पासवर्ड डालें।';

  @override
  String get groupPassword => 'ग्रुप पासवर्ड';

  @override
  String get groupUnlock => 'ग्रुप खोलें';

  @override
  String get groupPasswordWrong => 'यह पासवर्ड सही नहीं है।';

  @override
  String get groupPasswordOnHelp => 'चालू। अब सिर्फ़ लिंक से ग्रुप नहीं खुलता।';

  @override
  String get groupPasswordOffHelp => 'बंद। लिंक से ग्रुप खुलने से पहले पासवर्ड पूछें।';

  @override
  String get groupPasswordSet => 'पासवर्ड सेट करें';

  @override
  String get groupPasswordChange => 'पासवर्ड बदलें';

  @override
  String get groupPasswordNew => 'नया पासवर्ड';

  @override
  String get groupPasswordRemove => 'हटाएँ';

  @override
  String get groupPasswordHelp =>
      'जो भी लिंक से ग्रुप खोलता है, उसे हर डिवाइस पर एक बार डालना होगा, ग्रुप में पहले से मौजूद लोगों को भी। इसे लिंक से अलग शेयर करें।';

  @override
  String get groupPasswordMembersHelp => 'अपने खाते में साइन इन किए सदस्यों को इसकी ज़रूरत नहीं है।';

  @override
  String get groupPasswordSetDone => 'पासवर्ड सेव हो गया';

  @override
  String get groupPasswordRemoved => 'पासवर्ड हटा दिया गया';

  @override
  String get errorPasswordRequired => 'इस ग्रुप के लिए पासवर्ड चाहिए।';

  @override
  String get errorLinkClosed =>
      'इस समूह में सिर्फ़ ईमेल से आमंत्रित लोग शामिल हो सकते हैं। किसी सदस्य से आमंत्रण माँगें।';

  @override
  String get joinLinkClosedTitle => 'लिंक से शामिल होना बंद है';

  @override
  String get errorNoPassword => 'इस ग्रुप में अब पासवर्ड नहीं है।';

  @override
  String activityGroupPasswordSet(String who) {
    return '$who ने ग्रुप पासवर्ड सेट किया';
  }

  @override
  String activityGroupPasswordRemoved(String who) {
    return '$who ने ग्रुप पासवर्ड हटाया';
  }

  @override
  String get termsTitle => 'सेवा की शर्तें';

  @override
  String get termsAgreement => 'खाता बनाकर, आप सेवा की शर्तों और गोपनीयता नीति से सहमत होते हैं।';

  @override
  String get planTermsHelp =>
      'भुगतान करके, आप सेवा की शर्तों से सहमत होते हैं, जिनमें रद्द करने और रिफ़ंड के नियम शामिल हैं।';

  @override
  String get adminTermsUrl => 'सेवा की शर्तों का लिंक';

  @override
  String get adminTermsUrlHelp =>
      'आपकी सेवा की शर्तें, जिनका लिंक साइन अप करने और प्लान खरीदने की जगह दिखता है। खाली छोड़ने पर app कोई शर्तें नहीं दिखाता।';

  @override
  String get adminSectionIos => 'iOS ऐप';

  @override
  String get adminSectionIosBody =>
      'iOS ऐप यहाँ सेट किए गए बंडल ID के लिए Apple से साइन इन करता है और App Store से सदस्यताएँ बेचता है।';

  @override
  String get adminAppleBundleId => 'iOS बंडल ID';

  @override
  String get adminAppleBundleIdHelp =>
      'iOS ऐप का बंडल ID, जैसे com.balnana.app. इससे उस ऐप में Apple से साइन इन चालू होता है और बिलिंग चालू होने पर App Store सदस्यताएँ भी।';

  @override
  String get adminAppleTeamId => 'Apple टीम ID';

  @override
  String get adminAppleTeamIdHelp =>
      'iOS ऐप पर साइन करने वाले Apple डेवलपर खाते की टीम ID, जैसे A1B2C3D4E5. इसके बाद ऊपर दिए बंडल ID (खाली हो तो com.balnana.app) वाला ऐप इस सर्वर के लिंक खोलता है।';

  @override
  String get adminAppStoreSandbox => 'App Store सैंडबॉक्स खरीद स्वीकार करें';

  @override
  String get adminAppStoreSandboxHelp =>
      'App Store सैंडबॉक्स की खरीद भी स्वीकार करें, जहाँ TestFlight, Xcode और ऐप समीक्षा बिना भुगतान खरीदते हैं। Apple के ऐप की समीक्षा करते समय ज़रूरी है।';

  @override
  String adminAppStoreWebhook(String url) {
    return 'App Store Connect के लिए App Store Server Notifications V2 URL: $url';
  }

  @override
  String get planAppStoreManageHelp => 'App Store में बदलें या रद्द करें';

  @override
  String get planAppStoreFailed => 'App Store खरीद पूरी नहीं कर सका।';

  @override
  String get planAppStorePending => 'खरीद मंज़ूरी का इंतज़ार कर रही है। मंज़ूरी मिलते ही प्लान शुरू होगा।';

  @override
  String get planAppStoreUnavailable => 'App Store से कनेक्ट नहीं हो सका। बाद में फिर कोशिश करें।';

  @override
  String get planAppStoreRenewal =>
      'पुष्टि करने पर भुगतान आपके Apple ID से लिया जाता है। मौजूदा अवधि खत्म होने से कम से कम 24 घंटे पहले रद्द न करने पर सदस्यता अपने आप नवीनीकृत हो जाती है। इसे अपनी App Store खाता सेटिंग में प्रबंधित या रद्द करें।';

  @override
  String get planRestore => 'खरीदारी बहाल करें';

  @override
  String get planRestoreHelp => 'इस Apple ID से खरीदी गई सदस्यता वापस लाएँ';

  @override
  String get planRestoreNone => 'इस Apple ID पर बहाल करने के लिए कोई सदस्यता नहीं है।';

  @override
  String get errorInvalidAppStorePurchase => 'App Store इस खरीद को नहीं पहचानता।';

  @override
  String get errorAppStoreOtherAccount =>
      'यह सदस्यता किसी दूसरे खाते की है। उस खाते में साइन इन करें, या App Store में इसे रद्द करें।';

  @override
  String get signInWithAppleFailed => 'Apple से साइन इन पूरा नहीं हुआ। फिर कोशिश करें।';

  @override
  String get accountDeleteAppStoreNote =>
      'App Store सदस्यता आपके खाते के साथ खत्म नहीं होती। पहले App Store में इसे रद्द करें।';

  @override
  String get adminProductAppStoreIdHelp =>
      'जैसा App Store Connect में स्वतः-नवीनीकृत सदस्यता के लिए लिखा है। हर भुगतान कब खत्म होता है यह App Store बताता है, इसलिए दिन सेट नहीं करने होते।';

  @override
  String get viewOnlyLive => 'सिर्फ़ देखने के लिए · हमेशा अपडेट';

  @override
  String viewOnlyAsOf(String date) {
    return 'सिर्फ़ देखने के लिए · $date तक';
  }

  @override
  String get viewRefresh => 'रीफ़्रेश करें';

  @override
  String get viewBalances => 'बैलेंस';

  @override
  String get viewEmptyBody => 'ग्रुप में जोड़े गए खर्च यहाँ दिखेंगे।';

  @override
  String get viewMissingTitle => 'यह लिंक काम नहीं करता';

  @override
  String get viewMissingBody =>
      'इसे बंद कर दिया गया है या ग्रुप हटा दिया गया है। ग्रुप के किसी व्यक्ति से नया लिंक माँगें।';

  @override
  String get viewExpiredTitle => 'इस लिंक की अवधि खत्म हो गई';

  @override
  String get viewExpiredBody => 'ग्रुप के किसी व्यक्ति से नया लिंक माँगें।';

  @override
  String get viewPausedTitle => 'यह लिंक रोका गया है';

  @override
  String get viewPausedBody =>
      'ग्रुप के प्लान में अभी सिर्फ़ देखने वाले लिंक शामिल नहीं हैं। शामिल होते ही लिंक फिर से काम करेगा।';

  @override
  String get planLimitViewLink => 'सिर्फ़ देखने वाला लिंक';

  @override
  String get adminPlanViewLinkHelp =>
      'इस प्लान वाले ग्रुप ऐसा लिंक शेयर कर सकते हैं जिससे कोई भी बिना साइन इन किए ग्रुप देख सके।';

  @override
  String get errorLimitViewLink => 'इस ग्रुप के प्लान में सिर्फ़ देखने वाला लिंक शामिल नहीं है।';

  @override
  String get errorViewLinkExists => 'इस ग्रुप के पास पहले से सिर्फ़ देखने वाला लिंक है।';

  @override
  String get errorInvalidShow => 'सिर्फ़ देखने वाले लिंक में बैलेंस, खर्च या आँकड़े दिखने चाहिए।';

  @override
  String get errorInvalidExpiry => 'भविष्य की कोई आख़िरी तारीख चुनें।';

  @override
  String get viewLinkTitle => 'सिर्फ़ देखने वाला लिंक';

  @override
  String get viewLinkHelp => 'कोई भी बिना जुड़े ग्रुप देख सके';

  @override
  String get viewLinkIntro =>
      'जिसके पास यह लिंक है, वह बिना खाते और बिना जुड़े ग्रुप देख सकता है। वह कुछ बदल नहीं सकता। एक ग्रुप का एक समय में एक ही लिंक होता है।';

  @override
  String get viewLinkCopied => 'लिंक कॉपी हो गया। जिसके पास यह है, वह इस ग्रुप को देख सकता है।';

  @override
  String get viewLinkNeedsPlan => 'ऊँचा प्लान चाहिए';

  @override
  String get viewLinkNeedsPlanHelp => 'इस ग्रुप के प्लान में सिर्फ़ देखने वाला लिंक शामिल नहीं है।';

  @override
  String get viewLinkKind => 'अपडेट';

  @override
  String get viewLinkLive => 'हमेशा अपडेट';

  @override
  String get viewLinkLiveHelp => 'ग्रुप को वैसा दिखाता है जैसा वह खोलते समय होता है।';

  @override
  String get viewLinkSnapshot => 'स्नैपशॉट';

  @override
  String get viewLinkSnapshotHelp => 'ग्रुप को वैसा दिखाता है जैसा वह अभी है, और कभी नहीं बदलता।';

  @override
  String viewLinkSnapshotOf(String date) {
    return '$date का स्नैपशॉट';
  }

  @override
  String get viewLinkSnapshotMade =>
      'बाद के बदलाव नहीं दिखते। उन्हें दिखाने के लिए यह लिंक बंद करके नया बनाएँ।';

  @override
  String get viewLinkShows => 'क्या दिखाता है';

  @override
  String get viewLinkShowNotes => 'खर्च के नोट';

  @override
  String get viewLinkShowPlaces => 'खर्च की जगहें';

  @override
  String get viewLinkShowReceipts => 'रसीद की फ़ोटो';

  @override
  String get viewLinkReceiptsLiveOnly => 'सिर्फ़ हमेशा अपडेट रहने वाले लिंक ही रसीद की फ़ोटो दिखा सकते हैं।';

  @override
  String get viewLinkSnapshotKeepsShown =>
      'स्नैपशॉट इसे सिर्फ़ तभी तक रखता है जब तक यह चालू है। बंद करने के बाद इसे फिर से चालू नहीं किया जा सकता।';

  @override
  String get viewLinkExpiry => 'कब तक मान्य';

  @override
  String get viewLinkNoExpiry => 'बंद किए जाने तक मान्य';

  @override
  String viewLinkExpiresOn(String date) {
    return '$date के अंत तक';
  }

  @override
  String get viewLinkClearExpiry => 'आख़िरी तारीख हटाएँ';

  @override
  String get viewLinkCreate => 'लिंक बनाएँ';

  @override
  String get viewLinkPausedHelp =>
      'जब तक ग्रुप के प्लान में फिर से सिर्फ़ देखने वाले लिंक शामिल नहीं होते, कोई इसे खोल नहीं सकता।';

  @override
  String viewLinkQrLabel(String group) {
    return '$group के सिर्फ़ देखने वाले लिंक का QR कोड';
  }

  @override
  String viewLinkLastOpened(String date) {
    return 'आख़िरी बार $date को खोला गया';
  }

  @override
  String get viewLinkNeverOpened => 'अभी तक नहीं खोला गया';

  @override
  String get viewLinkTurnOff => 'लिंक बंद करें';

  @override
  String get viewLinkTurnOffHelp => 'यह काम करना बंद कर देगा। नए लिंक का पता अलग होगा।';

  @override
  String get viewLinkTurnOffTitle => 'सिर्फ़ देखने वाला लिंक बंद करें?';

  @override
  String get viewLinkTurnOffBody =>
      'जिनके पास यह है, वे अब ग्रुप नहीं देख पाएँगे। इसे पहले जैसा नहीं किया जा सकता।';

  @override
  String activityViewLinkCreated(String who) {
    return '$who ने सिर्फ़ देखने वाला लिंक बनाया';
  }

  @override
  String activityViewLinkChanged(String who) {
    return '$who ने सिर्फ़ देखने वाला लिंक बदला';
  }

  @override
  String activityViewLinkRevoked(String who) {
    return '$who ने सिर्फ़ देखने वाला लिंक बंद किया';
  }

  @override
  String get planView => 'प्लान देखें';

  @override
  String get planHeroTitle => 'प्लान के साथ ज़्यादा करें';

  @override
  String get planHeroShare => 'एक व्यक्ति अपग्रेड करे, पूरे समूह को फ़ायदा';

  @override
  String planHeroShareCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count तक समूह उनके सभी लोगों के लिए अपग्रेड करें',
      one: '1 समूह को उसके सभी लोगों के लिए अपग्रेड करें',
    );
    return '$_temp0';
  }

  @override
  String get planHeroShareUnlimited => 'जितने चाहें उतने समूह उनके सभी लोगों के लिए अपग्रेड करें';

  @override
  String planBenefits(String plan) {
    return '$plan में क्या अतिरिक्त है';
  }

  @override
  String planUpgradeTo(String plan) {
    return '$plan में अपग्रेड करें';
  }

  @override
  String planBuy(String plan) {
    return '$plan खरीदें';
  }

  @override
  String planPeriodMonths(int months) {
    String _temp0 = intl.Intl.pluralLogic(months, locale: localeName, other: '$months महीने', one: '1 महीना');
    return '$_temp0';
  }

  @override
  String planPeriodYears(int years) {
    String _temp0 = intl.Intl.pluralLogic(years, locale: localeName, other: '$years साल', one: '1 साल');
    return '$_temp0';
  }

  @override
  String get planAutoRenews => 'सदस्यता, अपने-आप नवीनीकृत होती है';

  @override
  String get planOnceNote => 'एक बार का भुगतान, नवीनीकरण नहीं';

  @override
  String get planPriceAtPayPal => 'कीमत PayPal पर दिखती है';

  @override
  String get planCancelAnytime => 'कभी भी रद्द करें।';

  @override
  String get planFreeForever => 'बाँटना और चुकाना हमेशा मुफ़्त है।';

  @override
  String get planSupports => 'सशुल्क प्लान इस सर्वर को चालू रखते हैं।';

  @override
  String get planKofiBuy => 'Ko-fi पर खरीदें';

  @override
  String planUsageNow(String plan) {
    return 'आपका उपयोग ($plan)';
  }

  @override
  String get planPriceAtKofi => 'कीमत Ko-fi पर दिखती है';

  @override
  String get adminProductDisplayPrice => 'दिखाई जाने वाली कीमत';

  @override
  String get adminProductDisplayPriceHelp =>
      'प्लान पेज पर दिखती है, जैसे US\$5। इससे ली जाने वाली राशि या भुगतान का मिलान नहीं बदलता। खाली छोड़ने पर ऊपर की राशि दिखती है।';

  @override
  String adminProductShownPrice(String price) {
    return '$price के रूप में दिखता है';
  }
}
