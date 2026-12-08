// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Thai (`th`).
class AppLocalizationsTh extends AppLocalizations {
  AppLocalizationsTh([String locale = 'th']) : super(locale);

  @override
  String get appTitle => 'Balnana';

  @override
  String get commonCancel => 'ยกเลิก';

  @override
  String get commonRetry => 'ลองอีกครั้ง';

  @override
  String get offlineBar =>
      'ออฟไลน์ กำลังแสดงข้อมูลที่บันทึกในอุปกรณ์นี้ รายจ่ายและการชำระเงินใหม่จะอัปโหลดเมื่อเชื่อมต่ออีกครั้ง';

  @override
  String get getAppBar => 'ติดตั้งแอป Android เพื่อเปิดได้เร็วขึ้นและใช้วิดเจ็ตบนหน้าจอหลัก';

  @override
  String get getAppAction => 'ติดตั้ง';

  @override
  String get getAppDismiss => 'ปิด';

  @override
  String offlinePending(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'มี $count รายการรออัปโหลด');
    return '$_temp0';
  }

  @override
  String get pendingSaved => 'บันทึกไว้ในอุปกรณ์นี้แล้ว จะอัปโหลดเมื่อกลับมาออนไลน์';

  @override
  String get pendingWaiting => 'รออัปโหลด';

  @override
  String pendingRefused(String error) {
    return 'ไม่ได้อัปโหลด: $error';
  }

  @override
  String get pendingDiscard => 'ทิ้ง';

  @override
  String get offlineNoReceipt =>
      'บันทึกรูปใบเสร็จขณะออฟไลน์ไม่ได้ ลบรูปออกเพื่อบันทึกรายจ่ายตอนนี้ หรือลองอีกครั้งเมื่อกลับมาออนไลน์';

  @override
  String get commonSave => 'บันทึก';

  @override
  String get commonClear => 'ล้าง';

  @override
  String get iconChoose => 'เลือกไอคอน';

  @override
  String get iconNone => 'ไม่มีไอคอน';

  @override
  String get iconSearchHint => 'ค้นหา หรือพิมพ์อีโมจิ';

  @override
  String get iconUseTyped => 'ใช้อีโมจินี้';

  @override
  String get iconNoMatch => 'ไม่พบไอคอนที่ตรงกัน พิมพ์อีโมจิเพื่อใช้แทน';

  @override
  String get iconSectionTravel => 'การเดินทางและสถานที่';

  @override
  String get iconSectionFood => 'อาหารและเครื่องดื่ม';

  @override
  String get iconSectionActivities => 'กิจกรรม';

  @override
  String get iconSectionHome => 'บ้านและบิล';

  @override
  String get iconSectionPeople => 'ผู้คน';

  @override
  String get iconSectionNature => 'สัตว์และธรรมชาติ';

  @override
  String get iconSectionObjects => 'เงินและสิ่งของ';

  @override
  String get iconSectionSymbols => 'สัญลักษณ์';

  @override
  String get commonRemove => 'นำออก';

  @override
  String get commonUndo => 'เลิกทำ';

  @override
  String get someone => 'ใครบางคน';

  @override
  String get errorTooLarge => 'ไฟล์นี้ใหญ่เกินกว่าจะส่งไปยังเซิร์ฟเวอร์';

  @override
  String get errorBusy => 'เซิร์ฟเวอร์กำลังทำงานหนัก ลองอีกครั้งในอีกสักครู่';

  @override
  String get errorTimeout => 'ส่งข้อมูลนานเกินไป ตรวจสอบการเชื่อมต่อแล้วลองอีกครั้ง';

  @override
  String get errorBadOrigin =>
      'เซิร์ฟเวอร์ไม่รับการลงชื่อเข้าใช้จากที่อยู่นี้ ผู้ดูแลเซิร์ฟเวอร์ควรตรวจสอบ URL สาธารณะ';

  @override
  String get errorInvalidCategory => 'หมวดหมู่นี้ถูกลบไปแล้ว เลือกหมวดหมู่อื่น';

  @override
  String get errorBuiltinCategory => 'ซ่อนหมวดหมู่ที่มีมาให้ได้เท่านั้น';

  @override
  String get errorUnknownMember => 'มีสมาชิกในรายการนี้ที่ไม่ได้อยู่ในกลุ่มแล้ว โหลดใหม่แล้วลองอีกครั้ง';

  @override
  String get errorNoPayers => 'เลือกคนที่จ่าย';

  @override
  String get errorPayerTotal => 'ยอดที่แต่ละคนจ่ายรวมกันต้องเท่ากับยอดทั้งหมด';

  @override
  String get errorPayerTooSmall => 'ยอดส่วนที่จ่ายถูกปัดเป็นศูนย์ในสกุลเงินของกลุ่ม ตรวจสอบยอดเงิน';

  @override
  String get errorInvalidNote => 'บันทึกยาวเกินไปหรือมีอักขระที่บันทึกไม่ได้';

  @override
  String get errorInvalidDate => 'วันที่อยู่นอกช่วงที่กำหนด';

  @override
  String get errorGeneric => 'เกิดข้อผิดพลาด ลองอีกครั้ง';

  @override
  String get errorNetwork => 'เชื่อมต่อเซิร์ฟเวอร์ไม่ได้ ตรวจสอบการเชื่อมต่อ';

  @override
  String get errorNotFound => 'ไม่มีรายการนี้แล้ว';

  @override
  String get errorRequired => 'จำเป็นต้องระบุ';

  @override
  String get errorInvalidName => 'ใส่ชื่อไม่เกิน 100 ตัวอักษร';

  @override
  String get errorDuplicateName => 'มีคนในกลุ่มนี้ใช้ชื่อนี้แล้ว';

  @override
  String get errorTooManyMembers => 'กลุ่มนี้มีสมาชิกครบจำนวนที่รองรับแล้ว';

  @override
  String get errorTooManyCategories => 'กลุ่มนี้มีหมวดหมู่ครบจำนวนที่รองรับแล้ว';

  @override
  String get errorDuplicateCategory => 'กลุ่มนี้มีหมวดหมู่นี้อยู่แล้ว';

  @override
  String get errorInvalidCurrency => 'ใส่รหัสสกุลเงิน 3 ตัวอักษร เช่น USD';

  @override
  String get errorInvalidTitle => 'ใส่ชื่อเรื่องไม่เกิน 200 ตัวอักษร';

  @override
  String get errorInvalidLocation => 'ใส่ชื่อสถานที่บรรทัดเดียว ไม่เกิน 200 ตัวอักษร';

  @override
  String get errorInvalidSymbol => 'ใส่สัญลักษณ์ไม่เกิน 8 ตัวอักษร';

  @override
  String get errorInvalidEmoji => 'เลือกอีโมจิเดียวเป็นไอคอน';

  @override
  String get errorMemberHasBalance => 'เคลียร์ยอดคงเหลือของคนนี้ก่อนนำออก';

  @override
  String get errorVersionConflict =>
      'มีคนอื่นแก้ไขค่าใช้จ่ายนี้ระหว่างที่คุณกำลังแก้ โหลดใหม่เพื่อดูการเปลี่ยนแปลง';

  @override
  String get errorSignInRequired => 'ลงชื่อเข้าใช้ก่อนจึงจะทำรายการนี้ได้';

  @override
  String get errorRateLimited => 'ส่งคำขอมากเกินไป รอสักครู่แล้วลองอีกครั้ง';

  @override
  String get errorNotAMember => 'คุณยังไม่ได้อยู่ในกลุ่มนี้';

  @override
  String get errorNotAllowed => 'คุณไม่มีสิทธิ์ทำรายการนี้';

  @override
  String get errorLinkGroupsOff => 'เซิร์ฟเวอร์นี้ไม่อนุญาตให้เปิดกลุ่มด้วยลิงก์เพียงอย่างเดียว';

  @override
  String get errorMemberClaimed => 'มีคนเข้าร่วมในชื่อสมาชิกคนนี้แล้ว';

  @override
  String get errorMemberLeft => 'มีคนในรายการนี้ออกจากกลุ่มแล้ว';

  @override
  String get errorInvalidEmail => 'ใส่ที่อยู่อีเมล';

  @override
  String get errorInvalidPassword => 'ใช้ 8 ถึง 200 ตัวอักษร';

  @override
  String get errorEmailTaken => 'มีบัญชีที่ใช้อีเมลนี้แล้ว ลงชื่อเข้าใช้แทน';

  @override
  String get errorSignupClosed => 'เซิร์ฟเวอร์นี้ไม่รับสมัครบัญชีใหม่';

  @override
  String get errorInvalidCredentials => 'อีเมลกับรหัสผ่านไม่ตรงกัน';

  @override
  String get errorWrongPassword => 'รหัสผ่านปัจจุบันไม่ถูกต้อง';

  @override
  String get errorAccountsOff => 'เซิร์ฟเวอร์นี้ไม่ได้ใช้บัญชีผู้ใช้';

  @override
  String get errorInvalidAmount => 'ใส่ยอดเงินมากกว่าศูนย์';

  @override
  String get errorTooManyDecimals => 'สกุลเงินนี้มีตำแหน่งทศนิยมมากเกินไป';

  @override
  String get errorAmountTooLarge => 'ยอดเงินนี้สูงเกินไป';

  @override
  String get errorNoShares => 'เลือกอย่างน้อยหนึ่งคนเพื่อแบ่งค่าใช้จ่าย';

  @override
  String get errorInvalidShare => 'แต่ละส่วนต้องเป็นตัวเลข';

  @override
  String get errorExactTotal => 'ยอดเงินแต่ละส่วนต้องรวมกันเท่ากับยอดทั้งหมด';

  @override
  String get errorPayersTotal => 'ยอดที่ทุกคนจ่ายรวมกันต้องเท่ากับยอดทั้งหมด';

  @override
  String get categoryFood => 'อาหารและเครื่องดื่ม';

  @override
  String get categoryGroceries => 'ของชำ';

  @override
  String get categoryTransport => 'การเดินทาง';

  @override
  String get categoryTravel => 'ท่องเที่ยว';

  @override
  String get categoryLodging => 'ที่พัก';

  @override
  String get categoryRent => 'ค่าเช่า';

  @override
  String get categoryUtilities => 'ค่าสาธารณูปโภค';

  @override
  String get categoryEntertainment => 'ความบันเทิง';

  @override
  String get categoryShopping => 'ช้อปปิ้ง';

  @override
  String get categoryHealth => 'สุขภาพ';

  @override
  String get categoryGifts => 'ของขวัญ';

  @override
  String get categoryTransfer => 'โอนเงิน';

  @override
  String get categoryOther => 'อื่นๆ';

  @override
  String get groupNew => 'กลุ่มใหม่';

  @override
  String get groupSwitch => 'เปลี่ยนกลุ่ม';

  @override
  String get groupReorder => 'ลากเพื่อจัดลำดับใหม่';

  @override
  String get groupCreate => 'สร้างกลุ่ม';

  @override
  String groupMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count คน', one: '1 คน');
    return '$_temp0';
  }

  @override
  String pillOwed(String amount) {
    return 'มีคนค้างคุณ $amount';
  }

  @override
  String pillOwe(String amount) {
    return 'คุณค้าง $amount';
  }

  @override
  String get pillSettled => 'เคลียร์ยอดแล้ว';

  @override
  String get groupMissingTitle => 'ไม่พบกลุ่ม';

  @override
  String get groupMissingBody => 'กลุ่มนี้ถูกลบหรือลิงก์ถูกรีเซ็ต ขอรับลิงก์ใหม่จากคนในกลุ่ม';

  @override
  String get groupLockedTitle => 'กลุ่มนี้ถูกล็อก';

  @override
  String get groupLockedBody => 'เปิดกลุ่มเพื่อลงชื่อเข้าใช้หรือป้อนรหัสผ่านของกลุ่ม';

  @override
  String get groupForget => 'นำออกจากอุปกรณ์นี้';

  @override
  String get groupLinkOtherServer =>
      'ลิงก์นี้เป็นของเซิร์ฟเวอร์อื่น เชื่อมต่อกับเซิร์ฟเวอร์นั้นเพื่อเปิดลิงก์';

  @override
  String get openLinkTitle => 'เปิดลิงก์กลุ่ม';

  @override
  String get openLinkBody => 'วางลิงก์ที่มีคนแชร์ให้เพื่อเข้าร่วมกลุ่ม';

  @override
  String get openLinkLabel => 'ลิงก์กลุ่ม';

  @override
  String get openLinkAction => 'เปิด';

  @override
  String get openLinkInvalid => 'ลิงก์นี้ดูไม่เหมือนลิงก์กลุ่ม Balnana';

  @override
  String get groupName => 'ชื่อกลุ่ม';

  @override
  String get groupNameHint => 'ทริปไปลิสบอน';

  @override
  String get groupCurrency => 'สกุลเงิน';

  @override
  String get groupCurrencyHelp => 'ค่าใช้จ่ายทั้งหมดในกลุ่มนี้ใช้สกุลเงินนี้ และเปลี่ยนภายหลังไม่ได้';

  @override
  String groupCurrencyHelpNamed(String name) {
    return '$name ค่าใช้จ่ายทั้งหมดในกลุ่มนี้ใช้สกุลเงินนี้ และเปลี่ยนภายหลังไม่ได้';
  }

  @override
  String get currencyChoose => 'เลือกสกุลเงิน';

  @override
  String get currencySearchHint => 'ค้นหาด้วยรหัสหรือชื่อ';

  @override
  String get currencySuggested => 'แนะนำ';

  @override
  String get currencyAll => 'สกุลเงินทั้งหมด';

  @override
  String currencyUseTyped(String code) {
    return 'ใช้ $code';
  }

  @override
  String get currencyNoMatch => 'ไม่พบสกุลเงินที่ตรงกัน พิมพ์รหัส 3 ตัวอักษรเพื่อใช้';

  @override
  String get groupSymbol => 'สัญลักษณ์';

  @override
  String get groupSymbolChoose => 'เลือกสัญลักษณ์';

  @override
  String groupSymbolExample(String example) {
    return 'ยอดเงินจะแสดงเป็น $example';
  }

  @override
  String get groupColor => 'สี';

  @override
  String colorSwatch(int number, int count) {
    return 'สีที่ $number จาก $count';
  }

  @override
  String get groupPeople => 'ผู้คน';

  @override
  String get groupYourName => 'ชื่อของคุณ';

  @override
  String groupPersonName(int number) {
    return 'คนที่ $number';
  }

  @override
  String get groupAddPerson => 'เพิ่มคน';

  @override
  String get groupPeopleHelp => 'เพิ่มคนอื่นภายหลังได้ หรือให้พวกเขาเข้าร่วมด้วยลิงก์';

  @override
  String get identityTitle => 'คุณคือใคร?';

  @override
  String get identityBody =>
      'เลือกชื่อของคุณเพื่อให้ Balnana แสดงยอดที่คุณค้าง อุปกรณ์นี้เท่านั้นที่จำชื่อได้';

  @override
  String get identityNew => 'ฉันเป็นคนใหม่';

  @override
  String get identityNewTitle => 'เข้าร่วมกลุ่มนี้';

  @override
  String get identityJoin => 'เข้าร่วม';

  @override
  String get identityChange => 'คุณคือใคร';

  @override
  String get identityNone => 'ยังไม่ได้เลือก';

  @override
  String get memberName => 'ชื่อ';

  @override
  String memberYou(String name) {
    return '$name (คุณ)';
  }

  @override
  String get memberAdd => 'เพิ่มคน';

  @override
  String get memberAddTitle => 'เพิ่มคน';

  @override
  String get memberRename => 'เปลี่ยนชื่อ';

  @override
  String get paymentDetailCopy => 'คัดลอก';

  @override
  String get errorNothingOwed => 'ตอนนี้เขาไม่ได้ค้างจ่ายคุณ';

  @override
  String get memberRenameTitle => 'เปลี่ยนชื่อ';

  @override
  String memberRemoveTitle(String name) {
    return 'นำ $name ออกไหม?';
  }

  @override
  String get memberRemoveBody => 'ค่าใช้จ่ายและยอดคงเหลือของคนนี้ยังอยู่ในกลุ่ม';

  @override
  String get groupLinkCopied => 'คัดลอกลิงก์แล้ว ทุกคนที่มีลิงก์เปิดกลุ่มนี้ได้';

  @override
  String get groupShare => 'แชร์ลิงก์';

  @override
  String groupShareMessage(String group) {
    return 'เข้าร่วม $group ใน Balnana เพื่อหารค่าใช้จ่ายด้วยกัน';
  }

  @override
  String get groupSettings => 'การตั้งค่ากลุ่ม';

  @override
  String get groupEdit => 'แก้ไขกลุ่ม';

  @override
  String get groupSharing => 'การแชร์';

  @override
  String get groupCopyLink => 'คัดลอกลิงก์';

  @override
  String get groupShareLink => 'แชร์ลิงก์กลุ่ม';

  @override
  String groupQrLabel(String group) {
    return 'QR code สำหรับลิงก์ของ $group';
  }

  @override
  String get groupCopyLinkHelp => 'ทุกคนที่มีลิงก์ดูและแก้ไขกลุ่มนี้ได้';

  @override
  String get groupCopyLinkHelpAccounts => 'คนที่มีลิงก์ขอเข้าร่วมได้หลังลงชื่อเข้าใช้';

  @override
  String get groupLinkClosedHelp => 'ปิดการเข้าร่วมผ่านลิงก์อยู่ เชิญคนทางอีเมลแทน';

  @override
  String get linkAccessTitle => 'เปิดให้ทุกคนที่มีลิงก์';

  @override
  String get linkAccessHelp => 'ให้คนอื่นดูและแก้ไขได้โดยไม่ต้องมีบัญชี';

  @override
  String get linkClosedTitle => 'บล็อกการเข้าร่วมผ่านลิงก์';

  @override
  String get linkClosedHelp => 'เฉพาะสมาชิกปัจจุบันและคนที่ได้รับเชิญทางอีเมลเท่านั้นที่เข้าได้';

  @override
  String get groupFeatures => 'ฟีเจอร์';

  @override
  String get groupFeaturesHelp => 'เมื่อปิด จะเพิ่มลงในค่าใช้จ่ายไม่ได้ ส่วนที่มีอยู่แล้วยังคงอยู่';

  @override
  String get groupFeatureForeign => 'สกุลเงินอื่น';

  @override
  String get groupFeatureForeignHelp => 'ค่าใช้จ่ายที่จ่ายด้วยสกุลเงินอื่นที่ไม่ใช่ของกลุ่ม';

  @override
  String get groupFeatureRecurring => 'ค่าใช้จ่ายประจำ';

  @override
  String get groupFeatureRecurringHelp => 'เพิ่มตามกำหนดเวลา เมื่อปิด กำหนดเวลาจะหยุดรอ';

  @override
  String get groupFeaturePlaces => 'สถานที่';

  @override
  String get groupFeaturePlacesHelp => 'สถานที่ที่เกิดค่าใช้จ่าย';

  @override
  String get groupFeatureReceipts => 'ใบเสร็จ';

  @override
  String get groupFeatureReceiptsHelp => 'รูปถ่ายใบเสร็จ';

  @override
  String get errorFeatureOff => 'กลุ่มนี้ปิดส่วนนี้ไว้ เปิดอีกครั้งได้ในการตั้งค่ากลุ่ม';

  @override
  String get resetLinkTitle => 'รีเซ็ตลิงก์';

  @override
  String get resetLinkHelp => 'สร้างลิงก์ใหม่ ลิงก์เก่าจะใช้ไม่ได้';

  @override
  String get resetLinkBody =>
      'ลิงก์ปัจจุบันจะใช้ไม่ได้อีกต่อไปสำหรับทุกคน แชร์ลิงก์ใหม่กับคนที่ควรเข้าถึงกลุ่มได้';

  @override
  String get resetLinkAction => 'รีเซ็ต';

  @override
  String get resetLinkDone => 'รีเซ็ตลิงก์แล้ว แชร์ลิงก์ใหม่ได้เลย';

  @override
  String get groupThisDevice => 'อุปกรณ์นี้';

  @override
  String get groupData => 'ข้อมูล';

  @override
  String get categoriesTitle => 'หมวดหมู่';

  @override
  String get categoriesHelp => 'เพิ่มหมวดหมู่เอง หรือซ่อนหมวดหมู่ที่ไม่ใช้';

  @override
  String get categoriesOwn => 'ของกลุ่มนี้';

  @override
  String get categoriesOwnEmpty => 'กลุ่มนี้ยังไม่มีหมวดหมู่ของตัวเอง';

  @override
  String get categoriesBuiltIn => 'ที่มีมาให้';

  @override
  String get categoriesBuiltInHelp =>
      'หมวดหมู่ที่ซ่อนจะไม่แสดงในค่าใช้จ่ายใหม่ ค่าใช้จ่ายเดิมยังคงใช้หมวดหมู่นั้น';

  @override
  String get categoryAdd => 'เพิ่มหมวดหมู่';

  @override
  String get categoryEdit => 'แก้ไขหมวดหมู่';

  @override
  String get categoryName => 'ชื่อ';

  @override
  String get categoryDelete => 'ลบหมวดหมู่';

  @override
  String categoryDeleteTitle(String name) {
    return 'ลบ $name ไหม?';
  }

  @override
  String get categoryDeleteBody => 'ค่าใช้จ่ายในหมวดหมู่นี้จะไม่มีหมวดหมู่';

  @override
  String get categoryDeleteAction => 'ลบ';

  @override
  String get exportCsv => 'ส่งออกเป็น CSV';

  @override
  String get exportCsvHelp => 'ค่าใช้จ่ายและการชำระเงินทั้งหมด สำหรับสเปรดชีต';

  @override
  String get exportCsvDone => 'ส่งออกแล้ว';

  @override
  String get forgetTitle => 'นำออกจากอุปกรณ์นี้';

  @override
  String get forgetHelp => 'กลุ่มยังอยู่บนเซิร์ฟเวอร์สำหรับคนอื่น';

  @override
  String get forgetBody => 'เปิดกลุ่มอีกครั้งได้ด้วยลิงก์';

  @override
  String get groupYou => 'คุณ';

  @override
  String get leaveTitle => 'ออกจากกลุ่ม';

  @override
  String get leaveHelp => 'ค่าใช้จ่ายของคุณยังอยู่ และกลับเข้าร่วมได้ด้วยลิงก์';

  @override
  String get leaveBody => 'กลุ่มจะหายไปจากรายการของคุณ แต่ค่าใช้จ่ายและยอดคงเหลือยังอยู่ในกลุ่ม';

  @override
  String get leaveAction => 'ออกจากกลุ่ม';

  @override
  String get tabExpenses => 'ค่าใช้จ่าย';

  @override
  String get heroWhoTitle => 'คุณเป็นใครในกลุ่มนี้?';

  @override
  String get heroWhoBody => 'เลือกชื่อเพื่อดูยอดที่คุณค้างและยอดที่คนอื่นค้างคุณ';

  @override
  String get heroWhoAction => 'เลือก';

  @override
  String get heroJoinTitle => 'คุณกำลังดูกลุ่มนี้';

  @override
  String get heroJoinBody => 'เข้าร่วมเพื่อเพิ่มค่าใช้จ่ายและดูยอดที่คุณค้าง';

  @override
  String get joinAction => 'เข้าร่วม';

  @override
  String get heroOwed => 'มีคนค้างคุณ';

  @override
  String get heroOwe => 'คุณค้าง';

  @override
  String get heroSettled => 'คุณเคลียร์ยอดแล้ว';

  @override
  String heroYouAre(String name) {
    return 'คุณคือ $name';
  }

  @override
  String get expenseAdd => 'เพิ่มค่าใช้จ่าย';

  @override
  String shortcutAddExpense(String group) {
    return 'เพิ่มรายจ่ายใน $group';
  }

  @override
  String get widgetPickGroup => 'แสดงกลุ่มไหน';

  @override
  String get widgetNoGroups => 'เปิด Balnana และเพิ่มกลุ่มก่อน';

  @override
  String get expensesEmptyTitle => 'ยังไม่มีค่าใช้จ่าย';

  @override
  String get expensesEmptyBody => 'เพิ่มรายการแรก แล้ว Balnana จะคำนวณว่าใครค้างใคร';

  @override
  String get expensesSearchHint => 'ค้นหาชื่อ บันทึก และสถานที่';

  @override
  String get searchClear => 'ล้างการค้นหา';

  @override
  String get expensesNoMatchTitle => 'ไม่พบรายการที่ตรงกัน';

  @override
  String get expensesNoMatchBody => 'ลองใช้คำอื่นหรือลดตัวกรอง';

  @override
  String get filterAnyone => 'ทุกคน';

  @override
  String get filterAnyCategory => 'ทุกหมวดหมู่';

  @override
  String get filterClear => 'ล้างตัวกรอง';

  @override
  String get periodAll => 'ตลอดเวลา';

  @override
  String get periodThisMonth => 'เดือนนี้';

  @override
  String get periodLastMonth => 'เดือนที่แล้ว';

  @override
  String get periodThisYear => 'ปีนี้';

  @override
  String get periodPickDays => 'เลือกวันที่…';

  @override
  String get statsTitle => 'การใช้จ่าย';

  @override
  String get statsTotal => 'ยอดใช้จ่ายทั้งหมด';

  @override
  String statsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ค่าใช้จ่าย $count รายการ',
      one: 'ค่าใช้จ่าย 1 รายการ',
    );
    return '$_temp0';
  }

  @override
  String get statsByCategory => 'ตามหมวดหมู่';

  @override
  String get statsByMember => 'ยอดที่จ่ายและส่วนแบ่งต่อคน';

  @override
  String get statsPaid => 'จ่ายแล้ว';

  @override
  String get statsShare => 'ส่วนแบ่ง';

  @override
  String get statsByMonth => 'ตามเดือน';

  @override
  String get statsNoCategory => 'ไม่มีหมวดหมู่';

  @override
  String get statsEmptyTitle => 'ไม่มีการใช้จ่าย';

  @override
  String get statsEmptyBody => 'ช่วงเวลานี้ไม่มีค่าใช้จ่าย';

  @override
  String get dateToday => 'วันนี้';

  @override
  String get dateYesterday => 'เมื่อวาน';

  @override
  String expensePaidBy(String name, String amount) {
    return '$name จ่าย $amount';
  }

  @override
  String expensePaidByMany(int count, String amount) {
    return '$count คนจ่าย $amount';
  }

  @override
  String expensePaidByName(String name) {
    return '$name จ่าย';
  }

  @override
  String expensePaidByManyNames(int count) {
    return '$count คนจ่าย';
  }

  @override
  String expenseReceivedBy(String name, String amount) {
    return '$name ได้รับ $amount';
  }

  @override
  String expenseReceivedByName(String name) {
    return '$name ได้รับ';
  }

  @override
  String expenseReceivedByManyNames(int count) {
    return '$count คนได้รับ';
  }

  @override
  String expenseReceivedByMany(int count, String amount) {
    return '$count คนได้รับ $amount';
  }

  @override
  String get transactionRefund => 'คืนเงิน';

  @override
  String get transactionIncome => 'รายรับ';

  @override
  String expenseDeleted(String title) {
    return 'ลบ “$title” แล้ว';
  }

  @override
  String get expenseNew => 'ค่าใช้จ่ายใหม่';

  @override
  String get expenseEdit => 'แก้ไขค่าใช้จ่าย';

  @override
  String get expenseDelete => 'ลบ';

  @override
  String get expenseAmount => 'ยอดเงิน';

  @override
  String get expenseTitle => 'จ่ายค่าอะไร?';

  @override
  String get expenseTitleHint => 'มื้อเย็น ตั๋ว แท็กซี่…';

  @override
  String get expenseAmountFromPayers => 'ยอดที่ทุกคนจ่ายรวมกัน';

  @override
  String expensePaidIn(String currency) {
    return 'จ่ายเป็น $currency';
  }

  @override
  String expenseRate(String from, String to) {
    return '1 $from เท่ากับ $to';
  }

  @override
  String expenseInGroupCurrency(String currency) {
    return 'ยอดรวมเป็น $currency';
  }

  @override
  String expenseForeignHelp(String currency) {
    return 'ยอดคงเหลือใช้สกุลเงิน $currency ใส่อัตราแลกเปลี่ยนหรือยอดที่แปลงแล้ว เช่น จากใบแจ้งยอดบัตร';
  }

  @override
  String expenseRateFrom(String source, String date) {
    return 'อัตราจาก $source วันที่ $date';
  }

  @override
  String get expenseNote => 'บันทึก';

  @override
  String get expenseNoteHint => 'ไม่บังคับ';

  @override
  String get expenseLocation => 'สถานที่';

  @override
  String get expenseLocationHint => 'อยู่ที่ไหน? (ไม่บังคับ)';

  @override
  String get locationPickOnMap => 'เลือกบนแผนที่';

  @override
  String get locationUseCurrent => 'ใช้ตำแหน่งปัจจุบัน';

  @override
  String get locationFinding => 'กำลังค้นหาตำแหน่ง…';

  @override
  String get locationChange => 'เปลี่ยนบนแผนที่';

  @override
  String get locationRemovePin => 'นำหมุดออก';

  @override
  String get locationOpenInMaps => 'เปิดในแผนที่';

  @override
  String get locationPickTitle => 'เลือกสถานที่';

  @override
  String get locationPickHint => 'แตะแผนที่เพื่อปักหมุด';

  @override
  String get locationPickDone => 'เสร็จ';

  @override
  String get locationShowMap => 'แสดงแผนที่';

  @override
  String get mapCredits => 'ที่มาของแผนที่';

  @override
  String get locationDenied =>
      'Balnana ใช้ตำแหน่งของคุณไม่ได้ คุณอนุญาตได้ในการตั้งค่าอุปกรณ์หรือเบราว์เซอร์';

  @override
  String get locationOff => 'ปิดตำแหน่งบนอุปกรณ์นี้อยู่';

  @override
  String get locationUnavailable => 'หาตำแหน่งของคุณไม่พบ ลองอีกครั้งหรือปักหมุดบนแผนที่';

  @override
  String get expenseReceipt => 'ใบเสร็จ';

  @override
  String get expenseHasReceipt => 'มีรูปใบเสร็จ';

  @override
  String get expenseHasLocation => 'มีสถานที่';

  @override
  String get receiptTakePhoto => 'ถ่ายรูป';

  @override
  String get receiptChoose => 'เลือกรูปภาพ';

  @override
  String get receiptRemove => 'นำออก';

  @override
  String get receiptView => 'รูปใบเสร็จ';

  @override
  String receiptNotSaved(String reason) {
    return 'บันทึกค่าใช้จ่ายแล้ว แต่ไม่ได้บันทึกรูปใบเสร็จ $reason';
  }

  @override
  String get expensePaidByLabel => 'จ่ายโดย';

  @override
  String get expenseReceivedForLabel => 'ได้รับสำหรับ';

  @override
  String get expenseReceivedByLabel => 'ได้รับโดย';

  @override
  String get expenseMultiplePayers => 'หลายคน';

  @override
  String get expenseSplit => 'แบ่ง';

  @override
  String get splitEqual => 'เท่ากัน';

  @override
  String get splitExact => 'ตามยอดเงิน';

  @override
  String get splitShares => 'ตามสัดส่วน';

  @override
  String splitLeft(String amount) {
    return 'เหลือ $amount ที่ยังไม่ได้แบ่ง';
  }

  @override
  String splitOver(String amount) {
    return 'เกิน $amount';
  }

  @override
  String get conflictTitle => 'มีการเปลี่ยนแปลงที่อื่น';

  @override
  String get conflictReload => 'โหลดใหม่';

  @override
  String get expenseChangedElsewhere =>
      'มีคนอื่นแก้ไขค่าใช้จ่ายนี้ โหลดใหม่เพื่อดูฉบับของเขา และทิ้งการเปลี่ยนแปลงของคุณ';

  @override
  String get expenseNewerTitle => 'สร้างด้วยเวอร์ชันที่ใหม่กว่า';

  @override
  String get expenseNewerBody => 'อัปเดต Balnana เพื่อแก้ไขรายการนี้';

  @override
  String get suggestedPayments => 'แนะนำการชำระเงิน';

  @override
  String transferYouPay(String name) {
    return 'คุณจ่ายให้ $name';
  }

  @override
  String transferPaysYou(String name) {
    return '$name จ่ายให้คุณ';
  }

  @override
  String transferPays(String from, String to) {
    return '$from จ่ายให้ $to';
  }

  @override
  String get recordPayment => 'บันทึก';

  @override
  String get remindAction => 'เตือน';

  @override
  String remindTitle(String name) {
    return 'เตือน $name';
  }

  @override
  String get remindNotify => 'ส่งการแจ้งเตือน';

  @override
  String get remindNeedsPlan => 'แพ็กเกจของกลุ่มนี้ไม่มีฟีเจอร์นี้';

  @override
  String get remindShare => 'แชร์ข้อความ';

  @override
  String remindSent(String name) {
    return 'ส่งการเตือนถึง $name แล้ว';
  }

  @override
  String remindNoDevices(String name) {
    return '$name ไม่ได้รับการแจ้งเตือน';
  }

  @override
  String get remindCopied => 'คัดลอกการเตือนแล้ว';

  @override
  String reminderMessage(String payee, String amount, String group) {
    return 'เตือน: คุณค้างจ่าย $payee $amount ในกลุ่ม $group';
  }

  @override
  String activityGroupCreated(String who, String group) {
    return '$who สร้าง $group';
  }

  @override
  String activityGroupUpdated(String who) {
    return '$who เปลี่ยนรายละเอียดกลุ่ม';
  }

  @override
  String activityLinkReset(String who) {
    return '$who รีเซ็ตลิงก์กลุ่ม';
  }

  @override
  String activityLinkClosed(String who) {
    return '$who ปิดการเข้าร่วมผ่านลิงก์';
  }

  @override
  String activityLinkOpened(String who) {
    return '$who เปิดการเข้าร่วมผ่านลิงก์';
  }

  @override
  String activityMemberAdded(String who, String name) {
    return '$who เพิ่ม $name';
  }

  @override
  String activityMemberRenamed(String who, String oldName, String name) {
    return '$who เปลี่ยนชื่อ $oldName เป็น $name';
  }

  @override
  String activityMemberRemoved(String who, String name) {
    return '$who นำ $name ออก';
  }

  @override
  String activityCategoryAdded(String who, String name) {
    return '$who เพิ่มหมวดหมู่ $name';
  }

  @override
  String activityCategoryUpdated(String who) {
    return '$who เปลี่ยนหมวดหมู่';
  }

  @override
  String activityCategoryDeleted(String who, String name) {
    return '$who ลบหมวดหมู่ $name';
  }

  @override
  String activityMemberJoined(String name) {
    return '$name เข้าร่วมแล้ว';
  }

  @override
  String activityExpenseAdded(String who, String title, String amount) {
    return '$who เพิ่ม “$title” ($amount)';
  }

  @override
  String activityExpenseUpdated(String who, String title, String amount) {
    return '$who แก้ไข “$title” ($amount)';
  }

  @override
  String activityExpenseDeleted(String who, String title) {
    return '$who ลบ “$title”';
  }

  @override
  String activityExpenseRestored(String who, String title) {
    return '$who กู้คืน “$title”';
  }

  @override
  String activityPaymentAdded(String who, String from, String to, String amount) {
    return '$who บันทึกว่า $from จ่าย $amount ให้ $to';
  }

  @override
  String activityPaymentDeleted(String who, String amount) {
    return '$who ลบการชำระเงิน $amount';
  }

  @override
  String activityPaymentRestored(String who, String amount) {
    return '$who กู้คืนการชำระเงิน $amount';
  }

  @override
  String activityGroupImported(String who, int count, String source) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count รายการ', one: '1 รายการ');
    return '$who นำเข้า $_temp0 จาก $source';
  }

  @override
  String activityReceiptAdded(String who, String title) {
    return '$who เพิ่มรูปใบเสร็จให้ “$title”';
  }

  @override
  String activityReceiptRemoved(String who, String title) {
    return '$who นำรูปใบเสร็จของ “$title” ออก';
  }

  @override
  String activityOther(String who) {
    return '$who เปลี่ยนแปลงรายการ';
  }

  @override
  String get navGroups => 'กลุ่ม';

  @override
  String get navActivity => 'กิจกรรม';

  @override
  String get navSettings => 'การตั้งค่า';

  @override
  String get groupsEmptyTitle => 'ยังไม่มีกลุ่ม';

  @override
  String get groupsEmptyBody => 'กลุ่มที่คุณสร้างหรือเปิดจากลิงก์จะแสดงที่นี่';

  @override
  String get groupsNoServerTitle => 'เชื่อมต่อกับเซิร์ฟเวอร์';

  @override
  String get groupsNoServerBody =>
      'Balnana เก็บกลุ่มของคุณไว้บนเซิร์ฟเวอร์ที่คุณเลือก เช่น เซิร์ฟเวอร์ที่คุณโฮสต์เอง';

  @override
  String get groupsNoServerAction => 'เลือกเซิร์ฟเวอร์';

  @override
  String get groupsUnreachableTitle => 'เชื่อมต่อเซิร์ฟเวอร์ไม่ได้';

  @override
  String get groupsUnreachableBody => 'ตรวจสอบการเชื่อมต่อหรือที่อยู่เซิร์ฟเวอร์ในการตั้งค่า';

  @override
  String activityPartial(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'โหลด $count กลุ่มไม่ได้ จึงไม่มีการเปลี่ยนแปลงของกลุ่มเหล่านั้น',
      one: 'โหลดกลุ่มไม่ได้ 1 กลุ่ม จึงไม่มีการเปลี่ยนแปลงของกลุ่มนั้น',
    );
    return '$_temp0';
  }

  @override
  String get activityEmptyTitle => 'ยังไม่มีอะไรที่นี่';

  @override
  String get activityEmptyBody => 'ค่าใช้จ่ายและการชำระเงินใหม่ในกลุ่มของคุณจะแสดงที่นี่';

  @override
  String get notFoundTitle => 'ไม่พบหน้า';

  @override
  String get notFoundBody => 'ที่อยู่นี้ไม่ได้นำไปยังหน้าใดใน Balnana';

  @override
  String get notFoundAction => 'ไปที่กลุ่ม';

  @override
  String get settingsAppearance => 'รูปลักษณ์';

  @override
  String get settingsAccount => 'บัญชี';

  @override
  String get accountRename => 'เปลี่ยนชื่อ';

  @override
  String get passwordChange => 'เปลี่ยนรหัสผ่าน';

  @override
  String get passwordChanged => 'เปลี่ยนรหัสผ่านแล้ว อุปกรณ์อื่นออกจากระบบแล้ว';

  @override
  String get passwordSet => 'ตั้งรหัสผ่าน';

  @override
  String get passwordSetHelp => 'ลงชื่อเข้าใช้ด้วยอีเมลหรือชื่อผู้ใช้และรหัสผ่านได้';

  @override
  String get passwordSetDone => 'ตั้งรหัสผ่านแล้ว อุปกรณ์อื่นออกจากระบบแล้ว';

  @override
  String get passwordCurrent => 'รหัสผ่านปัจจุบัน';

  @override
  String get passwordNew => 'รหัสผ่านใหม่';

  @override
  String get signOut => 'ออกจากระบบ';

  @override
  String get accountOAuthLinked => 'ใช้ลงชื่อเข้าใช้บัญชีนี้ แตะเพื่อนำออก';

  @override
  String get accountOAuthAdd => 'เพิ่มวิธีลงชื่อเข้าใช้';

  @override
  String accountOAuthAddTitle(String name) {
    return 'เพิ่ม $name';
  }

  @override
  String accountOAuthAdded(String name) {
    return 'ตอนนี้ลงชื่อเข้าใช้ด้วย $name ได้แล้ว';
  }

  @override
  String accountOAuthRemoveTitle(String name) {
    return 'นำ $name ออกไหม?';
  }

  @override
  String accountOAuthRemoveBody(String name) {
    return 'คุณจะลงชื่อเข้าใช้ด้วย $name ไม่ได้จนกว่าจะเพิ่มอีกครั้ง';
  }

  @override
  String get accountOAuthRemove => 'นำออก';

  @override
  String accountOAuthRemoved(String name) {
    return 'นำ $name ออกแล้ว';
  }

  @override
  String get confirmEmailTitle => 'ยืนยันอีเมล';

  @override
  String confirmEmailBody(String email) {
    return 'เซิร์ฟเวอร์นี้ต้องการอีเมลที่ยืนยันแล้ว เปิดลิงก์ที่ส่งไปยัง $email';
  }

  @override
  String get confirmEmailDone => 'ฉันยืนยันแล้ว';

  @override
  String get confirmEmailResend => 'ส่งลิงก์อีกครั้ง';

  @override
  String get confirmEmailNotYet => 'ยังไม่ได้ยืนยัน เปิดลิงก์ในอีเมล';

  @override
  String get settingsTheme => 'ธีม';

  @override
  String get themeSystem => 'ค่าเริ่มต้นของระบบ';

  @override
  String get themeLight => 'สว่าง';

  @override
  String get themeDark => 'มืด';

  @override
  String get settingsDynamicColor => 'สีจากวอลเปเปอร์';

  @override
  String get settingsDynamicColorSubtitle => 'ใช้สีจากอุปกรณ์แทนสีเหลืองของ Balnana';

  @override
  String get settingsWallpaperGroups => 'ใช้สีวอลเปเปอร์ในกลุ่ม';

  @override
  String get settingsWallpaperGroupsSubtitle => 'กลุ่มจะใช้สีจากอุปกรณ์แทนสีของกลุ่มด้วย';

  @override
  String get settingsPureBlack => 'ดำสนิท';

  @override
  String get settingsPureBlackSubtitle => 'ธีมมืดที่เข้มขึ้นสำหรับหน้าจอ OLED';

  @override
  String get settingsMyShare => 'แสดงส่วนแบ่งของฉัน';

  @override
  String get settingsMyShareSubtitle => 'ค่าใช้จ่ายจะแสดงยอดที่คุณให้ยืมหรือยืมมา แทนยอดรวม';

  @override
  String get settingsLanguage => 'ภาษา';

  @override
  String get languageSystem => 'ค่าเริ่มต้นของระบบ';

  @override
  String get settingsNotifications => 'การแจ้งเตือน';

  @override
  String get settingsNotificationsSubtitle => 'เมื่อมีคนเพิ่ม เปลี่ยน หรือลบค่าใช้จ่ายที่คุณมีส่วนร่วม';

  @override
  String get settingsNotificationsBlocked =>
      'ถูกปิดในการตั้งค่าโทรศัพท์ อนุญาตการแจ้งเตือนของ Balnana ที่นั่นเพื่อดูการแจ้งเตือน';

  @override
  String get settingsNotificationsBlockedBrowser =>
      'ไม่ได้รับอนุญาตในเบราว์เซอร์นี้: อนุญาตการแจ้งเตือนของเว็บไซต์นี้ในการตั้งค่าเบราว์เซอร์เพื่อดู';

  @override
  String get pushChannel => 'ค่าใช้จ่าย';

  @override
  String get pushChannelDescription => 'เมื่อมีคนเพิ่ม เปลี่ยน หรือลบค่าใช้จ่ายที่คุณมีส่วนร่วม';

  @override
  String pushExpenseAdded(String who, String title, String amount) {
    return '$who เพิ่ม $title · $amount';
  }

  @override
  String pushExpenseEdited(String who, String title, String amount) {
    return '$who เปลี่ยน $title · $amount';
  }

  @override
  String pushExpenseDeleted(String who, String title, String amount) {
    return '$who ลบ $title · $amount';
  }

  @override
  String pushExpenseAddedAnon(String title, String amount) {
    return 'เพิ่ม $title แล้ว · $amount';
  }

  @override
  String pushExpenseEditedAnon(String title, String amount) {
    return 'เปลี่ยน $title แล้ว · $amount';
  }

  @override
  String pushExpenseDeletedAnon(String title, String amount) {
    return 'ลบ $title แล้ว · $amount';
  }

  @override
  String pushReminder(String who, String amount) {
    return '$who เตือนว่าคุณค้างจ่าย $amount';
  }

  @override
  String pushPaymentAdded(String payer, String payee, String amount) {
    return '$payer จ่าย $amount ให้ $payee';
  }

  @override
  String get settingsConnection => 'การเชื่อมต่อ';

  @override
  String get settingsServer => 'เซิร์ฟเวอร์';

  @override
  String get serverNotSet => 'ยังไม่ได้ตั้งค่า';

  @override
  String get settingsAbout => 'เกี่ยวกับ';

  @override
  String get aboutVersion => 'เวอร์ชัน';

  @override
  String get aboutLicenses => 'ใบอนุญาตโอเพนซอร์ส';

  @override
  String get aboutSource => 'ซอร์สโค้ด';

  @override
  String get aboutSourceCopied => 'เปิดเบราว์เซอร์ไม่ได้ จึงคัดลอกลิงก์แล้ว';

  @override
  String get serverTitle => 'เซิร์ฟเวอร์';

  @override
  String get serverIntro =>
      'ใส่ที่อยู่เซิร์ฟเวอร์ Balnana ใครๆ ก็โฮสต์ได้ โดยปกติที่อยู่นี้คือที่เปิดเว็บแอป';

  @override
  String get serverUrlLabel => 'ที่อยู่เซิร์ฟเวอร์';

  @override
  String get serverUrlHint => 'https://balnana.example.com';

  @override
  String get serverTest => 'ทดสอบการเชื่อมต่อ';

  @override
  String get serverSaveAnyway => 'บันทึกต่อไป';

  @override
  String get serverReset => 'ใช้ค่าเริ่มต้น';

  @override
  String serverDefault(String url) {
    return 'ค่าเริ่มต้น: $url';
  }

  @override
  String serverConnected(String version) {
    return 'เชื่อมต่อกับ Balnana $version แล้ว';
  }

  @override
  String get serverModeLink => 'แชร์กลุ่มด้วยลิงก์ส่วนตัว ไม่ต้องมีบัญชี';

  @override
  String get serverModeAccounts => 'สมาชิกลงชื่อเข้าใช้ด้วยบัญชี';

  @override
  String get serverInsecure =>
      'ที่อยู่นี้ไม่ได้เข้ารหัส (http) คนในเครือข่ายอาจอ่านข้อมูลของคุณได้ ใช้ https กับเซิร์ฟเวอร์ที่อยู่นอกเครือข่ายบ้าน';

  @override
  String get serverErrorInvalid => 'ใส่ที่อยู่เว็บ เช่น balnana.example.com';

  @override
  String get serverErrorUnreachable => 'เชื่อมต่อไม่ได้ ตรวจสอบที่อยู่และดูว่าเซิร์ฟเวอร์กำลังทำงาน';

  @override
  String get serverErrorNotBalnana => 'มีเซิร์ฟเวอร์ตอบกลับ แต่ไม่ใช่เซิร์ฟเวอร์ Balnana';

  @override
  String get serverSaved => 'บันทึกเซิร์ฟเวอร์แล้ว';

  @override
  String get signIn => 'ลงชื่อเข้าใช้';

  @override
  String get groupSignInTitle => 'ลงชื่อเข้าใช้เพื่อเปิดกลุ่มนี้';

  @override
  String get groupSignInBody => 'กลุ่มนี้มีไว้สำหรับสมาชิกเท่านั้น ลงชื่อเข้าใช้เพื่อดูกลุ่มหรือเข้าร่วม';

  @override
  String get signInTitle => 'ยินดีต้อนรับกลับ';

  @override
  String get signInBody => 'ลงชื่อเข้าใช้เพื่อดูกลุ่มของคุณ';

  @override
  String get signInNoPassword => 'เซิร์ฟเวอร์นี้ใช้วิธีอื่นในการลงชื่อเข้าใช้ สอบถามผู้ดูแลเซิร์ฟเวอร์';

  @override
  String get registerTitle => 'สร้างบัญชี';

  @override
  String get registerBody => 'เก็บกลุ่มของคุณไว้ในทุกอุปกรณ์';

  @override
  String get registerAction => 'สร้างบัญชี';

  @override
  String get registerHaveAccount => 'ฉันมีบัญชีแล้ว';

  @override
  String get signInNoAccount => 'สร้างบัญชี';

  @override
  String get accountName => 'ชื่อของคุณ';

  @override
  String get accountNameHelp => 'ชื่อที่คนในกลุ่มจะเห็น';

  @override
  String get accountEmail => 'อีเมล';

  @override
  String get accountPassword => 'รหัสผ่าน';

  @override
  String get accountPasswordHelp => 'อย่างน้อย 8 ตัวอักษร';

  @override
  String get passwordShow => 'แสดงรหัสผ่าน';

  @override
  String get passwordHide => 'ซ่อนรหัสผ่าน';

  @override
  String get joinPickName => 'เลือกชื่ออื่น';

  @override
  String joinTitle(String name) {
    return 'เข้าร่วม $name';
  }

  @override
  String get joinBody => 'คุณเป็นหนึ่งในคนเหล่านี้ไหม? เลือกชื่อตัวเองเพื่อรับช่วงค่าใช้จ่ายของคนนั้น';

  @override
  String get joinBodyNew => 'เข้าร่วมเพื่อเพิ่มค่าใช้จ่ายและดูยอดคงเหลือของคุณ';

  @override
  String get joinAsNew => 'ฉันเป็นคนใหม่';

  @override
  String joinAsName(String name) {
    return 'เข้าร่วมในชื่อ $name';
  }

  @override
  String joinTaken(String names) {
    return 'เข้าร่วมแล้ว: $names';
  }

  @override
  String joinTakenCount(int count) {
    return 'มีคนเข้าร่วมแล้ว $count คน';
  }

  @override
  String get commonContinue => 'ต่อไป';

  @override
  String get errorEmailOff => 'เซิร์ฟเวอร์นี้ไม่ได้ส่งอีเมล';

  @override
  String get errorInvalidToken => 'ลิงก์หมดอายุหรือถูกใช้ไปแล้ว';

  @override
  String get forgotPasswordTitle => 'ลืมรหัสผ่านไหม?';

  @override
  String get forgotPasswordBody => 'เราจะส่งลิงก์สำหรับตั้งรหัสผ่านใหม่ให้ทางอีเมล';

  @override
  String get forgotPasswordAction => 'ส่งลิงก์';

  @override
  String get forgotPasswordSent => 'หากมีบัญชีที่ใช้อีเมลนี้ ลิงก์กำลังส่งไปหา';

  @override
  String get resetPasswordTitle => 'ตั้งรหัสผ่านใหม่';

  @override
  String get resetPasswordBody => 'คุณจะออกจากระบบทุกที่ จากนั้นลงชื่อเข้าใช้ด้วยรหัสผ่านใหม่ได้';

  @override
  String get resetPasswordAction => 'บันทึกรหัสผ่าน';

  @override
  String get resetPasswordDone => 'เปลี่ยนรหัสผ่านแล้ว ลงชื่อเข้าใช้ด้วยรหัสผ่านใหม่';

  @override
  String get verifyEmailTitle => 'ยืนยันอีเมล';

  @override
  String get verifyEmailHelp => 'เพื่อให้คุณรีเซ็ตรหัสผ่านได้หากลืม';

  @override
  String verifyEmailSent(String email) {
    return 'ตรวจสอบอีเมล $email เพื่อเปิดลิงก์';
  }

  @override
  String get verifyEmailDone => 'ยืนยันอีเมลแล้ว';

  @override
  String get verifyEmailDoneBody => 'ขอบคุณ ยืนยันที่อยู่อีเมลแล้ว';

  @override
  String get verifyEmailFailed => 'ยืนยันอีเมลไม่ได้';

  @override
  String get inviteByEmail => 'เชิญทางอีเมล';

  @override
  String get inviteByEmailHelp => 'ส่งลิงก์ให้คนอื่นเข้าร่วม';

  @override
  String get inviteAs => 'เข้าร่วมในชื่อ';

  @override
  String get inviteAsHelp => 'พวกเขารับช่วงค่าใช้จ่ายของคนนี้ได้';

  @override
  String get inviteAsAnyone => 'คนใหม่';

  @override
  String get inviteSend => 'ส่งคำเชิญ';

  @override
  String inviteSent(String email) {
    return 'ส่งคำเชิญไปที่ $email แล้ว';
  }

  @override
  String inviteTitle(String name, String group) {
    return '$name เชิญคุณเข้าร่วม $group';
  }

  @override
  String inviteTitleAnonymous(String group) {
    return 'คุณได้รับเชิญให้เข้าร่วม $group';
  }

  @override
  String inviteBody(String email) {
    return 'สร้างบัญชีด้วย $email เพื่อเข้าร่วม หรือลงชื่อเข้าใช้หากมีบัญชีแล้ว';
  }

  @override
  String get inviteBodySignedIn => 'เข้าร่วมเพื่อเพิ่มค่าใช้จ่ายและดูยอดคงเหลือของคุณ';

  @override
  String get inviteAction => 'เปิดคำเชิญ';

  @override
  String get inviteMissingTitle => 'คำเชิญนี้ใช้ไม่ได้';

  @override
  String get inviteMissingBody => 'คำเชิญอาจหมดอายุหรือถูกใช้แล้ว ขอคำเชิญใหม่';

  @override
  String get joinInvitedAs => 'คุณได้รับเชิญในชื่อสมาชิกคนนี้';

  @override
  String signInWith(String provider) {
    return 'ต่อด้วย $provider';
  }

  @override
  String get signInOr => 'หรือ';

  @override
  String get oauthFailedTitle => 'ลงชื่อเข้าใช้ไม่ได้';

  @override
  String get oauthPendingTitle => 'อีเมลนี้มีบัญชีอยู่แล้ว';

  @override
  String oauthPendingBody(String provider, String email) {
    return '$provider ยืนยันว่า $email เป็นอีเมลของคุณ แต่บัญชีที่ใช้อีเมลนี้ยังไม่ได้ยืนยัน จะทำอย่างไรต่อ?';
  }

  @override
  String get oauthPendingLink => 'เพิ่มในบัญชีนั้น';

  @override
  String get oauthPendingLinkHelp => 'ใส่รหัสผ่านของบัญชีนั้น รหัสผ่านเดิมยังใช้ได้';

  @override
  String get oauthPendingTakeOver => 'รับช่วงบัญชีนั้น';

  @override
  String get oauthPendingTakeOverHelp =>
      'รหัสผ่านและวิธีลงชื่อเข้าใช้อื่นๆ จะถูกนำออก และบัญชีจะออกจากระบบทุกอุปกรณ์';

  @override
  String get oauthPendingNew => 'เริ่มบัญชีใหม่';

  @override
  String oauthPendingNewHelp(String email) {
    return 'บัญชีเดิมยังคงมีกลุ่มอยู่ แต่จะไม่มี $email อีกต่อไป';
  }

  @override
  String get oauthPendingPassword => 'รหัสผ่านของบัญชีนั้น';

  @override
  String get oauthPendingWrongPassword => 'รหัสผ่านไม่ถูกต้อง';

  @override
  String get oauthOtherServer =>
      'เริ่มลงชื่อเข้าใช้บนเซิร์ฟเวอร์อื่นที่ไม่ใช่เซิร์ฟเวอร์ที่เลือกอยู่ ลงชื่อเข้าใช้อีกครั้ง';

  @override
  String get oauthBackToSignIn => 'กลับไปลงชื่อเข้าใช้';

  @override
  String get errorOAuthFailed => 'ลงชื่อเข้าใช้ไม่สำเร็จ ลองอีกครั้ง';

  @override
  String get errorEmailHasAccount =>
      'มีบัญชีที่ใช้อีเมลนี้แล้ว ลงชื่อเข้าใช้บัญชีนั้น แล้วเพิ่มวิธีนี้ในการตั้งค่า';

  @override
  String get errorIdentityTaken => 'วิธีลงชื่อเข้าใช้นี้เชื่อมกับบัญชีอื่นแล้ว';

  @override
  String get errorLastSignInMethod =>
      'นี่เป็นวิธีลงชื่อเข้าใช้วิธีเดียวของคุณ ตั้งรหัสผ่านหรือเพิ่มวิธีอื่นก่อน';

  @override
  String get errorEmailUnverified => 'ยืนยันอีเมลก่อน';

  @override
  String get errorOAuthCancelled => 'ยกเลิกการลงชื่อเข้าใช้แล้ว';

  @override
  String get importTitle => 'นำเข้าจาก Settle Up';

  @override
  String get importAction => 'นำเข้า';

  @override
  String get importIntro =>
      'ใน Settle Up ส่งออกกลุ่มเป็นไฟล์ CSV แล้วเลือกไฟล์ที่นี่ ค่าใช้จ่าย การชำระเงิน และสมาชิกทุกคนจะถูกนำมาด้วย โดยยอดคงเหลือยังเท่าเดิม';

  @override
  String get importChooseFile => 'เลือกไฟล์ CSV';

  @override
  String get importChooseOther => 'เลือกไฟล์อื่น';

  @override
  String get importReading => 'กำลังอ่านไฟล์…';

  @override
  String importSummary(int expenses, int payments) {
    String _temp0 = intl.Intl.pluralLogic(
      expenses,
      locale: localeName,
      other: 'ค่าใช้จ่าย $expenses รายการ',
      one: 'ค่าใช้จ่าย 1 รายการ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      payments,
      locale: localeName,
      other: 'การชำระเงิน $payments รายการ',
      one: 'การชำระเงิน 1 รายการ',
    );
    return '$_temp0, $_temp1';
  }

  @override
  String importDates(String from, String to) {
    return '$from ถึง $to';
  }

  @override
  String importCurrency(String currency) {
    return 'สกุลเงิน: $currency รายการในสกุลเงินอื่นใช้ยอดที่ Settle Up แปลงให้';
  }

  @override
  String importSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ไม่นำเข้ารายการที่เป็นศูนย์ $count รายการ',
      one: 'ไม่นำเข้ารายการที่เป็นศูนย์ 1 รายการ',
    );
    return '$_temp0';
  }

  @override
  String get importWhoAreYou => 'คุณเป็นคนไหน?';

  @override
  String get importUntitled => 'ไม่มีชื่อ';

  @override
  String get errorImportFile => 'ไฟล์นี้ดูไม่เหมือนไฟล์ส่งออก CSV จาก Settle Up';

  @override
  String get errorImportCurrency => 'ไฟล์ไม่มีรายการที่ไม่มีอัตราแลกเปลี่ยน จึงระบุสกุลเงินของกลุ่มไม่ได้';

  @override
  String get errorImportTooBig => 'ไฟล์นี้ใหญ่เกินกว่าจะนำเข้า';

  @override
  String get errorBadImage => 'ใช้รูปนี้ไม่ได้ เลือกรูป JPEG, PNG หรือ WebP';

  @override
  String get errorReceiptTooBig => 'รูปนี้ใหญ่เกินไป เลือกรูปที่เล็กกว่า 10 MB';

  @override
  String get errorImportMe => 'เลือกว่าคุณเป็นคนไหน';

  @override
  String errorImportRow(int line, String reason) {
    return 'นำเข้าบรรทัดที่ $line จากไฟล์ไม่ได้: $reason';
  }

  @override
  String get errorImportAmount => 'อ่านยอดเงินไม่ได้';

  @override
  String get errorImportCounts => 'ชื่อและยอดเงินไม่ตรงกัน';

  @override
  String get errorImportDate => 'อ่านวันที่ไม่ได้';

  @override
  String get errorImportType => 'ประเภทไม่ใช่ค่าใช้จ่าย การโอนเงิน หรือรายรับ';

  @override
  String get errorImportTransfer => 'การโอนเงินต้องมีคนหนึ่งจ่ายให้อีกคน';

  @override
  String get errorImportRowCurrency => 'รายการนี้เป็นสกุลเงินอื่นและไม่มีอัตราแลกเปลี่ยน';

  @override
  String get adminSetupTitle => 'ตั้งค่าเซิร์ฟเวอร์นี้';

  @override
  String get adminSetupBody =>
      'ตั้งรหัสผ่านสำหรับผู้ดูแลระบบ รหัสผ่านนี้ป้องกันหน้านี้ซึ่งใช้ตั้งค่าเซิร์ฟเวอร์ ไม่มีชื่อผู้ใช้ ใครที่รู้รหัสผ่านก็เปลี่ยนการตั้งค่าได้';

  @override
  String get adminSetupCode => 'รหัสตั้งค่า';

  @override
  String get adminSetupCodeHelp =>
      'เซิร์ฟเวอร์นี้มีข้อมูลอยู่แล้ว จึงแสดงรหัสตั้งค่าไว้ในบันทึกเมื่อเริ่มทำงาน หากใช้ Docker ให้พิมพ์: docker compose logs balnana';

  @override
  String get adminSetupAction => 'ตั้งรหัสผ่าน';

  @override
  String get adminPassword => 'รหัสผ่านผู้ดูแลระบบ';

  @override
  String get adminPasswordRepeat => 'พิมพ์รหัสผ่านอีกครั้ง';

  @override
  String get adminPasswordMismatch => 'รหัสผ่านไม่ตรงกัน';

  @override
  String get adminLoginTitle => 'การจัดการระบบ';

  @override
  String get adminLoginBody => 'ใส่รหัสผ่านผู้ดูแลระบบเพื่อเปลี่ยนการตั้งค่าเซิร์ฟเวอร์';

  @override
  String get adminLoginAction => 'ลงชื่อเข้าใช้';

  @override
  String get adminSettingsTitle => 'การตั้งค่าเซิร์ฟเวอร์';

  @override
  String get adminSaved => 'บันทึกการตั้งค่าแล้ว มีผลทันที';

  @override
  String get adminSaveFailed => 'ไม่ได้บันทึกอะไร ตรวจสอบการตั้งค่าที่ไฮไลต์';

  @override
  String get adminChangePassword => 'เปลี่ยนรหัสผ่านผู้ดูแลระบบ';

  @override
  String get adminPasswordCurrent => 'รหัสผ่านปัจจุบัน';

  @override
  String get adminPasswordNew => 'รหัสผ่านใหม่';

  @override
  String get adminPasswordChanged => 'เปลี่ยนรหัสผ่านแล้ว เซสชันผู้ดูแลระบบอื่นออกจากระบบแล้ว';

  @override
  String get adminSignOut => 'ออกจากระบบการจัดการ';

  @override
  String get adminBackHome => 'กลับไปที่ Balnana';

  @override
  String get adminRequireEmail => 'ต้องระบุอีเมล';

  @override
  String get adminRequireEmailHelp =>
      'เมื่อปิด ผู้ใช้สมัครด้วยชื่อผู้ใช้และเว้นอีเมลได้ ลงชื่อเข้าใช้ด้วยอย่างใดอย่างหนึ่ง';

  @override
  String get adminRequireEmailUnused =>
      'มีผลเฉพาะเมื่อเปิดการลงชื่อเข้าใช้ด้วยอีเมลและรหัสผ่าน ซึ่งตอนนี้ปิดอยู่';

  @override
  String get accountUsername => 'ชื่อผู้ใช้';

  @override
  String get accountUsernameHelp =>
      '3 ถึง 32 ตัวอักษร ตัวเลข จุด ขีดกลาง หรือขีดล่าง ใช้ชื่อนี้ลงชื่อเข้าใช้';

  @override
  String get accountEmailOptional => 'อีเมล (ไม่บังคับ)';

  @override
  String get accountEmailOptionalHelp => 'ใช้รับคำเชิญเข้ากลุ่มและรีเซ็ตรหัสผ่านที่ลืมได้';

  @override
  String get accountLogin => 'อีเมลหรือชื่อผู้ใช้';

  @override
  String get errorInvalidUsername =>
      'ใช้ตัวอักษร ตัวเลข จุด ขีดกลาง หรือขีดล่าง 3 ถึง 32 ตัว โดยเริ่มด้วยตัวอักษรหรือตัวเลข';

  @override
  String get errorUsernameTaken => 'มีคนใช้ชื่อผู้ใช้นี้แล้ว';

  @override
  String get adminDiscardTitle => 'ทิ้งการเปลี่ยนแปลงไหม?';

  @override
  String get adminDiscardBody => 'ยังไม่ได้บันทึกการเปลี่ยนแปลงการตั้งค่า';

  @override
  String get adminDiscard => 'ทิ้ง';

  @override
  String adminLocked(String key) {
    return 'ตั้งค่าไว้บนเซิร์ฟเวอร์โดย $key';
  }

  @override
  String adminDefault(String value) {
    return 'ค่าเริ่มต้น: $value';
  }

  @override
  String get adminSecretSaved => 'บันทึกแล้ว พิมพ์ค่าใหม่เพื่อแทนที่';

  @override
  String get adminSecretRemoved => 'จะนำออกเมื่อบันทึก';

  @override
  String get adminSecretRemove => 'นำค่าที่บันทึกไว้ออก';

  @override
  String get adminSectionGeneral => 'ทั่วไป';

  @override
  String get adminSectionAccess => 'การเข้าถึง';

  @override
  String get adminSectionMaps => 'แผนที่';

  @override
  String get adminSectionAccounts => 'บัญชี';

  @override
  String get adminSectionAccountsBody => 'การตั้งค่าเหล่านี้มีผลเมื่อเลือกการเข้าถึงด้วยบัญชี';

  @override
  String get adminSectionEmail => 'อีเมล (SMTP)';

  @override
  String get adminSectionEmailBody => 'การยืนยันที่อยู่ การรีเซ็ตรหัสผ่าน และคำเชิญ';

  @override
  String get adminSmtpOn => 'ส่งอีเมล';

  @override
  String get adminSectionGoogle => 'ลงชื่อเข้าใช้ด้วย Google';

  @override
  String adminSectionGoogleBody(String url) {
    return 'ลงทะเบียน $url เป็น URI เปลี่ยนเส้นทางในคอนโซล Google Cloud';
  }

  @override
  String get adminGoogleOn => 'แสดงตัวเลือกลงชื่อเข้าใช้ด้วย Google';

  @override
  String get adminGoogleOnHelp => 'ผู้ใช้ลงชื่อเข้าใช้ด้วยบัญชี Google ได้';

  @override
  String get adminSectionOidc => 'ลงชื่อเข้าใช้ด้วย OpenID Connect';

  @override
  String adminSectionOidcBody(String url) {
    return 'ลงทะเบียน $url เป็น URI เปลี่ยนเส้นทางกับผู้ให้บริการ';
  }

  @override
  String get adminOidcHelp =>
      'ใช้ผู้ให้บริการ OpenID Connect รายใดก็ได้ เช่น Authentik, Keycloak หรือ Dex เพิ่มได้ตามต้องการ';

  @override
  String get adminOidcAdd => 'เพิ่มผู้ให้บริการ';

  @override
  String get adminOidcRemove => 'นำผู้ให้บริการออก';

  @override
  String get adminOidcNew => 'ผู้ให้บริการใหม่';

  @override
  String get adminOidcId => 'รหัส';

  @override
  String get adminOidcIdHelp =>
      'ใช้ตัวอักษรพิมพ์เล็ก ตัวเลข และขีดกลาง เป็นส่วนหนึ่งของ URI เปลี่ยนเส้นทางและเปลี่ยนภายหลังไม่ได้';

  @override
  String get adminOidcIdInvalid =>
      'ใช้ตัวอักษรพิมพ์เล็ก ตัวเลข และขีดกลาง ไม่เกิน 32 ตัว โดยเริ่มด้วยตัวอักษรหรือตัวเลข';

  @override
  String get adminOidcIdTaken => 'มีผู้ให้บริการอื่นใช้รหัสนี้แล้ว';

  @override
  String get adminTrustEmail => 'เชื่อถืออีเมลจากผู้ให้บริการนี้';

  @override
  String get adminGoogleTrustEmailHelp =>
      'หากอีเมลของบัญชี Google มีบัญชีอยู่แล้ว จะลงชื่อเข้าใช้บัญชีนั้นได้ เมื่อปิด ผู้ใช้ต้องลงชื่อเข้าใช้ด้วยรหัสผ่านแล้วเพิ่ม Google ในการตั้งค่า';

  @override
  String get adminOidcTrustEmailHelp =>
      'ใช้กับผู้ให้บริการที่คุณดูแลหรือเชื่อถือให้ตรวจสอบอีเมลเท่านั้น เมื่อปิด ผู้มีบัญชีต้องลงชื่อเข้าใช้ด้วยรหัสผ่านแล้วเพิ่มผู้ให้บริการนี้ในการตั้งค่า';

  @override
  String get adminRequireVerified => 'ต้องยืนยันอีเมล';

  @override
  String get adminRequireVerifiedHelp =>
      'บัญชีใช้แอปไม่ได้จนกว่าจะยืนยันอีเมล และการลงชื่อเข้าใช้ที่เชื่อถือได้ด้วยอีเมลเดียวกันจะรับช่วงบัญชีที่ยังไม่ยืนยัน เมื่อปิด ผู้ใช้เลือกได้ว่าจะทำอย่างไร';

  @override
  String get adminRequireVerifiedUnused => 'ต้องเปิดการส่งอีเมล';

  @override
  String get adminSectionAndroid => 'ลิงก์แอป Android';

  @override
  String get adminSectionAndroidBody =>
      'แอป Android ที่สร้างสำหรับเซิร์ฟเวอร์นี้จะเปิดลิงก์ในแอป หากไม่ต้องการให้มีคำถาม ให้ใส่ลายนิ้วมือ SHA-256 ของใบรับรองที่ใช้เซ็นแอป';

  @override
  String get adminPublicUrl => 'ที่อยู่สาธารณะ';

  @override
  String get adminPublicUrlHelp =>
      'ที่อยู่ที่คนใช้เข้าถึงเซิร์ฟเวอร์นี้ ลิงก์กลุ่มและลิงก์ในอีเมลจะสร้างจากที่อยู่นี้';

  @override
  String get adminSourceUrl => 'ลิงก์ซอร์สโค้ด';

  @override
  String get adminSourceUrlHelp =>
      'ที่อยู่สำหรับดาวน์โหลดซอร์สโค้ดของเซิร์ฟเวอร์ ตามข้อกำหนดสัญญาอนุญาต (AGPL-3.0) เมื่อคุณใช้เวอร์ชันที่ดัดแปลง';

  @override
  String get adminAuthMode => 'การเข้าถึง';

  @override
  String get adminAuthModeLink => 'ลิงก์กลุ่ม';

  @override
  String get adminAuthModeLinkHelp => 'ไม่ต้องลงชื่อเข้าใช้ แค่มีลิงก์ส่วนตัวของกลุ่มก็พอ';

  @override
  String get adminAuthModeAccounts => 'บัญชี';

  @override
  String get adminAuthModeAccountsHelp =>
      'ผู้ใช้ลงชื่อเข้าใช้ และลิงก์ให้เฉพาะผู้ใช้ที่ลงชื่อเข้าใช้แล้วเข้าร่วมกลุ่ม';

  @override
  String get adminPasswordLogin => 'ลงชื่อเข้าใช้ด้วยอีเมลและรหัสผ่าน';

  @override
  String get adminPasswordForced =>
      'เปิดใช้อยู่จนกว่าจะเปิดการลงชื่อเข้าใช้ด้วย Google หรือ OpenID Connect เพื่อให้มีวิธีลงชื่อเข้าใช้เสมอ';

  @override
  String get adminSignup => 'ใครสร้างบัญชีได้บ้าง';

  @override
  String get adminSignupOpen => 'ทุกคน';

  @override
  String get adminSignupOpenHelp => 'ทุกคนที่เข้าถึงเซิร์ฟเวอร์นี้สมัครได้';

  @override
  String get adminSignupInvite => 'ผู้ได้รับเชิญ';

  @override
  String get adminSignupInviteHelp =>
      'เฉพาะคนที่ได้รับคำเชิญเข้ากลุ่มทางอีเมลสมัครได้ และต้องใช้อีเมลที่ส่งคำเชิญให้ ลิงก์กลุ่มอย่างเดียวใช้สมัครไม่ได้ ต้องเปิดใช้การส่งอีเมลด้วย';

  @override
  String get adminSignupClosed => 'ไม่มีใคร';

  @override
  String get adminSignupClosedHelp => 'ไม่มีใครสมัครได้ บัญชีเดิมยังใช้งานได้';

  @override
  String get adminSignupHelp => 'สร้างบัญชีแรกได้เสมอ';

  @override
  String get adminLinkGroups => 'เปิดกลุ่มด้วยลิงก์ได้';

  @override
  String get adminLinkGroupsHelp => 'สมาชิกกลุ่มอนุญาตให้ทุกคนที่มีลิงก์เข้ากลุ่มได้โดยไม่ต้องลงชื่อเข้าใช้';

  @override
  String get adminSmtpHost => 'เซิร์ฟเวอร์อีเมล';

  @override
  String get adminSmtpPort => 'พอร์ต';

  @override
  String get adminSmtpUser => 'ชื่อผู้ใช้';

  @override
  String get adminSmtpPassword => 'รหัสผ่าน';

  @override
  String get adminSmtpFrom => 'ผู้ส่ง';

  @override
  String get adminSmtpFromHint => 'Balnana <balnana@example.com>';

  @override
  String get adminClientId => 'รหัสไคลเอนต์';

  @override
  String get adminClientSecret => 'รหัสลับไคลเอนต์';

  @override
  String get adminOidcIssuer => 'URL ของผู้ให้บริการ';

  @override
  String get adminOidcName => 'ชื่อปุ่ม';

  @override
  String get adminOidcNameHelp => 'แสดงเป็น “ต่อด้วย …” ในหน้าลงชื่อเข้าใช้';

  @override
  String get adminFingerprints => 'ลายนิ้วมือใบรับรอง';

  @override
  String get adminFingerprintsHelp =>
      'SHA-256 คั่นด้วยจุลภาค ดูได้จาก keytool -list -v และ apksigner verify --print-certs';

  @override
  String get adminInvalidValue => 'ค่านี้ไม่ถูกต้อง';

  @override
  String get adminInvalidUrl => 'ใส่ที่อยู่แบบเต็มที่ขึ้นต้นด้วย https:// หรือ http://';

  @override
  String get adminInvalidFrom => 'ใส่ผู้ส่ง เช่น Balnana <balnana@example.com> โดยต้องมีอีเมล';

  @override
  String get adminInvalidPort => 'ใส่หมายเลขพอร์ตตั้งแต่ 1 ถึง 65535';

  @override
  String get adminInvalidRequired => 'ผู้ให้บริการลงชื่อเข้านี้ต้องใช้ค่านี้';

  @override
  String get adminInvalidFingerprint =>
      'ใส่ลายนิ้วมือ SHA-256 แต่ละรายการเป็นเลขฐานสิบหก 64 หลัก ใส่เครื่องหมายโคลอนได้';

  @override
  String get adminNeedsSignIn => 'บัญชีต้องมีวิธีลงชื่อเข้าใช้ เปิดอีเมลและรหัสผ่านหรือตั้งค่าผู้ให้บริการ';

  @override
  String get errorAdminRequired => 'เซสชันผู้ดูแลระบบหมดอายุ ลงชื่อเข้าใช้อีกครั้ง';

  @override
  String get errorAdminWrongPassword => 'รหัสผ่านไม่ถูกต้อง';

  @override
  String get errorInvalidSetupCode => 'รหัสตั้งค่าไม่ถูกต้อง ดูรหัสได้ในบันทึกของเซิร์ฟเวอร์';

  @override
  String get errorAlreadySetUp => 'ตั้งค่าเซิร์ฟเวอร์นี้แล้ว ลงชื่อเข้าใช้ด้วยรหัสผ่านผู้ดูแลระบบ';

  @override
  String get linkOpening => 'กำลังเปิดลิงก์…';

  @override
  String get linkForeignTitle => 'ลิงก์นี้เป็นของเซิร์ฟเวอร์อื่น';

  @override
  String linkForeignBody(String server) {
    return 'แอปนี้เชื่อมต่อกับ $server แต่ลิงก์เป็นของเซิร์ฟเวอร์อื่น เปลี่ยนเซิร์ฟเวอร์ในการตั้งค่าเพื่อเปิดลิงก์';
  }

  @override
  String get linkInvalidTitle => 'เปิดลิงก์นี้ไม่ได้';

  @override
  String get linkInvalidBody => 'แอปนี้ไม่รู้จักลิงก์ Balnana นี้';

  @override
  String get linkGoHome => 'ไปที่กลุ่ม';

  @override
  String get linkOpenInBrowser => 'เปิดในเบราว์เซอร์';

  @override
  String get privacyTitle => 'นโยบายความเป็นส่วนตัว';

  @override
  String get privacyIntro =>
      'Balnana เป็นซอฟต์แวร์โอเพนซอร์ส ผู้ดูแลเซิร์ฟเวอร์ที่แอปนี้เชื่อมต่ออยู่เป็นผู้กำหนดที่เก็บข้อมูลและรับผิดชอบข้อมูลของคุณ หน้านี้อธิบายว่าตัวซอฟต์แวร์จัดเก็บและทำอะไรบ้าง';

  @override
  String get privacyStoredTitle => 'จัดเก็บอะไรบ้าง';

  @override
  String get privacyStoredBody =>
      'กลุ่มที่คุณสร้างหรือเข้าร่วม ได้แก่ ชื่อกลุ่ม ชื่อและข้อมูลการรับเงินของสมาชิก ค่าใช้จ่าย การชำระเงิน บันทึก รูปใบเสร็จ และสถานที่ที่เพิ่มในค่าใช้จ่าย หากมีบัญชี จะจัดเก็บชื่อ อีเมลหรือชื่อผู้ใช้ ค่าแฮชของรหัสผ่าน (ไม่จัดเก็บรหัสผ่านจริง) และผู้ให้บริการที่ใช้ลงชื่อเข้าใช้ เช่น Google หากเปิดการแจ้งเตือน จะจัดเก็บตัวระบุอุปกรณ์และที่อยู่ที่บริการแจ้งเตือนส่งมาให้';

  @override
  String get privacyUseTitle => 'นำไปใช้อย่างไร';

  @override
  String get privacyUseBody =>
      'ใช้เพื่อให้แอปทำงานเท่านั้น ได้แก่ แสดงแต่ละกลุ่มให้สมาชิก คำนวณยอดคงเหลือ และส่งอีเมลกับการแจ้งเตือนที่จำเป็น เช่น ยืนยันอีเมล รีเซ็ตรหัสผ่าน และคำเชิญ แอปไม่มีโฆษณาหรือการวิเคราะห์ และไม่มีการขายข้อมูล';

  @override
  String get privacySharedTitle => 'ใครเห็นข้อมูลได้บ้าง';

  @override
  String get privacySharedBody =>
      'ทุกคนในกลุ่มเห็นสมาชิก ค่าใช้จ่าย และประวัติของกลุ่ม หากเปิดกลุ่มด้วยลิงก์ ทุกคนที่มีลิงก์ก็เปิดได้ การลงชื่อเข้าใช้ด้วย Google จะผ่าน Google ส่วนการแจ้งเตือน (เมื่อผู้ดูแลเปิดใช้) จะผ่านบริการแจ้งเตือนที่โทรศัพท์ใช้ ได้แก่ Google\'s Firebase Cloud Messaging หรือบริการ UnifiedPush ที่คุณติดตั้ง เช่น ntfy ในเว็บแอป การแจ้งเตือนจะผ่านบริการแจ้งเตือนของเบราว์เซอร์ เนื้อหาการแจ้งเตือนจะถูกเข้ารหัสระหว่างส่ง แผนที่จะโหลดภาพจากผู้ให้บริการแผนที่ที่ผู้ดูแลเลือก ซึ่งคือ OpenFreeMap เว้นแต่จะเปลี่ยน ผู้ให้บริการจะเห็นที่อยู่เครือข่ายและบริเวณที่คุณดู แอปจะอ่านตำแหน่งของคุณเมื่อแตะ “ใช้ตำแหน่งปัจจุบัน” เท่านั้น และบันทึกเฉพาะจุดที่คุณเลือกเก็บ';

  @override
  String get privacyDeviceTitle => 'บนอุปกรณ์นี้';

  @override
  String get privacyDeviceBody =>
      'แอปเก็บที่อยู่เซิร์ฟเวอร์ การตั้งค่า และสำเนากลุ่มของคุณไว้ใช้ตอนออฟไลน์ การถอนการติดตั้งแอปจะลบข้อมูลเหล่านี้ ค่าใช้จ่ายและการชำระเงินที่เพิ่มตอนออฟไลน์จะรออยู่ที่นี่จนกว่าจะอัปโหลด';

  @override
  String get privacyDeleteTitle => 'การลบข้อมูล';

  @override
  String get privacyDeleteBody =>
      'คุณลบบัญชีได้ในการตั้งค่า จากนั้นชื่อของคุณจะยังอยู่ในกลุ่มในฐานะสมาชิกที่ยังไม่มีใครรับช่วง เพื่อให้ยอดคงเหลือยังรวมกันได้ และกลุ่มที่ไม่มีคนอื่นเข้าถึงจะถูกลบไปด้วย สมาชิกทุกคนในกลุ่มลบทั้งกลุ่มได้ในการตั้งค่ากลุ่ม กลุ่มที่ลบและรูปถ่ายของค่าใช้จ่ายที่ลบจะถูกลบถาวรหลังจาก 30 วัน หากต้องการทำอย่างอื่น โปรดติดต่อผู้ดูแลเซิร์ฟเวอร์';

  @override
  String get privacyOperatorPolicy => 'นโยบายความเป็นส่วนตัวของผู้ดูแล';

  @override
  String get privacyLink => 'ความเป็นส่วนตัว';

  @override
  String get accountEmailAdd => 'เพิ่มอีเมล';

  @override
  String get accountEmailChange => 'เปลี่ยนอีเมล';

  @override
  String get accountEmailNew => 'อีเมล';

  @override
  String get accountEmailVerifyNote =>
      'เราจะส่งลิงก์เพื่อยืนยันอีเมลใหม่ อีเมลปัจจุบันยังคงใช้จนกว่าจะยืนยัน';

  @override
  String get accountEmailPendingTitle => 'ยืนยันอีเมลใหม่';

  @override
  String accountEmailPendingHelp(String email) {
    return '$email จะใช้แทนที่อยู่อีเมลปัจจุบันเมื่อคุณเปิดลิงก์ที่ส่งไป แตะเพื่อส่งอีกครั้ง';
  }

  @override
  String get accountEmailRemoveNote => 'เว้นว่างไว้เพื่อนำอีเมลออก คุณยังลงชื่อเข้าใช้ด้วยชื่อผู้ใช้ได้';

  @override
  String get accountEmailSaved => 'บันทึกอีเมลแล้ว';

  @override
  String get accountEmailRemoved => 'นำอีเมลออกแล้ว';

  @override
  String get accountConfirmPassword => 'รหัสผ่านของคุณ';

  @override
  String get accountConfirmPasswordHelp => 'เพื่อยืนยันว่าเป็นคุณ';

  @override
  String get errorEmailNeeded => 'คุณลงชื่อเข้าใช้ด้วยอีเมล จึงนำอีเมลออกไม่ได้';

  @override
  String get accountDelete => 'ลบบัญชี';

  @override
  String get accountDeleteHelp => 'นำบัญชีของคุณออกจากเซิร์ฟเวอร์นี้';

  @override
  String get accountDeleteTitle => 'ลบบัญชีของคุณไหม?';

  @override
  String get accountDeleteBody =>
      'บัญชีของคุณจะถูกลบถาวรและคุณจะออกจากระบบ ชื่อของคุณจะยังอยู่ในกลุ่มในฐานะสมาชิกที่ยังไม่มีใครรับช่วง เพื่อให้ยอดคงเหลือยังรวมกันได้ กลุ่มที่ไม่มีคนอื่นอยู่จะถูกลบ';

  @override
  String get accountDeleteAction => 'ลบถาวร';

  @override
  String get accountDeleted => 'ลบบัญชีของคุณแล้ว';

  @override
  String get accountDeletePageSignedOut => 'ลงชื่อเข้าใช้เพื่อลบบัญชีของคุณบนเซิร์ฟเวอร์นี้';

  @override
  String get accountDeletePageLinkMode =>
      'เซิร์ฟเวอร์นี้ไม่มีบัญชี แค่มีลิงก์กลุ่มก็เข้าถึงได้ หากต้องการลบกลุ่มพร้อมทุกอย่าง ให้เปิดการตั้งค่ากลุ่มแล้วเลือกลบกลุ่ม';

  @override
  String get groupDelete => 'ลบกลุ่ม';

  @override
  String get groupDeleteHelp => 'ลบกลุ่มพร้อมค่าใช้จ่ายทั้งหมดสำหรับทุกคน';

  @override
  String groupDeleteTitle(String name) {
    return 'ลบ $name ไหม?';
  }

  @override
  String get groupDeleteBody =>
      'กลุ่ม ค่าใช้จ่าย การชำระเงิน และประวัติทั้งหมดจะถูกลบสำหรับทุกคน ย้อนกลับไม่ได้ พิมพ์ชื่อกลุ่มเพื่อยืนยัน';

  @override
  String get groupDeleteName => 'ชื่อกลุ่ม';

  @override
  String get groupDeleteAction => 'ลบถาวร';

  @override
  String get groupDeleted => 'ลบกลุ่มแล้ว';

  @override
  String get expenseDiscardTitle => 'ทิ้งการเปลี่ยนแปลงไหม?';

  @override
  String get expenseDiscardBody => 'ยังไม่ได้บันทึกการเปลี่ยนแปลงค่าใช้จ่ายนี้';

  @override
  String get expenseDiscard => 'ทิ้ง';

  @override
  String get adminPrivacyUrl => 'ลิงก์นโยบายความเป็นส่วนตัว';

  @override
  String get adminPrivacyUrlHelp =>
      'นโยบายความเป็นส่วนตัวของคุณ ซึ่งร้านค้าแอปต้องการ หากเว้นว่าง แอปจะแสดงนโยบายทั่วไปเกี่ยวกับข้อมูลที่ Balnana จัดเก็บ';

  @override
  String get adminMapTiles => 'แผนที่แบบไทล์';

  @override
  String get adminMapSource => 'แหล่งที่มาของแผนที่';

  @override
  String get adminMapSourceStyle => 'รูปแบบเวกเตอร์';

  @override
  String get adminMapSourceStyleHelp =>
      'แผนที่ที่วาดจากรูปแบบ MapLibre เช่น OpenFreeMap ซึ่งใช้ฟรีและไม่ต้องใช้คีย์';

  @override
  String get adminMapSourceTiles => 'ไทล์ภาพ';

  @override
  String get adminMapSourceTilesHelp => 'แผนที่ที่แสดงจากภาพไทล์ เช่น OpenStreetMap';

  @override
  String get adminMapSourceOff => 'ปิด';

  @override
  String get adminMapSourceOffHelp => 'ไม่มีแผนที่ ค่าใช้จ่ายยังเก็บชื่อสถานที่และพิกัด';

  @override
  String get adminMapStyle => 'URL รูปแบบแผนที่';

  @override
  String get adminMapStyleHelp =>
      'ที่อยู่ของ MapLibre style.json เช่น Liberty (ค่าเริ่มต้น), Bright หรือ Positron ของ OpenFreeMap';

  @override
  String get adminMapTilesHelp =>
      'เทมเพลต URL ของไทล์ภาพที่มี z, x และ y ในวงเล็บปีกกา เช่น ค่าเริ่มต้น เซิร์ฟเวอร์ของ OpenStreetMap ใช้ได้เฉพาะงานเบา เซิร์ฟเวอร์ที่มีผู้ใช้มากควรใช้ผู้ให้บริการไทล์';

  @override
  String get adminMapAttribution => 'เครดิตแผนที่';

  @override
  String get adminMapAttributionHelp =>
      'แสดงบนทุกแผนที่ตามข้อกำหนดของผู้ให้บริการ หากเว้นว่าง รูปแบบแผนที่จะแสดงเครดิตที่กำหนดไว้ ส่วนไทล์จะแสดงเครดิต OpenStreetMap';

  @override
  String get adminSectionRates => 'อัตราแลกเปลี่ยน';

  @override
  String get adminSectionRatesBody =>
      'เมื่อรายจ่ายจ่ายด้วยสกุลเงินอื่น แอปจะเริ่มจากอัตราล่าสุด อัตรามาจาก Frankfurter ซึ่งเป็นอัตราอ้างอิงฟรีของธนาคารกลางยุโรป หรือจาก Open Exchange Rates เมื่อมี App ID เซิร์ฟเวอร์จะถามไม่เกินชั่วโมงละครั้ง';

  @override
  String get adminExchangeRates => 'ค้นหาอัตราแลกเปลี่ยน';

  @override
  String get adminExchangeRatesHelp => 'เมื่อปิด ผู้ใช้ต้องพิมพ์อัตราเองทุกครั้ง';

  @override
  String get adminOxrAppId => 'App ID ของ Open Exchange Rates';

  @override
  String get adminOxrAppIdHelp =>
      'ไม่บังคับ หากมี อัตราจะมาจาก Open Exchange Rates ซึ่งมีสกุลเงินมากกว่า แผนฟรีก็เพียงพอ หากไม่มี จะมาจาก Frankfurter';

  @override
  String get adminInvalidMapTiles => 'ใส่เทมเพลต URL แบบ http(s) ที่มี z, x และ y ในวงเล็บปีกกา';

  @override
  String get adminUsers => 'บัญชี';

  @override
  String get adminUsersSearch => 'ค้นหาด้วยชื่อ อีเมล หรือชื่อผู้ใช้';

  @override
  String adminUsersShown(int shown, int total) {
    return '$shown จาก $total บัญชี';
  }

  @override
  String adminUsersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count บัญชี', one: '1 บัญชี');
    return '$_temp0';
  }

  @override
  String get adminUsersEmpty => 'ไม่พบบัญชีที่ตรงกัน';

  @override
  String adminUserGroups(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count กลุ่ม',
      one: '1 กลุ่ม',
      zero: 'ไม่มีกลุ่ม',
    );
    return '$_temp0';
  }

  @override
  String get adminUserUnverified => 'ยังไม่ยืนยัน';

  @override
  String adminUserDeleteTitle(String name) {
    return 'ลบบัญชีของ $name ไหม?';
  }

  @override
  String get adminUserDeleteBody =>
      'บัญชีจะถูกลบถาวรและออกจากระบบทุกที่ ชื่อจะยังอยู่ในกลุ่มในฐานะสมาชิกที่ยังไม่มีใครรับช่วง กลุ่มที่ไม่มีคนอื่นอยู่จะถูกลบ';

  @override
  String get adminUserDeleted => 'ลบบัญชีแล้ว';

  @override
  String get commonDone => 'เสร็จ';

  @override
  String get crowdSearch => 'ค้นหาคน';

  @override
  String get crowdNoMatch => 'ไม่พบคนที่ตรงกัน';

  @override
  String get crowdAll => 'ทั้งหมด';

  @override
  String get crowdNone => 'ไม่มี';

  @override
  String crowdChosen(int count, int total) {
    return 'เลือกแล้ว $count จาก $total';
  }

  @override
  String crowdShowMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'อีก $count คน', one: 'อีก 1 คน');
    return '$_temp0';
  }

  @override
  String get crowdShowFewer => 'แสดงน้อยลง';

  @override
  String get crowdSort => 'เรียงลำดับ';

  @override
  String crowdShowAll(int count) {
    return 'แสดงทั้งหมด $count คน';
  }

  @override
  String get crowdBalances => 'ยอดคงเหลือของทุกคน';

  @override
  String get crowdSomeoneElse => 'คนอื่น';

  @override
  String get crowdChoosePayers => 'เลือกคนจ่าย';

  @override
  String get crowdFilterTitle => 'ค่าใช้จ่ายของใคร?';

  @override
  String get myGroupsTitle => 'ลิงก์กลุ่มของฉัน';

  @override
  String get myGroupsExport => 'ส่งออกกลุ่มของฉัน';

  @override
  String get myGroupsExportHelp => 'คัดลอกลิงก์กลุ่มเพื่อสำรองหรือย้ายไปอุปกรณ์อื่น';

  @override
  String get myGroupsPrivate => 'เก็บลิงก์เหล่านี้ไว้เป็นส่วนตัว ทุกคนที่มีลิงก์เปิดกลุ่มได้';

  @override
  String get myGroupsCopy => 'คัดลอกลิงก์';

  @override
  String get myGroupsImport => 'นำเข้ากลุ่ม';

  @override
  String get myGroupsImportHelp =>
      'วางลิงก์กลุ่มจากเซิร์ฟเวอร์นี้ บรรทัดละหนึ่งลิงก์ กลุ่มที่มีอยู่จะยังคงลำดับและข้อมูลเดิม';

  @override
  String get myGroupsLinks => 'ลิงก์กลุ่ม';

  @override
  String get myGroupsImportAction => 'นำเข้าลิงก์';

  @override
  String get myGroupsInvalid => 'ใส่ลิงก์กลุ่มที่ถูกต้อง บรรทัดละหนึ่งลิงก์ ไม่มีการนำเข้า';

  @override
  String get myGroupsServerChanged =>
      'เซิร์ฟเวอร์ที่เลือกเปลี่ยนไป ปิดหน้าต่างนี้แล้วนำเข้าลิงก์บนเซิร์ฟเวอร์ของลิงก์นั้น';

  @override
  String myGroupsLimit(int count) {
    return 'เก็บลิงก์กลุ่มได้ไม่เกิน $count ลิงก์ต่อเซิร์ฟเวอร์ ไม่มีการนำเข้า';
  }

  @override
  String myGroupsImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'นำเข้าลิงก์กลุ่มใหม่ $count ลิงก์แล้ว',
      one: 'นำเข้าลิงก์กลุ่มใหม่ 1 ลิงก์แล้ว',
      zero: 'บันทึกกลุ่มเหล่านี้ไว้แล้ว',
    );
    return '$_temp0';
  }

  @override
  String get repeatSection => 'ทำซ้ำ';

  @override
  String get repeatNever => 'ไม่ทำซ้ำ';

  @override
  String get repeatDaily => 'ทุกวัน';

  @override
  String get repeatWeekly => 'ทุกสัปดาห์';

  @override
  String get repeatMonthly => 'ทุกเดือน';

  @override
  String get repeatYearly => 'ทุกปี';

  @override
  String get repeatEvery => 'ทุกๆ';

  @override
  String repeatUnitDay(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'วัน', one: 'วัน');
    return '$_temp0';
  }

  @override
  String repeatUnitWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'สัปดาห์', one: 'สัปดาห์');
    return '$_temp0';
  }

  @override
  String repeatUnitMonth(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'เดือน', one: 'เดือน');
    return '$_temp0';
  }

  @override
  String repeatUnitYear(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'ปี', one: 'ปี');
    return '$_temp0';
  }

  @override
  String repeatIntervalDay(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'ทุก $count วัน', one: 'ทุกวัน');
    return '$_temp0';
  }

  @override
  String repeatIntervalWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ทุก $count สัปดาห์',
      one: 'ทุกสัปดาห์',
    );
    return '$_temp0';
  }

  @override
  String repeatIntervalMonth(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ทุก $count เดือน',
      one: 'ทุกเดือน',
    );
    return '$_temp0';
  }

  @override
  String repeatIntervalYear(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'ทุก $count ปี', one: 'ทุกปี');
    return '$_temp0';
  }

  @override
  String get repeatEndNone => 'ไม่มีวันสิ้นสุด';

  @override
  String repeatEndOn(String date) {
    return 'จนถึง $date';
  }

  @override
  String get repeatEndClear => 'นำวันสิ้นสุดออก';

  @override
  String get repeatHelp =>
      'เพิ่มเข้ากลุ่มโดยอัตโนมัติในแต่ละวันที่เริ่มจากวันที่ด้านบน รายการที่เลยกำหนดแล้วจะถูกเพิ่มเมื่อบันทึก';

  @override
  String get repeatCustom => 'กำหนดการแบบกำหนดเอง';

  @override
  String get repeatDropReceiptTitle => 'นำใบเสร็จออกไหม?';

  @override
  String get repeatDropReceiptBody =>
      'ค่าใช้จ่ายที่ทำซ้ำแนบใบเสร็จไม่ได้ แต่เพิ่มใบเสร็จให้ค่าใช้จ่ายแต่ละรายการที่สร้างขึ้นได้';

  @override
  String get repeatDropReceiptAction => 'ทำซ้ำ';

  @override
  String get recurringTitle => 'ค่าใช้จ่ายประจำ';

  @override
  String get recurringHelp => 'ค่าใช้จ่ายที่เพิ่มให้อัตโนมัติตามกำหนด';

  @override
  String get recurringEmptyTitle => 'ยังไม่มีค่าใช้จ่ายประจำ';

  @override
  String get recurringEmptyBody =>
      'ค่าเช่า ค่าสมาชิก และค่าใช้จ่ายอื่นๆ ที่เกิดซ้ำ เพิ่มให้อัตโนมัติในแต่ละวันที่กำหนดได้';

  @override
  String get recurringAdd => 'เพิ่มค่าใช้จ่ายประจำ';

  @override
  String get recurringEdit => 'แก้ไขค่าใช้จ่ายประจำ';

  @override
  String recurringNext(String date) {
    return 'ครั้งถัดไป $date';
  }

  @override
  String get recurringPaused => 'หยุดชั่วคราว';

  @override
  String get recurringEnded => 'สิ้นสุดแล้ว';

  @override
  String get recurringPause => 'หยุดชั่วคราว';

  @override
  String get recurringResume => 'ทำต่อ';

  @override
  String get recurringDelete => 'ลบ';

  @override
  String get recurringDeleteTitle => 'หยุดทำซ้ำไหม?';

  @override
  String recurringDeleteBody(String title) {
    return 'จะไม่เพิ่ม “$title” อีก ค่าใช้จ่ายที่เพิ่มไปแล้วจะยังอยู่';
  }

  @override
  String get recurringDeleted => 'ลบค่าใช้จ่ายประจำแล้ว';

  @override
  String get recurringFromSchedule => 'เพิ่มโดยค่าใช้จ่ายประจำ';

  @override
  String get recurringOpen => 'เปลี่ยนกำหนดการ';

  @override
  String get recurringMissing => 'ค่าใช้จ่ายประจำถูกลบหรือไม่พร้อมใช้งานแล้ว';

  @override
  String get errorTooManyDue => 'วันเริ่มต้นย้อนหลังเกินไป จะมีการเพิ่มค่าใช้จ่ายมากกว่า 100 รายการพร้อมกัน';

  @override
  String get errorInvalidEnd => 'วันสิ้นสุดต้องไม่มาก่อนวันเริ่มต้น';

  @override
  String get errorInvalidRepeat => 'ทำซ้ำทุก 1 ถึง 999 วัน สัปดาห์ เดือน หรือปี';

  @override
  String get errorRecurringConflict =>
      'มีคนอื่นแก้ไขค่าใช้จ่ายประจำนี้ระหว่างที่คุณแก้ โหลดใหม่เพื่อดูการเปลี่ยนแปลง';

  @override
  String activityRecurringCreated(String who, String title) {
    return '$who ตั้งให้ “$title” ทำซ้ำ';
  }

  @override
  String activityRecurringUpdated(String who, String title) {
    return '$who เปลี่ยนค่าใช้จ่ายประจำ “$title”';
  }

  @override
  String activityRecurringPaused(String who, String title) {
    return '$who หยุดค่าใช้จ่ายประจำ “$title” ชั่วคราว';
  }

  @override
  String activityRecurringPausedMemberLeft(String title) {
    return 'หยุดค่าใช้จ่ายประจำ “$title” ชั่วคราว เพราะสมาชิกในค่าใช้จ่ายนี้ออกจากกลุ่ม';
  }

  @override
  String activityRecurringPausedFailed(String title) {
    return 'หยุดค่าใช้จ่ายประจำ “$title” ชั่วคราว เพราะเพิ่มรายการไม่ได้';
  }

  @override
  String activityRecurringResumed(String who, String title) {
    return '$who ทำค่าใช้จ่ายประจำ “$title” ต่อ';
  }

  @override
  String activityRecurringDeleted(String who, String title) {
    return '$who หยุดค่าใช้จ่ายประจำ “$title”';
  }

  @override
  String activityRecurringAdded(String title, String amount) {
    return 'เพิ่ม “$title” ($amount) โดยอัตโนมัติแล้ว';
  }

  @override
  String get expenseRecurring => 'เพิ่มโดยค่าใช้จ่ายประจำ';

  @override
  String get adminPlans => 'แพ็กเกจ';

  @override
  String get adminPayments => 'การชำระเงิน';

  @override
  String get adminSectionBilling => 'แพ็กเกจและการชำระเงิน';

  @override
  String get adminSectionBillingBody =>
      'แพ็กเกจช่วยเพิ่มขีดจำกัดของสิ่งที่เซิร์ฟเวอร์นี้เก็บไว้ การหารค่าใช้จ่ายและการเคลียร์ยอดยังคงฟรี';

  @override
  String get adminBillingOn => 'แพ็กเกจและขีดจำกัด';

  @override
  String get adminBillingOnHelp => 'เมื่อปิด เซิร์ฟเวอร์นี้จะไม่จำกัดสิ่งใดและไม่แสดงแพ็กเกจ';

  @override
  String get adminBillingNeedsAccounts => 'แพ็กเกจต้องใช้บัญชี: เปลี่ยนโหมดการเข้าถึงเป็นบัญชีก่อน';

  @override
  String get adminKofiUrl => 'หน้า Ko-fi';

  @override
  String get adminKofiUrlHelp =>
      'หน้าที่ผู้ใช้ไปชำระเงิน เฉพาะรุ่นที่อนุญาตการชำระเงินภายนอกเท่านั้นที่ลิงก์มาที่นี่';

  @override
  String adminKofiWebhook(String url) {
    return 'URL ของ Webhook สำหรับใส่ใน Ko-fi: $url';
  }

  @override
  String get adminKofiToken => 'โทเค็นยืนยันของ Ko-fi';

  @override
  String get adminKofiTokenHelp => 'แสดงอยู่ในหน้า Webhook ของ Ko-fi หากไม่มี เซิร์ฟเวอร์นี้จะไม่สนใจ Ko-fi';

  @override
  String adminUserPlanUntil(String plan, String date) {
    return '$plan ถึง $date';
  }

  @override
  String get errorReceiptUploadsDisabled => 'แพ็กเกจของคุณไม่อนุญาตให้อัปโหลดรูป';

  @override
  String get adminAutomaticPlans => 'แพ็กเกจอัตโนมัติ';

  @override
  String get adminAutomaticPlansHelp =>
      'บัญชีจะใช้แพ็กเกจตามสถานะการยืนยันอีเมลโดยอัตโนมัติ เมื่อยืนยันอีเมลแล้วแพ็กเกจจะเปลี่ยนทันที แพ็กเกจที่ชำระเงินหรือมอบให้ด้วยตนเองจะมีลำดับก่อน ตั้งรูปเป็น 0 เพื่อปิดการอัปโหลด รวมถึงในกลุ่มที่แพ็กเกจของสมาชิกคนอื่นครอบคลุม';

  @override
  String get adminUnverifiedPlan => 'ยังไม่ได้ยืนยันอีเมล';

  @override
  String get adminVerifiedPlan => 'ยืนยันอีเมลแล้ว';

  @override
  String get adminPlansHelp =>
      'ขีดจำกัดใหม่มีผลกับสิ่งที่เพิ่มหลังจากนี้ ส่วนของเดิมยังอยู่ เว้นว่างไว้หากไม่จำกัด';

  @override
  String get adminPlanAdd => 'เพิ่มแพ็กเกจ';

  @override
  String adminPlanDefaultName(String name) {
    return '$name (ค่าเริ่มต้น)';
  }

  @override
  String adminPlanLimit(String label, String value) {
    return '$label: $value';
  }

  @override
  String adminPlanDays(int count) {
    return 'จำนวนวัน: $count';
  }

  @override
  String get adminProductsSection => 'สินค้า';

  @override
  String get adminProductsHelp =>
      'การชำระเงิน Ko-fi จะไปที่สินค้าที่มีรหัสสินค้าในร้านตรงกัน หรือถ้าไม่มี จะไปที่สินค้าที่ไม่มีรหัสซึ่งยอดเงินถึง สินค้า PayPal เป็นแผนการสมัครสมาชิกหรือการชำระครั้งเดียว';

  @override
  String get adminProductAdd => 'เพิ่มสินค้า';

  @override
  String get adminProductEdit => 'แก้ไขสินค้า';

  @override
  String adminProductAnyPayment(String amount) {
    return 'การชำระเงินใด ๆ ตั้งแต่ $amount';
  }

  @override
  String get adminProductName => 'รหัสสินค้าในร้าน';

  @override
  String get adminProductNameHelp =>
      'ส่วนท้ายของลิงก์สินค้า ko-fi.com/s/<รหัส> เว้นว่างไว้เพื่อจับคู่ทิปตามยอดเงิน';

  @override
  String get adminProductPlan => 'แพ็กเกจ';

  @override
  String get adminProductDays => 'จำนวนวัน';

  @override
  String get adminProductDaysHelp =>
      'ระยะเวลาของการชำระเงินหนึ่งครั้ง การชำระอีกครั้งจะบวกเพิ่มจากเวลาที่เหลือ';

  @override
  String get adminProductMinAmount => 'จำนวนเงินขั้นต่ำ';

  @override
  String get adminProductCurrency => 'รหัสสกุลเงิน';

  @override
  String get adminPlanId => 'ID';

  @override
  String get adminPlanIdHelp => 'อักษรตัวเล็ก ตัวเลข และขีดกลาง เปลี่ยนภายหลังไม่ได้';

  @override
  String get adminPlanName => 'ชื่อ';

  @override
  String get adminPlanRank => 'อันดับ';

  @override
  String get adminPlanRankHelp => 'บัญชีที่มีหลายแพ็กเกจจะได้แพ็กเกจที่อันดับสูงสุด';

  @override
  String get adminPlanDefault => 'แพ็กเกจเริ่มต้น';

  @override
  String get adminPlanDefaultHelp => 'สำหรับทุกบัญชีที่ไม่มีแพ็กเกจอื่น';

  @override
  String get adminPlanRemindersHelp => 'กลุ่มในแพ็กเกจนี้เตือนให้ชำระเงินผ่านการแจ้งเตือนได้';

  @override
  String adminPlanRemoveTitle(String name) {
    return 'ลบ $name หรือไม่';
  }

  @override
  String adminPlanRemoveBody(String products) {
    return 'ผลิตภัณฑ์ของแพ็กเกจนี้จะถูกลบไปด้วยและซื้อไม่ได้อีก: $products';
  }

  @override
  String get adminEntitlementGranted => 'ผู้ดูแลเป็นผู้ให้';

  @override
  String get adminEntitlementRevoked => 'เพิกถอนแล้ว';

  @override
  String get adminEntitlementForever => 'ไม่มีวันสิ้นสุด';

  @override
  String adminEntitlementUntil(String date) {
    return 'ถึง $date';
  }

  @override
  String adminEntitlementEnded(String date) {
    return 'สิ้นสุดเมื่อ $date';
  }

  @override
  String get adminEntitlementsEmpty => 'บัญชีนี้ยังไม่มีแพ็กเกจ';

  @override
  String get adminEntitlementRevoke => 'เพิกถอน';

  @override
  String adminEntitlementRevokeTitle(String plan) {
    return 'เพิกถอน $plan หรือไม่';
  }

  @override
  String adminEntitlementRevokeBody(String user) {
    return '$user จะเสียแพ็กเกจนี้ทันที และย้อนกลับไม่ได้';
  }

  @override
  String get adminEntitlementNote => 'หมายเหตุ';

  @override
  String get adminEntitlementGrant => 'ให้แพ็กเกจ';

  @override
  String get adminPaymentApplied => 'นำไปใช้แล้ว';

  @override
  String get adminPaymentUnclaimed => 'ยังไม่มีผู้รับ';

  @override
  String get adminPaymentUnmatched => 'ไม่ตรงกับสินค้า';

  @override
  String get adminPaymentRefunded => 'คืนเงินแล้ว';

  @override
  String get adminPaymentsAll => 'ทั้งหมด';

  @override
  String adminPaymentsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count รายการชำระเงิน');
    return '$_temp0';
  }

  @override
  String get adminPaymentsEmpty => 'ไม่มีการชำระเงิน';

  @override
  String get adminPaymentAssigned => 'ให้แพ็กเกจแก่บัญชีแล้ว';

  @override
  String get adminPaymentAssign => 'ให้แก่บัญชี';

  @override
  String get adminPaymentPickUser => 'เลือกบัญชี';

  @override
  String get errorBillingOff => 'เซิร์ฟเวอร์นี้ไม่มีแพ็กเกจ';

  @override
  String get errorAlreadySponsored => 'สมาชิกคนอื่นอัปเกรดกลุ่มนี้แล้ว';

  @override
  String get errorPlanInUse => 'ยังมีบัญชีหรือสินค้าที่ใช้แพ็กเกจนี้';

  @override
  String get errorPaymentApplied => 'การชำระเงินนี้ถูกนำไปใช้แล้ว';

  @override
  String get errorPaymentNotFound =>
      'ยังไม่มีการชำระเงินด้วยรหัสนี้ หากเพิ่งชำระ โปรดลองอีกครั้งในอีกหนึ่งนาที';

  @override
  String get errorPaymentNoPlan => 'การชำระเงินนี้ไม่ตรงกับแพ็กเกจใด โปรดให้ผู้ดูแลเซิร์ฟเวอร์ดำเนินการให้';

  @override
  String get errorPaymentRefunded => 'การชำระเงินนี้ได้รับเงินคืนแล้ว';

  @override
  String get errorPayPalSubscribed => 'คุณมีการสมัครสมาชิกนี้อยู่แล้ว';

  @override
  String get errorPayPalUnavailable => 'ไม่สามารถติดต่อ PayPal ได้ในขณะนี้ โปรดลองอีกครั้งภายหลัง';

  @override
  String get errorInvalidPlan => 'ตรวจสอบการตั้งค่าแพ็กเกจ มีบางอย่างไม่ถูกต้อง';

  @override
  String errorLimitReceipts(int max) {
    return 'กลุ่มนี้ถึงขีดจำกัด $max รูปใบเสร็จแล้ว';
  }

  @override
  String errorLimitRecurring(int max) {
    return 'กลุ่มนี้ถึงขีดจำกัด $max รายการค่าใช้จ่ายประจำแล้ว';
  }

  @override
  String errorLimitJoinedGroups(int max) {
    return 'คุณถึงขีดจำกัด $max กลุ่มแล้ว';
  }

  @override
  String errorLimitMembers(int max) {
    return 'กลุ่มนี้ถึงขีดจำกัด $max คนแล้ว';
  }

  @override
  String errorLimitSponsored(int max) {
    return 'แพ็กเกจของคุณอัปเกรดได้ไม่เกิน $max กลุ่ม';
  }

  @override
  String get errorLimitReminders => 'แพ็กเกจของกลุ่มนี้ไม่มีการเตือนชำระเงิน';

  @override
  String get errorLimitOther => 'คุณถึงขีดจำกัดของเซิร์ฟเวอร์นี้แล้ว';

  @override
  String get planTitle => 'แพ็กเกจ';

  @override
  String get planUnlimited => 'ไม่จำกัด';

  @override
  String planUntil(String date) {
    return 'ถึง $date';
  }

  @override
  String get planSettingsHelp => 'สิ่งที่เซิร์ฟเวอร์นี้เก็บไว้ให้คุณ';

  @override
  String get planIntro =>
      'การหารและการเคลียร์ยอดฟรีเสมอ แพ็กเกจเปลี่ยนแค่ปริมาณที่เซิร์ฟเวอร์นี้เก็บไว้ให้คุณ';

  @override
  String planUsage(int used, int limit) {
    return '$used จาก $limit';
  }

  @override
  String planUsed(int used) {
    return 'ใช้แล้ว $used';
  }

  @override
  String get planLimits => 'ขีดจำกัด';

  @override
  String get planLimitReceipts => 'รูปใบเสร็จต่อกลุ่ม';

  @override
  String get planLimitRecurring => 'ค่าใช้จ่ายประจำต่อกลุ่ม';

  @override
  String get planLimitJoinedGroups => 'กลุ่มที่คุณอยู่';

  @override
  String get planLimitMembers => 'จำนวนคนต่อกลุ่ม';

  @override
  String get planLimitSponsored => 'กลุ่มที่อัปเกรดแล้ว';

  @override
  String get planLimitReminders => 'การเตือนชำระเงิน';

  @override
  String get planIncluded => 'มี';

  @override
  String get planNotIncluded => 'ไม่มี';

  @override
  String get planGet => 'รับแพ็กเกจ';

  @override
  String get planKofi => 'Ko-fi';

  @override
  String get planKofiHelp => 'ซื้อแผนบน Ko-fi แล้วเพิ่มการชำระเงินที่นี่ด้วยรหัสธุรกรรม';

  @override
  String get planPaymentClaim => 'เพิ่มการชำระเงิน Ko-fi';

  @override
  String get planPaymentClaimHelp => 'ใช้รหัสธุรกรรมจากใบเสร็จของ Ko-fi';

  @override
  String get planPaymentClaimField => 'รหัสธุรกรรมหรือลิงก์การชำระเงิน';

  @override
  String get planPaymentClaimAction => 'เพิ่มการชำระเงิน';

  @override
  String get planPaymentClaimed => 'เพิ่มการชำระเงินแล้ว';

  @override
  String planPayPalDays(int days) {
    return '$days วัน';
  }

  @override
  String get planPayPalManage => 'จัดการการสมัครสมาชิก PayPal';

  @override
  String get planPayPalManageHelp => 'เปลี่ยนหรือยกเลิกบน PayPal';

  @override
  String get planPayPalDone => 'ได้รับการชำระเงินแล้ว แผนของคุณอัปเดตแล้ว';

  @override
  String get planPayPalPending => 'PayPal ยังประมวลผลการชำระเงินอยู่ แผนของคุณจะอัปเดตเมื่อเสร็จสิ้น';

  @override
  String get planPayPalCancelled => 'ยกเลิกการชำระเงินแล้ว';

  @override
  String get planPayPalFailed => 'การชำระเงิน PayPal ไม่สำเร็จ';

  @override
  String groupSponsor(String plan) {
    return 'อัปเกรดกลุ่มนี้เป็น $plan';
  }

  @override
  String groupSponsoredBy(String name) {
    return 'อัปเกรดโดย $name';
  }

  @override
  String get groupPlanReceipts => 'รูปใบเสร็จ';

  @override
  String get accountDeletePlayNote =>
      'การสมัครสมาชิก Google Play ไม่สิ้นสุดพร้อมบัญชีของคุณ โปรดยกเลิกใน Google Play ก่อน';

  @override
  String get planPlayManage => 'จัดการการสมัครสมาชิก';

  @override
  String get planPlayManageHelp => 'เปลี่ยนหรือยกเลิกใน Google Play';

  @override
  String get planPlayFailed => 'Google Play ทำรายการซื้อไม่สำเร็จ';

  @override
  String get planPlayPending => 'กำลังดำเนินการชำระเงินของคุณ แพ็กเกจจะเริ่มเมื่อเสร็จสิ้น';

  @override
  String get planPlayOnHold =>
      'การชำระเงินครั้งล่าสุดไม่สำเร็จ โปรดอัปเดตวิธีการชำระเงินใน Google Play เพื่อใช้แพ็กเกจนี้ต่อ';

  @override
  String get planPlayHeldElsewhere =>
      'บัญชี Google Play นี้มีการสมัครสมาชิกอยู่แล้ว ซึ่งอาจเป็นของบัญชี Balnana อื่น';

  @override
  String get planPlayUnavailable => 'เชื่อมต่อ Google Play ไม่ได้ โปรดลองอีกครั้งภายหลัง';

  @override
  String get errorInvalidPurchase => 'Google Play ไม่รู้จักการซื้อนี้';

  @override
  String get errorPlayOtherAccount =>
      'การสมัครสมาชิกนี้เป็นของบัญชีอื่น โปรดลงชื่อเข้าใช้บัญชีนั้น หรือยกเลิกใน Google Play';

  @override
  String get errorPlayUnavailable => 'ติดต่อ Google Play ไม่ได้ โปรดลองอีกครั้งในอีกสักครู่';

  @override
  String get adminPlayPackage => 'ชื่อแพ็กเกจ Google Play';

  @override
  String get adminPlayPackageHelp =>
      'ID ของแอปใน Google Play เมื่อตั้งค่าพร้อมบัญชีบริการด้านล่าง จะเปิดการสมัครสมาชิก Google Play';

  @override
  String get adminPlayServiceAccount => 'บัญชีบริการ Google Play';

  @override
  String get adminPlayServiceAccountHelp =>
      'คีย์ JSON ของบัญชีบริการที่ดูและจัดการคำสั่งซื้อและการสมัครสมาชิกใน Play Console ได้';

  @override
  String get adminPlayPushAccount => 'บัญชีพุช Pub/Sub';

  @override
  String get adminPlayPushAccountHelp =>
      'อีเมลของบัญชีบริการที่ Pub/Sub ใช้ลงนามการส่ง หากไม่ตั้งค่า การต่ออายุจะมาถึงเมื่อมีคนเปิดหน้าแพ็กเกจเท่านั้น';

  @override
  String get adminPayPalClientId => 'รหัสไคลเอ็นต์ PayPal';

  @override
  String get adminPayPalClientIdHelp => 'จากแอป REST ที่ developer.paypal.com เว้นว่างไว้เพื่อปิด PayPal';

  @override
  String get adminPayPalSecret => 'ซีเคร็ต PayPal';

  @override
  String get adminPayPalWebhookId => 'รหัสเว็บฮุก PayPal';

  @override
  String adminPayPalWebhook(String url) {
    return 'เพิ่มเว็บฮุกในแอป PayPal สำหรับเหตุการณ์การชำระเงิน คำสั่งซื้อ และการสมัครสมาชิก แล้วใส่รหัสของมัน: $url';
  }

  @override
  String get adminPayPalSandbox => 'แซนด์บ็อกซ์ PayPal';

  @override
  String get adminPayPalSandboxHelp =>
      'ใช้แซนด์บ็อกซ์ของ PayPal ซึ่งไม่มีการชำระเงินจริง พร้อมข้อมูลรับรองของแอปแซนด์บ็อกซ์';

  @override
  String get adminPayPalRequired => 'PayPal ต้องมีรหัสไคลเอ็นต์ ซีเคร็ต และรหัสเว็บฮุกพร้อมกัน';

  @override
  String adminPlayWebhook(String url) {
    return 'ปลายทางพุชของ Pub/Sub และเป็นกลุ่มเป้าหมายด้วย: $url';
  }

  @override
  String get adminProductProvider => 'ชำระผ่าน';

  @override
  String get adminProductPlayId => 'ID ผลิตภัณฑ์';

  @override
  String get adminProductPlayIdHelp =>
      'ตามที่เขียนใน Play Console Google Play เป็นผู้บอกว่าการชำระเงินแต่ละครั้งสิ้นสุดเมื่อใด จึงไม่ต้องตั้งจำนวนวัน';

  @override
  String get adminProductPayPalId => 'รหัสแผนหรือชื่อ';

  @override
  String get adminProductPayPalIdHelp =>
      'รหัสแผนการสมัครสมาชิกของ PayPal ที่ขึ้นต้นด้วย P- ชื่ออื่นใดคือการชำระครั้งเดียวตามยอดเงินด้านล่าง';

  @override
  String get adminProductWithoutTrial => 'รหัสแผนที่ไม่มีช่วงทดลองใช้';

  @override
  String get adminProductWithoutTrialHelp =>
      'ไม่บังคับ PayPal ให้ช่วงทดลองใช้ฟรีของแผนกับทุกการสมัครสมาชิก บัญชีที่เคยทดลองใช้แล้วจึงสมัครแผนนี้แทน คือแผนเดียวกันที่ไม่มีช่วงทดลองใช้ ขึ้นต้นด้วย P-';

  @override
  String get adminProductRemoveBody =>
      'การชำระเงินสำหรับผลิตภัณฑ์นี้จะไม่ถูกนำไปใช้กับบัญชีอีก แพ็กเกจที่มีอยู่แล้วจะยังใช้ได้จนกว่าจะหมดอายุ';

  @override
  String get errorRecentSignIn => 'เพื่อความปลอดภัย โปรดออกจากระบบแล้วลงชื่อเข้าใช้อีกครั้ง จากนั้นลองใหม่';

  @override
  String get errorTooManyGroups => 'มีกลุ่มมากเกินไปในคราวเดียว';

  @override
  String get errorInvalidTimeZone => 'ไม่รู้จักเขตเวลาของอุปกรณ์นี้';

  @override
  String get errorInvalidColor => 'ใช้สีนี้ไม่ได้';

  @override
  String get errorPushOff => 'เซิร์ฟเวอร์นี้ไม่ส่งการแจ้งเตือน';

  @override
  String get refreshFailed => 'อัปเดตไม่ได้ ข้อมูลนี้อาจไม่เป็นปัจจุบัน';

  @override
  String get sharePlanTitle => 'อัปเกรดกลุ่ม';

  @override
  String get sharePlanSettingsHelp => 'เลือกกลุ่มที่จะอัปเกรดด้วยแพ็กเกจของคุณ';

  @override
  String get sharePlanHelp => 'กลุ่มที่อัปเกรดแล้วจะได้ขีดจำกัดของแพ็กเกจคุณ สำหรับทุกคนในกลุ่ม';

  @override
  String groupSponsorHelp(String plan) {
    return 'ทุกคนในกลุ่มจะได้ขีดจำกัดของแพ็กเกจ $plan ของคุณ';
  }

  @override
  String get twoFactorTitle => 'การลงชื่อเข้าใช้สองขั้นตอน';

  @override
  String get twoFactorTotp => 'แอปยืนยันตัวตน';

  @override
  String get twoFactorTotpHelp => 'ขอรหัสจากแอปยืนยันตัวตนเมื่อลงชื่อเข้าใช้ด้วยรหัสผ่าน';

  @override
  String get twoFactorConfirmBody => 'ป้อนรหัสผ่านเพื่อเปลี่ยนวิธีลงชื่อเข้าใช้';

  @override
  String get twoFactorTotpScan =>
      'สแกนโค้ดนี้ด้วยแอปยืนยันตัวตน หรือพิมพ์คีย์ด้านล่างลงในแอป จากนั้นป้อนตัวเลขหกหลักที่แอปแสดง';

  @override
  String get twoFactorCode => 'รหัส';

  @override
  String get twoFactorTurnOn => 'เปิด';

  @override
  String get twoFactorTurnOff => 'ปิด';

  @override
  String get twoFactorTotpOffBody =>
      'การลงชื่อเข้าใช้จะไม่ขอรหัสจากแอปอีก และรหัสกู้คืนจะใช้ไม่ได้ ป้อนรหัสผ่านเพื่อปิด';

  @override
  String get twoFactorRecoveryTitle => 'รหัสกู้คืน';

  @override
  String get twoFactorRecoveryBody =>
      'เก็บไว้ในที่ปลอดภัย แต่ละรหัสใช้ลงชื่อเข้าใช้ได้หนึ่งครั้งเมื่อคุณไม่มีแอปยืนยันตัวตน และจะไม่แสดงอีก';

  @override
  String get twoFactorRecoveryCopied => 'คัดลอกรหัสกู้คืนแล้ว';

  @override
  String get twoFactorEmail => 'รหัสทางอีเมล';

  @override
  String twoFactorEmailHelp(String email) {
    return 'ส่งรหัสไปที่ $email เมื่อลงชื่อเข้าใช้ด้วยรหัสผ่าน';
  }

  @override
  String get signInCodeTotp => 'ป้อนรหัสจากแอปยืนยันตัวตนของคุณ';

  @override
  String get signInCodeEmail => 'ป้อนรหัสที่เราส่งให้ทางอีเมล';

  @override
  String get signInCodeEither => 'ป้อนรหัสจากแอปยืนยันตัวตน หรือขอรับรหัสทางอีเมล';

  @override
  String get signInCodeRecoveryHelp => 'ใช้รหัสกู้คืนก็ได้';

  @override
  String get signInCodeSend => 'ส่งรหัสให้ฉันทางอีเมล';

  @override
  String get signInCodeResend => 'ส่งรหัสอีกครั้ง';

  @override
  String get signInCodeSent => 'กำลังส่งรหัสไปที่อีเมลของคุณ รหัสใช้ได้ 10 นาที';

  @override
  String get errorInvalidCode => 'รหัสไม่ถูกต้องหรือหมดอายุแล้ว';

  @override
  String get adminSectionEnv => 'ไฟล์สภาพแวดล้อม';

  @override
  String get adminEnvOnly => 'อ่านการตั้งค่าจาก .env เท่านั้น';

  @override
  String get adminEnvOnlyOn =>
      'เปิดอยู่ เซิร์ฟเวอร์อ่านการตั้งค่าเหล่านี้จากไฟล์ .env เท่านั้น และไม่สนใจสิ่งที่บันทึกไว้ที่นี่ แก้ไขในไฟล์นั้นแล้วเริ่มเซิร์ฟเวอร์ใหม่';

  @override
  String get adminEnvOnlyOff =>
      'ปิดอยู่ ตั้งค่า BALNANA_ENV_ONLY=true ในไฟล์ .env ของเซิร์ฟเวอร์เพื่ออ่านการตั้งค่าทั้งหมดจากไฟล์นั้นและไม่สนใจสิ่งที่บันทึกไว้ที่นี่';

  @override
  String adminEnvOnlyLocked(String key) {
    return 'เปลี่ยนได้ด้วย $key ในไฟล์ .env ของเซิร์ฟเวอร์เท่านั้น';
  }

  @override
  String get adminExport => 'ส่งออกเป็น .env';

  @override
  String get adminExportHelp =>
      'ดาวน์โหลดการตั้งค่าที่บันทึกไว้ที่นี่เป็นบรรทัดสำหรับไฟล์ .env ของเซิร์ฟเวอร์';

  @override
  String get adminExportBody =>
      'ไฟล์นี้มีการตั้งค่าที่บันทึกไว้ทั้งหมด รวมถึงรหัสผ่านและคีย์ ป้อนรหัสผ่านผู้ดูแลระบบเพื่อดาวน์โหลด';

  @override
  String get adminExportDone => 'ส่งออกการตั้งค่าแล้ว';

  @override
  String get planCompare => 'เปรียบเทียบแผน';

  @override
  String get planCompareHelp => 'ขีดจำกัดของแต่ละกลุ่มขึ้นอยู่กับแผนที่ใช้กับกลุ่มนั้น';

  @override
  String get planCompareFeature => 'ฟีเจอร์';

  @override
  String get planCompareScroll => 'ปัดไปด้านข้างเพื่อเปรียบเทียบทุกแผน';

  @override
  String get planCurrent => 'แผนปัจจุบัน';

  @override
  String get groupPasswordTitle => 'กลุ่มนี้มีรหัสผ่าน';

  @override
  String get groupPasswordBody => 'ใส่รหัสผ่านเพื่อเปิดกลุ่ม อุปกรณ์นี้จะจำไว้';

  @override
  String get groupPasswordLockedHelp => 'เปิดกลุ่มแล้วใส่รหัสผ่าน';

  @override
  String get groupPassword => 'รหัสผ่านกลุ่ม';

  @override
  String get groupUnlock => 'เปิดกลุ่ม';

  @override
  String get groupPasswordWrong => 'รหัสผ่านไม่ถูกต้อง';

  @override
  String get groupPasswordOnHelp => 'เปิดอยู่ ลิงก์อย่างเดียวเปิดกลุ่มไม่ได้แล้ว';

  @override
  String get groupPasswordOffHelp => 'ปิดอยู่ ขอรหัสผ่านก่อนที่ลิงก์จะเปิดกลุ่ม';

  @override
  String get groupPasswordSet => 'ตั้งรหัสผ่าน';

  @override
  String get groupPasswordChange => 'เปลี่ยนรหัสผ่าน';

  @override
  String get groupPasswordNew => 'รหัสผ่านใหม่';

  @override
  String get groupPasswordRemove => 'ลบ';

  @override
  String get groupPasswordHelp =>
      'ทุกคนที่เปิดกลุ่มจากลิงก์ต้องใส่รหัสผ่านหนึ่งครั้งในแต่ละอุปกรณ์ รวมถึงคนที่อยู่ในกลุ่มแล้ว ส่งรหัสผ่านแยกจากลิงก์';

  @override
  String get groupPasswordMembersHelp => 'สมาชิกที่ลงชื่อเข้าใช้บัญชีของตนไม่ต้องใช้';

  @override
  String get groupPasswordSetDone => 'บันทึกรหัสผ่านแล้ว';

  @override
  String get groupPasswordRemoved => 'ลบรหัสผ่านแล้ว';

  @override
  String get errorPasswordRequired => 'กลุ่มนี้ต้องใช้รหัสผ่าน';

  @override
  String get errorLinkClosed => 'กลุ่มนี้ให้เข้าร่วมได้เฉพาะคนที่ได้รับเชิญทางอีเมล ขอให้สมาชิกเชิญคุณ';

  @override
  String get joinLinkClosedTitle => 'ปิดการเข้าร่วมผ่านลิงก์อยู่';

  @override
  String get errorNoPassword => 'กลุ่มนี้ไม่มีรหัสผ่านแล้ว';

  @override
  String activityGroupPasswordSet(String who) {
    return '$who ตั้งรหัสผ่านกลุ่ม';
  }

  @override
  String activityGroupPasswordRemoved(String who) {
    return '$who ลบรหัสผ่านกลุ่ม';
  }

  @override
  String get termsTitle => 'ข้อกำหนดการให้บริการ';

  @override
  String get termsAgreement => 'การสร้างบัญชีถือว่าคุณยอมรับข้อกำหนดการให้บริการและนโยบายความเป็นส่วนตัว';

  @override
  String get planTermsHelp => 'การชำระเงินถือว่าคุณยอมรับข้อกำหนดการให้บริการ รวมถึงกฎการยกเลิกและการคืนเงิน';

  @override
  String get adminTermsUrl => 'ลิงก์ข้อกำหนดการให้บริการ';

  @override
  String get adminTermsUrlHelp =>
      'ข้อกำหนดการให้บริการของคุณ ซึ่งจะลิงก์ไว้ในหน้าที่ผู้ใช้สมัครและซื้อแพ็กเกจ หากเว้นว่าง แอปจะไม่แสดงข้อกำหนด';

  @override
  String get adminSectionIos => 'แอป iOS';

  @override
  String get adminSectionIosBody =>
      'แอป iOS จะลงชื่อเข้าด้วย Apple และขายการสมัครสมาชิกผ่าน App Store สำหรับ Bundle ID ที่ตั้งไว้ที่นี่';

  @override
  String get adminAppleBundleId => 'Bundle ID ของ iOS';

  @override
  String get adminAppleBundleIdHelp =>
      'Bundle ID ของแอป iOS เช่น com.balnana.app ใช้เปิดการลงชื่อเข้าด้วย Apple ในแอปนั้น และเมื่อเปิดการเรียกเก็บเงิน จะเปิดการสมัครสมาชิกผ่าน App Store ด้วย';

  @override
  String get adminAppleTeamId => 'Team ID ของ Apple';

  @override
  String get adminAppleTeamIdHelp =>
      'Team ID ของบัญชีนักพัฒนา Apple ที่ใช้ลงนามแอป iOS เช่น A1B2C3D4E5 จากนั้นแอปที่ใช้ Bundle ID ด้านบน (ถ้าว่างจะเป็น com.balnana.app) จะเปิดลิงก์ของเซิร์ฟเวอร์นี้';

  @override
  String get adminAppStoreSandbox => 'รับการซื้อจากแซนด์บ็อกซ์ของ App Store';

  @override
  String get adminAppStoreSandboxHelp =>
      'รับการซื้อจากแซนด์บ็อกซ์ของ App Store ด้วย ซึ่ง TestFlight, Xcode และการตรวจสอบแอปใช้ซื้อโดยไม่ต้องจ่ายเงิน จำเป็นระหว่างที่ Apple ตรวจสอบแอป';

  @override
  String adminAppStoreWebhook(String url) {
    return 'URL ของ App Store Server Notifications V2 สำหรับ App Store Connect: $url';
  }

  @override
  String get planAppStoreManageHelp => 'เปลี่ยนหรือยกเลิกใน App Store';

  @override
  String get planAppStoreFailed => 'App Store ทำรายการซื้อไม่สำเร็จ';

  @override
  String get planAppStorePending => 'การซื้อกำลังรอการอนุมัติ แพ็กเกจจะเริ่มเมื่อได้รับอนุมัติ';

  @override
  String get planAppStoreUnavailable => 'เชื่อมต่อ App Store ไม่ได้ ลองใหม่ภายหลัง';

  @override
  String get planAppStoreRenewal =>
      'ระบบจะเรียกเก็บเงินจาก Apple ID ของคุณเมื่อยืนยัน การสมัครสมาชิกจะต่ออายุอัตโนมัติ เว้นแต่จะยกเลิกอย่างน้อย 24 ชั่วโมงก่อนสิ้นสุดรอบปัจจุบัน จัดการหรือยกเลิกได้ในการตั้งค่าบัญชี App Store';

  @override
  String get planRestore => 'กู้คืนการซื้อ';

  @override
  String get planRestoreHelp => 'นำการสมัครสมาชิกที่ซื้อด้วย Apple ID นี้กลับมา';

  @override
  String get planRestoreNone => 'ไม่มีการสมัครสมาชิกให้กู้คืนใน Apple ID นี้';

  @override
  String get errorInvalidAppStorePurchase => 'App Store ไม่รู้จักการซื้อนี้';

  @override
  String get errorAppStoreOtherAccount =>
      'การสมัครสมาชิกนี้เป็นของบัญชีอื่น ลงชื่อเข้าบัญชีนั้น หรือยกเลิกใน App Store';

  @override
  String get signInWithAppleFailed => 'การลงชื่อเข้าด้วย Apple ไม่สำเร็จ ลองอีกครั้ง';

  @override
  String get accountDeleteAppStoreNote =>
      'การสมัครสมาชิก App Store ไม่สิ้นสุดพร้อมบัญชีของคุณ ยกเลิกใน App Store ก่อน';

  @override
  String get adminProductAppStoreIdHelp =>
      'ตามที่เขียนไว้ใน App Store Connect สำหรับการสมัครสมาชิกแบบต่ออายุอัตโนมัติ App Store จะบอกว่าการชำระแต่ละครั้งสิ้นสุดเมื่อใด จึงไม่ต้องตั้งจำนวนวัน';

  @override
  String get viewOnlyLive => 'ดูอย่างเดียว · อัปเดตเสมอ';

  @override
  String viewOnlyAsOf(String date) {
    return 'ดูอย่างเดียว · ณ $date';
  }

  @override
  String get viewRefresh => 'รีเฟรช';

  @override
  String get viewBalances => 'ยอดคงเหลือ';

  @override
  String get viewEmptyBody => 'ค่าใช้จ่ายที่เพิ่มในกลุ่มจะแสดงที่นี่';

  @override
  String get viewMissingTitle => 'ลิงก์นี้ใช้ไม่ได้';

  @override
  String get viewMissingBody => 'ลิงก์ถูกปิดไปแล้ว หรือกลุ่มถูกลบไปแล้ว ขอลิงก์ใหม่จากคนในกลุ่ม';

  @override
  String get viewExpiredTitle => 'ลิงก์นี้หมดอายุแล้ว';

  @override
  String get viewExpiredBody => 'ขอลิงก์ใหม่จากคนในกลุ่ม';

  @override
  String get viewPausedTitle => 'ลิงก์นี้ถูกหยุดชั่วคราว';

  @override
  String get viewPausedBody =>
      'แพ็กเกจของกลุ่มตอนนี้ไม่มีลิงก์ดูอย่างเดียว ลิงก์จะใช้ได้อีกครั้งเมื่อแพ็กเกจรองรับ';

  @override
  String get planLimitViewLink => 'ลิงก์ดูอย่างเดียว';

  @override
  String get adminPlanViewLinkHelp => 'กลุ่มในแพ็กเกจนี้แชร์ลิงก์ให้ทุกคนดูกลุ่มได้โดยไม่ต้องลงชื่อเข้าใช้';

  @override
  String get errorLimitViewLink => 'แพ็กเกจของกลุ่มนี้ไม่มีลิงก์ดูอย่างเดียว';

  @override
  String get errorViewLinkExists => 'กลุ่มนี้มีลิงก์ดูอย่างเดียวอยู่แล้ว';

  @override
  String get errorInvalidShow => 'ลิงก์ดูอย่างเดียวต้องแสดงยอดคงเหลือ ค่าใช้จ่าย หรือสถิติ';

  @override
  String get errorInvalidExpiry => 'เลือกวันสิ้นสุดในอนาคต';

  @override
  String get viewLinkTitle => 'ลิงก์ดูอย่างเดียว';

  @override
  String get viewLinkHelp => 'ให้ทุกคนดูกลุ่มได้โดยไม่ต้องเข้าร่วม';

  @override
  String get viewLinkIntro =>
      'ใครที่มีลิงก์นี้ก็ดูกลุ่มได้ โดยไม่ต้องมีบัญชีและไม่ต้องเข้าร่วม แต่แก้ไขอะไรไม่ได้ หนึ่งกลุ่มมีได้ทีละหนึ่งลิงก์';

  @override
  String get viewLinkCopied => 'คัดลอกลิงก์แล้ว ใครที่มีลิงก์นี้ก็ดูกลุ่มนี้ได้';

  @override
  String get viewLinkNeedsPlan => 'ต้องใช้แพ็กเกจที่สูงกว่า';

  @override
  String get viewLinkNeedsPlanHelp => 'แพ็กเกจของกลุ่มนี้ไม่มีลิงก์ดูอย่างเดียว';

  @override
  String get viewLinkKind => 'การอัปเดต';

  @override
  String get viewLinkLive => 'อัปเดตเสมอ';

  @override
  String get viewLinkLiveHelp => 'แสดงกลุ่มตามสภาพตอนที่เปิดดู';

  @override
  String get viewLinkSnapshot => 'ภาพสแนปช็อต';

  @override
  String get viewLinkSnapshotHelp => 'แสดงกลุ่มตามสภาพตอนนี้ และไม่เปลี่ยนอีก';

  @override
  String viewLinkSnapshotOf(String date) {
    return 'สแนปช็อต ณ $date';
  }

  @override
  String get viewLinkSnapshotMade =>
      'การเปลี่ยนแปลงหลังจากนี้จะไม่แสดง หากต้องการแสดง ให้ปิดลิงก์นี้แล้วสร้างลิงก์ใหม่';

  @override
  String get viewLinkShows => 'สิ่งที่แสดง';

  @override
  String get viewLinkShowNotes => 'โน้ตของค่าใช้จ่าย';

  @override
  String get viewLinkShowPlaces => 'สถานที่ของค่าใช้จ่าย';

  @override
  String get viewLinkShowReceipts => 'รูปใบเสร็จ';

  @override
  String get viewLinkReceiptsLiveOnly => 'เฉพาะลิงก์ที่อัปเดตเสมอเท่านั้นที่แสดงรูปใบเสร็จได้';

  @override
  String get viewLinkSnapshotKeepsShown =>
      'ภาพสแนปช็อตจะเก็บข้อมูลนี้ไว้เฉพาะตอนที่เปิดอยู่ เมื่อปิดแล้วจะเปิดอีกไม่ได้';

  @override
  String get viewLinkExpiry => 'ใช้ได้ถึง';

  @override
  String get viewLinkNoExpiry => 'ใช้ได้จนกว่าจะปิด';

  @override
  String viewLinkExpiresOn(String date) {
    return 'สิ้นวันที่ $date';
  }

  @override
  String get viewLinkClearExpiry => 'ลบวันสิ้นสุด';

  @override
  String get viewLinkCreate => 'สร้างลิงก์';

  @override
  String get viewLinkPausedHelp => 'ไม่มีใครเปิดได้จนกว่าแพ็กเกจของกลุ่มจะรองรับลิงก์ดูอย่างเดียวอีกครั้ง';

  @override
  String viewLinkQrLabel(String group) {
    return 'คิวอาร์โค้ดของลิงก์ดูอย่างเดียวไปยัง $group';
  }

  @override
  String viewLinkLastOpened(String date) {
    return 'เปิดล่าสุดเมื่อ $date';
  }

  @override
  String get viewLinkNeverOpened => 'ยังไม่มีใครเปิด';

  @override
  String get viewLinkTurnOff => 'ปิดลิงก์';

  @override
  String get viewLinkTurnOffHelp => 'ลิงก์จะใช้ไม่ได้อีก ลิงก์ใหม่จะมีที่อยู่ต่างออกไป';

  @override
  String get viewLinkTurnOffTitle => 'ปิดลิงก์ดูอย่างเดียวไหม';

  @override
  String get viewLinkTurnOffBody => 'คนที่มีลิงก์จะดูกลุ่มไม่ได้อีก การดำเนินการนี้ย้อนกลับไม่ได้';

  @override
  String activityViewLinkCreated(String who) {
    return '$who สร้างลิงก์ดูอย่างเดียว';
  }

  @override
  String activityViewLinkChanged(String who) {
    return '$who เปลี่ยนลิงก์ดูอย่างเดียว';
  }

  @override
  String activityViewLinkRevoked(String who) {
    return '$who ปิดลิงก์ดูอย่างเดียว';
  }

  @override
  String get planView => 'ดูแพ็กเกจ';

  @override
  String get planHeroTitle => 'ทำได้มากขึ้นด้วยแพ็กเกจ';

  @override
  String get planHeroShare => 'คนเดียวอัปเกรด ได้ประโยชน์ทั้งกลุ่ม';

  @override
  String planHeroShareCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'อัปเกรดได้สูงสุด $count กลุ่ม ให้ทุกคนในกลุ่มใช้ได้',
    );
    return '$_temp0';
  }

  @override
  String get planHeroShareUnlimited => 'อัปเกรดได้ไม่จำกัดจำนวนกลุ่ม ให้ทุกคนในกลุ่มใช้ได้';

  @override
  String planBenefits(String plan) {
    return 'สิ่งที่ $plan เพิ่มให้';
  }

  @override
  String planUpgradeTo(String plan) {
    return 'อัปเกรดเป็น $plan';
  }

  @override
  String planBuy(String plan) {
    return 'ซื้อ $plan';
  }

  @override
  String planPeriodMonths(int months) {
    String _temp0 = intl.Intl.pluralLogic(months, locale: localeName, other: '$months เดือน');
    return '$_temp0';
  }

  @override
  String planPeriodYears(int years) {
    String _temp0 = intl.Intl.pluralLogic(years, locale: localeName, other: '$years ปี');
    return '$_temp0';
  }

  @override
  String get planAutoRenews => 'สมัครสมาชิก ต่ออายุอัตโนมัติ';

  @override
  String get planOnceNote => 'จ่ายครั้งเดียว ไม่ต่ออายุ';

  @override
  String get planPriceAtPayPal => 'ดูราคาได้ที่ PayPal';

  @override
  String get planCancelAnytime => 'ยกเลิกได้ทุกเมื่อ';

  @override
  String get planFreeForever => 'การหารและการเคลียร์ยอดฟรีเสมอ';

  @override
  String get planSupports => 'แพ็กเกจแบบชำระเงินช่วยให้เซิร์ฟเวอร์นี้ทำงานต่อได้';

  @override
  String get planKofiBuy => 'ซื้อบน Ko-fi';

  @override
  String planUsageNow(String plan) {
    return 'การใช้งานของคุณ ($plan)';
  }

  @override
  String get planPriceAtKofi => 'ดูราคาได้ที่ Ko-fi';

  @override
  String get adminProductDisplayPrice => 'ราคาที่แสดง';

  @override
  String get adminProductDisplayPriceHelp =>
      'แสดงในหน้าแพ็กเกจ เช่น US\$5 ไม่เปลี่ยนยอดที่เรียกเก็บหรือการจับคู่การชำระเงิน หากเว้นว่างจะแสดงจำนวนเงินด้านบน';

  @override
  String adminProductShownPrice(String price) {
    return 'แสดงเป็น $price';
  }
}
