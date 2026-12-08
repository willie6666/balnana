// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appTitle => 'Balnana';

  @override
  String get commonCancel => 'Отмена';

  @override
  String get commonRetry => 'Повторить';

  @override
  String get offlineBar =>
      'Нет сети. Показано то, что сохранено на этом устройстве; новые расходы и платежи отправятся после подключения.';

  @override
  String get getAppBar => 'Установите приложение для Android: быстрый доступ и виджет на главном экране.';

  @override
  String get getAppAction => 'Установить';

  @override
  String get getAppDismiss => 'Закрыть';

  @override
  String offlinePending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count записи ждут отправки.',
      many: '$count записей ждут отправки.',
      few: '$count записи ждут отправки.',
      one: '1 запись ждёт отправки.',
    );
    return '$_temp0';
  }

  @override
  String get pendingSaved => 'Сохранено на этом устройстве. Отправится, когда вы снова будете в сети.';

  @override
  String get pendingWaiting => 'Ждёт отправки';

  @override
  String pendingRefused(String error) {
    return 'Не отправлено: $error';
  }

  @override
  String get pendingDiscard => 'Удалить';

  @override
  String get offlineNoReceipt =>
      'Фото чека нельзя сохранить без сети. Уберите фото, чтобы сохранить расход сейчас, или повторите, когда снова будете в сети.';

  @override
  String get commonSave => 'Сохранить';

  @override
  String get commonClear => 'Очистить';

  @override
  String get iconChoose => 'Выберите значок';

  @override
  String get iconNone => 'Без значка';

  @override
  String get iconSearchHint => 'Найдите или введите эмодзи';

  @override
  String get iconUseTyped => 'Использовать это эмодзи';

  @override
  String get iconNoMatch => 'Значки не найдены. Введите эмодзи, чтобы использовать его.';

  @override
  String get iconSectionTravel => 'Путешествия и места';

  @override
  String get iconSectionFood => 'Еда и напитки';

  @override
  String get iconSectionActivities => 'Занятия';

  @override
  String get iconSectionHome => 'Дом и счета';

  @override
  String get iconSectionPeople => 'Люди';

  @override
  String get iconSectionNature => 'Животные и природа';

  @override
  String get iconSectionObjects => 'Деньги и вещи';

  @override
  String get iconSectionSymbols => 'Символы';

  @override
  String get commonRemove => 'Удалить';

  @override
  String get commonUndo => 'Отменить';

  @override
  String get someone => 'Кто-то';

  @override
  String get errorTooLarge => 'Не удалось отправить на сервер: слишком большой файл.';

  @override
  String get errorBusy => 'Сервер занят. Попробуйте ещё раз чуть позже.';

  @override
  String get errorTimeout =>
      'Не удалось отправить данные вовремя. Проверьте подключение и попробуйте ещё раз.';

  @override
  String get errorBadOrigin =>
      'Сервер не принимает вход с этого адреса. Администратору сервера нужно проверить его публичный адрес.';

  @override
  String get errorInvalidCategory => 'Эта категория уже удалена. Выберите другую.';

  @override
  String get errorBuiltinCategory => 'Встроенные категории можно только скрыть.';

  @override
  String get errorUnknownMember =>
      'Кого-то из участников больше нет в группе. Обновите страницу и попробуйте ещё раз.';

  @override
  String get errorNoPayers => 'Выберите, кто заплатил.';

  @override
  String get errorPayerTotal => 'Сумма платежей всех участников должна совпадать с суммой расхода.';

  @override
  String get errorPayerTooSmall =>
      'Доля одного из плательщиков округляется до нуля в валюте группы. Проверьте суммы.';

  @override
  String get errorInvalidNote => 'Примечание слишком длинное или содержит символы, которые нельзя сохранить.';

  @override
  String get errorInvalidDate => 'Дата вне допустимого диапазона.';

  @override
  String get errorGeneric => 'Что-то пошло не так. Попробуйте ещё раз.';

  @override
  String get errorNetwork => 'Не удаётся подключиться к серверу. Проверьте подключение.';

  @override
  String get errorNotFound => 'Этого больше нет.';

  @override
  String get errorRequired => 'Обязательное поле';

  @override
  String get errorInvalidName => 'Введите имя длиной не более 100 символов.';

  @override
  String get errorDuplicateName => 'В этой группе уже есть участник с таким именем.';

  @override
  String get errorTooManyMembers => 'В группе уже максимально допустимое число участников.';

  @override
  String get errorTooManyCategories => 'В группе уже максимально допустимое число категорий.';

  @override
  String get errorDuplicateCategory => 'В этой группе уже есть категория с таким названием.';

  @override
  String get errorInvalidCurrency => 'Введите трёхбуквенный код валюты, например USD.';

  @override
  String get errorInvalidTitle => 'Введите название длиной не более 200 символов.';

  @override
  String get errorInvalidLocation => 'Введите название места в одну строку, не более 200 символов.';

  @override
  String get errorInvalidSymbol => 'Введите символ длиной не более 8 символов.';

  @override
  String get errorInvalidEmoji => 'Выберите один эмодзи для значка.';

  @override
  String get errorMemberHasBalance => 'Сначала рассчитайтесь с этим участником, а потом удаляйте его.';

  @override
  String get errorVersionConflict =>
      'Пока вы редактировали расход, его изменил кто-то другой. Обновите страницу, чтобы увидеть изменения.';

  @override
  String get errorSignInRequired => 'Войдите, чтобы выполнить это действие.';

  @override
  String get errorRateLimited => 'Слишком много запросов. Подождите минуту и попробуйте ещё раз.';

  @override
  String get errorNotAMember => 'вы ещё не вступили в эту группу.';

  @override
  String get errorNotAllowed => 'У вас нет прав на это действие.';

  @override
  String get errorLinkGroupsOff => 'На этом сервере нельзя открывать группы только по ссылке.';

  @override
  String get errorMemberClaimed => 'Кто-то уже вступил в группу от имени этого участника.';

  @override
  String get errorMemberLeft => 'Кто-то из участников покинул группу.';

  @override
  String get errorInvalidEmail => 'Введите адрес электронной почты.';

  @override
  String get errorInvalidPassword => 'Пароль должен содержать от 8 до 200 символов.';

  @override
  String get errorEmailTaken => 'Аккаунт с таким адресом уже есть. Войдите в него.';

  @override
  String get errorSignupClosed => 'На этом сервере нельзя создавать новые аккаунты.';

  @override
  String get errorInvalidCredentials => 'Неверный адрес электронной почты или пароль.';

  @override
  String get errorWrongPassword => 'Неверный текущий пароль.';

  @override
  String get errorAccountsOff => 'На этом сервере не используются аккаунты.';

  @override
  String get errorInvalidAmount => 'Введите сумму больше нуля.';

  @override
  String get errorTooManyDecimals => 'Слишком много знаков после запятой для этой валюты.';

  @override
  String get errorAmountTooLarge => 'Сумма слишком большая.';

  @override
  String get errorNoShares => 'Выберите хотя бы одного участника, чтобы разделить расход.';

  @override
  String get errorInvalidShare => 'Доля должна быть числом.';

  @override
  String get errorExactTotal => 'Сумма долей должна совпадать с итоговой суммой.';

  @override
  String get errorPayersTotal => 'Сумма платежей всех участников должна совпадать с итоговой суммой.';

  @override
  String get categoryFood => 'Еда и напитки';

  @override
  String get categoryGroceries => 'Продукты';

  @override
  String get categoryTransport => 'Транспорт';

  @override
  String get categoryTravel => 'Путешествия';

  @override
  String get categoryLodging => 'Жильё';

  @override
  String get categoryRent => 'Аренда';

  @override
  String get categoryUtilities => 'Коммунальные услуги';

  @override
  String get categoryEntertainment => 'Развлечения';

  @override
  String get categoryShopping => 'Покупки';

  @override
  String get categoryHealth => 'Здоровье';

  @override
  String get categoryGifts => 'Подарки';

  @override
  String get categoryTransfer => 'Перевод';

  @override
  String get categoryOther => 'Другое';

  @override
  String get groupNew => 'Новая группа';

  @override
  String get groupSwitch => 'Сменить группу';

  @override
  String get groupReorder => 'Перетащите, чтобы изменить порядок';

  @override
  String get groupCreate => 'Создать группу';

  @override
  String groupMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count участника',
      many: '$count участников',
      few: '$count участника',
      two: '$count участника',
      one: '$count участник',
    );
    return '$_temp0';
  }

  @override
  String pillOwed(String amount) {
    return 'вам должны $amount';
  }

  @override
  String pillOwe(String amount) {
    return 'вы должны $amount';
  }

  @override
  String get pillSettled => 'вы рассчитались';

  @override
  String get groupMissingTitle => 'Группа не найдена';

  @override
  String get groupMissingBody =>
      'Эта группа удалена или её ссылка сброшена. Попросите новую ссылку у кого-нибудь из участников.';

  @override
  String get groupLockedTitle => 'Эта группа заблокирована';

  @override
  String get groupLockedBody => 'Откройте её, чтобы войти в аккаунт или ввести пароль группы.';

  @override
  String get groupForget => 'Убрать с этого устройства';

  @override
  String get groupLinkOtherServer =>
      'Эта ссылка ведёт на другой сервер. Подключитесь к нему, чтобы открыть группу.';

  @override
  String get openLinkTitle => 'Открыть ссылку на группу';

  @override
  String get openLinkBody => 'Вставьте ссылку, которой с вами поделились, чтобы вступить в группу.';

  @override
  String get openLinkLabel => 'Ссылка на группу';

  @override
  String get openLinkAction => 'Открыть';

  @override
  String get openLinkInvalid => 'Похоже, это не ссылка на группу Balnana.';

  @override
  String get groupName => 'Название группы';

  @override
  String get groupNameHint => 'Поездка в Лиссабон';

  @override
  String get groupCurrency => 'Валюта';

  @override
  String get groupCurrencyHelp => 'Все расходы в группе будут в этой валюте. Позже её нельзя будет изменить.';

  @override
  String groupCurrencyHelpNamed(String name) {
    return '$name. Все расходы в группе будут в этой валюте. Позже её нельзя будет изменить.';
  }

  @override
  String get currencyChoose => 'Выберите валюту';

  @override
  String get currencySearchHint => 'Поиск по коду или названию';

  @override
  String get currencySuggested => 'Предложенные';

  @override
  String get currencyAll => 'Все валюты';

  @override
  String currencyUseTyped(String code) {
    return 'Использовать $code';
  }

  @override
  String get currencyNoMatch => 'Валюта не найдена. Введите её трёхбуквенный код, чтобы использовать.';

  @override
  String get groupSymbol => 'Символ';

  @override
  String get groupSymbolChoose => 'Выберите символ';

  @override
  String groupSymbolExample(String example) {
    return 'Суммы будут выглядеть так: $example';
  }

  @override
  String get groupColor => 'Цвет';

  @override
  String colorSwatch(int number, int count) {
    return 'Цвет $number из $count';
  }

  @override
  String get groupPeople => 'Участники';

  @override
  String get groupYourName => 'ваше имя';

  @override
  String groupPersonName(int number) {
    return 'Участник $number';
  }

  @override
  String get groupAddPerson => 'Добавить участника';

  @override
  String get groupPeopleHelp => 'Участников можно добавить позже, или они смогут вступить по ссылке.';

  @override
  String get identityTitle => 'Кто вы?';

  @override
  String get identityBody =>
      'Выберите своё имя, чтобы Balnana показывала, сколько вы должны и сколько должны вам. Оно сохранится только на этом устройстве.';

  @override
  String get identityNew => 'Я новый участник';

  @override
  String get identityNewTitle => 'Вступить в группу';

  @override
  String get identityJoin => 'Вступить';

  @override
  String get identityChange => 'Кто вы';

  @override
  String get identityNone => 'Пока не выбрано';

  @override
  String get memberName => 'Имя';

  @override
  String memberYou(String name) {
    return '$name (вы)';
  }

  @override
  String get memberAdd => 'Добавить участника';

  @override
  String get memberAddTitle => 'Добавить участника';

  @override
  String get memberRename => 'Переименовать';

  @override
  String get paymentDetailCopy => 'Копировать';

  @override
  String get errorNothingOwed => 'Сейчас этот человек вам ничего не должен.';

  @override
  String get memberRenameTitle => 'Переименовать';

  @override
  String memberRemoveTitle(String name) {
    return 'Удалить $name?';
  }

  @override
  String get memberRemoveBody => 'Расходы и баланс участника останутся в группе.';

  @override
  String get groupLinkCopied => 'Ссылка скопирована. Открыть эту группу сможет любой, у кого она есть.';

  @override
  String get groupShare => 'Поделиться ссылкой';

  @override
  String groupShareMessage(String group) {
    return 'Присоединяйтесь к группе «$group» в Balnana, чтобы вместе делить расходы.';
  }

  @override
  String get groupSettings => 'Настройки группы';

  @override
  String get groupEdit => 'Изменить группу';

  @override
  String get groupSharing => 'Доступ';

  @override
  String get groupCopyLink => 'Скопировать ссылку';

  @override
  String get groupShareLink => 'Поделиться ссылкой на группу';

  @override
  String groupQrLabel(String group) {
    return 'QR-код ссылки на группу «$group»';
  }

  @override
  String get groupCopyLinkHelp =>
      'Любой, у кого есть ссылка, может просматривать и редактировать эту группу.';

  @override
  String get groupCopyLinkHelpAccounts =>
      'Участники со ссылкой могут попросить доступ после входа в аккаунт.';

  @override
  String get groupLinkClosedHelp => 'Вступление по ссылке отключено. Приглашайте по электронной почте.';

  @override
  String get linkAccessTitle => 'Доступна всем по ссылке';

  @override
  String get linkAccessHelp => 'Разрешить просматривать и редактировать без аккаунта';

  @override
  String get linkClosedTitle => 'Запретить вступление по ссылке';

  @override
  String get linkClosedHelp => 'Войти могут только текущие участники и приглашённые по электронной почте';

  @override
  String get groupFeatures => 'Функции';

  @override
  String get groupFeaturesHelp =>
      'Если выключить, это нельзя будет добавить к расходам. Уже добавленное останется.';

  @override
  String get groupFeatureForeign => 'Другие валюты';

  @override
  String get groupFeatureForeignHelp => 'Расходы, оплаченные не в валюте группы';

  @override
  String get groupFeatureRecurring => 'Регулярные расходы';

  @override
  String get groupFeatureRecurringHelp => 'Добавляются по расписанию. Если выключить, расписания ждут';

  @override
  String get groupFeaturePlaces => 'Места';

  @override
  String get groupFeaturePlacesHelp => 'Где был сделан расход';

  @override
  String get groupFeatureReceipts => 'Чеки';

  @override
  String get groupFeatureReceiptsHelp => 'Фото чека';

  @override
  String get errorFeatureOff => 'В этой группе это выключено. Это можно снова включить в настройках группы.';

  @override
  String get resetLinkTitle => 'Сбросить ссылку';

  @override
  String get resetLinkHelp => 'Создать новую ссылку, а старую отключить';

  @override
  String get resetLinkBody =>
      'Текущая ссылка перестанет работать для всех. Отправьте новую ссылку тем, кому нужен доступ.';

  @override
  String get resetLinkAction => 'Сбросить';

  @override
  String get resetLinkDone => 'Ссылка сброшена. Поделитесь новой.';

  @override
  String get groupThisDevice => 'Это устройство';

  @override
  String get groupData => 'Данные';

  @override
  String get categoriesTitle => 'Категории';

  @override
  String get categoriesHelp => 'Добавьте свои или скройте те, которыми не пользуетесь';

  @override
  String get categoriesOwn => 'Категории группы';

  @override
  String get categoriesOwnEmpty => 'Пока нет пользовательских категорий.';

  @override
  String get categoriesBuiltIn => 'Встроенные';

  @override
  String get categoriesBuiltInHelp =>
      'Скрытые категории не предлагаются для новых расходов. В существующих расходах они сохраняются.';

  @override
  String get categoryAdd => 'Добавить категорию';

  @override
  String get categoryEdit => 'Изменить категорию';

  @override
  String get categoryName => 'Название';

  @override
  String get categoryDelete => 'Удалить категорию';

  @override
  String categoryDeleteTitle(String name) {
    return 'Удалить «$name»?';
  }

  @override
  String get categoryDeleteBody => 'У этих расходов категория будет удалена.';

  @override
  String get categoryDeleteAction => 'Удалить';

  @override
  String get exportCsv => 'Экспортировать в CSV';

  @override
  String get exportCsvHelp => 'Все расходы и платежи для таблицы';

  @override
  String get exportCsvDone => 'Экспортировано';

  @override
  String get forgetTitle => 'Убрать с этого устройства';

  @override
  String get forgetHelp => 'Для остальных участников группа останется на сервере';

  @override
  String get forgetBody => 'вы сможете снова открыть её по ссылке.';

  @override
  String get groupYou => 'вы';

  @override
  String get leaveTitle => 'Покинуть группу';

  @override
  String get leaveHelp => 'Расходы сохранятся; вы сможете вступить снова по ссылке';

  @override
  String get leaveBody => 'Группа исчезнет из вашего списка, но расходы и баланс останутся в ней.';

  @override
  String get leaveAction => 'Покинуть';

  @override
  String get tabExpenses => 'Расходы';

  @override
  String get heroWhoTitle => 'Кто вы в этой группе?';

  @override
  String get heroWhoBody => 'Выберите своё имя, чтобы узнать, кому вы должны и кто должен вам.';

  @override
  String get heroWhoAction => 'Выбрать';

  @override
  String get heroJoinTitle => 'вы просматриваете группу';

  @override
  String get heroJoinBody => 'Вступите в группу, чтобы добавлять расходы и видеть свои долги.';

  @override
  String get joinAction => 'Вступить';

  @override
  String get heroOwed => 'вам должны';

  @override
  String get heroOwe => 'вы должны';

  @override
  String get heroSettled => 'вы рассчитались';

  @override
  String heroYouAre(String name) {
    return 'вы — $name';
  }

  @override
  String get expenseAdd => 'Добавить расход';

  @override
  String shortcutAddExpense(String group) {
    return 'Расход в $group';
  }

  @override
  String get widgetPickGroup => 'Какую группу показать?';

  @override
  String get widgetNoGroups => 'Сначала откройте Balnana и добавьте группу.';

  @override
  String get expensesEmptyTitle => 'Расходов пока нет';

  @override
  String get expensesEmptyBody => 'Добавьте первый расход, и Balnana рассчитает, кто кому должен.';

  @override
  String get expensesSearchHint => 'Поиск по названиям, примечаниям и местам';

  @override
  String get searchClear => 'Очистить поиск';

  @override
  String get expensesNoMatchTitle => 'Ничего не найдено';

  @override
  String get expensesNoMatchBody => 'Попробуйте изменить запрос или убрать часть фильтров.';

  @override
  String get filterAnyone => 'Любой участник';

  @override
  String get filterAnyCategory => 'Любая категория';

  @override
  String get filterClear => 'Сбросить фильтры';

  @override
  String get periodAll => 'За всё время';

  @override
  String get periodThisMonth => 'В этом месяце';

  @override
  String get periodLastMonth => 'В прошлом месяце';

  @override
  String get periodThisYear => 'В этом году';

  @override
  String get periodPickDays => 'Выбрать даты…';

  @override
  String get statsTitle => 'Расходы';

  @override
  String get statsTotal => 'Всего потрачено';

  @override
  String statsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count расхода',
      many: '$count расходов',
      few: '$count расхода',
      two: '$count расхода',
      one: '$count расход',
    );
    return '$_temp0';
  }

  @override
  String get statsByCategory => 'По категориям';

  @override
  String get statsByMember => 'Оплачено и доля каждого';

  @override
  String get statsPaid => 'Оплачено';

  @override
  String get statsShare => 'Доля';

  @override
  String get statsByMonth => 'По месяцам';

  @override
  String get statsNoCategory => 'Без категории';

  @override
  String get statsEmptyTitle => 'Пока ничего не потрачено';

  @override
  String get statsEmptyBody => 'За этот период расходов нет.';

  @override
  String get dateToday => 'Сегодня';

  @override
  String get dateYesterday => 'Вчера';

  @override
  String expensePaidBy(String name, String amount) {
    return '$name заплатил(а) $amount';
  }

  @override
  String expensePaidByMany(int count, String amount) {
    return 'Оплачено участниками ($count): $amount';
  }

  @override
  String expensePaidByName(String name) {
    return '$name заплатил(а)';
  }

  @override
  String expensePaidByManyNames(int count) {
    return 'Плательщики ($count)';
  }

  @override
  String expenseReceivedBy(String name, String amount) {
    return '$name получил(а) $amount';
  }

  @override
  String expenseReceivedByName(String name) {
    return '$name получил(а)';
  }

  @override
  String expenseReceivedByManyNames(int count) {
    return 'Получатели ($count)';
  }

  @override
  String expenseReceivedByMany(int count, String amount) {
    return 'Получено участниками ($count): $amount';
  }

  @override
  String get transactionRefund => 'Возврат';

  @override
  String get transactionIncome => 'Доход';

  @override
  String expenseDeleted(String title) {
    return 'Удалено: «$title»';
  }

  @override
  String get expenseNew => 'Новый расход';

  @override
  String get expenseEdit => 'Изменить расход';

  @override
  String get expenseDelete => 'Удалить';

  @override
  String get expenseAmount => 'Сумма';

  @override
  String get expenseTitle => 'На что потратили?';

  @override
  String get expenseTitleHint => 'Ужин, билеты, такси…';

  @override
  String get expenseAmountFromPayers => 'Общая сумма платежей участников';

  @override
  String expensePaidIn(String currency) {
    return 'Оплачено в валюте $currency';
  }

  @override
  String expenseRate(String from, String to) {
    return '1 $from в $to';
  }

  @override
  String expenseInGroupCurrency(String currency) {
    return 'Итого в валюте $currency';
  }

  @override
  String expenseForeignHelp(String currency) {
    return 'Баланс считается в валюте $currency. Введите курс или сумму после конвертации, например из выписки по карте.';
  }

  @override
  String expenseRateFrom(String source, String date) {
    return 'Курс от $source, $date.';
  }

  @override
  String get expenseNote => 'Примечание';

  @override
  String get expenseNoteHint => 'Необязательно';

  @override
  String get expenseLocation => 'Место';

  @override
  String get expenseLocationHint => 'Где это было? (необязательно)';

  @override
  String get locationPickOnMap => 'Выбрать на карте';

  @override
  String get locationUseCurrent => 'Определить моё местоположение';

  @override
  String get locationFinding => 'Определяем местоположение…';

  @override
  String get locationChange => 'Изменить на карте';

  @override
  String get locationRemovePin => 'Убрать метку';

  @override
  String get locationOpenInMaps => 'Открыть на карте';

  @override
  String get locationPickTitle => 'Выберите место';

  @override
  String get locationPickHint => 'Нажмите на карту, чтобы поставить метку';

  @override
  String get locationPickDone => 'Готово';

  @override
  String get locationShowMap => 'Показать карту';

  @override
  String get mapCredits => 'Источники карты';

  @override
  String get locationDenied =>
      'Разрешите Balnana доступ к местоположению в настройках устройства или браузера.';

  @override
  String get locationOff => 'На этом устройстве отключена геолокация.';

  @override
  String get locationUnavailable =>
      'Не удалось определить ваше местоположение. Попробуйте ещё раз или поставьте метку на карте.';

  @override
  String get expenseReceipt => 'Чек';

  @override
  String get expenseHasReceipt => 'Есть фото чека';

  @override
  String get expenseHasLocation => 'Есть место';

  @override
  String get receiptTakePhoto => 'Сфотографировать';

  @override
  String get receiptChoose => 'Выбрать изображение';

  @override
  String get receiptRemove => 'Удалить';

  @override
  String get receiptView => 'Фото чека';

  @override
  String receiptNotSaved(String reason) {
    return 'Расход сохранён, но фото чека сохранить не удалось. $reason';
  }

  @override
  String get expensePaidByLabel => 'Оплатил(а)';

  @override
  String get expenseReceivedForLabel => 'Получено за';

  @override
  String get expenseReceivedByLabel => 'Получил(а)';

  @override
  String get expenseMultiplePayers => 'Несколько участников';

  @override
  String get expenseSplit => 'Разделить';

  @override
  String get splitEqual => 'Поровну';

  @override
  String get splitExact => 'По суммам';

  @override
  String get splitShares => 'По долям';

  @override
  String splitLeft(String amount) {
    return 'Осталось распределить: $amount';
  }

  @override
  String splitOver(String amount) {
    return 'Превышение: $amount';
  }

  @override
  String get conflictTitle => 'Изменено кем-то ещё';

  @override
  String get conflictReload => 'Обновить';

  @override
  String get expenseChangedElsewhere =>
      'Кто-то другой изменил этот расход. Обновите страницу, чтобы увидеть его версию и отменить свои изменения.';

  @override
  String get expenseNewerTitle => 'Создано в более новой версии';

  @override
  String get expenseNewerBody => 'Обновите Balnana, чтобы изменить эту запись.';

  @override
  String get suggestedPayments => 'Рекомендуемые платежи';

  @override
  String transferYouPay(String name) {
    return 'вы платите участнику $name';
  }

  @override
  String transferPaysYou(String name) {
    return 'Участник $name платит вам';
  }

  @override
  String transferPays(String from, String to) {
    return '$from платит $to';
  }

  @override
  String get recordPayment => 'Записать';

  @override
  String get remindAction => 'Напомнить';

  @override
  String remindTitle(String name) {
    return 'Напомнить: $name';
  }

  @override
  String get remindNotify => 'Отправить уведомление';

  @override
  String get remindNeedsPlan => 'Не входит в тариф этой группы';

  @override
  String get remindShare => 'Поделиться сообщением';

  @override
  String remindSent(String name) {
    return 'Напоминание отправлено: $name';
  }

  @override
  String remindNoDevices(String name) {
    return '$name не получает уведомления';
  }

  @override
  String get remindCopied => 'Напоминание скопировано';

  @override
  String reminderMessage(String payee, String amount, String group) {
    return 'Напоминание: вы должны $payee $amount в группе «$group».';
  }

  @override
  String activityGroupCreated(String who, String group) {
    return '$who создал(а) группу «$group»';
  }

  @override
  String activityGroupUpdated(String who) {
    return '$who изменил(а) данные группы';
  }

  @override
  String activityLinkReset(String who) {
    return '$who сбросил(а) ссылку на группу';
  }

  @override
  String activityLinkClosed(String who) {
    return '$who отключил(а) вступление по ссылке';
  }

  @override
  String activityLinkOpened(String who) {
    return '$who включил(а) вступление по ссылке';
  }

  @override
  String activityMemberAdded(String who, String name) {
    return '$who добавил(а) участника $name';
  }

  @override
  String activityMemberRenamed(String who, String oldName, String name) {
    return '$who переименовал(а) участника: $oldName → $name';
  }

  @override
  String activityMemberRemoved(String who, String name) {
    return '$who удалил(а) участника $name';
  }

  @override
  String activityCategoryAdded(String who, String name) {
    return '$who добавил(а) категорию «$name»';
  }

  @override
  String activityCategoryUpdated(String who) {
    return '$who изменил(а) категории';
  }

  @override
  String activityCategoryDeleted(String who, String name) {
    return '$who удалил(а) категорию «$name»';
  }

  @override
  String activityMemberJoined(String name) {
    return '$name вступил(а) в группу';
  }

  @override
  String activityExpenseAdded(String who, String title, String amount) {
    return '$who добавил(а) расход «$title» ($amount)';
  }

  @override
  String activityExpenseUpdated(String who, String title, String amount) {
    return '$who изменил(а) расход «$title» ($amount)';
  }

  @override
  String activityExpenseDeleted(String who, String title) {
    return '$who удалил(а) расход «$title»';
  }

  @override
  String activityExpenseRestored(String who, String title) {
    return '$who восстановил(а) расход «$title»';
  }

  @override
  String activityPaymentAdded(String who, String from, String to, String amount) {
    return '$who записал(а) платёж от $from участнику $to на сумму $amount';
  }

  @override
  String activityPaymentDeleted(String who, String amount) {
    return '$who удалил(а) платёж на сумму $amount';
  }

  @override
  String activityPaymentRestored(String who, String amount) {
    return '$who восстановил(а) платёж на сумму $amount';
  }

  @override
  String activityGroupImported(String who, int count, String source) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count записи',
      many: '$count записей',
      few: '$count записи',
      two: '$count записи',
      one: '$count запись',
    );
    return '$who импортировал(а) из $source: $_temp0';
  }

  @override
  String activityReceiptAdded(String who, String title) {
    return '$who добавил(а) фото чека к расходу «$title»';
  }

  @override
  String activityReceiptRemoved(String who, String title) {
    return '$who удалил(а) фото чека из расхода «$title»';
  }

  @override
  String activityOther(String who) {
    return '$who изменил(а) данные';
  }

  @override
  String get navGroups => 'Группы';

  @override
  String get navActivity => 'Активность';

  @override
  String get navSettings => 'Настройки';

  @override
  String get groupsEmptyTitle => 'Пока нет групп';

  @override
  String get groupsEmptyBody => 'Здесь появятся созданные вами группы и группы, открытые по ссылке.';

  @override
  String get groupsNoServerTitle => 'Подключитесь к серверу';

  @override
  String get groupsNoServerBody =>
      'Balnana хранит ваши группы на выбранном вами сервере, например на собственном.';

  @override
  String get groupsNoServerAction => 'Выбрать сервер';

  @override
  String get groupsUnreachableTitle => 'Не удаётся подключиться к серверу';

  @override
  String get groupsUnreachableBody => 'Проверьте подключение или адрес сервера в настройках.';

  @override
  String activityPartial(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count группы не загрузились, поэтому их изменения не показаны.',
      many: '$count групп не загрузились, поэтому их изменения не показаны.',
      few: '$count группы не загрузились, поэтому их изменения не показаны.',
      two: '$count группы не загрузились, поэтому их изменения не показаны.',
      one: '$count группа не загрузилась, поэтому её изменения не показаны.',
    );
    return '$_temp0';
  }

  @override
  String get activityEmptyTitle => 'Пока здесь ничего нет';

  @override
  String get activityEmptyBody => 'Здесь будут появляться новые расходы и платежи в ваших группах.';

  @override
  String get notFoundTitle => 'Страница не найдена';

  @override
  String get notFoundBody => 'Этот адрес никуда не ведёт в Balnana.';

  @override
  String get notFoundAction => 'К списку групп';

  @override
  String get settingsAppearance => 'Внешний вид';

  @override
  String get settingsAccount => 'Аккаунт';

  @override
  String get accountRename => 'Изменить имя';

  @override
  String get passwordChange => 'Изменить пароль';

  @override
  String get passwordChanged => 'Пароль изменён. На других устройствах выполнен выход из аккаунта.';

  @override
  String get passwordSet => 'Задать пароль';

  @override
  String get passwordSetHelp => 'Входите по электронной почте или имени пользователя и паролю';

  @override
  String get passwordSetDone => 'Пароль задан. На других устройствах выполнен выход из аккаунта.';

  @override
  String get passwordCurrent => 'Текущий пароль';

  @override
  String get passwordNew => 'Новый пароль';

  @override
  String get signOut => 'Выйти';

  @override
  String get accountOAuthLinked => 'Используется для входа в этот аккаунт. Нажмите, чтобы удалить.';

  @override
  String get accountOAuthAdd => 'Добавить способ входа';

  @override
  String accountOAuthAddTitle(String name) {
    return 'Добавить $name';
  }

  @override
  String accountOAuthAdded(String name) {
    return 'Теперь можно входить через $name.';
  }

  @override
  String accountOAuthRemoveTitle(String name) {
    return 'Удалить $name?';
  }

  @override
  String accountOAuthRemoveBody(String name) {
    return 'вы не сможете входить через $name, пока не добавите этот способ снова.';
  }

  @override
  String get accountOAuthRemove => 'Удалить';

  @override
  String accountOAuthRemoved(String name) {
    return 'Способ входа $name удалён.';
  }

  @override
  String get confirmEmailTitle => 'Подтвердите адрес электронной почты';

  @override
  String confirmEmailBody(String email) {
    return 'На этом сервере нужно подтвердить адрес. Откройте ссылку, отправленную на $email.';
  }

  @override
  String get confirmEmailDone => 'Я подтвердил(а)';

  @override
  String get confirmEmailResend => 'Отправить ссылку ещё раз';

  @override
  String get confirmEmailNotYet => 'Адрес пока не подтверждён. Откройте ссылку из письма.';

  @override
  String get settingsTheme => 'Тема';

  @override
  String get themeSystem => 'Как в системе';

  @override
  String get themeLight => 'Светлая';

  @override
  String get themeDark => 'Тёмная';

  @override
  String get settingsDynamicColor => 'Цвета обоев';

  @override
  String get settingsDynamicColorSubtitle => 'Использовать цвета устройства вместо жёлтого цвета Balnana';

  @override
  String get settingsWallpaperGroups => 'Цвета обоев в группах';

  @override
  String get settingsWallpaperGroupsSubtitle => 'Использовать в группах цвета устройства вместо собственных';

  @override
  String get settingsPureBlack => 'Чёрная тема';

  @override
  String get settingsPureBlackSubtitle => 'Более тёмная тема для OLED-экранов';

  @override
  String get settingsMyShare => 'Показывать мою долю';

  @override
  String get settingsMyShareSubtitle =>
      'В расходах показывается ваша доля долга или переплаты, а не общая сумма';

  @override
  String get settingsLanguage => 'Язык';

  @override
  String get languageSystem => 'Как в системе';

  @override
  String get settingsNotifications => 'Уведомления';

  @override
  String get settingsNotificationsSubtitle =>
      'Когда кто-то добавляет, изменяет или удаляет расход, в котором вы участвуете';

  @override
  String get settingsNotificationsBlocked =>
      'Уведомления заблокированы в настройках телефона. Разрешите уведомления Balnana, чтобы получать их.';

  @override
  String get settingsNotificationsBlockedBrowser =>
      'Не разрешены в этом браузере: разрешите уведомления для этого сайта в его настройках, чтобы их видеть';

  @override
  String get pushChannel => 'Расходы';

  @override
  String get pushChannelDescription =>
      'Когда кто-то добавляет, изменяет или удаляет расход, в котором вы участвуете';

  @override
  String pushExpenseAdded(String who, String title, String amount) {
    return '$who добавил(а) расход $title · $amount';
  }

  @override
  String pushExpenseEdited(String who, String title, String amount) {
    return '$who изменил(а) расход $title · $amount';
  }

  @override
  String pushExpenseDeleted(String who, String title, String amount) {
    return '$who удалил(а) расход $title · $amount';
  }

  @override
  String pushExpenseAddedAnon(String title, String amount) {
    return 'Добавлен расход $title · $amount';
  }

  @override
  String pushExpenseEditedAnon(String title, String amount) {
    return 'Изменён расход $title · $amount';
  }

  @override
  String pushExpenseDeletedAnon(String title, String amount) {
    return 'Удалён расход $title · $amount';
  }

  @override
  String pushReminder(String who, String amount) {
    return '$who напоминает, что вы должны $amount';
  }

  @override
  String pushPaymentAdded(String payer, String payee, String amount) {
    return 'Платёж от $payer участнику $payee: $amount';
  }

  @override
  String get settingsConnection => 'Подключение';

  @override
  String get settingsServer => 'Сервер';

  @override
  String get serverNotSet => 'Не задан';

  @override
  String get settingsAbout => 'О приложении';

  @override
  String get aboutVersion => 'Версия';

  @override
  String get aboutLicenses => 'Лицензии открытого ПО';

  @override
  String get aboutSource => 'Исходный код';

  @override
  String get aboutSourceCopied => 'Не удалось открыть браузер, поэтому ссылка скопирована';

  @override
  String get serverTitle => 'Сервер';

  @override
  String get serverIntro =>
      'Введите адрес сервера Balnana. Его может запустить любой; обычно по этому адресу открывается веб-приложение.';

  @override
  String get serverUrlLabel => 'Адрес сервера';

  @override
  String get serverUrlHint => 'https://balnana.example.com';

  @override
  String get serverTest => 'Проверить подключение';

  @override
  String get serverSaveAnyway => 'Всё равно сохранить';

  @override
  String get serverReset => 'Использовать сервер по умолчанию';

  @override
  String serverDefault(String url) {
    return 'По умолчанию: $url';
  }

  @override
  String serverConnected(String version) {
    return 'Подключено к Balnana $version';
  }

  @override
  String get serverModeLink => 'Группы доступны по закрытой ссылке. Аккаунт не нужен.';

  @override
  String get serverModeAccounts => 'Участники входят в аккаунт.';

  @override
  String get serverInsecure =>
      'Соединение не зашифровано (http). Все в сети могут прочитать ваши данные. Используйте https для серверов вне домашней сети.';

  @override
  String get serverErrorInvalid => 'Введите веб-адрес, например balnana.example.com';

  @override
  String get serverErrorUnreachable =>
      'Не удалось подключиться. Проверьте адрес и убедитесь, что сервер работает.';

  @override
  String get serverErrorNotBalnana => 'Сервер ответил, но это не сервер Balnana.';

  @override
  String get serverSaved => 'Сервер сохранён';

  @override
  String get signIn => 'Войти';

  @override
  String get groupSignInTitle => 'Войдите, чтобы открыть эту группу';

  @override
  String get groupSignInBody =>
      'Эта группа доступна только её участникам. Войдите, чтобы просмотреть её или вступить.';

  @override
  String get signInTitle => 'С возвращением';

  @override
  String get signInBody => 'Войдите, чтобы увидеть свои группы.';

  @override
  String get signInNoPassword =>
      'На этом сервере используется другой способ входа. Обратитесь к администратору.';

  @override
  String get registerTitle => 'Создать аккаунт';

  @override
  String get registerBody => 'ваши группы будут доступны на всех устройствах.';

  @override
  String get registerAction => 'Создать аккаунт';

  @override
  String get registerHaveAccount => 'У меня уже есть аккаунт';

  @override
  String get signInNoAccount => 'Создать аккаунт';

  @override
  String get accountName => 'ваше имя';

  @override
  String get accountNameHelp => 'Так вас будут видеть участники групп';

  @override
  String get accountEmail => 'Электронная почта';

  @override
  String get accountPassword => 'Пароль';

  @override
  String get accountPasswordHelp => 'Не менее 8 символов';

  @override
  String get passwordShow => 'Показать пароль';

  @override
  String get passwordHide => 'Скрыть пароль';

  @override
  String get joinPickName => 'Выбрать другое имя';

  @override
  String joinTitle(String name) {
    return 'Вступить как $name';
  }

  @override
  String get joinBody => 'вы среди этих участников? Выберите себя, чтобы взять на себя их расходы.';

  @override
  String get joinBodyNew => 'Вступите, чтобы добавлять расходы и видеть свой баланс.';

  @override
  String get joinAsNew => 'Я новый участник';

  @override
  String joinAsName(String name) {
    return 'Вступить как $name';
  }

  @override
  String joinTaken(String names) {
    return 'Уже вступили: $names';
  }

  @override
  String joinTakenCount(int count) {
    return '$count участников уже вступили.';
  }

  @override
  String get commonContinue => 'Продолжить';

  @override
  String get errorEmailOff => 'Этот сервер не отправляет электронную почту.';

  @override
  String get errorInvalidToken => 'Срок действия ссылки истёк или её уже использовали.';

  @override
  String get forgotPasswordTitle => 'Забыли пароль?';

  @override
  String get forgotPasswordBody => 'Мы отправим вам ссылку для создания нового пароля.';

  @override
  String get forgotPasswordAction => 'Отправить ссылку';

  @override
  String get forgotPasswordSent => 'Если аккаунт с таким адресом существует, ссылка уже отправлена.';

  @override
  String get resetPasswordTitle => 'Создайте новый пароль';

  @override
  String get resetPasswordBody =>
      'вы выйдете из аккаунта на всех устройствах, а затем сможете войти с новым паролем.';

  @override
  String get resetPasswordAction => 'Сохранить пароль';

  @override
  String get resetPasswordDone => 'Пароль изменён. Войдите с новым паролем.';

  @override
  String get verifyEmailTitle => 'Подтвердите адрес электронной почты';

  @override
  String get verifyEmailHelp => 'Это поможет восстановить пароль, если вы его забудете';

  @override
  String verifyEmailSent(String email) {
    return 'Откройте ссылку, отправленную на $email.';
  }

  @override
  String get verifyEmailDone => 'Адрес подтверждён';

  @override
  String get verifyEmailDoneBody => 'Спасибо! Адрес подтверждён.';

  @override
  String get verifyEmailFailed => 'Не удалось подтвердить адрес электронной почты';

  @override
  String get inviteByEmail => 'Пригласить по электронной почте';

  @override
  String get inviteByEmailHelp => 'Отправить кому-нибудь ссылку для вступления';

  @override
  String get inviteAs => 'Вступить как';

  @override
  String get inviteAsHelp => 'Приглашённый сможет взять на себя расходы этого участника.';

  @override
  String get inviteAsAnyone => 'Новый участник';

  @override
  String get inviteSend => 'Отправить приглашение';

  @override
  String inviteSent(String email) {
    return 'Приглашение отправлено на $email.';
  }

  @override
  String inviteTitle(String name, String group) {
    return '$name приглашает вас в группу «$group»';
  }

  @override
  String inviteTitleAnonymous(String group) {
    return 'вас приглашают в группу «$group»';
  }

  @override
  String inviteBody(String email) {
    return 'Создайте аккаунт с адресом $email, чтобы вступить, или войдите в существующий.';
  }

  @override
  String get inviteBodySignedIn => 'Вступите, чтобы добавлять расходы и видеть свой баланс.';

  @override
  String get inviteAction => 'Открыть приглашение';

  @override
  String get inviteMissingTitle => 'Приглашение недействительно';

  @override
  String get inviteMissingBody =>
      'Возможно, срок действия приглашения истёк или его уже использовали. Попросите прислать новое.';

  @override
  String get joinInvitedAs => 'вы приглашены как этот участник';

  @override
  String signInWith(String provider) {
    return 'Продолжить через $provider';
  }

  @override
  String get signInOr => 'или';

  @override
  String get oauthFailedTitle => 'Не удалось войти';

  @override
  String get oauthPendingTitle => 'Для этого адреса уже есть аккаунт';

  @override
  String oauthPendingBody(String provider, String email) {
    return '$provider сообщает, что адрес $email принадлежит вам, но аккаунт с ним ещё не подтверждён. Что сделать?';
  }

  @override
  String get oauthPendingLink => 'Добавить к этому аккаунту';

  @override
  String get oauthPendingLinkHelp => 'Введите пароль от аккаунта. Он продолжит работать.';

  @override
  String get oauthPendingTakeOver => 'Заменить способ входа';

  @override
  String get oauthPendingTakeOverHelp =>
      'Пароль и другие способы входа будут удалены, а все, кто вошёл в аккаунт, выйдут.';

  @override
  String get oauthPendingNew => 'Создать новый аккаунт';

  @override
  String oauthPendingNewHelp(String email) {
    return 'В другом аккаунте останутся его группы, но адрес $email будет удалён.';
  }

  @override
  String get oauthPendingPassword => 'Пароль от этого аккаунта';

  @override
  String get oauthPendingWrongPassword => 'Неверный пароль.';

  @override
  String get oauthOtherServer => 'Вход начат на другом сервере. Выберите нужный сервер и войдите ещё раз.';

  @override
  String get oauthBackToSignIn => 'Вернуться ко входу';

  @override
  String get errorOAuthFailed => 'Не удалось войти. Попробуйте ещё раз.';

  @override
  String get errorEmailHasAccount =>
      'Аккаунт с таким адресом уже есть. Войдите в него, а затем добавьте этот способ входа в настройках.';

  @override
  String get errorIdentityTaken => 'Этот способ входа уже привязан к другому аккаунту.';

  @override
  String get errorLastSignInMethod =>
      'Это ваш единственный способ входа. Сначала задайте пароль или добавьте другой способ.';

  @override
  String get errorEmailUnverified => 'Сначала подтвердите адрес электронной почты.';

  @override
  String get errorOAuthCancelled => 'Вход отменён.';

  @override
  String get importTitle => 'Импорт из Settle Up';

  @override
  String get importAction => 'Импортировать';

  @override
  String get importIntro =>
      'В Settle Up экспортируйте группу в CSV-файл, а затем выберите его здесь. Импортируются расходы, платежи и все участники группы, а баланс останется прежним.';

  @override
  String get importChooseFile => 'Выбрать CSV-файл';

  @override
  String get importChooseOther => 'Выбрать другой файл';

  @override
  String get importReading => 'Читаем файл…';

  @override
  String importSummary(int expenses, int payments) {
    String _temp0 = intl.Intl.pluralLogic(
      expenses,
      locale: localeName,
      other: '$expenses расхода',
      many: '$expenses расходов',
      few: '$expenses расхода',
      two: '$expenses расхода',
      one: '$expenses расход',
    );
    String _temp1 = intl.Intl.pluralLogic(
      payments,
      locale: localeName,
      other: '$payments платежа',
      many: '$payments платежей',
      few: '$payments платежа',
      two: '$payments платежа',
      one: '$payments платёж',
    );
    return '$_temp0, $_temp1';
  }

  @override
  String importDates(String from, String to) {
    return 'С $from по $to';
  }

  @override
  String importCurrency(String currency) {
    return 'Валюта: $currency. Для записей в других валютах используются суммы, пересчитанные в Settle Up.';
  }

  @override
  String importSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count записи с нулевой суммой не импортированы.',
      many: '$count записей с нулевой суммой не импортированы.',
      few: '$count записи с нулевой суммой не импортированы.',
      two: '$count записи с нулевой суммой не импортированы.',
      one: '$count запись с нулевой суммой не импортирована.',
    );
    return '$_temp0';
  }

  @override
  String get importWhoAreYou => 'Кто из них вы?';

  @override
  String get importUntitled => 'Без названия';

  @override
  String get errorImportFile => 'Похоже, это не CSV-файл экспорта Settle Up.';

  @override
  String get errorImportCurrency =>
      'В файле нет записей без курса обмена, поэтому определить валюту группы не удалось.';

  @override
  String get errorImportTooBig => 'Файл слишком большой для импорта.';

  @override
  String get errorBadImage =>
      'Это изображение нельзя использовать. Выберите изображение в формате JPEG, PNG или WebP.';

  @override
  String get errorReceiptTooBig => 'Изображение слишком большое. Выберите файл размером до 10 МБ.';

  @override
  String get errorImportMe => 'Выберите, кто из участников — это вы.';

  @override
  String errorImportRow(int line, String reason) {
    return 'Не удалось импортировать строку $line файла: $reason';
  }

  @override
  String get errorImportAmount => 'не удалось прочитать сумму.';

  @override
  String get errorImportCounts => 'имена и суммы не совпадают.';

  @override
  String get errorImportDate => 'не удалось прочитать дату.';

  @override
  String get errorImportType => 'тип должен быть расходом, переводом или доходом.';

  @override
  String get errorImportTransfer => 'для перевода нужен один отправитель и один получатель.';

  @override
  String get errorImportRowCurrency => 'используется другая валюта без курса обмена.';

  @override
  String get adminSetupTitle => 'Настроить сервер';

  @override
  String get adminSetupBody =>
      'Задайте пароль администратора. Он защищает эту страницу с настройками сервера. Имени пользователя нет: настройки может изменить любой, кто знает пароль.';

  @override
  String get adminSetupCode => 'Код настройки';

  @override
  String get adminSetupCodeHelp =>
      'На сервере уже есть данные, поэтому при запуске код настройки был записан в журнал. Для Docker: docker compose logs balnana';

  @override
  String get adminSetupAction => 'Задать пароль';

  @override
  String get adminPassword => 'Пароль администратора';

  @override
  String get adminPasswordRepeat => 'Повторите пароль';

  @override
  String get adminPasswordMismatch => 'Пароли не совпадают.';

  @override
  String get adminLoginTitle => 'Администрирование';

  @override
  String get adminLoginBody => 'Введите пароль администратора, чтобы изменить настройки сервера.';

  @override
  String get adminLoginAction => 'Войти';

  @override
  String get adminSettingsTitle => 'Настройки сервера';

  @override
  String get adminSaved => 'Настройки сохранены и применены.';

  @override
  String get adminSaveFailed => 'Ничего не сохранено. Проверьте настройки, отмеченные цветом.';

  @override
  String get adminChangePassword => 'Изменить пароль администратора';

  @override
  String get adminPasswordCurrent => 'Текущий пароль';

  @override
  String get adminPasswordNew => 'Новый пароль';

  @override
  String get adminPasswordChanged => 'Пароль изменён. В других сеансах администратора выполнен выход.';

  @override
  String get adminSignOut => 'Выйти из панели администратора';

  @override
  String get adminBackHome => 'Вернуться в Balnana';

  @override
  String get adminRequireEmail => 'Требовать адрес электронной почты';

  @override
  String get adminRequireEmailHelp =>
      'Если выключено, при регистрации можно указать имя пользователя без адреса электронной почты. Для входа подойдёт то или другое.';

  @override
  String get adminRequireEmailUnused =>
      'Работает только для входа по электронной почте и паролю, который сейчас выключен.';

  @override
  String get accountUsername => 'Имя пользователя';

  @override
  String get accountUsernameHelp =>
      'От 3 до 32 букв, цифр, точек, дефисов или подчёркиваний. Используйте его для входа.';

  @override
  String get accountEmailOptional => 'Электронная почта (необязательно)';

  @override
  String get accountEmailOptionalHelp =>
      'На этот адрес можно получать приглашения в группы и ссылки для сброса забытого пароля.';

  @override
  String get accountLogin => 'Электронная почта или имя пользователя';

  @override
  String get errorInvalidUsername =>
      'Используйте от 3 до 32 букв, цифр, точек, дефисов или подчёркиваний. Начните с буквы или цифры.';

  @override
  String get errorUsernameTaken => 'Это имя пользователя уже занято.';

  @override
  String get adminDiscardTitle => 'Отменить изменения?';

  @override
  String get adminDiscardBody => 'Изменения настроек ещё не сохранены.';

  @override
  String get adminDiscard => 'Отменить';

  @override
  String adminLocked(String key) {
    return 'Задано на сервере параметром $key';
  }

  @override
  String adminDefault(String value) {
    return 'По умолчанию: $value';
  }

  @override
  String get adminSecretSaved => 'Сохранено. Введите новое значение, чтобы заменить его.';

  @override
  String get adminSecretRemoved => 'Будет удалено после сохранения.';

  @override
  String get adminSecretRemove => 'Удалить сохранённое значение';

  @override
  String get adminSectionGeneral => 'Основные';

  @override
  String get adminSectionAccess => 'Доступ';

  @override
  String get adminSectionMaps => 'Карты';

  @override
  String get adminSectionAccounts => 'Аккаунты';

  @override
  String get adminSectionAccountsBody => 'Эти настройки действуют, если для доступа нужны аккаунты.';

  @override
  String get adminSectionEmail => 'Электронная почта (SMTP)';

  @override
  String get adminSectionEmailBody => 'Подтверждение адресов, сброс паролей и приглашения.';

  @override
  String get adminSmtpOn => 'Отправлять письма';

  @override
  String get adminSectionGoogle => 'Вход через Google';

  @override
  String adminSectionGoogleBody(String url) {
    return 'Добавьте $url как URI перенаправления в консоли Google Cloud.';
  }

  @override
  String get adminGoogleOn => 'Разрешить вход через Google';

  @override
  String get adminGoogleOnHelp => 'Участники смогут входить через аккаунт Google.';

  @override
  String get adminSectionOidc => 'Вход через OpenID Connect';

  @override
  String adminSectionOidcBody(String url) {
    return 'Добавьте $url как URI перенаправления у провайдера.';
  }

  @override
  String get adminOidcHelp =>
      'Можно использовать любого провайдера OpenID Connect, например Authentik, Keycloak или Dex. Добавьте сколько угодно провайдеров.';

  @override
  String get adminOidcAdd => 'Добавить провайдера';

  @override
  String get adminOidcRemove => 'Удалить провайдера';

  @override
  String get adminOidcNew => 'Новый провайдер';

  @override
  String get adminOidcId => 'ID';

  @override
  String get adminOidcIdHelp =>
      'Строчные буквы, цифры и дефисы. Это часть URI перенаправления; позже её нельзя будет изменить.';

  @override
  String get adminOidcIdInvalid =>
      'Используйте до 32 строчных букв, цифр и дефисов. Начните с буквы или цифры.';

  @override
  String get adminOidcIdTaken => 'У другого провайдера уже есть такой ID.';

  @override
  String get adminTrustEmail => 'Доверять адресу электронной почты';

  @override
  String get adminGoogleTrustEmailHelp =>
      'Если для адреса входа через Google уже есть аккаунт, пользователь войдёт в него. Если выключено, он войдёт с паролем и добавит Google в настройках.';

  @override
  String get adminOidcTrustEmailHelp =>
      'Используйте только провайдера, которым вы управляете или которому доверяете проверку адресов. Если выключено, пользователь войдёт с паролем и добавит провайдера в настройках.';

  @override
  String get adminRequireVerified => 'Требовать подтверждение адреса электронной почты';

  @override
  String get adminRequireVerifiedHelp =>
      'Аккаунтом нельзя пользоваться, пока адрес не подтверждён. Если доверенный способ входа использует тот же адрес, он заменит неподтверждённый аккаунт. Если выключено, пользователь сам решает, что делать.';

  @override
  String get adminRequireVerifiedUnused => 'Требуется отправка электронных писем.';

  @override
  String get adminSectionAndroid => 'Ссылки Android-приложения';

  @override
  String get adminSectionAndroidBody =>
      'Сборки Android для этого сервера открывают его ссылки в приложении. Чтобы не спрашивать каждый раз, укажите SHA-256-отпечатки сертификатов, которыми подписаны эти сборки.';

  @override
  String get adminPublicUrl => 'Публичный адрес';

  @override
  String get adminPublicUrlHelp =>
      'По этому адресу пользователи открывают сервер. На его основе создаются ссылки на группы и в письмах.';

  @override
  String get adminSourceUrl => 'Ссылка на исходный код';

  @override
  String get adminSourceUrlHelp =>
      'Укажите, где получить исходный код сервера. Лицензия AGPL-3.0 требует этого, если вы запускаете изменённую версию.';

  @override
  String get adminAuthMode => 'Доступ';

  @override
  String get adminAuthModeLink => 'Ссылки на группы';

  @override
  String get adminAuthModeLinkHelp => 'Вход не нужен: для доступа достаточно закрытой ссылки на группу.';

  @override
  String get adminAuthModeAccounts => 'Аккаунты';

  @override
  String get adminAuthModeAccountsHelp =>
      'Участники входят в аккаунт, а по ссылке в группу могут вступить только те, кто уже вошёл.';

  @override
  String get adminPasswordLogin => 'Вход по электронной почте и паролю';

  @override
  String get adminPasswordForced =>
      'Останется включённым, пока не будет настроен вход через Google или OpenID Connect, чтобы всегда был доступен способ входа.';

  @override
  String get adminSignup => 'Кто может создать аккаунт';

  @override
  String get adminSignupOpen => 'Все';

  @override
  String get adminSignupOpenHelp => 'Зарегистрироваться может любой, у кого есть доступ к серверу.';

  @override
  String get adminSignupInvite => 'Приглашённые';

  @override
  String get adminSignupInviteHelp =>
      'Зарегистрироваться могут только те, кого пригласили в группу по электронной почте, и только на адрес, куда пришло приглашение. Одной ссылки на группу недостаточно. Для приглашений нужно включить электронную почту.';

  @override
  String get adminSignupClosed => 'Никто';

  @override
  String get adminSignupClosedHelp => 'Новые аккаунты создавать нельзя. Существующие продолжат работать.';

  @override
  String get adminSignupHelp => 'Первый аккаунт всегда можно создать.';

  @override
  String get adminLinkGroups => 'Открывать группы по ссылке';

  @override
  String get adminLinkGroupsHelp => 'Участники групп могут разрешить доступ по ссылке без входа в аккаунт.';

  @override
  String get adminSmtpHost => 'Почтовый сервер';

  @override
  String get adminSmtpPort => 'Порт';

  @override
  String get adminSmtpUser => 'Имя пользователя';

  @override
  String get adminSmtpPassword => 'Пароль';

  @override
  String get adminSmtpFrom => 'Отправитель';

  @override
  String get adminSmtpFromHint => 'Balnana <balnana@example.com>';

  @override
  String get adminClientId => 'ID клиента';

  @override
  String get adminClientSecret => 'Секрет клиента';

  @override
  String get adminOidcIssuer => 'URL издателя';

  @override
  String get adminOidcName => 'Название кнопки';

  @override
  String get adminOidcNameHelp => 'Показывается на странице входа в виде «Продолжить через …».';

  @override
  String get adminFingerprints => 'Отпечатки сертификатов';

  @override
  String get adminFingerprintsHelp =>
      'SHA-256 через запятую. Их можно узнать командами keytool -list -v и apksigner verify --print-certs.';

  @override
  String get adminInvalidValue => 'Недопустимое значение.';

  @override
  String get adminInvalidUrl => 'Введите полный адрес, начинающийся с https:// или http://.';

  @override
  String get adminInvalidFrom =>
      'Введите отправителя, например Balnana <balnana@example.com>; нужен адрес электронной почты.';

  @override
  String get adminInvalidPort => 'Введите номер порта от 1 до 65535.';

  @override
  String get adminInvalidRequired => 'Это поле нужно для выбранного способа входа.';

  @override
  String get adminInvalidFingerprint =>
      'Введите SHA-256-отпечатки: по 64 шестнадцатеричных цифры, можно с двоеточиями.';

  @override
  String get adminNeedsSignIn =>
      'Для аккаунтов нужен способ входа: включите электронную почту и пароль или настройте провайдера.';

  @override
  String get errorAdminRequired => 'Сеанс администратора завершился. Войдите снова.';

  @override
  String get errorAdminWrongPassword => 'Неверный пароль.';

  @override
  String get errorInvalidSetupCode => 'Неверный код настройки. Найдите его в журнале сервера.';

  @override
  String get errorAlreadySetUp => 'Этот сервер уже настроен. Войдите с паролем администратора.';

  @override
  String get linkOpening => 'Открываем ссылку…';

  @override
  String get linkForeignTitle => 'Эта ссылка ведёт на другой сервер';

  @override
  String linkForeignBody(String server) {
    return 'Приложение подключено к серверу $server, а ссылка ведёт на другой сервер. Смените сервер в настройках, чтобы открыть её.';
  }

  @override
  String get linkInvalidTitle => 'Не удаётся открыть ссылку';

  @override
  String get linkInvalidBody => 'Это неизвестная приложению ссылка Balnana.';

  @override
  String get linkGoHome => 'К списку групп';

  @override
  String get linkOpenInBrowser => 'Открыть в браузере';

  @override
  String get privacyTitle => 'Политика конфиденциальности';

  @override
  String get privacyIntro =>
      'Balnana — это программа с открытым исходным кодом. Администратор подключённого сервера решает, где хранить ваши данные, и отвечает за них. Здесь описано, какие данные хранит сама программа и как она их использует.';

  @override
  String get privacyStoredTitle => 'Какие данные хранятся';

  @override
  String get privacyStoredBody =>
      'В созданных вами группах и группах, в которые вы вступили, хранятся их названия, имена и платёжные реквизиты участников, расходы, платежи, примечания, фото чеков и указанные в расходах места. Если у вас есть аккаунт, также хранятся ваше имя, адрес электронной почты или имя пользователя, хеш пароля (сам пароль не хранится) и способ входа, например Google. Если включены уведомления, хранится идентификатор устройства и адрес, который присвоила ему служба push-уведомлений.';

  @override
  String get privacyUseTitle => 'Как используются данные';

  @override
  String get privacyUseBody =>
      'Данные нужны только для работы приложения: показа групп их участникам, расчёта баланса и отправки необходимых писем и уведомлений, например для подтверждения адреса, сброса пароля и приглашений. В приложении нет рекламы и аналитики, данные не продаются.';

  @override
  String get privacySharedTitle => 'Кто видит данные';

  @override
  String get privacySharedBody =>
      'Все участники группы видят её участников, расходы и историю. Если группа открыта по ссылке, открыть её может любой, у кого есть ссылка. Вход через Google выполняется через Google. Если администратор включил уведомления, они отправляются через службу push-уведомлений вашего телефона: Firebase Cloud Messaging от Google или другую установленную вами службу UnifiedPush, например ntfy. В веб-версии они отправляются через службу push-уведомлений вашего браузера. Содержимое уведомлений шифруется при отправке. Карты загружают изображения у выбранного администратором поставщика карт (по умолчанию OpenFreeMap), который видит ваш сетевой адрес и просматриваемый вами район. ваше местоположение считывается только после нажатия «Определить моё местоположение», и сохраняется только выбранная вами точка.';

  @override
  String get privacyDeviceTitle => 'На этом устройстве';

  @override
  String get privacyDeviceBody =>
      'Приложение хранит адрес сервера, ваши настройки и копию групп на случай отсутствия подключения. После удаления приложения эти данные удаляются. Расходы и платежи, добавленные без подключения, хранятся здесь, пока не будут отправлены.';

  @override
  String get privacyDeleteTitle => 'Удаление данных';

  @override
  String get privacyDeleteBody =>
      'Аккаунт можно удалить в настройках. ваше имя останется в группах как имя участника, за которым никто не закреплён, чтобы баланс продолжал сходиться. Группы, к которым больше никто не имеет доступа, будут удалены. Любой участник группы может удалить её целиком в настройках группы. Удалённые группы и фото удалённых расходов стираются безвозвратно через 30 дней. По другим вопросам обратитесь к администратору сервера.';

  @override
  String get privacyOperatorPolicy => 'Политика конфиденциальности администратора сервера';

  @override
  String get privacyLink => 'Конфиденциальность';

  @override
  String get accountEmailAdd => 'Добавить адрес электронной почты';

  @override
  String get accountEmailChange => 'Изменить адрес электронной почты';

  @override
  String get accountEmailNew => 'Адрес электронной почты';

  @override
  String get accountEmailVerifyNote =>
      'Мы отправим ссылку для подтверждения нового адреса. До этого текущий адрес останется в аккаунте.';

  @override
  String get accountEmailPendingTitle => 'Подтвердите новый адрес электронной почты';

  @override
  String accountEmailPendingHelp(String email) {
    return 'После перехода по ссылке, отправленной на $email, этот адрес заменит текущий. Нажмите, чтобы отправить ссылку ещё раз.';
  }

  @override
  String get accountEmailRemoveNote =>
      'Оставьте поле пустым, чтобы удалить адрес. вы по-прежнему сможете входить по имени пользователя.';

  @override
  String get accountEmailSaved => 'Адрес электронной почты сохранён';

  @override
  String get accountEmailRemoved => 'Адрес электронной почты удалён';

  @override
  String get accountConfirmPassword => 'ваш пароль';

  @override
  String get accountConfirmPasswordHelp => 'Чтобы подтвердить, что это вы.';

  @override
  String get errorEmailNeeded => 'вы входите по адресу электронной почты, поэтому его нельзя удалить.';

  @override
  String get accountDelete => 'Удалить аккаунт';

  @override
  String get accountDeleteHelp => 'Удалить аккаунт с этого сервера';

  @override
  String get accountDeleteTitle => 'Удалить аккаунт?';

  @override
  String get accountDeleteBody =>
      'Аккаунт будет удалён без возможности восстановления, и вы выйдете из него. В группах ваше имя останется как имя участника, за которым никто не закреплён, чтобы баланс продолжал сходиться. Группы, в которых больше никого нет, будут удалены.';

  @override
  String get accountDeleteAction => 'Удалить навсегда';

  @override
  String get accountDeleted => 'ваш аккаунт удалён.';

  @override
  String get accountDeletePageSignedOut => 'Войдите, чтобы удалить аккаунт на этом сервере.';

  @override
  String get accountDeletePageLinkMode =>
      'На этом сервере нет аккаунтов: для доступа достаточно ссылки на группу. Чтобы удалить группу со всеми данными, откройте её настройки и выберите «Удалить группу».';

  @override
  String get groupDelete => 'Удалить группу';

  @override
  String get groupDeleteHelp => 'Удалить группу со всеми расходами для всех участников';

  @override
  String groupDeleteTitle(String name) {
    return 'Удалить группу «$name»?';
  }

  @override
  String get groupDeleteBody =>
      'Группа, все её расходы, платежи и история будут удалены для всех. Это действие нельзя отменить. Для подтверждения введите название группы.';

  @override
  String get groupDeleteName => 'Название группы';

  @override
  String get groupDeleteAction => 'Удалить навсегда';

  @override
  String get groupDeleted => 'Группа удалена';

  @override
  String get expenseDiscardTitle => 'Отменить изменения?';

  @override
  String get expenseDiscardBody => 'Изменения этого расхода ещё не сохранены.';

  @override
  String get expenseDiscard => 'Отменить';

  @override
  String get adminPrivacyUrl => 'Ссылка на политику конфиденциальности';

  @override
  String get adminPrivacyUrlHelp =>
      'Ссылка на вашу политику конфиденциальности, которую требуют магазины приложений. Если поле пустое, приложение показывает общую политику о данных, которые хранит Balnana.';

  @override
  String get adminMapTiles => 'Тайлы карты';

  @override
  String get adminMapSource => 'Источник карты';

  @override
  String get adminMapSourceStyle => 'Векторный стиль';

  @override
  String get adminMapSourceStyleHelp =>
      'Карты на основе стиля MapLibre, например бесплатного OpenFreeMap, для которого не нужен ключ.';

  @override
  String get adminMapSourceTiles => 'Растровые тайлы';

  @override
  String get adminMapSourceTilesHelp => 'Карты из изображений тайлов, например OpenStreetMap.';

  @override
  String get adminMapSourceOff => 'Выключено';

  @override
  String get adminMapSourceOffHelp => 'Без карт. Названия мест и координаты в расходах сохраняются.';

  @override
  String get adminMapStyle => 'URL стиля';

  @override
  String get adminMapStyleHelp =>
      'Адрес style.json для MapLibre, например Liberty от OpenFreeMap (по умолчанию), Bright или Positron.';

  @override
  String get adminMapTilesHelp =>
      'Шаблон URL растровых тайлов с z, x и y в фигурных скобках, как в значении по умолчанию. Собственные серверы OpenStreetMap предназначены только для небольшой нагрузки; для загруженного сервера используйте поставщика тайлов.';

  @override
  String get adminMapAttribution => 'Указание источника карты';

  @override
  String get adminMapAttributionHelp =>
      'Показывается на каждой карте по требованию поставщика. Если поле пустое, векторный стиль показывает указанные в нём источники, а тайлы указывают OpenStreetMap.';

  @override
  String get adminSectionRates => 'Курсы валют';

  @override
  String get adminSectionRatesBody =>
      'Когда расход оплачен в другой валюте, приложение подставляет самый свежий курс. Курсы берутся из Frankfurter — бесплатных справочных курсов Европейского центрального банка — или из Open Exchange Rates, если задан ID приложения. Сервер запрашивает их не чаще раза в час.';

  @override
  String get adminExchangeRates => 'Получать курсы валют';

  @override
  String get adminExchangeRatesHelp => 'Если выключено, курс каждый раз вводят вручную.';

  @override
  String get adminOxrAppId => 'ID приложения Open Exchange Rates';

  @override
  String get adminOxrAppIdHelp =>
      'Необязательно. С ним курсы берутся из Open Exchange Rates, где больше валют; хватит бесплатного тарифа. Без него — из Frankfurter.';

  @override
  String get adminInvalidMapTiles => 'Введите шаблон URL http(s) с z, x и y в фигурных скобках.';

  @override
  String get adminUsers => 'Аккаунты';

  @override
  String get adminUsersSearch => 'Поиск по имени, электронной почте или имени пользователя';

  @override
  String adminUsersShown(int shown, int total) {
    return 'Аккаунты: $shown из $total';
  }

  @override
  String adminUsersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count аккаунта',
      many: '$count аккаунтов',
      few: '$count аккаунта',
      two: '$count аккаунта',
      one: '$count аккаунт',
    );
    return '$_temp0';
  }

  @override
  String get adminUsersEmpty => 'Совпадений нет.';

  @override
  String adminUserGroups(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count группы',
      many: '$count групп',
      few: '$count группы',
      two: '$count группы',
      one: '$count группа',
      zero: 'Нет групп',
    );
    return '$_temp0';
  }

  @override
  String get adminUserUnverified => 'не подтверждён';

  @override
  String adminUserDeleteTitle(String name) {
    return 'Удалить аккаунт $name?';
  }

  @override
  String get adminUserDeleteBody =>
      'Аккаунт будет удалён без возможности восстановления, и сеансы будут завершены на всех устройствах. Имя останется в группах как имя участника, за которым никто не закреплён; группы, в которых больше никого нет, будут удалены.';

  @override
  String get adminUserDeleted => 'Аккаунт удалён';

  @override
  String get commonDone => 'Готово';

  @override
  String get crowdSearch => 'Поиск участников';

  @override
  String get crowdNoMatch => 'Совпадений нет.';

  @override
  String get crowdAll => 'Все';

  @override
  String get crowdNone => 'Никто';

  @override
  String crowdChosen(int count, int total) {
    return 'Выбрано: $count из $total';
  }

  @override
  String crowdShowMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ещё $count',
      many: 'ещё $count',
      few: 'ещё $count',
      two: 'ещё $count',
      one: 'ещё $count',
    );
    return '$_temp0';
  }

  @override
  String get crowdShowFewer => 'Показать меньше';

  @override
  String get crowdSort => 'Сортировка';

  @override
  String crowdShowAll(int count) {
    return 'Показать всех: $count';
  }

  @override
  String get crowdBalances => 'Баланс всех участников';

  @override
  String get crowdSomeoneElse => 'Кто-то другой';

  @override
  String get crowdChoosePayers => 'Выбрать плательщиков';

  @override
  String get crowdFilterTitle => 'Чьи расходы?';

  @override
  String get myGroupsTitle => 'Мои ссылки на группы';

  @override
  String get myGroupsExport => 'Экспортировать мои группы';

  @override
  String get myGroupsExportHelp =>
      'Скопируйте ссылки на группы для резервной копии или переноса на другое устройство.';

  @override
  String get myGroupsPrivate => 'Не передавайте эти ссылки: любой, у кого есть ссылка, может открыть группу.';

  @override
  String get myGroupsCopy => 'Скопировать ссылки';

  @override
  String get myGroupsImport => 'Импортировать группы';

  @override
  String get myGroupsImportHelp =>
      'Вставьте ссылки на группы с этого сервера, по одной в строке. Существующие группы сохранят своё место в списке и останутся без изменений.';

  @override
  String get myGroupsLinks => 'Ссылки на группы';

  @override
  String get myGroupsImportAction => 'Импортировать ссылки';

  @override
  String get myGroupsInvalid =>
      'Введите действительные ссылки на группы, по одной в строке. Импорт не выполнен.';

  @override
  String get myGroupsServerChanged =>
      'Выбран другой сервер. Закройте это окно и импортируйте ссылки на соответствующем сервере.';

  @override
  String myGroupsLimit(int count) {
    return 'На каждом сервере можно хранить не более $count ссылок на группы. Импорт не выполнен.';
  }

  @override
  String myGroupsImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Импортировано $count новых ссылок на группы.',
      many: 'Импортировано $count новых ссылок на группы.',
      few: 'Импортированы $count новые ссылки на группы.',
      two: 'Импортированы $count новые ссылки на группы.',
      one: 'Импортирована $count новая ссылка на группу.',
      zero: 'Эти группы уже сохранены.',
    );
    return '$_temp0';
  }

  @override
  String get repeatSection => 'Повтор';

  @override
  String get repeatNever => 'Не повторять';

  @override
  String get repeatDaily => 'Каждый день';

  @override
  String get repeatWeekly => 'Каждую неделю';

  @override
  String get repeatMonthly => 'Каждый месяц';

  @override
  String get repeatYearly => 'Каждый год';

  @override
  String get repeatEvery => 'Раз в';

  @override
  String repeatUnitDay(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'дня',
      many: 'дней',
      few: 'дня',
      two: 'дня',
      one: 'день',
    );
    return '$_temp0';
  }

  @override
  String repeatUnitWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'недели',
      many: 'недель',
      few: 'недели',
      two: 'недели',
      one: 'неделю',
    );
    return '$_temp0';
  }

  @override
  String repeatUnitMonth(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'месяца',
      many: 'месяцев',
      few: 'месяца',
      two: 'месяца',
      one: 'месяц',
    );
    return '$_temp0';
  }

  @override
  String repeatUnitYear(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'года',
      many: 'лет',
      few: 'года',
      two: 'года',
      one: 'год',
    );
    return '$_temp0';
  }

  @override
  String repeatIntervalDay(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Раз в $count дня',
      many: 'Раз в $count дней',
      few: 'Раз в $count дня',
      two: 'Раз в $count дня',
      one: 'Раз в $count день',
    );
    return '$_temp0';
  }

  @override
  String repeatIntervalWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Раз в $count недели',
      many: 'Раз в $count недель',
      few: 'Раз в $count недели',
      two: 'Раз в $count недели',
      one: 'Раз в $count неделю',
    );
    return '$_temp0';
  }

  @override
  String repeatIntervalMonth(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Раз в $count месяца',
      many: 'Раз в $count месяцев',
      few: 'Раз в $count месяца',
      two: 'Раз в $count месяца',
      one: 'Раз в $count месяц',
    );
    return '$_temp0';
  }

  @override
  String repeatIntervalYear(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Раз в $count года',
      many: 'Раз в $count лет',
      few: 'Раз в $count года',
      two: 'Раз в $count года',
      one: 'Раз в $count год',
    );
    return '$_temp0';
  }

  @override
  String get repeatEndNone => 'Без даты окончания';

  @override
  String repeatEndOn(String date) {
    return 'До $date';
  }

  @override
  String get repeatEndClear => 'Убрать дату окончания';

  @override
  String get repeatHelp =>
      'Расход будет автоматически добавляться в группу в каждую указанную дату, начиная с даты выше. Пропущенные даты будут добавлены при сохранении.';

  @override
  String get repeatCustom => 'Особое расписание';

  @override
  String get repeatDropReceiptTitle => 'Удалить чек?';

  @override
  String get repeatDropReceiptBody =>
      'У регулярного расхода не может быть чека. Вместо этого можно добавить чек к каждому созданному расходу.';

  @override
  String get repeatDropReceiptAction => 'Повторять';

  @override
  String get recurringTitle => 'Регулярные расходы';

  @override
  String get recurringHelp => 'Расходы, которые автоматически добавляются по расписанию';

  @override
  String get recurringEmptyTitle => 'Нет регулярных расходов';

  @override
  String get recurringEmptyBody =>
      'Аренда, подписки и другие повторяющиеся расходы могут автоматически добавляться в нужные даты.';

  @override
  String get recurringAdd => 'Добавить регулярный расход';

  @override
  String get recurringEdit => 'Изменить регулярный расход';

  @override
  String recurringNext(String date) {
    return 'Следующий: $date';
  }

  @override
  String get recurringPaused => 'Приостановлен';

  @override
  String get recurringEnded => 'Завершён';

  @override
  String get recurringPause => 'Приостановить';

  @override
  String get recurringResume => 'Возобновить';

  @override
  String get recurringDelete => 'Удалить';

  @override
  String get recurringDeleteTitle => 'Прекратить повторение?';

  @override
  String recurringDeleteBody(String title) {
    return '«$title» больше не будет добавляться. Уже добавленные расходы останутся.';
  }

  @override
  String get recurringDeleted => 'Регулярный расход удалён';

  @override
  String get recurringFromSchedule => 'Добавлено по расписанию регулярного расхода';

  @override
  String get recurringOpen => 'Изменить расписание';

  @override
  String get recurringMissing => 'Регулярный расход удалён или больше недоступен.';

  @override
  String get errorTooManyDue => 'Дата начала слишком давняя: за один раз добавится больше 100 расходов.';

  @override
  String get errorInvalidEnd => 'Дата окончания не может быть раньше даты начала.';

  @override
  String get errorInvalidRepeat => 'Повторяйте от 1 до 999 дней, недель, месяцев или лет.';

  @override
  String get errorRecurringConflict =>
      'Пока вы редактировали регулярный расход, его изменил кто-то другой. Обновите страницу, чтобы увидеть изменения.';

  @override
  String activityRecurringCreated(String who, String title) {
    return '$who настроил(а) повторение расхода «$title»';
  }

  @override
  String activityRecurringUpdated(String who, String title) {
    return '$who изменил(а) регулярный расход «$title»';
  }

  @override
  String activityRecurringPaused(String who, String title) {
    return '$who приостановил(а) регулярный расход «$title»';
  }

  @override
  String activityRecurringPausedMemberLeft(String title) {
    return 'Повторение расхода «$title» приостановлено, потому что кто-то из участников покинул группу';
  }

  @override
  String activityRecurringPausedFailed(String title) {
    return 'Повторение расхода «$title» приостановлено, потому что его не удалось добавить';
  }

  @override
  String activityRecurringResumed(String who, String title) {
    return '$who возобновил(а) регулярный расход «$title»';
  }

  @override
  String activityRecurringDeleted(String who, String title) {
    return '$who прекратил(а) повторение расхода «$title»';
  }

  @override
  String activityRecurringAdded(String title, String amount) {
    return 'Расход «$title» ($amount) добавлен автоматически';
  }

  @override
  String get expenseRecurring => 'Добавлено по расписанию регулярного расхода';

  @override
  String get adminPlans => 'Тарифы';

  @override
  String get adminPayments => 'Платежи';

  @override
  String get adminSectionBilling => 'Тарифы и платежи';

  @override
  String get adminSectionBillingBody =>
      'Тарифы повышают лимиты на то, что хранит этот сервер. Деление расходов и расчёты остаются бесплатными.';

  @override
  String get adminBillingOn => 'Тарифы и лимиты';

  @override
  String get adminBillingOnHelp => 'Если выключено, сервер ничего не ограничивает и не показывает тарифы.';

  @override
  String get adminBillingNeedsAccounts =>
      'Для тарифов нужны аккаунты: сначала включите режим доступа с аккаунтами.';

  @override
  String get adminKofiUrl => 'Страница Ko-fi';

  @override
  String get adminKofiUrlHelp =>
      'Здесь выполняется оплата. Ссылка есть только в сборках, где разрешены внешние платежи.';

  @override
  String adminKofiWebhook(String url) {
    return 'URL вебхука для Ko-fi: $url';
  }

  @override
  String get adminKofiToken => 'Токен проверки Ko-fi';

  @override
  String get adminKofiTokenHelp => 'Указан на странице вебхука Ko-fi. Без него сервер игнорирует Ko-fi.';

  @override
  String adminUserPlanUntil(String plan, String date) {
    return '$plan до $date';
  }

  @override
  String get errorReceiptUploadsDisabled => 'Ваш тариф не позволяет загружать фото.';

  @override
  String get adminAutomaticPlans => 'Автоматические тарифы';

  @override
  String get adminAutomaticPlansHelp =>
      'Аккаунты автоматически получают тариф в зависимости от того, подтверждён ли их адрес электронной почты. После подтверждения тариф меняется сразу. Оплаченные или назначенные вручную тарифы имеют приоритет. Укажите 0 фото, чтобы запретить загрузку, в том числе в группах, покрытых тарифом другого участника.';

  @override
  String get adminUnverifiedPlan => 'Без подтверждённой почты';

  @override
  String get adminVerifiedPlan => 'С подтверждённой почтой';

  @override
  String get adminPlansHelp =>
      'Новый лимит действует на то, что добавят дальше. Уже добавленное остаётся. Оставьте пустым, чтобы не ограничивать.';

  @override
  String get adminPlanAdd => 'Добавить тариф';

  @override
  String adminPlanDefaultName(String name) {
    return '$name (по умолчанию)';
  }

  @override
  String adminPlanLimit(String label, String value) {
    return '$label: $value';
  }

  @override
  String adminPlanDays(int count) {
    return 'Дней: $count';
  }

  @override
  String get adminProductsSection => 'Продукты';

  @override
  String get adminProductsHelp =>
      'Платёж Ko-fi идёт к продукту с его кодом товара из магазина, а иначе — к продукту без кода, сумму которого он достигает. Продукт PayPal — это план подписки или разовый платёж.';

  @override
  String get adminProductAdd => 'Добавить продукт';

  @override
  String get adminProductEdit => 'Изменить продукт';

  @override
  String adminProductAnyPayment(String amount) {
    return 'Любой платёж от $amount';
  }

  @override
  String get adminProductName => 'Код товара в магазине';

  @override
  String get adminProductNameHelp =>
      'Конец ссылки на товар, ko-fi.com/s/<код>. Оставьте пустым, чтобы сопоставлять чаевые по сумме.';

  @override
  String get adminProductPlan => 'Тариф';

  @override
  String get adminProductDays => 'Дней';

  @override
  String get adminProductDaysHelp =>
      'На сколько хватает одного платежа. Новый платёж добавляется к оставшемуся сроку.';

  @override
  String get adminProductMinAmount => 'Минимальная сумма';

  @override
  String get adminProductCurrency => 'Код валюты';

  @override
  String get adminPlanId => 'ID';

  @override
  String get adminPlanIdHelp => 'Строчные латинские буквы, цифры и дефисы. Изменить потом нельзя.';

  @override
  String get adminPlanName => 'Название';

  @override
  String get adminPlanRank => 'Ранг';

  @override
  String get adminPlanRankHelp => 'Аккаунт с несколькими тарифами получает тариф с наивысшим рангом.';

  @override
  String get adminPlanDefault => 'Тариф по умолчанию';

  @override
  String get adminPlanDefaultHelp => 'Для всех аккаунтов без другого тарифа.';

  @override
  String get adminPlanRemindersHelp => 'Группы на этом тарифе могут напоминать об оплате уведомлением.';

  @override
  String adminPlanRemoveTitle(String name) {
    return 'Удалить $name?';
  }

  @override
  String adminPlanRemoveBody(String products) {
    return 'Его продукты будут удалены вместе с ним, и их больше нельзя будет купить: $products';
  }

  @override
  String get adminEntitlementGranted => 'Выдан администратором';

  @override
  String get adminEntitlementRevoked => 'Отозван';

  @override
  String get adminEntitlementForever => 'Без даты окончания';

  @override
  String adminEntitlementUntil(String date) {
    return 'До $date';
  }

  @override
  String adminEntitlementEnded(String date) {
    return 'Закончился $date';
  }

  @override
  String get adminEntitlementsEmpty => 'У этого аккаунта пока нет тарифов.';

  @override
  String get adminEntitlementRevoke => 'Отозвать';

  @override
  String adminEntitlementRevokeTitle(String plan) {
    return 'Отозвать $plan?';
  }

  @override
  String adminEntitlementRevokeBody(String user) {
    return '$user сразу потеряет этот тариф. Это действие нельзя отменить.';
  }

  @override
  String get adminEntitlementNote => 'Заметка';

  @override
  String get adminEntitlementGrant => 'Выдать тариф';

  @override
  String get adminPaymentApplied => 'Применён';

  @override
  String get adminPaymentUnclaimed => 'Не востребован';

  @override
  String get adminPaymentUnmatched => 'Не сопоставлен';

  @override
  String get adminPaymentRefunded => 'Возвращён';

  @override
  String get adminPaymentsAll => 'Все';

  @override
  String adminPaymentsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count платежа',
      many: '$count платежей',
      few: '$count платежа',
      two: '$count платежа',
      one: '$count платёж',
    );
    return '$_temp0';
  }

  @override
  String get adminPaymentsEmpty => 'Платежей нет.';

  @override
  String get adminPaymentAssigned => 'Тариф выдан аккаунту.';

  @override
  String get adminPaymentAssign => 'Выдать аккаунту';

  @override
  String get adminPaymentPickUser => 'Выберите аккаунт.';

  @override
  String get errorBillingOff => 'На этом сервере нет тарифов.';

  @override
  String get errorAlreadySponsored => 'Другой участник уже улучшил эту группу.';

  @override
  String get errorPlanInUse => 'Этот тариф ещё используют аккаунты или продукты.';

  @override
  String get errorPaymentApplied => 'Этот платёж уже применён.';

  @override
  String get errorPaymentNotFound =>
      'Платежа с таким ID пока нет. Если вы только что оплатили, повторите попытку через минуту.';

  @override
  String get errorPaymentNoPlan =>
      'Этот платёж не соответствует ни одному тарифу. Попросите администратора сервера применить его.';

  @override
  String get errorPaymentRefunded => 'Этот платёж был возвращён.';

  @override
  String get errorPayPalSubscribed => 'У вас уже есть эта подписка.';

  @override
  String get errorPayPalUnavailable => 'Сейчас не удаётся связаться с PayPal. Попробуйте позже.';

  @override
  String get errorInvalidPlan => 'Проверьте настройки тарифа: что-то указано неверно.';

  @override
  String errorLimitReceipts(int max) {
    return 'Группа достигла лимита фото чеков: $max.';
  }

  @override
  String errorLimitRecurring(int max) {
    return 'Группа достигла лимита регулярных расходов: $max.';
  }

  @override
  String errorLimitJoinedGroups(int max) {
    return 'Вы достигли лимита групп: $max.';
  }

  @override
  String errorLimitMembers(int max) {
    return 'В этой группе достигнут лимит людей: $max.';
  }

  @override
  String errorLimitSponsored(int max) {
    return 'Тариф позволяет улучшить не больше групп, чем $max.';
  }

  @override
  String get errorLimitReminders => 'Тариф этой группы не включает напоминания об оплате.';

  @override
  String get errorLimitOther => 'Вы достигли лимита этого сервера.';

  @override
  String get planTitle => 'Тариф';

  @override
  String get planUnlimited => 'Без лимита';

  @override
  String planUntil(String date) {
    return 'До $date';
  }

  @override
  String get planSettingsHelp => 'Что этот сервер хранит для вас';

  @override
  String get planIntro =>
      'Деление и расчёты всегда бесплатны. Тариф меняет только то, сколько этот сервер хранит для вас.';

  @override
  String planUsage(int used, int limit) {
    return '$used из $limit';
  }

  @override
  String planUsed(int used) {
    return 'Использовано: $used';
  }

  @override
  String get planLimits => 'Лимиты';

  @override
  String get planLimitReceipts => 'Фото чеков на группу';

  @override
  String get planLimitRecurring => 'Регулярные расходы на группу';

  @override
  String get planLimitJoinedGroups => 'Группы, в которых вы состоите';

  @override
  String get planLimitMembers => 'Людей в группе';

  @override
  String get planLimitSponsored => 'Улучшенные группы';

  @override
  String get planLimitReminders => 'Напоминания об оплате';

  @override
  String get planIncluded => 'Включено';

  @override
  String get planNotIncluded => 'Не включено';

  @override
  String get planGet => 'Получить тариф';

  @override
  String get planKofi => 'Ko-fi';

  @override
  String get planKofiHelp =>
      'Купите план на Ko-fi, затем добавьте платёж здесь по его идентификатору транзакции.';

  @override
  String get planPaymentClaim => 'Добавить платёж Ko-fi';

  @override
  String get planPaymentClaimHelp => 'По идентификатору транзакции из чека Ko-fi.';

  @override
  String get planPaymentClaimField => 'ID транзакции или ссылка на платёж';

  @override
  String get planPaymentClaimAction => 'Добавить платёж';

  @override
  String get planPaymentClaimed => 'Платёж добавлен';

  @override
  String planPayPalDays(int days) {
    return '$days дн.';
  }

  @override
  String get planPayPalManage => 'Управлять подпиской PayPal';

  @override
  String get planPayPalManageHelp => 'Изменить или отменить в PayPal';

  @override
  String get planPayPalDone => 'Платёж получен. Ваш план обновлён.';

  @override
  String get planPayPalPending => 'PayPal ещё обрабатывает платёж. План обновится, когда он пройдёт.';

  @override
  String get planPayPalCancelled => 'Платёж отменён';

  @override
  String get planPayPalFailed => 'Платёж PayPal не прошёл.';

  @override
  String groupSponsor(String plan) {
    return 'Улучшить группу до $plan';
  }

  @override
  String groupSponsoredBy(String name) {
    return 'Улучшено: $name';
  }

  @override
  String get groupPlanReceipts => 'Фото чеков';

  @override
  String get accountDeletePlayNote =>
      'Подписка Google Play не заканчивается вместе с аккаунтом. Сначала отмените её в Google Play.';

  @override
  String get planPlayManage => 'Управление подпиской';

  @override
  String get planPlayManageHelp => 'Изменить или отменить в Google Play';

  @override
  String get planPlayFailed => 'Google Play не удалось завершить покупку.';

  @override
  String get planPlayPending => 'Платёж ещё обрабатывается. Тариф начнёт действовать после его завершения.';

  @override
  String get planPlayOnHold =>
      'Последний платёж не прошёл. Обновите способ оплаты в Google Play, чтобы сохранить этот тариф.';

  @override
  String get planPlayHeldElsewhere =>
      'У этого аккаунта Google Play уже есть подписка. Возможно, она относится к другому аккаунту Balnana.';

  @override
  String get planPlayUnavailable => 'Не удалось подключиться к Google Play. Повторите попытку позже.';

  @override
  String get errorInvalidPurchase => 'Google Play не распознаёт эту покупку.';

  @override
  String get errorPlayOtherAccount =>
      'Эта подписка принадлежит другому аккаунту. Войдите в него или отмените её в Google Play.';

  @override
  String get errorPlayUnavailable => 'Не удалось связаться с Google Play. Повторите попытку чуть позже.';

  @override
  String get adminPlayPackage => 'Имя пакета Google Play';

  @override
  String get adminPlayPackageHelp =>
      'ID приложения в Google Play. Вместе с сервисным аккаунтом ниже включает подписки Google Play.';

  @override
  String get adminPlayServiceAccount => 'Сервисный аккаунт Google Play';

  @override
  String get adminPlayServiceAccountHelp =>
      'JSON-ключ сервисного аккаунта, который может просматривать заказы и подписки и управлять ими в Play Console.';

  @override
  String get adminPlayPushAccount => 'Push-аккаунт Pub/Sub';

  @override
  String get adminPlayPushAccountHelp =>
      'Адрес сервисного аккаунта, которым Pub/Sub подписывает доставки. Без него продления приходят, только когда кто-то открывает страницу тарифа.';

  @override
  String get adminPayPalClientId => 'Идентификатор клиента PayPal';

  @override
  String get adminPayPalClientIdHelp =>
      'Из REST-приложения на developer.paypal.com. Оставьте пустым, чтобы отключить PayPal.';

  @override
  String get adminPayPalSecret => 'Секрет PayPal';

  @override
  String get adminPayPalWebhookId => 'Идентификатор вебхука PayPal';

  @override
  String adminPayPalWebhook(String url) {
    return 'Добавьте в приложение PayPal вебхук для событий платежей, заказов и подписок и введите его идентификатор: $url';
  }

  @override
  String get adminPayPalSandbox => 'Песочница PayPal';

  @override
  String get adminPayPalSandboxHelp =>
      'Использовать песочницу PayPal, где ничего не оплачивается по-настоящему, с данными приложения песочницы.';

  @override
  String get adminPayPalRequired =>
      'PayPal нужны идентификатор клиента, секрет и идентификатор вебхука вместе.';

  @override
  String adminPlayWebhook(String url) {
    return 'Push-адрес Pub/Sub, он же аудитория: $url';
  }

  @override
  String get adminProductProvider => 'Способ оплаты';

  @override
  String get adminProductPlayId => 'ID продукта';

  @override
  String get adminProductPlayIdHelp =>
      'Как указано в Play Console. Google Play сам сообщает, когда заканчивается каждый платёж, поэтому дни задавать не нужно.';

  @override
  String get adminProductPayPalId => 'Идентификатор плана или название';

  @override
  String get adminProductPayPalIdHelp =>
      'Идентификатор плана подписки PayPal, начинающийся с P-. Любое другое название — разовый платёж на сумму ниже.';

  @override
  String get adminProductWithoutTrial => 'Идентификатор плана без пробного периода';

  @override
  String get adminProductWithoutTrialHelp =>
      'Необязательно. PayPal даёт бесплатный пробный период плана каждой подписке, поэтому аккаунты, у которых он уже был, подписываются на этот план: тот же план без пробного периода, начинающийся с P-.';

  @override
  String get adminProductRemoveBody =>
      'Платежи за этот продукт больше не будут зачисляться на аккаунты. Действующие тарифы сохранятся до окончания срока.';

  @override
  String get errorRecentSignIn =>
      'В целях безопасности выйдите из аккаунта, войдите снова и повторите попытку.';

  @override
  String get errorTooManyGroups => 'Слишком много групп сразу.';

  @override
  String get errorInvalidTimeZone => 'Часовой пояс этого устройства не распознан.';

  @override
  String get errorInvalidColor => 'Этот цвет нельзя использовать.';

  @override
  String get errorPushOff => 'Этот сервер не отправляет уведомления.';

  @override
  String get refreshFailed => 'Не удалось обновить. Эти данные могут быть устаревшими.';

  @override
  String get sharePlanTitle => 'Улучшение групп';

  @override
  String get sharePlanSettingsHelp => 'Выберите, какие группы улучшить своим тарифом';

  @override
  String get sharePlanHelp => 'В улучшенной группе для всех действуют лимиты вашего тарифа.';

  @override
  String groupSponsorHelp(String plan) {
    return 'Все участники группы получают лимиты вашего тарифа $plan.';
  }

  @override
  String get twoFactorTitle => 'Двухэтапный вход';

  @override
  String get twoFactorTotp => 'Приложение-аутентификатор';

  @override
  String get twoFactorTotpHelp => 'Запрашивать код из приложения-аутентификатора при входе по паролю';

  @override
  String get twoFactorConfirmBody => 'Введите пароль, чтобы изменить способ входа.';

  @override
  String get twoFactorTotpScan =>
      'Отсканируйте этот код приложением-аутентификатором или введите в него ключ ниже. Затем введите шесть цифр, которые покажет приложение.';

  @override
  String get twoFactorCode => 'Код';

  @override
  String get twoFactorTurnOn => 'Включить';

  @override
  String get twoFactorTurnOff => 'Выключить';

  @override
  String get twoFactorTotpOffBody =>
      'При входе больше не будет запрашиваться код из приложения, а резервные коды перестанут работать. Введите пароль, чтобы выключить.';

  @override
  String get twoFactorRecoveryTitle => 'Резервные коды';

  @override
  String get twoFactorRecoveryBody =>
      'Храните их в надёжном месте. Каждый код позволяет войти один раз, когда приложения-аутентификатора нет под рукой. Повторно они показаны не будут.';

  @override
  String get twoFactorRecoveryCopied => 'Резервные коды скопированы';

  @override
  String get twoFactorEmail => 'Код по электронной почте';

  @override
  String twoFactorEmailHelp(String email) {
    return 'Отправлять код на $email при входе по паролю';
  }

  @override
  String get signInCodeTotp => 'Введите код из приложения-аутентификатора.';

  @override
  String get signInCodeEmail => 'Введите код, который мы отправили вам по почте.';

  @override
  String get signInCodeEither => 'Введите код из приложения-аутентификатора или получите код по почте.';

  @override
  String get signInCodeRecoveryHelp => 'Резервный код тоже подойдёт.';

  @override
  String get signInCodeSend => 'Отправить мне код по почте';

  @override
  String get signInCodeResend => 'Отправить код ещё раз';

  @override
  String get signInCodeSent => 'Код отправлен на вашу почту. Он действует 10 минут.';

  @override
  String get errorInvalidCode => 'Код неверный или срок его действия истёк.';

  @override
  String get adminSectionEnv => 'Файл окружения';

  @override
  String get adminEnvOnly => 'Читать настройки только из .env';

  @override
  String get adminEnvOnlyOn =>
      'Включено. Сервер читает эти настройки только из файла .env и игнорирует сохранённое здесь. Измените их в этом файле и перезапустите сервер.';

  @override
  String get adminEnvOnlyOff =>
      'Выключено. Укажите BALNANA_ENV_ONLY=true в файле .env сервера, чтобы все настройки читались оттуда, а сохранённое здесь игнорировалось.';

  @override
  String adminEnvOnlyLocked(String key) {
    return 'Это меняет только $key в файле .env сервера';
  }

  @override
  String get adminExport => 'Экспорт в .env';

  @override
  String get adminExportHelp => 'Скачать сохранённые здесь настройки в виде строк для файла .env сервера';

  @override
  String get adminExportBody =>
      'Файл содержит все сохранённые настройки, включая пароли и ключи. Введите пароль администратора, чтобы скачать его.';

  @override
  String get adminExportDone => 'Настройки экспортированы';

  @override
  String get planCompare => 'Сравнение планов';

  @override
  String get planCompareHelp => 'Лимиты каждой группы определяются действующим для неё планом.';

  @override
  String get planCompareFeature => 'Возможность';

  @override
  String get planCompareScroll => 'Проведите в сторону, чтобы сравнить все планы.';

  @override
  String get planCurrent => 'Текущий план';

  @override
  String get groupPasswordTitle => 'У этой группы есть пароль';

  @override
  String get groupPasswordBody => 'Введите его, чтобы открыть группу. Это устройство его запомнит.';

  @override
  String get groupPasswordLockedHelp => 'Откройте её и введите пароль.';

  @override
  String get groupPassword => 'Пароль группы';

  @override
  String get groupUnlock => 'Открыть группу';

  @override
  String get groupPasswordWrong => 'Неверный пароль.';

  @override
  String get groupPasswordOnHelp => 'Включён. Одной ссылки больше недостаточно, чтобы открыть группу.';

  @override
  String get groupPasswordOffHelp => 'Выключен. Спрашивать пароль, прежде чем ссылка откроет группу.';

  @override
  String get groupPasswordSet => 'Задать пароль';

  @override
  String get groupPasswordChange => 'Изменить пароль';

  @override
  String get groupPasswordNew => 'Новый пароль';

  @override
  String get groupPasswordRemove => 'Удалить';

  @override
  String get groupPasswordHelp =>
      'Каждый, кто открывает группу по ссылке, вводит его один раз на каждом устройстве — в том числе те, кто уже в группе. Передайте его отдельно от ссылки.';

  @override
  String get groupPasswordMembersHelp => 'Участникам, вошедшим в свои аккаунты, он не нужен.';

  @override
  String get groupPasswordSetDone => 'Пароль сохранён';

  @override
  String get groupPasswordRemoved => 'Пароль удалён';

  @override
  String get errorPasswordRequired => 'Для этой группы нужен пароль.';

  @override
  String get errorLinkClosed =>
      'В эту группу можно вступить только по приглашению на электронную почту. Попросите участника пригласить вас.';

  @override
  String get joinLinkClosedTitle => 'Вступление по ссылке отключено';

  @override
  String get errorNoPassword => 'У этой группы больше нет пароля.';

  @override
  String activityGroupPasswordSet(String who) {
    return '$who задаёт пароль группы';
  }

  @override
  String activityGroupPasswordRemoved(String who) {
    return '$who удаляет пароль группы';
  }

  @override
  String get termsTitle => 'Условия использования';

  @override
  String get termsAgreement =>
      'Создавая аккаунт, вы принимаете условия использования и политику конфиденциальности.';

  @override
  String get planTermsHelp =>
      'Оплачивая, вы принимаете условия использования, включая правила отмены и возврата средств.';

  @override
  String get adminTermsUrl => 'Ссылка на условия использования';

  @override
  String get adminTermsUrlHelp =>
      'Ваши условия использования, ссылка на которые показывается при регистрации и покупке тарифа. Если поле пустое, приложение не показывает условия.';

  @override
  String get adminSectionIos => 'Приложение для iOS';

  @override
  String get adminSectionIosBody =>
      'Приложение для iOS входит через Apple и продаёт подписки в App Store для указанного здесь Bundle ID.';

  @override
  String get adminAppleBundleId => 'Bundle ID для iOS';

  @override
  String get adminAppleBundleIdHelp =>
      'Bundle ID приложения для iOS, например com.balnana.app. Включает «Вход с Apple» в этом приложении, а при включённой оплате — подписки App Store.';

  @override
  String get adminAppleTeamId => 'Team ID Apple';

  @override
  String get adminAppleTeamIdHelp =>
      'Team ID аккаунта разработчика Apple, которым подписано приложение для iOS, например A1B2C3D4E5. Тогда приложение с указанным выше Bundle ID (com.balnana.app, если пусто) открывает ссылки этого сервера.';

  @override
  String get adminAppStoreSandbox => 'Принимать покупки из песочницы App Store';

  @override
  String get adminAppStoreSandboxHelp =>
      'Принимать также покупки из песочницы App Store, где TestFlight, Xcode и проверка приложений покупают без оплаты. Нужно, пока Apple проверяет приложение.';

  @override
  String adminAppStoreWebhook(String url) {
    return 'URL для App Store Server Notifications V2 в App Store Connect: $url';
  }

  @override
  String get planAppStoreManageHelp => 'Изменить или отменить в App Store';

  @override
  String get planAppStoreFailed => 'App Store не смог завершить покупку.';

  @override
  String get planAppStorePending => 'Покупка ждёт одобрения. Тариф начнёт действовать после одобрения.';

  @override
  String get planAppStoreUnavailable => 'Не удалось подключиться к App Store. Попробуйте позже.';

  @override
  String get planAppStoreRenewal =>
      'Оплата списывается с вашего Apple ID при подтверждении. Подписка продлевается автоматически, если не отменить её не позднее чем за 24 часа до конца текущего периода. Управлять подпиской или отменить её можно в настройках учётной записи App Store.';

  @override
  String get planRestore => 'Восстановить покупки';

  @override
  String get planRestoreHelp => 'Вернуть подписку, купленную с этим Apple ID';

  @override
  String get planRestoreNone => 'Для этого Apple ID нет подписок для восстановления.';

  @override
  String get errorInvalidAppStorePurchase => 'App Store не распознаёт эту покупку.';

  @override
  String get errorAppStoreOtherAccount =>
      'Эта подписка принадлежит другой учётной записи. Войдите в неё или отмените подписку в App Store.';

  @override
  String get signInWithAppleFailed => 'Вход с Apple не завершён. Попробуйте ещё раз.';

  @override
  String get accountDeleteAppStoreNote =>
      'Подписка App Store не прекращается вместе с учётной записью. Сначала отмените её в App Store.';

  @override
  String get adminProductAppStoreIdHelp =>
      'Как указано в App Store Connect для автовозобновляемой подписки. App Store сам сообщает, когда заканчивается каждый платёж, поэтому дни задавать не нужно.';

  @override
  String get viewOnlyLive => 'Только просмотр · Всегда актуально';

  @override
  String viewOnlyAsOf(String date) {
    return 'Только просмотр · На $date';
  }

  @override
  String get viewRefresh => 'Обновить';

  @override
  String get viewBalances => 'Балансы';

  @override
  String get viewEmptyBody => 'Здесь появятся расходы, добавленные в группу.';

  @override
  String get viewMissingTitle => 'Эта ссылка не работает';

  @override
  String get viewMissingBody =>
      'Её отключили, или группа удалена. Попросите у кого-нибудь из группы новую ссылку.';

  @override
  String get viewExpiredTitle => 'Срок действия ссылки истёк';

  @override
  String get viewExpiredBody => 'Попросите у кого-нибудь из группы новую ссылку.';

  @override
  String get viewPausedTitle => 'Ссылка приостановлена';

  @override
  String get viewPausedBody =>
      'Тариф группы сейчас не включает ссылки только для просмотра. Ссылка снова заработает, когда включит.';

  @override
  String get planLimitViewLink => 'Ссылка для просмотра';

  @override
  String get adminPlanViewLinkHelp =>
      'Группы на этом тарифе могут поделиться ссылкой, по которой группу увидит любой без входа в аккаунт.';

  @override
  String get errorLimitViewLink => 'Тариф этой группы не включает ссылку для просмотра.';

  @override
  String get errorViewLinkExists => 'У этой группы уже есть ссылка для просмотра.';

  @override
  String get errorInvalidShow => 'Ссылка для просмотра должна показывать балансы, расходы или статистику.';

  @override
  String get errorInvalidExpiry => 'Выберите дату окончания в будущем.';

  @override
  String get viewLinkTitle => 'Ссылка для просмотра';

  @override
  String get viewLinkHelp => 'Любой может посмотреть группу, не вступая в неё';

  @override
  String get viewLinkIntro =>
      'Любой, у кого есть эта ссылка, может посмотреть группу без аккаунта и не вступая в неё. Изменить ничего нельзя. У группы одновременно только одна ссылка.';

  @override
  String get viewLinkCopied => 'Ссылка скопирована. Любой, у кого она есть, может посмотреть эту группу.';

  @override
  String get viewLinkNeedsPlan => 'Нужен тариф выше';

  @override
  String get viewLinkNeedsPlanHelp => 'Тариф этой группы не включает ссылку для просмотра.';

  @override
  String get viewLinkKind => 'Обновление';

  @override
  String get viewLinkLive => 'Всегда актуально';

  @override
  String get viewLinkLiveHelp => 'Показывает группу такой, какая она в момент открытия.';

  @override
  String get viewLinkSnapshot => 'Снимок';

  @override
  String get viewLinkSnapshotHelp => 'Показывает группу такой, какая она сейчас, и никогда не меняется.';

  @override
  String viewLinkSnapshotOf(String date) {
    return 'Снимок от $date';
  }

  @override
  String get viewLinkSnapshotMade =>
      'Более поздние изменения не видны. Чтобы их показать, отключите эту ссылку и создайте новую.';

  @override
  String get viewLinkShows => 'Что показывает';

  @override
  String get viewLinkShowNotes => 'Заметки к расходам';

  @override
  String get viewLinkShowPlaces => 'Места расходов';

  @override
  String get viewLinkShowReceipts => 'Фото чеков';

  @override
  String get viewLinkReceiptsLiveOnly => 'Фото чеков могут показывать только всегда актуальные ссылки.';

  @override
  String get viewLinkSnapshotKeepsShown =>
      'Снимок хранит это, только пока оно включено. После выключения включить снова нельзя.';

  @override
  String get viewLinkExpiry => 'Действует до';

  @override
  String get viewLinkNoExpiry => 'Действует, пока не отключена';

  @override
  String viewLinkExpiresOn(String date) {
    return 'Конец дня $date';
  }

  @override
  String get viewLinkClearExpiry => 'Убрать дату окончания';

  @override
  String get viewLinkCreate => 'Создать ссылку';

  @override
  String get viewLinkPausedHelp =>
      'Никто не сможет её открыть, пока тариф группы снова не включит ссылки для просмотра.';

  @override
  String viewLinkQrLabel(String group) {
    return 'QR-код ссылки для просмотра группы $group';
  }

  @override
  String viewLinkLastOpened(String date) {
    return 'Последний раз открыта $date';
  }

  @override
  String get viewLinkNeverOpened => 'Ещё не открывалась';

  @override
  String get viewLinkTurnOff => 'Отключить ссылку';

  @override
  String get viewLinkTurnOffHelp => 'Она перестанет работать. У новой ссылки будет другой адрес.';

  @override
  String get viewLinkTurnOffTitle => 'Отключить ссылку для просмотра?';

  @override
  String get viewLinkTurnOffBody =>
      'Те, у кого она есть, больше не смогут видеть группу. Это нельзя отменить.';

  @override
  String activityViewLinkCreated(String who) {
    return '$who создаёт ссылку для просмотра';
  }

  @override
  String activityViewLinkChanged(String who) {
    return '$who меняет ссылку для просмотра';
  }

  @override
  String activityViewLinkRevoked(String who) {
    return '$who отключает ссылку для просмотра';
  }

  @override
  String get planView => 'Посмотреть тарифы';

  @override
  String get planHeroTitle => 'Больше возможностей с тарифом';

  @override
  String get planHeroShare => 'Платит один — пользуется вся группа';

  @override
  String planHeroShareCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Улучшите до $count групп для всех их участников',
      many: 'Улучшите до $count групп для всех их участников',
      few: 'Улучшите до $count групп для всех их участников',
      one: 'Улучшите до $count группы для всех её участников',
    );
    return '$_temp0';
  }

  @override
  String get planHeroShareUnlimited => 'Улучшайте сколько угодно групп для всех их участников';

  @override
  String planBenefits(String plan) {
    return 'Что добавляет $plan';
  }

  @override
  String planUpgradeTo(String plan) {
    return 'Перейти на $plan';
  }

  @override
  String planBuy(String plan) {
    return 'Купить $plan';
  }

  @override
  String planPeriodMonths(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months месяца',
      many: '$months месяцев',
      few: '$months месяца',
      one: '$months месяц',
    );
    return '$_temp0';
  }

  @override
  String planPeriodYears(int years) {
    String _temp0 = intl.Intl.pluralLogic(
      years,
      locale: localeName,
      other: '$years года',
      many: '$years лет',
      few: '$years года',
      one: '$years год',
    );
    return '$_temp0';
  }

  @override
  String get planAutoRenews => 'Подписка с автопродлением';

  @override
  String get planOnceNote => 'Разовый платёж без продления';

  @override
  String get planPriceAtPayPal => 'Цена указана в PayPal';

  @override
  String get planCancelAnytime => 'Отменить можно в любой момент.';

  @override
  String get planFreeForever => 'Деление и расчёты всегда бесплатны.';

  @override
  String get planSupports => 'Платные тарифы поддерживают работу этого сервера.';

  @override
  String get planKofiBuy => 'Купить на Ko-fi';

  @override
  String planUsageNow(String plan) {
    return 'Использование ($plan)';
  }

  @override
  String get planPriceAtKofi => 'Цена указана на Ko-fi';

  @override
  String get adminProductDisplayPrice => 'Отображаемая цена';

  @override
  String get adminProductDisplayPriceHelp =>
      'Показывается на странице тарифов, например US\$5. Не меняет списываемую сумму и сопоставление платежей. Если поле пустое, показывается сумма выше.';

  @override
  String adminProductShownPrice(String price) {
    return 'Показывается как $price';
  }
}
