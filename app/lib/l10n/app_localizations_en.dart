// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Balnana';

  @override
  String get commonCancel => 'Cancel';

  @override
  String get commonRetry => 'Retry';

  @override
  String get offlineBar =>
      'Offline. Showing what this device saved; new expenses and payments upload when you reconnect.';

  @override
  String get getAppBar => 'Get the Android app for quicker access and a home screen widget.';

  @override
  String get getAppAction => 'Get the app';

  @override
  String get getAppDismiss => 'Dismiss';

  @override
  String offlinePending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items waiting to upload.',
      one: '1 item waiting to upload.',
    );
    return '$_temp0';
  }

  @override
  String get pendingSaved => 'Saved on this device. It will upload when you\'re back online.';

  @override
  String get pendingWaiting => 'Waiting to upload';

  @override
  String pendingRefused(String error) {
    return 'Not uploaded: $error';
  }

  @override
  String get pendingDiscard => 'Discard';

  @override
  String get offlineNoReceipt =>
      'A receipt photo can\'t be saved offline. Remove the photo to save the expense now, or try again when you\'re back online.';

  @override
  String get commonSave => 'Save';

  @override
  String get commonClear => 'Clear';

  @override
  String get iconChoose => 'Choose an icon';

  @override
  String get iconNone => 'No icon';

  @override
  String get iconSearchHint => 'Search, or type any emoji';

  @override
  String get iconUseTyped => 'Use this emoji';

  @override
  String get iconNoMatch => 'No icons match. Type an emoji to use it.';

  @override
  String get iconSectionTravel => 'Travel & places';

  @override
  String get iconSectionFood => 'Food & drink';

  @override
  String get iconSectionActivities => 'Activities';

  @override
  String get iconSectionHome => 'Home & bills';

  @override
  String get iconSectionPeople => 'People';

  @override
  String get iconSectionNature => 'Animals & nature';

  @override
  String get iconSectionObjects => 'Money & things';

  @override
  String get iconSectionSymbols => 'Symbols';

  @override
  String get commonRemove => 'Remove';

  @override
  String get commonUndo => 'Undo';

  @override
  String get someone => 'Someone';

  @override
  String get errorTooLarge => 'This is too big to send to the server.';

  @override
  String get errorBusy => 'The server is busy. Please try again in a moment.';

  @override
  String get errorTimeout => 'This took too long to send. Check your connection and try again.';

  @override
  String get errorBadOrigin =>
      'The server does not accept sign-ins from this address. Whoever runs it should check its public URL.';

  @override
  String get errorInvalidCategory => 'That category was deleted meanwhile. Pick another one.';

  @override
  String get errorBuiltinCategory => 'Built-in categories can only be hidden.';

  @override
  String get errorUnknownMember => 'Someone in this is no longer in the group. Reload and try again.';

  @override
  String get errorNoPayers => 'Choose who paid.';

  @override
  String get errorPayerTotal => 'What each person paid must add up to the amount.';

  @override
  String get errorPayerTooSmall =>
      'Someone\'s part of what was paid comes to nothing in the group\'s currency. Check the amounts.';

  @override
  String get errorInvalidNote => 'The note is too long or has characters that cannot be saved.';

  @override
  String get errorInvalidDate => 'That date is out of range.';

  @override
  String get errorGeneric => 'Something went wrong. Please try again.';

  @override
  String get errorNetwork => 'Can\'t reach the server. Check your connection.';

  @override
  String get errorNotFound => 'This no longer exists.';

  @override
  String get errorRequired => 'Required';

  @override
  String get errorInvalidName => 'Enter a name of up to 100 characters.';

  @override
  String get errorDuplicateName => 'Someone in this group already has that name.';

  @override
  String get errorTooManyMembers => 'This group has as many people as it can hold.';

  @override
  String get errorTooManyCategories => 'This group has as many categories as it can hold.';

  @override
  String get errorDuplicateCategory => 'This group already has a category with that name.';

  @override
  String get errorInvalidCurrency => 'Enter a three-letter currency code, such as USD.';

  @override
  String get errorInvalidTitle => 'Enter a title of up to 200 characters.';

  @override
  String get errorInvalidLocation => 'Enter a place name of one line, up to 200 characters.';

  @override
  String get errorInvalidSymbol => 'Enter a symbol of up to 8 characters.';

  @override
  String get errorInvalidEmoji => 'Pick a single emoji as the icon.';

  @override
  String get errorMemberHasBalance => 'Settle this person\'s balance before removing them.';

  @override
  String get errorVersionConflict =>
      'Someone else changed this expense while you were editing it. Reload to see their changes.';

  @override
  String get errorSignInRequired => 'Sign in to do this.';

  @override
  String get errorRateLimited => 'Too many requests. Wait a minute and try again.';

  @override
  String get errorNotAMember => 'You\'re not in this group yet.';

  @override
  String get errorNotAllowed => 'You aren\'t allowed to do this.';

  @override
  String get errorLinkGroupsOff => 'This server doesn\'t allow opening groups by link alone.';

  @override
  String get errorMemberClaimed => 'Someone has already joined as that person.';

  @override
  String get errorMemberLeft => 'Someone in this has left the group.';

  @override
  String get errorInvalidEmail => 'Enter an email address.';

  @override
  String get errorInvalidPassword => 'Use 8 to 200 characters.';

  @override
  String get errorEmailTaken => 'There\'s already an account with that email. Sign in instead.';

  @override
  String get errorSignupClosed => 'This server isn\'t taking new accounts.';

  @override
  String get errorInvalidCredentials => 'That email and password don\'t match.';

  @override
  String get errorWrongPassword => 'Your current password isn\'t right.';

  @override
  String get errorAccountsOff => 'This server doesn\'t use accounts.';

  @override
  String get errorInvalidAmount => 'Enter an amount greater than zero.';

  @override
  String get errorTooManyDecimals => 'Too many decimal places for this currency.';

  @override
  String get errorAmountTooLarge => 'That amount is too large.';

  @override
  String get errorNoShares => 'Pick at least one person to share the cost.';

  @override
  String get errorInvalidShare => 'Each share must be a number.';

  @override
  String get errorExactTotal => 'The amounts must add up to the total.';

  @override
  String get errorPayersTotal => 'What everyone paid must add up to the total.';

  @override
  String get categoryFood => 'Food & drink';

  @override
  String get categoryGroceries => 'Groceries';

  @override
  String get categoryTransport => 'Transport';

  @override
  String get categoryTravel => 'Travel';

  @override
  String get categoryLodging => 'Lodging';

  @override
  String get categoryRent => 'Rent';

  @override
  String get categoryUtilities => 'Utilities';

  @override
  String get categoryEntertainment => 'Entertainment';

  @override
  String get categoryShopping => 'Shopping';

  @override
  String get categoryHealth => 'Health';

  @override
  String get categoryGifts => 'Gifts';

  @override
  String get categoryTransfer => 'Transfer';

  @override
  String get categoryOther => 'Other';

  @override
  String get groupNew => 'New group';

  @override
  String get groupSwitch => 'Switch group';

  @override
  String get groupReorder => 'Drag to reorder';

  @override
  String get groupCreate => 'Create group';

  @override
  String groupMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count people', one: '1 person');
    return '$_temp0';
  }

  @override
  String pillOwed(String amount) {
    return 'You\'re owed $amount';
  }

  @override
  String pillOwe(String amount) {
    return 'You owe $amount';
  }

  @override
  String get pillSettled => 'Settled up';

  @override
  String get groupMissingTitle => 'Group not found';

  @override
  String get groupMissingBody =>
      'This group was deleted, or its link was reset. Ask someone in the group for the new link.';

  @override
  String get groupLockedTitle => 'This group is locked';

  @override
  String get groupLockedBody => 'Open it to sign in or enter its password.';

  @override
  String get groupForget => 'Remove from this device';

  @override
  String get groupLinkOtherServer =>
      'This link belongs to another server. Connect to that server to open it.';

  @override
  String get openLinkTitle => 'Open a group link';

  @override
  String get openLinkBody => 'Paste a link someone shared with you to join their group.';

  @override
  String get openLinkLabel => 'Group link';

  @override
  String get openLinkAction => 'Open';

  @override
  String get openLinkInvalid => 'That doesn\'t look like a Balnana group link.';

  @override
  String get groupName => 'Group name';

  @override
  String get groupNameHint => 'Trip to Lisbon';

  @override
  String get groupCurrency => 'Currency';

  @override
  String get groupCurrencyHelp => 'All expenses in this group use this currency. It can\'t be changed later.';

  @override
  String groupCurrencyHelpNamed(String name) {
    return '$name. All expenses in this group use this currency. It can\'t be changed later.';
  }

  @override
  String get currencyChoose => 'Choose a currency';

  @override
  String get currencySearchHint => 'Search by code or name';

  @override
  String get currencySuggested => 'Suggested';

  @override
  String get currencyAll => 'All currencies';

  @override
  String currencyUseTyped(String code) {
    return 'Use $code';
  }

  @override
  String get currencyNoMatch => 'No currency matches. Type its three-letter code to use it.';

  @override
  String get groupSymbol => 'Symbol';

  @override
  String get groupSymbolChoose => 'Choose a symbol';

  @override
  String groupSymbolExample(String example) {
    return 'Amounts look like $example';
  }

  @override
  String get groupColor => 'Color';

  @override
  String colorSwatch(int number, int count) {
    return 'Color $number of $count';
  }

  @override
  String get groupPeople => 'People';

  @override
  String get groupYourName => 'Your name';

  @override
  String groupPersonName(int number) {
    return 'Person $number';
  }

  @override
  String get groupAddPerson => 'Add person';

  @override
  String get groupPeopleHelp => 'You can add more people later, or they can join with the link.';

  @override
  String get identityTitle => 'Who are you?';

  @override
  String get identityBody =>
      'Pick your name so Balnana can show what you owe. Only this device remembers it.';

  @override
  String get identityNew => 'I\'m someone new';

  @override
  String get identityNewTitle => 'Join this group';

  @override
  String get identityJoin => 'Join';

  @override
  String get identityChange => 'Who you are';

  @override
  String get identityNone => 'Not chosen yet';

  @override
  String get memberName => 'Name';

  @override
  String memberYou(String name) {
    return '$name (you)';
  }

  @override
  String get memberAdd => 'Add person';

  @override
  String get memberAddTitle => 'Add someone';

  @override
  String get memberRename => 'Rename';

  @override
  String get paymentDetailCopy => 'Copy';

  @override
  String get errorNothingOwed => 'They don\'t owe you anything now.';

  @override
  String get memberRenameTitle => 'Rename';

  @override
  String memberRemoveTitle(String name) {
    return 'Remove $name?';
  }

  @override
  String get memberRemoveBody => 'Their expenses and balance stay in the group.';

  @override
  String get groupLinkCopied => 'Link copied. Anyone with it can open this group.';

  @override
  String get groupShare => 'Share link';

  @override
  String groupShareMessage(String group) {
    return 'Join $group on Balnana to split expenses together.';
  }

  @override
  String get groupSettings => 'Group settings';

  @override
  String get groupEdit => 'Edit group';

  @override
  String get groupSharing => 'Sharing';

  @override
  String get groupCopyLink => 'Copy link';

  @override
  String get groupShareLink => 'Share group link';

  @override
  String groupQrLabel(String group) {
    return 'QR code for the link to $group';
  }

  @override
  String get groupCopyLinkHelp => 'Anyone with the link can see and edit this group.';

  @override
  String get groupCopyLinkHelpAccounts => 'People with the link can ask to join after signing in.';

  @override
  String get groupLinkClosedHelp => 'Joining by link is off. Invite people by email.';

  @override
  String get linkAccessTitle => 'Open to anyone with the link';

  @override
  String get linkAccessHelp => 'Let people see and edit without an account';

  @override
  String get linkClosedTitle => 'Block joining by link';

  @override
  String get linkClosedHelp => 'Only current members and people invited by email can get in';

  @override
  String get groupFeatures => 'Features';

  @override
  String get groupFeaturesHelp =>
      'Switched off, it can\'t be added to expenses. What\'s there already stays.';

  @override
  String get groupFeatureForeign => 'Other currencies';

  @override
  String get groupFeatureForeignHelp => 'Expenses paid in a currency other than the group\'s';

  @override
  String get groupFeatureRecurring => 'Recurring expenses';

  @override
  String get groupFeatureRecurringHelp => 'Added on a schedule. Switched off, the schedules wait';

  @override
  String get groupFeaturePlaces => 'Locations';

  @override
  String get groupFeaturePlacesHelp => 'Where an expense happened';

  @override
  String get groupFeatureReceipts => 'Receipts';

  @override
  String get groupFeatureReceiptsHelp => 'A photo of the receipt';

  @override
  String get errorFeatureOff =>
      'This group has that switched off. It can be turned on again in the group\'s settings.';

  @override
  String get resetLinkTitle => 'Reset link';

  @override
  String get resetLinkHelp => 'Make a new link; the old one stops working';

  @override
  String get resetLinkBody =>
      'The current link will stop working, for everyone. Share the new link with people who should keep access.';

  @override
  String get resetLinkAction => 'Reset';

  @override
  String get resetLinkDone => 'Link reset. Share the new one.';

  @override
  String get groupThisDevice => 'This device';

  @override
  String get groupData => 'Data';

  @override
  String get categoriesTitle => 'Categories';

  @override
  String get categoriesHelp => 'Add your own, or hide the ones you don\'t use';

  @override
  String get categoriesOwn => 'This group\'s';

  @override
  String get categoriesOwnEmpty => 'No categories of the group\'s own yet.';

  @override
  String get categoriesBuiltIn => 'Built-in';

  @override
  String get categoriesBuiltInHelp =>
      'Hidden categories are not offered for new expenses. Expenses that have one keep it.';

  @override
  String get categoryAdd => 'Add category';

  @override
  String get categoryEdit => 'Edit category';

  @override
  String get categoryName => 'Name';

  @override
  String get categoryDelete => 'Delete category';

  @override
  String categoryDeleteTitle(String name) {
    return 'Delete $name?';
  }

  @override
  String get categoryDeleteBody => 'Expenses in this category will have none.';

  @override
  String get categoryDeleteAction => 'Delete';

  @override
  String get exportCsv => 'Export as CSV';

  @override
  String get exportCsvHelp => 'Every expense and payment, for a spreadsheet';

  @override
  String get exportCsvDone => 'Exported';

  @override
  String get forgetTitle => 'Remove from this device';

  @override
  String get forgetHelp => 'The group stays on the server for everyone else';

  @override
  String get forgetBody => 'You can open it again with the link.';

  @override
  String get groupYou => 'You';

  @override
  String get leaveTitle => 'Leave group';

  @override
  String get leaveHelp => 'Your expenses stay; you can join again with the link';

  @override
  String get leaveBody => 'The group disappears from your list. Your expenses and balance stay in the group.';

  @override
  String get leaveAction => 'Leave';

  @override
  String get tabExpenses => 'Expenses';

  @override
  String get heroWhoTitle => 'Who are you in this group?';

  @override
  String get heroWhoBody => 'Pick your name to see what you owe and are owed.';

  @override
  String get heroWhoAction => 'Choose';

  @override
  String get heroJoinTitle => 'You\'re viewing this group';

  @override
  String get heroJoinBody => 'Join to add expenses and see what you owe.';

  @override
  String get joinAction => 'Join';

  @override
  String get heroOwed => 'You\'re owed';

  @override
  String get heroOwe => 'You owe';

  @override
  String get heroSettled => 'You\'re settled up';

  @override
  String heroYouAre(String name) {
    return 'You are $name';
  }

  @override
  String get expenseAdd => 'Add expense';

  @override
  String shortcutAddExpense(String group) {
    return 'Add expense in $group';
  }

  @override
  String get widgetPickGroup => 'Show which group?';

  @override
  String get widgetNoGroups => 'Open Balnana and add a group first.';

  @override
  String get expensesEmptyTitle => 'No expenses yet';

  @override
  String get expensesEmptyBody => 'Add the first one, and Balnana will work out who owes whom.';

  @override
  String get expensesSearchHint => 'Search titles, notes and places';

  @override
  String get searchClear => 'Clear search';

  @override
  String get expensesNoMatchTitle => 'Nothing matches';

  @override
  String get expensesNoMatchBody => 'Try other words, or fewer filters.';

  @override
  String get filterAnyone => 'Anyone';

  @override
  String get filterAnyCategory => 'Any category';

  @override
  String get filterClear => 'Clear filters';

  @override
  String get periodAll => 'All time';

  @override
  String get periodThisMonth => 'This month';

  @override
  String get periodLastMonth => 'Last month';

  @override
  String get periodThisYear => 'This year';

  @override
  String get periodPickDays => 'Pick dates…';

  @override
  String get statsTitle => 'Spending';

  @override
  String get statsTotal => 'Total spent';

  @override
  String statsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count expenses',
      one: '1 expense',
    );
    return '$_temp0';
  }

  @override
  String get statsByCategory => 'By category';

  @override
  String get statsByMember => 'Paid and share per person';

  @override
  String get statsPaid => 'Paid';

  @override
  String get statsShare => 'Share';

  @override
  String get statsByMonth => 'By month';

  @override
  String get statsNoCategory => 'No category';

  @override
  String get statsEmptyTitle => 'Nothing spent';

  @override
  String get statsEmptyBody => 'There are no expenses in this period.';

  @override
  String get dateToday => 'Today';

  @override
  String get dateYesterday => 'Yesterday';

  @override
  String expensePaidBy(String name, String amount) {
    return '$name paid $amount';
  }

  @override
  String expensePaidByMany(int count, String amount) {
    return '$count people paid $amount';
  }

  @override
  String expensePaidByName(String name) {
    return '$name paid';
  }

  @override
  String expensePaidByManyNames(int count) {
    return '$count people paid';
  }

  @override
  String expenseReceivedBy(String name, String amount) {
    return '$name received $amount';
  }

  @override
  String expenseReceivedByName(String name) {
    return '$name received';
  }

  @override
  String expenseReceivedByManyNames(int count) {
    return '$count people received';
  }

  @override
  String expenseReceivedByMany(int count, String amount) {
    return '$count people received $amount';
  }

  @override
  String get transactionRefund => 'Refund';

  @override
  String get transactionIncome => 'Income';

  @override
  String expenseDeleted(String title) {
    return 'Deleted “$title”';
  }

  @override
  String get expenseNew => 'New expense';

  @override
  String get expenseEdit => 'Edit expense';

  @override
  String get expenseDelete => 'Delete';

  @override
  String get expenseAmount => 'Amount';

  @override
  String get expenseTitle => 'What was it for?';

  @override
  String get expenseTitleHint => 'Dinner, tickets, taxi…';

  @override
  String get expenseAmountFromPayers => 'What everyone paid, added up';

  @override
  String expensePaidIn(String currency) {
    return 'Paid in $currency';
  }

  @override
  String expenseRate(String from, String to) {
    return '1 $from in $to';
  }

  @override
  String expenseInGroupCurrency(String currency) {
    return 'Total in $currency';
  }

  @override
  String expenseForeignHelp(String currency) {
    return 'Balances stay in $currency. Type the rate, or what it came to, such as from a card statement.';
  }

  @override
  String expenseRateFrom(String source, String date) {
    return 'Rate from $source, $date.';
  }

  @override
  String get expenseNote => 'Note';

  @override
  String get expenseNoteHint => 'Optional';

  @override
  String get expenseLocation => 'Location';

  @override
  String get expenseLocationHint => 'Where was it? (optional)';

  @override
  String get locationPickOnMap => 'Pick on map';

  @override
  String get locationUseCurrent => 'Use current location';

  @override
  String get locationFinding => 'Finding where you are…';

  @override
  String get locationChange => 'Change on map';

  @override
  String get locationRemovePin => 'Remove pin';

  @override
  String get locationOpenInMaps => 'Open in maps';

  @override
  String get locationPickTitle => 'Pick a location';

  @override
  String get locationPickHint => 'Tap the map to drop a pin';

  @override
  String get locationPickDone => 'Done';

  @override
  String get locationShowMap => 'Show map';

  @override
  String get mapCredits => 'Map credits';

  @override
  String get locationDenied =>
      'Balnana may not use your location. You can allow it in your device or browser settings.';

  @override
  String get locationOff => 'Location is turned off on this device.';

  @override
  String get locationUnavailable => 'Couldn\'t find where you are. Try again, or drop a pin on the map.';

  @override
  String get expenseReceipt => 'Receipt';

  @override
  String get expenseHasReceipt => 'Has a receipt photo';

  @override
  String get expenseHasLocation => 'Has a location';

  @override
  String get receiptTakePhoto => 'Take a photo';

  @override
  String get receiptChoose => 'Choose a picture';

  @override
  String get receiptRemove => 'Remove';

  @override
  String get receiptView => 'Receipt photo';

  @override
  String receiptNotSaved(String reason) {
    return 'The expense was saved, but not its receipt photo. $reason';
  }

  @override
  String get expensePaidByLabel => 'Paid by';

  @override
  String get expenseReceivedForLabel => 'Received for';

  @override
  String get expenseReceivedByLabel => 'Received by';

  @override
  String get expenseMultiplePayers => 'Several people';

  @override
  String get expenseSplit => 'Split';

  @override
  String get splitEqual => 'Equally';

  @override
  String get splitExact => 'Amounts';

  @override
  String get splitShares => 'Shares';

  @override
  String splitLeft(String amount) {
    return '$amount left to assign';
  }

  @override
  String splitOver(String amount) {
    return '$amount too much';
  }

  @override
  String get conflictTitle => 'Changed elsewhere';

  @override
  String get conflictReload => 'Reload';

  @override
  String get expenseChangedElsewhere =>
      'Someone else changed this expense. Reloading shows their version and drops your changes here.';

  @override
  String get expenseNewerTitle => 'Made with a newer version';

  @override
  String get expenseNewerBody => 'Update Balnana to change this entry.';

  @override
  String get suggestedPayments => 'Suggested payments';

  @override
  String transferYouPay(String name) {
    return 'You pay $name';
  }

  @override
  String transferPaysYou(String name) {
    return '$name pays you';
  }

  @override
  String transferPays(String from, String to) {
    return '$from pays $to';
  }

  @override
  String get recordPayment => 'Record';

  @override
  String get remindAction => 'Remind';

  @override
  String remindTitle(String name) {
    return 'Remind $name';
  }

  @override
  String get remindNotify => 'Send a notification';

  @override
  String get remindNeedsPlan => 'This group\'s plan doesn\'t include it';

  @override
  String get remindShare => 'Share a message';

  @override
  String remindSent(String name) {
    return 'Reminder sent to $name';
  }

  @override
  String remindNoDevices(String name) {
    return '$name doesn\'t get notifications';
  }

  @override
  String get remindCopied => 'Reminder copied';

  @override
  String reminderMessage(String payee, String amount, String group) {
    return 'Reminder: you owe $payee $amount in $group.';
  }

  @override
  String activityGroupCreated(String who, String group) {
    return '$who created $group';
  }

  @override
  String activityGroupUpdated(String who) {
    return '$who changed the group details';
  }

  @override
  String activityLinkReset(String who) {
    return '$who reset the group link';
  }

  @override
  String activityLinkClosed(String who) {
    return '$who turned off joining by link';
  }

  @override
  String activityLinkOpened(String who) {
    return '$who turned on joining by link';
  }

  @override
  String activityMemberAdded(String who, String name) {
    return '$who added $name';
  }

  @override
  String activityMemberRenamed(String who, String oldName, String name) {
    return '$who renamed $oldName to $name';
  }

  @override
  String activityMemberRemoved(String who, String name) {
    return '$who removed $name';
  }

  @override
  String activityCategoryAdded(String who, String name) {
    return '$who added the category $name';
  }

  @override
  String activityCategoryUpdated(String who) {
    return '$who changed the categories';
  }

  @override
  String activityCategoryDeleted(String who, String name) {
    return '$who deleted the category $name';
  }

  @override
  String activityMemberJoined(String name) {
    return '$name joined';
  }

  @override
  String activityExpenseAdded(String who, String title, String amount) {
    return '$who added “$title” ($amount)';
  }

  @override
  String activityExpenseUpdated(String who, String title, String amount) {
    return '$who edited “$title” ($amount)';
  }

  @override
  String activityExpenseDeleted(String who, String title) {
    return '$who deleted “$title”';
  }

  @override
  String activityExpenseRestored(String who, String title) {
    return '$who restored “$title”';
  }

  @override
  String activityPaymentAdded(String who, String from, String to, String amount) {
    return '$who recorded that $from paid $to $amount';
  }

  @override
  String activityPaymentDeleted(String who, String amount) {
    return '$who deleted a payment of $amount';
  }

  @override
  String activityPaymentRestored(String who, String amount) {
    return '$who restored a payment of $amount';
  }

  @override
  String activityGroupImported(String who, int count, String source) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count entries', one: '1 entry');
    return '$who imported $_temp0 from $source';
  }

  @override
  String activityReceiptAdded(String who, String title) {
    return '$who added a receipt photo to “$title”';
  }

  @override
  String activityReceiptRemoved(String who, String title) {
    return '$who removed the receipt photo from “$title”';
  }

  @override
  String activityOther(String who) {
    return '$who made a change';
  }

  @override
  String get navGroups => 'Groups';

  @override
  String get navActivity => 'Activity';

  @override
  String get navSettings => 'Settings';

  @override
  String get groupsEmptyTitle => 'No groups yet';

  @override
  String get groupsEmptyBody => 'Groups you create or open from a link will show up here.';

  @override
  String get groupsNoServerTitle => 'Connect to a server';

  @override
  String get groupsNoServerBody =>
      'Balnana keeps your groups on a server you choose, such as one you host yourself.';

  @override
  String get groupsNoServerAction => 'Choose server';

  @override
  String get groupsUnreachableTitle => 'Can\'t reach the server';

  @override
  String get groupsUnreachableBody => 'Check your connection, or the server address in Settings.';

  @override
  String activityPartial(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count groups could not be loaded, so their changes are missing.',
      one: 'One group could not be loaded, so its changes are missing.',
    );
    return '$_temp0';
  }

  @override
  String get activityEmptyTitle => 'Nothing here yet';

  @override
  String get activityEmptyBody => 'New expenses and payments in your groups will appear here.';

  @override
  String get notFoundTitle => 'Page not found';

  @override
  String get notFoundBody => 'This address doesn\'t lead anywhere in Balnana.';

  @override
  String get notFoundAction => 'Go to groups';

  @override
  String get settingsAppearance => 'Appearance';

  @override
  String get settingsAccount => 'Account';

  @override
  String get accountRename => 'Change name';

  @override
  String get passwordChange => 'Change password';

  @override
  String get passwordChanged => 'Password changed. Other devices are signed out.';

  @override
  String get passwordSet => 'Set a password';

  @override
  String get passwordSetHelp => 'Sign in with your email or username and a password too';

  @override
  String get passwordSetDone => 'Password set. Other devices are signed out.';

  @override
  String get passwordCurrent => 'Current password';

  @override
  String get passwordNew => 'New password';

  @override
  String get signOut => 'Sign out';

  @override
  String get accountOAuthLinked => 'Signs in to this account. Tap to remove.';

  @override
  String get accountOAuthAdd => 'Add as a way to sign in';

  @override
  String accountOAuthAddTitle(String name) {
    return 'Add $name';
  }

  @override
  String accountOAuthAdded(String name) {
    return 'You can now sign in with $name.';
  }

  @override
  String accountOAuthRemoveTitle(String name) {
    return 'Remove $name?';
  }

  @override
  String accountOAuthRemoveBody(String name) {
    return 'You won\'t be able to sign in with $name until you add it again.';
  }

  @override
  String get accountOAuthRemove => 'Remove';

  @override
  String accountOAuthRemoved(String name) {
    return '$name removed.';
  }

  @override
  String get confirmEmailTitle => 'Confirm your email';

  @override
  String confirmEmailBody(String email) {
    return 'This server needs a confirmed email. Open the link we sent to $email.';
  }

  @override
  String get confirmEmailDone => 'I\'ve confirmed it';

  @override
  String get confirmEmailResend => 'Send the link again';

  @override
  String get confirmEmailNotYet => 'Not confirmed yet. Open the link in the email.';

  @override
  String get settingsTheme => 'Theme';

  @override
  String get themeSystem => 'System default';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get settingsDynamicColor => 'Wallpaper colors';

  @override
  String get settingsDynamicColorSubtitle => 'Use colors from your device instead of Balnana yellow';

  @override
  String get settingsWallpaperGroups => 'Wallpaper colors in groups';

  @override
  String get settingsWallpaperGroupsSubtitle => 'Groups use your device colors too, instead of their own';

  @override
  String get settingsPureBlack => 'Pure black';

  @override
  String get settingsPureBlackSubtitle => 'A darker dark theme for OLED screens';

  @override
  String get settingsMyShare => 'Show my share';

  @override
  String get settingsMyShareSubtitle => 'Expenses show what you lent or borrowed instead of the total';

  @override
  String get settingsLanguage => 'Language';

  @override
  String get languageSystem => 'System default';

  @override
  String get settingsNotifications => 'Notifications';

  @override
  String get settingsNotificationsSubtitle => 'When someone adds, changes or deletes an expense you are in';

  @override
  String get settingsNotificationsBlocked =>
      'Blocked in the phone\'s settings: allow notifications for Balnana there to see them';

  @override
  String get settingsNotificationsBlockedBrowser =>
      'Not allowed in this browser: allow notifications for this site in its settings to see them';

  @override
  String get pushChannel => 'Expenses';

  @override
  String get pushChannelDescription => 'When someone adds, changes or deletes an expense you are in';

  @override
  String pushExpenseAdded(String who, String title, String amount) {
    return '$who added $title · $amount';
  }

  @override
  String pushExpenseEdited(String who, String title, String amount) {
    return '$who changed $title · $amount';
  }

  @override
  String pushExpenseDeleted(String who, String title, String amount) {
    return '$who deleted $title · $amount';
  }

  @override
  String pushExpenseAddedAnon(String title, String amount) {
    return '$title was added · $amount';
  }

  @override
  String pushExpenseEditedAnon(String title, String amount) {
    return '$title was changed · $amount';
  }

  @override
  String pushExpenseDeletedAnon(String title, String amount) {
    return '$title was deleted · $amount';
  }

  @override
  String pushReminder(String who, String amount) {
    return '$who reminds you that you owe $amount';
  }

  @override
  String pushPaymentAdded(String payer, String payee, String amount) {
    return '$payer paid $payee $amount';
  }

  @override
  String get settingsConnection => 'Connection';

  @override
  String get settingsServer => 'Server';

  @override
  String get serverNotSet => 'Not set';

  @override
  String get settingsAbout => 'About';

  @override
  String get aboutVersion => 'Version';

  @override
  String get aboutLicenses => 'Open source licenses';

  @override
  String get aboutSource => 'Source code';

  @override
  String get aboutSourceCopied => 'Couldn\'t open a browser, so the link was copied';

  @override
  String get serverTitle => 'Server';

  @override
  String get serverIntro =>
      'Enter the address of a Balnana server. Anyone can host one; the address is usually where its web app opens.';

  @override
  String get serverUrlLabel => 'Server address';

  @override
  String get serverUrlHint => 'https://balnana.example.com';

  @override
  String get serverTest => 'Test connection';

  @override
  String get serverSaveAnyway => 'Save anyway';

  @override
  String get serverReset => 'Use default';

  @override
  String serverDefault(String url) {
    return 'Default: $url';
  }

  @override
  String serverConnected(String version) {
    return 'Connected to Balnana $version';
  }

  @override
  String get serverModeLink => 'Groups are shared by private link. No account needed.';

  @override
  String get serverModeAccounts => 'People sign in with an account.';

  @override
  String get serverInsecure =>
      'This address is not encrypted (http). Anyone on the network could read your data. Use https for servers outside your home network.';

  @override
  String get serverErrorInvalid => 'Enter a web address, like balnana.example.com';

  @override
  String get serverErrorUnreachable => 'Couldn\'t connect. Check the address and that the server is running.';

  @override
  String get serverErrorNotBalnana => 'Something answered, but it isn\'t a Balnana server.';

  @override
  String get serverSaved => 'Server saved';

  @override
  String get signIn => 'Sign in';

  @override
  String get groupSignInTitle => 'Sign in to open this group';

  @override
  String get groupSignInBody => 'This group is only for its members. Sign in to see it or to join.';

  @override
  String get signInTitle => 'Welcome back';

  @override
  String get signInBody => 'Sign in to see your groups.';

  @override
  String get signInNoPassword => 'This server signs people in another way. Ask whoever runs it.';

  @override
  String get registerTitle => 'Create your account';

  @override
  String get registerBody => 'Keep your groups on every device.';

  @override
  String get registerAction => 'Create account';

  @override
  String get registerHaveAccount => 'I already have an account';

  @override
  String get signInNoAccount => 'Create an account';

  @override
  String get accountName => 'Your name';

  @override
  String get accountNameHelp => 'What people in your groups will see';

  @override
  String get accountEmail => 'Email';

  @override
  String get accountPassword => 'Password';

  @override
  String get accountPasswordHelp => 'At least 8 characters';

  @override
  String get passwordShow => 'Show password';

  @override
  String get passwordHide => 'Hide password';

  @override
  String get joinPickName => 'Pick another name';

  @override
  String joinTitle(String name) {
    return 'Join $name';
  }

  @override
  String get joinBody => 'Are you one of these people? Pick yourself to take over their expenses.';

  @override
  String get joinBodyNew => 'Join to add expenses and see your balance.';

  @override
  String get joinAsNew => 'I\'m someone new';

  @override
  String joinAsName(String name) {
    return 'Join as $name';
  }

  @override
  String joinTaken(String names) {
    return 'Already joined: $names';
  }

  @override
  String joinTakenCount(int count) {
    return '$count people have already joined.';
  }

  @override
  String get commonContinue => 'Continue';

  @override
  String get errorEmailOff => 'This server doesn\'t send email.';

  @override
  String get errorInvalidToken => 'This link has expired or was already used.';

  @override
  String get forgotPasswordTitle => 'Forgot password?';

  @override
  String get forgotPasswordBody => 'We\'ll email you a link to choose a new password.';

  @override
  String get forgotPasswordAction => 'Send link';

  @override
  String get forgotPasswordSent => 'If there\'s an account for that address, a link is on its way.';

  @override
  String get resetPasswordTitle => 'Choose a new password';

  @override
  String get resetPasswordBody =>
      'You\'ll be signed out everywhere, then you can sign in with the new password.';

  @override
  String get resetPasswordAction => 'Save password';

  @override
  String get resetPasswordDone => 'Password changed. Sign in with your new password.';

  @override
  String get verifyEmailTitle => 'Confirm your email';

  @override
  String get verifyEmailHelp => 'So you can reset your password if you forget it';

  @override
  String verifyEmailSent(String email) {
    return 'Check $email for a link.';
  }

  @override
  String get verifyEmailDone => 'Email confirmed';

  @override
  String get verifyEmailDoneBody => 'Thanks! Your address is confirmed.';

  @override
  String get verifyEmailFailed => 'Couldn\'t confirm your email';

  @override
  String get inviteByEmail => 'Invite by email';

  @override
  String get inviteByEmailHelp => 'Send someone a link to join';

  @override
  String get inviteAs => 'Join as';

  @override
  String get inviteAsHelp => 'They can take over this person\'s expenses';

  @override
  String get inviteAsAnyone => 'Someone new';

  @override
  String get inviteSend => 'Send invite';

  @override
  String inviteSent(String email) {
    return 'Invite sent to $email.';
  }

  @override
  String inviteTitle(String name, String group) {
    return '$name invited you to $group';
  }

  @override
  String inviteTitleAnonymous(String group) {
    return 'You\'re invited to $group';
  }

  @override
  String inviteBody(String email) {
    return 'Create an account with $email to join, or sign in if you have one.';
  }

  @override
  String get inviteBodySignedIn => 'Join to add expenses and see your balance.';

  @override
  String get inviteAction => 'Open invitation';

  @override
  String get inviteMissingTitle => 'This invitation doesn\'t work';

  @override
  String get inviteMissingBody => 'It may have expired or been used. Ask for a new one.';

  @override
  String get joinInvitedAs => 'You were invited as this person';

  @override
  String signInWith(String provider) {
    return 'Continue with $provider';
  }

  @override
  String get signInOr => 'or';

  @override
  String get oauthFailedTitle => 'Couldn\'t sign you in';

  @override
  String get oauthPendingTitle => 'This email already has an account';

  @override
  String oauthPendingBody(String provider, String email) {
    return '$provider says $email is yours, but an account with that email hasn\'t confirmed it. What should happen?';
  }

  @override
  String get oauthPendingLink => 'Add to that account';

  @override
  String get oauthPendingLinkHelp => 'Enter that account\'s password. Its password keeps working.';

  @override
  String get oauthPendingTakeOver => 'Take over that account';

  @override
  String get oauthPendingTakeOverHelp =>
      'Its password and other ways to sign in are removed, and anyone signed in to it is signed out.';

  @override
  String get oauthPendingNew => 'Start a new account';

  @override
  String oauthPendingNewHelp(String email) {
    return 'The other account keeps its groups but no longer has $email.';
  }

  @override
  String get oauthPendingPassword => 'Password of that account';

  @override
  String get oauthPendingWrongPassword => 'That password isn\'t right.';

  @override
  String get oauthOtherServer =>
      'This sign-in was started on another server than the one chosen now. Sign in again.';

  @override
  String get oauthBackToSignIn => 'Back to sign in';

  @override
  String get errorOAuthFailed => 'Signing in didn\'t work. Try again.';

  @override
  String get errorEmailHasAccount =>
      'There\'s already an account with this email. Sign in to it, then add this way of signing in from Settings.';

  @override
  String get errorIdentityTaken => 'This sign-in already belongs to another account.';

  @override
  String get errorLastSignInMethod =>
      'This is your only way to sign in. Set a password or add another way first.';

  @override
  String get errorEmailUnverified => 'Confirm your email first.';

  @override
  String get errorOAuthCancelled => 'Signing in was cancelled.';

  @override
  String get importTitle => 'Import from Settle Up';

  @override
  String get importAction => 'Import';

  @override
  String get importIntro =>
      'In Settle Up, export the group as a CSV file, then choose the file here. Expenses, payments and everyone in the group come along, and balances stay the same.';

  @override
  String get importChooseFile => 'Choose CSV file';

  @override
  String get importChooseOther => 'Choose another file';

  @override
  String get importReading => 'Reading the file…';

  @override
  String importSummary(int expenses, int payments) {
    String _temp0 = intl.Intl.pluralLogic(
      expenses,
      locale: localeName,
      other: '$expenses expenses',
      one: '1 expense',
    );
    String _temp1 = intl.Intl.pluralLogic(
      payments,
      locale: localeName,
      other: '$payments payments',
      one: '1 payment',
    );
    return '$_temp0, $_temp1';
  }

  @override
  String importDates(String from, String to) {
    return '$from to $to';
  }

  @override
  String importCurrency(String currency) {
    return 'Currency: $currency. Entries in other currencies use the amounts Settle Up converted.';
  }

  @override
  String importSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count entries of zero are left out.',
      one: '1 entry of zero is left out.',
    );
    return '$_temp0';
  }

  @override
  String get importWhoAreYou => 'Which one are you?';

  @override
  String get importUntitled => 'Untitled';

  @override
  String get errorImportFile => 'This doesn\'t look like a Settle Up CSV export.';

  @override
  String get errorImportCurrency =>
      'The file has no entries without an exchange rate, so the group\'s currency is unclear.';

  @override
  String get errorImportTooBig => 'This file is too big to import.';

  @override
  String get errorBadImage => 'That picture can\'t be used. Choose a JPEG, PNG or WebP image.';

  @override
  String get errorReceiptTooBig => 'That picture is too big. Choose one under 10 MB.';

  @override
  String get errorImportMe => 'Choose which person you are.';

  @override
  String errorImportRow(int line, String reason) {
    return 'Line $line of the file can\'t be imported: $reason';
  }

  @override
  String get errorImportAmount => 'an amount can\'t be read.';

  @override
  String get errorImportCounts => 'the names and amounts don\'t match up.';

  @override
  String get errorImportDate => 'the date can\'t be read.';

  @override
  String get errorImportType => 'the type isn\'t expense, transfer or income.';

  @override
  String get errorImportTransfer => 'a transfer needs one person paying someone else.';

  @override
  String get errorImportRowCurrency => 'it\'s in another currency without an exchange rate.';

  @override
  String get adminSetupTitle => 'Set up this server';

  @override
  String get adminSetupBody =>
      'Choose a password for the administrator. It guards this page, where the server\'s settings live. There is no username: whoever knows the password can change the settings.';

  @override
  String get adminSetupCode => 'Setup code';

  @override
  String get adminSetupCodeHelp =>
      'This server already holds data, so it printed a setup code in its log when it started. With Docker: docker compose logs balnana';

  @override
  String get adminSetupAction => 'Set password';

  @override
  String get adminPassword => 'Administrator password';

  @override
  String get adminPasswordRepeat => 'Repeat the password';

  @override
  String get adminPasswordMismatch => 'The passwords don\'t match.';

  @override
  String get adminLoginTitle => 'Administration';

  @override
  String get adminLoginBody => 'Enter the administrator password to change this server\'s settings.';

  @override
  String get adminLoginAction => 'Sign in';

  @override
  String get adminSettingsTitle => 'Server settings';

  @override
  String get adminSaved => 'Settings saved. They apply right away.';

  @override
  String get adminSaveFailed => 'Nothing was saved. Check the highlighted settings.';

  @override
  String get adminChangePassword => 'Change administrator password';

  @override
  String get adminPasswordCurrent => 'Current password';

  @override
  String get adminPasswordNew => 'New password';

  @override
  String get adminPasswordChanged => 'Password changed. Other administrator sessions are signed out.';

  @override
  String get adminSignOut => 'Sign out of administration';

  @override
  String get adminBackHome => 'Back to Balnana';

  @override
  String get adminRequireEmail => 'Require an email address';

  @override
  String get adminRequireEmailHelp =>
      'When off, people sign up with a username and may leave the email address out. They sign in with either.';

  @override
  String get adminRequireEmailUnused => 'Only applies to email and password sign-in, which is off.';

  @override
  String get accountUsername => 'Username';

  @override
  String get accountUsernameHelp =>
      '3 to 32 letters, digits, dots, dashes or underscores. You sign in with it.';

  @override
  String get accountEmailOptional => 'Email (optional)';

  @override
  String get accountEmailOptionalHelp => 'Lets you get group invitations and reset a forgotten password.';

  @override
  String get accountLogin => 'Email or username';

  @override
  String get errorInvalidUsername =>
      'Use 3 to 32 letters, digits, dots, dashes or underscores, starting with a letter or digit.';

  @override
  String get errorUsernameTaken => 'Someone already has that username.';

  @override
  String get adminDiscardTitle => 'Discard changes?';

  @override
  String get adminDiscardBody => 'Your changes to the settings haven\'t been saved.';

  @override
  String get adminDiscard => 'Discard';

  @override
  String adminLocked(String key) {
    return 'Set on the server by $key';
  }

  @override
  String adminDefault(String value) {
    return 'Default: $value';
  }

  @override
  String get adminSecretSaved => 'Saved. Type a new one to replace it.';

  @override
  String get adminSecretRemoved => 'Will be removed when you save.';

  @override
  String get adminSecretRemove => 'Remove saved value';

  @override
  String get adminSectionGeneral => 'General';

  @override
  String get adminSectionAccess => 'Access';

  @override
  String get adminSectionMaps => 'Maps';

  @override
  String get adminSectionAccounts => 'Accounts';

  @override
  String get adminSectionAccountsBody => 'These apply when access is set to accounts.';

  @override
  String get adminSectionEmail => 'Email (SMTP)';

  @override
  String get adminSectionEmailBody => 'Address verification, password resets and invitations.';

  @override
  String get adminSmtpOn => 'Send email';

  @override
  String get adminSectionGoogle => 'Sign in with Google';

  @override
  String adminSectionGoogleBody(String url) {
    return 'Register $url as the redirect URI in the Google Cloud console.';
  }

  @override
  String get adminGoogleOn => 'Offer Google sign-in';

  @override
  String get adminGoogleOnHelp => 'People sign in with their Google account.';

  @override
  String get adminSectionOidc => 'Sign in with OpenID Connect';

  @override
  String adminSectionOidcBody(String url) {
    return 'Register $url as the redirect URI with the provider.';
  }

  @override
  String get adminOidcHelp =>
      'Any OpenID Connect provider, such as Authentik, Keycloak or Dex. Add as many as you like.';

  @override
  String get adminOidcAdd => 'Add provider';

  @override
  String get adminOidcRemove => 'Remove provider';

  @override
  String get adminOidcNew => 'New provider';

  @override
  String get adminOidcId => 'ID';

  @override
  String get adminOidcIdHelp =>
      'Lowercase letters, digits and dashes. It\'s part of the redirect URI and can\'t change later.';

  @override
  String get adminOidcIdInvalid =>
      'Use lowercase letters, digits and dashes, starting with a letter or digit, up to 32.';

  @override
  String get adminOidcIdTaken => 'Another provider has this ID.';

  @override
  String get adminTrustEmail => 'Trust its email';

  @override
  String get adminGoogleTrustEmailHelp =>
      'A Google sign-in with an email that has an account signs in to it. Off: they sign in with their password and add Google in Settings.';

  @override
  String get adminOidcTrustEmailHelp =>
      'Only for a provider you run or trust to check emails. Off: people with an account sign in with their password and add it in Settings.';

  @override
  String get adminRequireVerified => 'Require a confirmed email';

  @override
  String get adminRequireVerifiedHelp =>
      'Accounts can\'t use the app until they confirm their email, and a trusted sign-in with the same email takes over an unconfirmed account. Off: people choose what happens.';

  @override
  String get adminRequireVerifiedUnused => 'Needs email sending.';

  @override
  String get adminSectionAndroid => 'Android app links';

  @override
  String get adminSectionAndroidBody =>
      'Android builds made for this server open its links in the app. To skip asking, list the SHA-256 fingerprints of the certificates those builds are signed with.';

  @override
  String get adminPublicUrl => 'Public address';

  @override
  String get adminPublicUrlHelp =>
      'The address people use to reach this server. Group links and email links are built from it.';

  @override
  String get adminSourceUrl => 'Source code link';

  @override
  String get adminSourceUrlHelp =>
      'Where people can get this server\'s source code, as its license (AGPL-3.0) asks when you run a changed version.';

  @override
  String get adminAuthMode => 'Access';

  @override
  String get adminAuthModeLink => 'Group links';

  @override
  String get adminAuthModeLinkHelp => 'No sign-in: a group\'s private link is all anyone needs.';

  @override
  String get adminAuthModeAccounts => 'Accounts';

  @override
  String get adminAuthModeAccountsHelp =>
      'People sign in, and a link only lets signed-in people join a group.';

  @override
  String get adminPasswordLogin => 'Email and password sign-in';

  @override
  String get adminPasswordForced =>
      'Stays on until Google or OpenID Connect sign-in is on, so there is always a way to sign in.';

  @override
  String get adminSignup => 'Who may create an account';

  @override
  String get adminSignupOpen => 'Anyone';

  @override
  String get adminSignupOpenHelp => 'Anyone who can reach this server may sign up.';

  @override
  String get adminSignupInvite => 'Invited people';

  @override
  String get adminSignupInviteHelp =>
      'Only people invited to a group by email may sign up, and only with the address the invitation went to. Group links alone don\'t let anyone in. Invitations need email to be on.';

  @override
  String get adminSignupClosed => 'Nobody';

  @override
  String get adminSignupClosedHelp => 'No one may sign up. Existing accounts keep working.';

  @override
  String get adminSignupHelp => 'The first account can always be created.';

  @override
  String get adminLinkGroups => 'Groups may be opened by link';

  @override
  String get adminLinkGroupsHelp => 'Group members may let anyone with the link in, without signing in.';

  @override
  String get adminSmtpHost => 'Mail server';

  @override
  String get adminSmtpPort => 'Port';

  @override
  String get adminSmtpUser => 'User name';

  @override
  String get adminSmtpPassword => 'Password';

  @override
  String get adminSmtpFrom => 'Sender';

  @override
  String get adminSmtpFromHint => 'Balnana <balnana@example.com>';

  @override
  String get adminClientId => 'Client ID';

  @override
  String get adminClientSecret => 'Client secret';

  @override
  String get adminOidcIssuer => 'Issuer URL';

  @override
  String get adminOidcName => 'Button name';

  @override
  String get adminOidcNameHelp => 'Shown as \"Continue with …\" on the sign-in page.';

  @override
  String get adminFingerprints => 'Certificate fingerprints';

  @override
  String get adminFingerprintsHelp =>
      'SHA-256, separated by commas. keytool -list -v and apksigner verify --print-certs show them.';

  @override
  String get adminInvalidValue => 'This value isn\'t valid.';

  @override
  String get adminInvalidUrl => 'Enter a full address starting with https:// or http://.';

  @override
  String get adminInvalidFrom => 'Enter a sender such as Balnana <balnana@example.com>; email needs one.';

  @override
  String get adminInvalidPort => 'Enter a port number from 1 to 65535.';

  @override
  String get adminInvalidRequired => 'This sign-in provider needs it.';

  @override
  String get adminInvalidFingerprint =>
      'Enter SHA-256 fingerprints: 64 hexadecimal digits each, colons allowed.';

  @override
  String get adminNeedsSignIn =>
      'Accounts need a way to sign in: turn on email and password, or set up a provider.';

  @override
  String get errorAdminRequired => 'Your administrator session has ended. Sign in again.';

  @override
  String get errorAdminWrongPassword => 'That password isn\'t right.';

  @override
  String get errorInvalidSetupCode => 'That setup code isn\'t right. Look for it in the server\'s log.';

  @override
  String get errorAlreadySetUp =>
      'This server has been set up already. Sign in with its administrator password.';

  @override
  String get linkOpening => 'Opening link…';

  @override
  String get linkForeignTitle => 'This link is for another server';

  @override
  String linkForeignBody(String server) {
    return 'This app is connected to $server, and the link belongs to a different server. Change the server in Settings to open it.';
  }

  @override
  String get linkInvalidTitle => 'This link can\'t be opened';

  @override
  String get linkInvalidBody => 'It isn\'t a Balnana link this app knows.';

  @override
  String get linkGoHome => 'Go to groups';

  @override
  String get linkOpenInBrowser => 'Open in browser';

  @override
  String get privacyTitle => 'Privacy policy';

  @override
  String get privacyIntro =>
      'Balnana is open-source software. Whoever runs the server this app is connected to (its operator) decides where your data is kept and is responsible for it. This page describes what the software itself stores and does.';

  @override
  String get privacyStoredTitle => 'What is stored';

  @override
  String get privacyStoredBody =>
      'The groups you create or join: their names, the members\' names and payment details, expenses, payments, notes, any receipt photos and the places you add to expenses. With an account, also your name, your email address or username, a hash of your password (never the password itself) and which sign-in provider you use, such as Google. If notifications are on, an identifier for your device and the address its push service gave it.';

  @override
  String get privacyUseTitle => 'How it is used';

  @override
  String get privacyUseBody =>
      'Only to run the app: to show each group to its members, work out balances, and send the emails and notifications the app needs, such as address verification, password resets and invitations. The app has no ads and no analytics, and nothing is sold.';

  @override
  String get privacySharedTitle => 'Who can see it';

  @override
  String get privacySharedBody =>
      'Everyone in a group sees its members, expenses and history. When a group is open by link, anyone with the link can open it. Sign-in with Google goes through Google, and notifications, when the operator turns them on, go through the push service your phone uses: Google\'s Firebase Cloud Messaging, or another UnifiedPush service you installed, such as ntfy. In the web app, they go through your browser\'s push service. The notification\'s content is encrypted on the way. Maps load their pictures from the map provider the operator chose, OpenFreeMap unless they changed it, which sees your network address and which area you look at. Your own location is read only when you tap \"Use current location\", and only the point you then keep is saved.';

  @override
  String get privacyDeviceTitle => 'On this device';

  @override
  String get privacyDeviceBody =>
      'The app keeps the server\'s address, your settings and a copy of your groups for when you\'re offline. Uninstalling the app removes them. Expenses and payments added while offline wait here until they upload.';

  @override
  String get privacyDeleteTitle => 'Deleting your data';

  @override
  String get privacyDeleteBody =>
      'You can delete your account in Settings. Your name then stays in your groups as a member nobody has claimed, so their balances still add up, and groups nobody else can reach are deleted with it. Any member of a group can delete the whole group in its settings. Deleted groups and the photos of deleted expenses are erased for good after 30 days. For anything else, contact the server\'s operator.';

  @override
  String get privacyOperatorPolicy => 'The operator\'s privacy policy';

  @override
  String get privacyLink => 'Privacy';

  @override
  String get accountEmailAdd => 'Add email address';

  @override
  String get accountEmailChange => 'Change email address';

  @override
  String get accountEmailNew => 'Email address';

  @override
  String get accountEmailVerifyNote =>
      'You\'ll get a link to confirm the new address. Your current address stays until then.';

  @override
  String get accountEmailPendingTitle => 'Confirm your new email';

  @override
  String accountEmailPendingHelp(String email) {
    return '$email takes your current address\'s place once you open the link sent to it. Tap to send it again.';
  }

  @override
  String get accountEmailRemoveNote =>
      'Leave it empty to remove your address. You keep signing in with your username.';

  @override
  String get accountEmailSaved => 'Email address saved';

  @override
  String get accountEmailRemoved => 'Email address removed';

  @override
  String get accountConfirmPassword => 'Your password';

  @override
  String get accountConfirmPasswordHelp => 'To confirm it\'s you.';

  @override
  String get errorEmailNeeded => 'You sign in with your email address, so it can\'t be removed.';

  @override
  String get accountDelete => 'Delete account';

  @override
  String get accountDeleteHelp => 'Remove your account from this server';

  @override
  String get accountDeleteTitle => 'Delete your account?';

  @override
  String get accountDeleteBody =>
      'Your account is deleted for good, and you\'re signed out. In your groups your name stays as a member nobody has claimed, so balances still add up. Groups nobody else is in are deleted.';

  @override
  String get accountDeleteAction => 'Delete for good';

  @override
  String get accountDeleted => 'Your account has been deleted.';

  @override
  String get accountDeletePageSignedOut => 'Sign in to delete your account on this server.';

  @override
  String get accountDeletePageLinkMode =>
      'This server has no accounts: a group\'s link is all anyone needs. To delete a group with everything in it, open the group\'s settings and choose Delete group.';

  @override
  String get groupDelete => 'Delete group';

  @override
  String get groupDeleteHelp => 'Delete it with all its expenses, for everyone';

  @override
  String groupDeleteTitle(String name) {
    return 'Delete $name?';
  }

  @override
  String get groupDeleteBody =>
      'The group and all its expenses, payments and history are deleted for everyone. This can\'t be undone. Type the group\'s name to confirm.';

  @override
  String get groupDeleteName => 'Group name';

  @override
  String get groupDeleteAction => 'Delete for good';

  @override
  String get groupDeleted => 'Group deleted';

  @override
  String get expenseDiscardTitle => 'Discard changes?';

  @override
  String get expenseDiscardBody => 'Your changes to this expense haven\'t been saved.';

  @override
  String get expenseDiscard => 'Discard';

  @override
  String get adminPrivacyUrl => 'Privacy policy link';

  @override
  String get adminPrivacyUrlHelp =>
      'Your privacy policy, which app stores ask for. When empty, the app shows a general one about what Balnana stores.';

  @override
  String get adminMapTiles => 'Map tiles';

  @override
  String get adminMapSource => 'Map source';

  @override
  String get adminMapSourceStyle => 'Vector style';

  @override
  String get adminMapSourceStyleHelp =>
      'Maps drawn from a MapLibre style, such as OpenFreeMap\'s, which is free and needs no key.';

  @override
  String get adminMapSourceTiles => 'Raster tiles';

  @override
  String get adminMapSourceTilesHelp => 'Maps shown from tile pictures, such as OpenStreetMap\'s.';

  @override
  String get adminMapSourceOff => 'Off';

  @override
  String get adminMapSourceOffHelp => 'No maps. Expenses still keep place names and points.';

  @override
  String get adminMapStyle => 'Style URL';

  @override
  String get adminMapStyleHelp =>
      'The address of a MapLibre style.json, like OpenFreeMap\'s Liberty (the default), Bright or Positron.';

  @override
  String get adminMapTilesHelp =>
      'A raster tile URL template with z, x and y in braces, like the default one. OpenStreetMap\'s own servers are only for light use; a busy server should use a tile provider.';

  @override
  String get adminMapAttribution => 'Map credit';

  @override
  String get adminMapAttributionHelp =>
      'Shown on every map, as the map provider asks. When empty, a style shows the credits it names, and tiles credit OpenStreetMap.';

  @override
  String get adminSectionRates => 'Exchange rates';

  @override
  String get adminSectionRatesBody =>
      'When an expense is paid in another currency, the app starts its rate from the latest one. Rates come from Frankfurter, the European Central Bank\'s free reference rates, or from Open Exchange Rates when it has an app ID. The server asks at most once an hour.';

  @override
  String get adminExchangeRates => 'Look up exchange rates';

  @override
  String get adminExchangeRatesHelp => 'Off, people type every rate themselves.';

  @override
  String get adminOxrAppId => 'Open Exchange Rates app ID';

  @override
  String get adminOxrAppIdHelp =>
      'Optional. With one, rates come from Open Exchange Rates, which has more currencies; its free plan is enough. Without, from Frankfurter.';

  @override
  String get adminInvalidMapTiles => 'Enter an http(s) URL template with z, x and y in braces.';

  @override
  String get adminUsers => 'Accounts';

  @override
  String get adminUsersSearch => 'Search by name, email or username';

  @override
  String adminUsersShown(int shown, int total) {
    return '$shown of $total accounts';
  }

  @override
  String adminUsersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count accounts',
      one: '1 account',
    );
    return '$_temp0';
  }

  @override
  String get adminUsersEmpty => 'No accounts match.';

  @override
  String adminUserGroups(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count groups',
      one: '1 group',
      zero: 'No groups',
    );
    return '$_temp0';
  }

  @override
  String get adminUserUnverified => 'not verified';

  @override
  String adminUserDeleteTitle(String name) {
    return 'Delete $name\'s account?';
  }

  @override
  String get adminUserDeleteBody =>
      'The account is deleted for good and signed out everywhere. Its name stays in its groups as a member nobody has claimed; groups nobody else is in are deleted.';

  @override
  String get adminUserDeleted => 'Account deleted';

  @override
  String get commonDone => 'Done';

  @override
  String get crowdSearch => 'Search people';

  @override
  String get crowdNoMatch => 'No one matches.';

  @override
  String get crowdAll => 'All';

  @override
  String get crowdNone => 'None';

  @override
  String crowdChosen(int count, int total) {
    return '$count of $total chosen';
  }

  @override
  String crowdShowMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count more', one: '1 more');
    return '$_temp0';
  }

  @override
  String get crowdShowFewer => 'Show fewer';

  @override
  String get crowdSort => 'Sort';

  @override
  String crowdShowAll(int count) {
    return 'Show all $count';
  }

  @override
  String get crowdBalances => 'Everyone\'s balance';

  @override
  String get crowdSomeoneElse => 'Someone else';

  @override
  String get crowdChoosePayers => 'Choose payers';

  @override
  String get crowdFilterTitle => 'Whose expenses?';

  @override
  String get myGroupsTitle => 'My group links';

  @override
  String get myGroupsExport => 'Export my groups';

  @override
  String get myGroupsExportHelp => 'Copy your group links to keep a backup or move to another device.';

  @override
  String get myGroupsPrivate => 'Keep these links private. Anyone with a link can open its group.';

  @override
  String get myGroupsCopy => 'Copy links';

  @override
  String get myGroupsImport => 'Import groups';

  @override
  String get myGroupsImportHelp =>
      'Paste group links from this server, one per line. Existing groups keep their place and identity.';

  @override
  String get myGroupsLinks => 'Group links';

  @override
  String get myGroupsImportAction => 'Import links';

  @override
  String get myGroupsInvalid => 'Enter valid group links, one per line. Nothing was imported.';

  @override
  String get myGroupsServerChanged =>
      'The selected server changed. Close this dialog and import the links on their own server.';

  @override
  String myGroupsLimit(int count) {
    return 'Keep at most $count group links per server. Nothing was imported.';
  }

  @override
  String myGroupsImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Imported $count new group links.',
      one: 'Imported 1 new group link.',
      zero: 'These groups are already saved.',
    );
    return '$_temp0';
  }

  @override
  String get repeatSection => 'Repeat';

  @override
  String get repeatNever => 'Doesn\'t repeat';

  @override
  String get repeatDaily => 'Daily';

  @override
  String get repeatWeekly => 'Weekly';

  @override
  String get repeatMonthly => 'Monthly';

  @override
  String get repeatYearly => 'Yearly';

  @override
  String get repeatEvery => 'Every';

  @override
  String repeatUnitDay(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'days', one: 'day');
    return '$_temp0';
  }

  @override
  String repeatUnitWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'weeks', one: 'week');
    return '$_temp0';
  }

  @override
  String repeatUnitMonth(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'months', one: 'month');
    return '$_temp0';
  }

  @override
  String repeatUnitYear(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'years', one: 'year');
    return '$_temp0';
  }

  @override
  String repeatIntervalDay(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Every $count days',
      one: 'Every day',
    );
    return '$_temp0';
  }

  @override
  String repeatIntervalWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Every $count weeks',
      one: 'Every week',
    );
    return '$_temp0';
  }

  @override
  String repeatIntervalMonth(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Every $count months',
      one: 'Every month',
    );
    return '$_temp0';
  }

  @override
  String repeatIntervalYear(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Every $count years',
      one: 'Every year',
    );
    return '$_temp0';
  }

  @override
  String get repeatEndNone => 'No end date';

  @override
  String repeatEndOn(String date) {
    return 'Until $date';
  }

  @override
  String get repeatEndClear => 'Remove the end date';

  @override
  String get repeatHelp =>
      'Added to the group automatically on each date, starting from the date above. Dates already past are added when you save.';

  @override
  String get repeatCustom => 'Custom schedule';

  @override
  String get repeatDropReceiptTitle => 'Remove the receipt?';

  @override
  String get repeatDropReceiptBody =>
      'A repeating expense can\'t keep a receipt. You can add one to each expense it adds instead.';

  @override
  String get repeatDropReceiptAction => 'Repeat';

  @override
  String get recurringTitle => 'Recurring expenses';

  @override
  String get recurringHelp => 'Expenses that add themselves on a schedule';

  @override
  String get recurringEmptyTitle => 'No recurring expenses';

  @override
  String get recurringEmptyBody =>
      'Rent, subscriptions and other costs that come back can be added for you on every date.';

  @override
  String get recurringAdd => 'Add recurring expense';

  @override
  String get recurringEdit => 'Edit recurring expense';

  @override
  String recurringNext(String date) {
    return 'Next on $date';
  }

  @override
  String get recurringPaused => 'Paused';

  @override
  String get recurringEnded => 'Ended';

  @override
  String get recurringPause => 'Pause';

  @override
  String get recurringResume => 'Resume';

  @override
  String get recurringDelete => 'Delete';

  @override
  String get recurringDeleteTitle => 'Stop repeating?';

  @override
  String recurringDeleteBody(String title) {
    return '“$title” won\'t be added again. Expenses it already added stay.';
  }

  @override
  String get recurringDeleted => 'Recurring expense deleted';

  @override
  String get recurringFromSchedule => 'Added by a recurring expense';

  @override
  String get recurringOpen => 'Change the schedule';

  @override
  String get recurringMissing => 'The recurring expense was deleted or is no longer available.';

  @override
  String get errorTooManyDue =>
      'That start date is too long ago: more than 100 expenses would be added at once.';

  @override
  String get errorInvalidEnd => 'The end date cannot be before the start date.';

  @override
  String get errorInvalidRepeat => 'Repeat every 1 to 999 days, weeks, months or years.';

  @override
  String get errorRecurringConflict =>
      'Someone else changed this recurring expense while you were editing it. Reload to see their changes.';

  @override
  String activityRecurringCreated(String who, String title) {
    return '$who set “$title” to repeat';
  }

  @override
  String activityRecurringUpdated(String who, String title) {
    return '$who changed the recurring expense “$title”';
  }

  @override
  String activityRecurringPaused(String who, String title) {
    return '$who paused the recurring expense “$title”';
  }

  @override
  String activityRecurringPausedMemberLeft(String title) {
    return 'The recurring expense “$title” was paused because someone in it left the group';
  }

  @override
  String activityRecurringPausedFailed(String title) {
    return 'The recurring expense “$title” was paused because it could not be added';
  }

  @override
  String activityRecurringResumed(String who, String title) {
    return '$who resumed the recurring expense “$title”';
  }

  @override
  String activityRecurringDeleted(String who, String title) {
    return '$who stopped the recurring expense “$title”';
  }

  @override
  String activityRecurringAdded(String title, String amount) {
    return '“$title” ($amount) was added automatically';
  }

  @override
  String get expenseRecurring => 'Added by a recurring expense';

  @override
  String get adminPlans => 'Plans';

  @override
  String get adminPayments => 'Payments';

  @override
  String get adminSectionBilling => 'Plans and payments';

  @override
  String get adminSectionBillingBody =>
      'Plans raise the limits on what this server keeps. Splitting expenses and settling up stay free.';

  @override
  String get adminBillingOn => 'Plans and limits';

  @override
  String get adminBillingOnHelp => 'When off, this server limits nothing and shows no plans.';

  @override
  String get adminBillingNeedsAccounts => 'Plans need accounts: set Access to Accounts first.';

  @override
  String get adminKofiUrl => 'Ko-fi page';

  @override
  String get adminKofiUrlHelp =>
      'Where people go to pay. Only builds that allow outside payments link to it.';

  @override
  String adminKofiWebhook(String url) {
    return 'Webhook URL to enter on Ko-fi: $url';
  }

  @override
  String get adminKofiToken => 'Ko-fi verification token';

  @override
  String get adminKofiTokenHelp => 'Shown on Ko-fi\'s webhook page. Without it, this server ignores Ko-fi.';

  @override
  String adminUserPlanUntil(String plan, String date) {
    return '$plan until $date';
  }

  @override
  String get errorReceiptUploadsDisabled => 'Your plan does not allow photo uploads.';

  @override
  String get adminAutomaticPlans => 'Automatic plans';

  @override
  String get adminAutomaticPlansHelp =>
      'Accounts automatically use the plan for their current email verification status. Verifying email switches the plan immediately. Paid or manually granted plans take priority. Set photos to 0 to block uploads, including in sponsored groups.';

  @override
  String get adminUnverifiedPlan => 'Without a verified email';

  @override
  String get adminVerifiedPlan => 'With a verified email';

  @override
  String get adminPlansHelp =>
      'A new limit applies to what people add next. What they already have stays. Leave a limit empty for no limit.';

  @override
  String get adminPlanAdd => 'Add plan';

  @override
  String adminPlanDefaultName(String name) {
    return '$name (default)';
  }

  @override
  String adminPlanLimit(String label, String value) {
    return '$label: $value';
  }

  @override
  String adminPlanDays(int count) {
    return 'Days: $count';
  }

  @override
  String get adminProductsSection => 'Products';

  @override
  String get adminProductsHelp =>
      'A Ko-fi payment goes to the product with its shop item code, or else to the one without a code that its amount reaches. A PayPal product is a subscription plan or a one-off payment.';

  @override
  String get adminProductAdd => 'Add product';

  @override
  String get adminProductEdit => 'Edit product';

  @override
  String adminProductAnyPayment(String amount) {
    return 'Any payment of at least $amount';
  }

  @override
  String get adminProductName => 'Shop item code';

  @override
  String get adminProductNameHelp =>
      'The end of the item\'s link, ko-fi.com/s/<code>. Leave empty to match a tip by its amount.';

  @override
  String get adminProductPlan => 'Plan';

  @override
  String get adminProductDays => 'Days';

  @override
  String get adminProductDaysHelp => 'How long one payment lasts. Paying again adds to what is left.';

  @override
  String get adminProductMinAmount => 'Minimum amount';

  @override
  String get adminProductCurrency => 'Currency code';

  @override
  String get adminPlanId => 'ID';

  @override
  String get adminPlanIdHelp => 'Lowercase letters, digits and hyphens. It can\'t be changed later.';

  @override
  String get adminPlanName => 'Name';

  @override
  String get adminPlanRank => 'Rank';

  @override
  String get adminPlanRankHelp => 'An account with several plans gets the one with the highest rank.';

  @override
  String get adminPlanDefault => 'Default plan';

  @override
  String get adminPlanDefaultHelp =>
      'For groups without a sponsor. Automatic account plans are selected above.';

  @override
  String get adminPlanRemindersHelp => 'Groups on this plan can remind people to pay with a notification.';

  @override
  String adminPlanRemoveTitle(String name) {
    return 'Remove $name?';
  }

  @override
  String adminPlanRemoveBody(String products) {
    return 'Its products go with it and can no longer be bought: $products';
  }

  @override
  String get adminEntitlementGranted => 'Given by an administrator';

  @override
  String get adminEntitlementRevoked => 'Revoked';

  @override
  String get adminEntitlementForever => 'No end date';

  @override
  String adminEntitlementUntil(String date) {
    return 'Until $date';
  }

  @override
  String adminEntitlementEnded(String date) {
    return 'Ended $date';
  }

  @override
  String get adminEntitlementsEmpty => 'This account has no plans yet.';

  @override
  String get adminEntitlementRevoke => 'Revoke';

  @override
  String adminEntitlementRevokeTitle(String plan) {
    return 'Revoke $plan?';
  }

  @override
  String adminEntitlementRevokeBody(String user) {
    return '$user loses this plan right away. This can\'t be undone.';
  }

  @override
  String get adminEntitlementNote => 'Note';

  @override
  String get adminEntitlementGrant => 'Give plan';

  @override
  String get adminPaymentApplied => 'Applied';

  @override
  String get adminPaymentUnclaimed => 'Unclaimed';

  @override
  String get adminPaymentUnmatched => 'Unmatched';

  @override
  String get adminPaymentRefunded => 'Refunded';

  @override
  String get adminPaymentsAll => 'All';

  @override
  String adminPaymentsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count payments',
      one: '1 payment',
    );
    return '$_temp0';
  }

  @override
  String get adminPaymentsEmpty => 'No payments here.';

  @override
  String get adminPaymentAssigned => 'Plan given to the account.';

  @override
  String get adminPaymentAssign => 'Give to an account';

  @override
  String get adminPaymentPickUser => 'Choose an account.';

  @override
  String get errorBillingOff => 'This server has no plans.';

  @override
  String get errorAlreadySponsored => 'Another member has already upgraded this group.';

  @override
  String get errorPlanInUse => 'Accounts or products still use this plan.';

  @override
  String get errorPaymentApplied => 'This payment has already been applied.';

  @override
  String get errorPaymentNotFound => 'No payment with that ID yet. If you just paid, try again in a minute.';

  @override
  String get errorPaymentNoPlan =>
      'This payment doesn\'t match a plan. Ask the server\'s administrator to apply it.';

  @override
  String get errorPaymentRefunded => 'This payment was refunded.';

  @override
  String get errorPayPalSubscribed => 'You already have this subscription.';

  @override
  String get errorPayPalUnavailable => 'PayPal can\'t be reached right now. Try again later.';

  @override
  String get errorInvalidPlan => 'Check the plan settings: something in them isn\'t valid.';

  @override
  String errorLimitReceipts(int max) {
    return 'This group has reached its limit of $max receipt photos.';
  }

  @override
  String errorLimitRecurring(int max) {
    return 'This group has reached its limit of $max recurring expenses.';
  }

  @override
  String errorLimitJoinedGroups(int max) {
    return 'You\'ve reached your limit of $max groups.';
  }

  @override
  String errorLimitMembers(int max) {
    return 'This group has reached its limit of $max people.';
  }

  @override
  String errorLimitSponsored(int max) {
    return 'Your plan can upgrade up to $max groups.';
  }

  @override
  String get errorLimitReminders => 'This group\'s plan doesn\'t include payment reminders.';

  @override
  String get errorLimitOther => 'You\'ve reached a limit on this server.';

  @override
  String get planTitle => 'Plan';

  @override
  String get planUnlimited => 'No limit';

  @override
  String planUntil(String date) {
    return 'Until $date';
  }

  @override
  String get planSettingsHelp => 'What this server keeps for you';

  @override
  String get planIntro =>
      'Splitting and settling up are always free. A plan only changes how much this server keeps for you.';

  @override
  String planUsage(int used, int limit) {
    return '$used of $limit';
  }

  @override
  String planUsed(int used) {
    return '$used used';
  }

  @override
  String get planLimits => 'Limits';

  @override
  String get planLimitReceipts => 'Receipt photos per group';

  @override
  String get planLimitRecurring => 'Recurring expenses per group';

  @override
  String get planLimitJoinedGroups => 'Groups you\'re in';

  @override
  String get planLimitMembers => 'People per group';

  @override
  String get planLimitSponsored => 'Upgraded groups';

  @override
  String get planLimitReminders => 'Payment reminders';

  @override
  String get planIncluded => 'Included';

  @override
  String get planNotIncluded => 'Not included';

  @override
  String get planGet => 'Get a plan';

  @override
  String get planKofi => 'Ko-fi';

  @override
  String get planKofiHelp => 'Buy a plan on Ko-fi, then add the payment here with its transaction ID.';

  @override
  String get planPaymentClaim => 'Add a Ko-fi payment';

  @override
  String get planPaymentClaimHelp => 'With the transaction ID from Ko-fi\'s receipt.';

  @override
  String get planPaymentClaimField => 'Transaction ID or payment link';

  @override
  String get planPaymentClaimAction => 'Add payment';

  @override
  String get planPaymentClaimed => 'Payment added';

  @override
  String planPayPalDays(int days) {
    return '$days days';
  }

  @override
  String get planPayPalManage => 'Manage PayPal subscription';

  @override
  String get planPayPalManageHelp => 'Change or cancel it on PayPal';

  @override
  String get planPayPalDone => 'Payment received. Your plan is updated.';

  @override
  String get planPayPalPending =>
      'PayPal is still processing the payment. Your plan updates once it\'s through.';

  @override
  String get planPayPalCancelled => 'Payment cancelled';

  @override
  String get planPayPalFailed => 'The PayPal payment didn\'t go through.';

  @override
  String groupSponsor(String plan) {
    return 'Upgrade this group to $plan';
  }

  @override
  String groupSponsoredBy(String name) {
    return 'Upgraded by $name';
  }

  @override
  String get groupPlanReceipts => 'Receipt photos';

  @override
  String get accountDeletePlayNote =>
      'A Google Play subscription doesn\'t end with your account. Cancel it on Google Play first.';

  @override
  String get planPlayManage => 'Manage subscription';

  @override
  String get planPlayManageHelp => 'Change or cancel it on Google Play';

  @override
  String get planPlayFailed => 'Google Play couldn\'t complete the purchase.';

  @override
  String get planPlayPending =>
      'Your payment is still being processed. The plan starts once it goes through.';

  @override
  String get planPlayOnHold =>
      'Your last payment failed. Update your payment method on Google Play to keep this plan.';

  @override
  String get planPlayHeldElsewhere =>
      'This Google Play account already has a subscription, which may belong to another Balnana account.';

  @override
  String get planPlayUnavailable => 'Couldn\'t reach Google Play. Try again later.';

  @override
  String get errorInvalidPurchase => 'Google Play doesn\'t recognize this purchase.';

  @override
  String get errorPlayOtherAccount =>
      'This subscription belongs to another account. Sign in to that one, or cancel it on Google Play.';

  @override
  String get errorPlayUnavailable => 'Couldn\'t reach Google Play. Try again in a moment.';

  @override
  String get adminPlayPackage => 'Google Play package name';

  @override
  String get adminPlayPackageHelp =>
      'The app\'s ID on Google Play. With the service account below, it turns on Google Play subscriptions.';

  @override
  String get adminPlayServiceAccount => 'Google Play service account';

  @override
  String get adminPlayServiceAccountHelp =>
      'The JSON key of a service account that can view and manage orders and subscriptions in Play Console.';

  @override
  String get adminPlayPushAccount => 'Pub/Sub push account';

  @override
  String get adminPlayPushAccountHelp =>
      'The service account email Pub/Sub signs its deliveries with. Without one, renewals arrive only when someone opens the plan page.';

  @override
  String get adminPayPalClientId => 'PayPal client ID';

  @override
  String get adminPayPalClientIdHelp =>
      'From a REST app at developer.paypal.com. Leave empty to turn PayPal off.';

  @override
  String get adminPayPalSecret => 'PayPal secret';

  @override
  String get adminPayPalWebhookId => 'PayPal webhook ID';

  @override
  String adminPayPalWebhook(String url) {
    return 'Add a webhook to the PayPal app for payment, checkout order and billing subscription events, and enter its ID: $url';
  }

  @override
  String get adminPayPalSandbox => 'PayPal sandbox';

  @override
  String get adminPayPalSandboxHelp =>
      'Use PayPal\'s sandbox, where nothing is really paid, with a sandbox app\'s credentials.';

  @override
  String get adminPayPalRequired => 'PayPal needs the client ID, secret and webhook ID together.';

  @override
  String adminPlayWebhook(String url) {
    return 'Pub/Sub push endpoint, and its audience too: $url';
  }

  @override
  String get adminProductProvider => 'Paid through';

  @override
  String get adminProductPlayId => 'Product ID';

  @override
  String get adminProductPlayIdHelp =>
      'As written in Play Console. Google Play says when each payment ends, so there are no days to set.';

  @override
  String get adminProductPayPalId => 'Plan ID or name';

  @override
  String get adminProductPayPalIdHelp =>
      'A subscription plan\'s ID from PayPal, starting with P-. Any other name is a one-off payment of the amount below.';

  @override
  String get adminProductWithoutTrial => 'Plan ID without the trial';

  @override
  String get adminProductWithoutTrialHelp =>
      'Optional. PayPal gives a plan\'s free trial to every subscription, so accounts that have had a trial subscribe to this plan instead: the same plan with no trial, starting with P-.';

  @override
  String get adminProductRemoveBody =>
      'Payments for it stop being applied to accounts. Plans already held stay until they end.';

  @override
  String get errorRecentSignIn => 'For your security, sign out and sign in again, then try once more.';

  @override
  String get errorTooManyGroups => 'That\'s too many groups at once.';

  @override
  String get errorInvalidTimeZone => 'This device\'s time zone isn\'t recognized.';

  @override
  String get errorInvalidColor => 'That color can\'t be used.';

  @override
  String get errorPushOff => 'This server doesn\'t send notifications.';

  @override
  String get refreshFailed => 'Couldn\'t update. This may be out of date.';

  @override
  String get sharePlanTitle => 'Group upgrades';

  @override
  String get sharePlanSettingsHelp => 'Choose which groups to upgrade with your plan';

  @override
  String get sharePlanHelp => 'An upgraded group gets your plan\'s limits, for everyone in it.';

  @override
  String groupSponsorHelp(String plan) {
    return 'Everyone in the group gets the limits of your $plan plan.';
  }

  @override
  String get twoFactorTitle => 'Two-step sign-in';

  @override
  String get twoFactorTotp => 'Authenticator app';

  @override
  String get twoFactorTotpHelp =>
      'Ask for a code from an authenticator app when you sign in with your password';

  @override
  String get twoFactorConfirmBody => 'Enter your password to change how you sign in.';

  @override
  String get twoFactorTotpScan =>
      'Scan this code with your authenticator app, or type the key below into it. Then enter the six digits the app shows.';

  @override
  String get twoFactorCode => 'Code';

  @override
  String get twoFactorTurnOn => 'Turn on';

  @override
  String get twoFactorTurnOff => 'Turn off';

  @override
  String get twoFactorTotpOffBody =>
      'Signing in will no longer ask for a code from your app, and your recovery codes will stop working. Enter your password to turn it off.';

  @override
  String get twoFactorRecoveryTitle => 'Recovery codes';

  @override
  String get twoFactorRecoveryBody =>
      'Keep these somewhere safe. Each one signs you in once when you don\'t have your authenticator app. They won\'t be shown again.';

  @override
  String get twoFactorRecoveryCopied => 'Recovery codes copied';

  @override
  String get twoFactorEmail => 'Code by email';

  @override
  String twoFactorEmailHelp(String email) {
    return 'Send a code to $email when you sign in with your password';
  }

  @override
  String get signInCodeTotp => 'Enter the code from your authenticator app.';

  @override
  String get signInCodeEmail => 'Enter the code we emailed you.';

  @override
  String get signInCodeEither => 'Enter the code from your authenticator app, or have one emailed to you.';

  @override
  String get signInCodeRecoveryHelp => 'A recovery code works too.';

  @override
  String get signInCodeSend => 'Email me a code';

  @override
  String get signInCodeResend => 'Send the code again';

  @override
  String get signInCodeSent => 'A code is on its way to your email. It works for 10 minutes.';

  @override
  String get errorInvalidCode => 'That code isn\'t right, or it has expired.';

  @override
  String get adminSectionEnv => 'Environment file';

  @override
  String get adminEnvOnly => 'Read settings from .env only';

  @override
  String get adminEnvOnlyOn =>
      'On. The server reads these settings from its .env file alone and ignores what was saved here. Change them in that file and restart the server.';

  @override
  String get adminEnvOnlyOff =>
      'Off. Set BALNANA_ENV_ONLY=true in the server\'s .env file to read every setting from there and ignore what is saved here.';

  @override
  String adminEnvOnlyLocked(String key) {
    return 'Only $key in the server\'s .env file changes this';
  }

  @override
  String get adminExport => 'Export as .env';

  @override
  String get adminExportHelp => 'Download the settings saved here as lines for the server\'s .env file';

  @override
  String get adminExportBody =>
      'The file holds every saved setting, passwords and keys included. Enter the administrator password to download it.';

  @override
  String get adminExportDone => 'Settings exported';

  @override
  String get planCompare => 'Compare plans';

  @override
  String get planCompareHelp => 'Group limits follow the plan covering each group.';

  @override
  String get planCompareFeature => 'Feature';

  @override
  String get planCompareScroll => 'Swipe sideways to compare all plans.';

  @override
  String get planCurrent => 'Current plan';

  @override
  String get groupPasswordTitle => 'This group has a password';

  @override
  String get groupPasswordBody => 'Enter it to open the group. This device will remember it.';

  @override
  String get groupPasswordLockedHelp => 'Open it and enter its password.';

  @override
  String get groupPassword => 'Group password';

  @override
  String get groupUnlock => 'Open group';

  @override
  String get groupPasswordWrong => 'That password isn\'t right.';

  @override
  String get groupPasswordOnHelp => 'On. The link alone no longer opens the group.';

  @override
  String get groupPasswordOffHelp => 'Off. Ask for a password before the link opens the group.';

  @override
  String get groupPasswordSet => 'Set a password';

  @override
  String get groupPasswordChange => 'Change the password';

  @override
  String get groupPasswordNew => 'New password';

  @override
  String get groupPasswordRemove => 'Remove';

  @override
  String get groupPasswordHelp =>
      'Anyone opening the group from its link enters it once on each device, people already in the group too. Share it separately from the link.';

  @override
  String get groupPasswordMembersHelp => 'Members signed in to their accounts don\'t need it.';

  @override
  String get groupPasswordSetDone => 'Password saved';

  @override
  String get groupPasswordRemoved => 'Password removed';

  @override
  String get errorPasswordRequired => 'This group needs its password.';

  @override
  String get errorLinkClosed =>
      'Only people invited by email can join this group. Ask a member to invite you.';

  @override
  String get joinLinkClosedTitle => 'Joining by link is off';

  @override
  String get errorNoPassword => 'This group has no password any more.';

  @override
  String activityGroupPasswordSet(String who) {
    return '$who set the group password';
  }

  @override
  String activityGroupPasswordRemoved(String who) {
    return '$who removed the group password';
  }

  @override
  String get termsTitle => 'Terms of service';

  @override
  String get termsAgreement =>
      'By creating an account, you agree to the terms of service and the privacy policy.';

  @override
  String get planTermsHelp =>
      'By paying, you agree to the terms of service, including how cancellations and refunds work.';

  @override
  String get adminTermsUrl => 'Terms of service link';

  @override
  String get adminTermsUrlHelp =>
      'Your terms of service, linked where people sign up and buy a plan. When empty, the app shows no terms.';

  @override
  String get adminSectionIos => 'iOS app';

  @override
  String get adminSectionIosBody =>
      'The iOS app signs in with Apple and sells subscriptions through the App Store for the bundle ID set here.';

  @override
  String get adminAppleBundleId => 'iOS bundle ID';

  @override
  String get adminAppleBundleIdHelp =>
      'The iOS app\'s bundle ID, such as com.balnana.app. It turns on Sign in with Apple in that app and, with billing, App Store subscriptions.';

  @override
  String get adminAppleTeamId => 'Apple team ID';

  @override
  String get adminAppleTeamIdHelp =>
      'The team ID of the Apple developer account that signs the iOS app, such as A1B2C3D4E5. The app with the bundle ID above (com.balnana.app if empty) then opens this server\'s links.';

  @override
  String get adminAppStoreSandbox => 'Accept App Store sandbox purchases';

  @override
  String get adminAppStoreSandboxHelp =>
      'Also take purchases from the App Store sandbox, where TestFlight, Xcode and App Review buy without paying. Needed while Apple reviews the app.';

  @override
  String adminAppStoreWebhook(String url) {
    return 'App Store Server Notifications V2 URL, for App Store Connect: $url';
  }

  @override
  String get planAppStoreManageHelp => 'Change or cancel it in the App Store';

  @override
  String get planAppStoreFailed => 'The App Store couldn\'t complete the purchase.';

  @override
  String get planAppStorePending =>
      'The purchase is waiting for approval. The plan starts once it\'s approved.';

  @override
  String get planAppStoreUnavailable => 'Couldn\'t reach the App Store. Try again later.';

  @override
  String get planAppStoreRenewal =>
      'Payment is charged to your Apple ID when you confirm. The subscription renews automatically unless you cancel it at least 24 hours before the end of the current period. Manage or cancel it in your App Store account settings.';

  @override
  String get planRestore => 'Restore purchases';

  @override
  String get planRestoreHelp => 'Bring back a subscription bought with this Apple ID';

  @override
  String get planRestoreNone => 'No subscription to restore on this Apple ID.';

  @override
  String get errorInvalidAppStorePurchase => 'The App Store doesn\'t recognize this purchase.';

  @override
  String get errorAppStoreOtherAccount =>
      'This subscription belongs to another account. Sign in to that one, or cancel it in the App Store.';

  @override
  String get signInWithAppleFailed => 'Sign in with Apple didn\'t finish. Try again.';

  @override
  String get accountDeleteAppStoreNote =>
      'An App Store subscription doesn\'t end with your account. Cancel it in the App Store first.';

  @override
  String get adminProductAppStoreIdHelp =>
      'As written in App Store Connect, for an auto-renewable subscription. The App Store says when each payment ends, so there are no days to set.';

  @override
  String get viewOnlyLive => 'View only · Kept up to date';

  @override
  String viewOnlyAsOf(String date) {
    return 'View only · As of $date';
  }

  @override
  String get viewRefresh => 'Refresh';

  @override
  String get viewBalances => 'Balances';

  @override
  String get viewEmptyBody => 'Expenses added to the group will show up here.';

  @override
  String get viewMissingTitle => 'This link doesn\'t work';

  @override
  String get viewMissingBody =>
      'It was turned off, or the group was deleted. Ask someone in the group for a new link.';

  @override
  String get viewExpiredTitle => 'This link has expired';

  @override
  String get viewExpiredBody => 'Ask someone in the group for a new link.';

  @override
  String get viewPausedTitle => 'This link is paused';

  @override
  String get viewPausedBody =>
      'The group\'s plan doesn\'t include view-only links right now. The link works again once it does.';

  @override
  String get planLimitViewLink => 'View-only link';

  @override
  String get adminPlanViewLinkHelp =>
      'Groups on this plan can share a link that shows the group to anyone, without signing in.';

  @override
  String get errorLimitViewLink => 'This group\'s plan doesn\'t include a view-only link.';

  @override
  String get errorViewLinkExists => 'This group already has a view-only link.';

  @override
  String get errorInvalidShow => 'A view-only link has to show balances, expenses or spending.';

  @override
  String get errorInvalidExpiry => 'Choose an end date in the future.';

  @override
  String get viewLinkTitle => 'View-only link';

  @override
  String get viewLinkHelp => 'Let anyone see the group without joining it';

  @override
  String get viewLinkIntro =>
      'Anyone with this link can see the group, without an account and without joining. They can\'t change anything. A group has one link at a time.';

  @override
  String get viewLinkCopied => 'Link copied. Anyone with it can see this group.';

  @override
  String get viewLinkNeedsPlan => 'Needs an upgraded plan';

  @override
  String get viewLinkNeedsPlanHelp => 'This group\'s plan doesn\'t include a view-only link.';

  @override
  String get viewLinkKind => 'Updates';

  @override
  String get viewLinkLive => 'Kept up to date';

  @override
  String get viewLinkLiveHelp => 'Shows the group as it is whenever someone opens it.';

  @override
  String get viewLinkSnapshot => 'Snapshot';

  @override
  String get viewLinkSnapshotHelp => 'Shows the group as it is now, and never changes.';

  @override
  String viewLinkSnapshotOf(String date) {
    return 'Snapshot of $date';
  }

  @override
  String get viewLinkSnapshotMade =>
      'Later changes don\'t show. To show them, turn this link off and create a new one.';

  @override
  String get viewLinkShows => 'What it shows';

  @override
  String get viewLinkShowNotes => 'Expense notes';

  @override
  String get viewLinkShowPlaces => 'Expense places';

  @override
  String get viewLinkShowReceipts => 'Receipt photos';

  @override
  String get viewLinkReceiptsLiveOnly => 'Only links kept up to date can show receipt photos.';

  @override
  String get viewLinkSnapshotKeepsShown =>
      'A snapshot keeps this only while it\'s on. Once turned off, it can\'t be turned back on.';

  @override
  String get viewLinkExpiry => 'Works until';

  @override
  String get viewLinkNoExpiry => 'Keeps working until turned off';

  @override
  String viewLinkExpiresOn(String date) {
    return 'The end of $date';
  }

  @override
  String get viewLinkClearExpiry => 'Remove end date';

  @override
  String get viewLinkCreate => 'Create link';

  @override
  String get viewLinkPausedHelp =>
      'Nobody can open it until the group\'s plan includes view-only links again.';

  @override
  String viewLinkQrLabel(String group) {
    return 'QR code of the view-only link to $group';
  }

  @override
  String viewLinkLastOpened(String date) {
    return 'Last opened $date';
  }

  @override
  String get viewLinkNeverOpened => 'Not opened yet';

  @override
  String get viewLinkTurnOff => 'Turn off link';

  @override
  String get viewLinkTurnOffHelp => 'It stops working. A new link would have a different address.';

  @override
  String get viewLinkTurnOffTitle => 'Turn off the view-only link?';

  @override
  String get viewLinkTurnOffBody => 'People who have it will no longer see the group. This can\'t be undone.';

  @override
  String activityViewLinkCreated(String who) {
    return '$who created a view-only link';
  }

  @override
  String activityViewLinkChanged(String who) {
    return '$who changed the view-only link';
  }

  @override
  String activityViewLinkRevoked(String who) {
    return '$who turned off the view-only link';
  }

  @override
  String get planView => 'View plans';

  @override
  String get planHeroTitle => 'Do more with a plan';

  @override
  String get planHeroShare => 'One person upgrades, the whole group benefits';

  @override
  String planHeroShareCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Upgrade up to $count groups for everyone in them',
      one: 'Upgrade 1 group for everyone in it',
    );
    return '$_temp0';
  }

  @override
  String get planHeroShareUnlimited => 'Upgrade as many groups as you like for everyone in them';

  @override
  String planBenefits(String plan) {
    return 'What $plan adds';
  }

  @override
  String planUpgradeTo(String plan) {
    return 'Upgrade to $plan';
  }

  @override
  String planBuy(String plan) {
    return 'Buy $plan';
  }

  @override
  String planPeriodMonths(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months months',
      one: '1 month',
    );
    return '$_temp0';
  }

  @override
  String planPeriodYears(int years) {
    String _temp0 = intl.Intl.pluralLogic(years, locale: localeName, other: '$years years', one: '1 year');
    return '$_temp0';
  }

  @override
  String get planAutoRenews => 'Subscription, renews automatically';

  @override
  String get planOnceNote => 'One-time payment, doesn’t renew';

  @override
  String get planPriceAtPayPal => 'PayPal shows the price';

  @override
  String get planCancelAnytime => 'Cancel anytime.';

  @override
  String get planFreeForever => 'Splitting and settling up are always free.';

  @override
  String get planSupports => 'Paid plans keep this server running.';

  @override
  String get planKofiBuy => 'Buy on Ko-fi';

  @override
  String planUsageNow(String plan) {
    return 'Your usage ($plan)';
  }

  @override
  String get planPriceAtKofi => 'Ko-fi shows the price';

  @override
  String get adminProductDisplayPrice => 'Displayed price';

  @override
  String get adminProductDisplayPriceHelp =>
      'Shown on the Plan page, for example US\$5. It doesn’t change what is charged or how payments are matched. Left empty, the amount above is shown.';

  @override
  String adminProductShownPrice(String price) {
    return 'Shown as $price';
  }
}
