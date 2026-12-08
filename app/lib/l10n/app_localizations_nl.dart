// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get appTitle => 'Balnana';

  @override
  String get commonCancel => 'Annuleren';

  @override
  String get commonRetry => 'Opnieuw proberen';

  @override
  String get offlineBar =>
      'Offline. Je ziet wat dit apparaat heeft opgeslagen; nieuwe uitgaven en betalingen worden geüpload zodra je weer verbinding hebt.';

  @override
  String get getAppBar => 'Download de Android-app voor snellere toegang en een widget op je startscherm.';

  @override
  String get getAppAction => 'Downloaden';

  @override
  String get getAppDismiss => 'Sluiten';

  @override
  String offlinePending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items wachten op uploaden.',
      one: '1 item wacht op uploaden.',
    );
    return '$_temp0';
  }

  @override
  String get pendingSaved => 'Opgeslagen op dit apparaat. Wordt geüpload zodra je weer online bent.';

  @override
  String get pendingWaiting => 'Wacht op uploaden';

  @override
  String pendingRefused(String error) {
    return 'Niet geüpload: $error';
  }

  @override
  String get pendingDiscard => 'Weggooien';

  @override
  String get offlineNoReceipt =>
      'Een bonfoto kan offline niet worden opgeslagen. Verwijder de foto om de uitgave nu op te slaan, of probeer het opnieuw als je weer online bent.';

  @override
  String get commonSave => 'Opslaan';

  @override
  String get commonClear => 'Wissen';

  @override
  String get iconChoose => 'Kies een pictogram';

  @override
  String get iconNone => 'Geen pictogram';

  @override
  String get iconSearchHint => 'Zoek of typ een emoji';

  @override
  String get iconUseTyped => 'Deze emoji gebruiken';

  @override
  String get iconNoMatch => 'Geen pictogrammen gevonden. Typ een emoji om die te gebruiken.';

  @override
  String get iconSectionTravel => 'Reizen en plekken';

  @override
  String get iconSectionFood => 'Eten en drinken';

  @override
  String get iconSectionActivities => 'Activiteiten';

  @override
  String get iconSectionHome => 'Thuis en rekeningen';

  @override
  String get iconSectionPeople => 'Mensen';

  @override
  String get iconSectionNature => 'Dieren en natuur';

  @override
  String get iconSectionObjects => 'Geld en spullen';

  @override
  String get iconSectionSymbols => 'Symbolen';

  @override
  String get commonRemove => 'Verwijderen';

  @override
  String get commonUndo => 'Ongedaan maken';

  @override
  String get someone => 'Iemand';

  @override
  String get errorTooLarge => 'Dit bestand is te groot om naar de server te sturen.';

  @override
  String get errorBusy => 'De server is bezig. Probeer het zo nog eens.';

  @override
  String get errorTimeout => 'Verzenden duurde te lang. Controleer je verbinding en probeer het opnieuw.';

  @override
  String get errorBadOrigin =>
      'De server accepteert geen aanmeldingen vanaf dit adres. De beheerder moet de openbare URL controleren.';

  @override
  String get errorInvalidCategory => 'Deze categorie is inmiddels verwijderd. Kies een andere.';

  @override
  String get errorBuiltinCategory => 'Standaardcategorieën kun je alleen verbergen.';

  @override
  String get errorUnknownMember =>
      'Een van de mensen op deze uitgave is geen lid meer van de groep. Laad de pagina opnieuw en probeer het nog eens.';

  @override
  String get errorNoPayers => 'Kies wie heeft betaald.';

  @override
  String get errorPayerTotal => 'De bedragen die iedereen heeft betaald moeten samen het totaal vormen.';

  @override
  String get errorPayerTooSmall =>
      'Iemands deel van de betaling komt in de groepsvaluta uit op nul. Controleer de bedragen.';

  @override
  String get errorInvalidNote => 'De notitie is te lang of bevat tekens die niet kunnen worden opgeslagen.';

  @override
  String get errorInvalidDate => 'Deze datum valt buiten het toegestane bereik.';

  @override
  String get errorGeneric => 'Er ging iets mis. Probeer het opnieuw.';

  @override
  String get errorNetwork => 'Kan de server niet bereiken. Controleer je verbinding.';

  @override
  String get errorNotFound => 'Dit bestaat niet meer.';

  @override
  String get errorRequired => 'Verplicht';

  @override
  String get errorInvalidName => 'Vul een naam in van maximaal 100 tekens.';

  @override
  String get errorDuplicateName => 'Iemand in deze groep heeft die naam al.';

  @override
  String get errorTooManyMembers => 'Deze groep kan niet meer mensen bevatten.';

  @override
  String get errorTooManyCategories => 'Deze groep kan niet meer categorieën bevatten.';

  @override
  String get errorDuplicateCategory => 'Deze groep heeft al een categorie met die naam.';

  @override
  String get errorInvalidCurrency => 'Vul een valutacode van drie letters in, zoals USD.';

  @override
  String get errorInvalidTitle => 'Vul een titel in van maximaal 200 tekens.';

  @override
  String get errorInvalidLocation => 'Vul een plaatsnaam van één regel in, maximaal 200 tekens.';

  @override
  String get errorInvalidSymbol => 'Vul een symbool in van maximaal 8 tekens.';

  @override
  String get errorInvalidEmoji => 'Kies één emoji als pictogram.';

  @override
  String get errorMemberHasBalance => 'Verreken eerst het saldo van deze persoon voordat je die verwijdert.';

  @override
  String get errorVersionConflict =>
      'Iemand anders heeft deze uitgave gewijzigd terwijl jij die bewerkte. Laad de pagina opnieuw om de wijzigingen te zien.';

  @override
  String get errorSignInRequired => 'Meld je aan om dit te doen.';

  @override
  String get errorRateLimited => 'Je hebt te veel verzoeken gedaan. Wacht een minuut en probeer het opnieuw.';

  @override
  String get errorNotAMember => 'Je zit nog niet in deze groep.';

  @override
  String get errorNotAllowed => 'Je mag dit niet doen.';

  @override
  String get errorLinkGroupsOff => 'Op deze server kun je groepen niet alleen via een link openen.';

  @override
  String get errorMemberClaimed => 'Iemand is al als deze persoon lid geworden.';

  @override
  String get errorMemberLeft => 'Iemand in deze groep heeft de groep verlaten.';

  @override
  String get errorInvalidEmail => 'Vul een e-mailadres in.';

  @override
  String get errorInvalidPassword => 'Gebruik 8 tot 200 tekens.';

  @override
  String get errorEmailTaken => 'Er bestaat al een account met dit e-mailadres. Meld je aan.';

  @override
  String get errorSignupClosed => 'Op deze server kun je geen nieuwe accounts maken.';

  @override
  String get errorInvalidCredentials => 'Dit e-mailadres en wachtwoord komen niet overeen.';

  @override
  String get errorWrongPassword => 'Je huidige wachtwoord klopt niet.';

  @override
  String get errorAccountsOff => 'Deze server gebruikt geen accounts.';

  @override
  String get errorInvalidAmount => 'Vul een bedrag groter dan nul in.';

  @override
  String get errorTooManyDecimals => 'Deze valuta staat niet zoveel decimalen toe.';

  @override
  String get errorAmountTooLarge => 'Dat bedrag is te hoog.';

  @override
  String get errorNoShares => 'Kies minstens één persoon om de kosten mee te delen.';

  @override
  String get errorInvalidShare => 'Elk aandeel moet een getal zijn.';

  @override
  String get errorExactTotal => 'De bedragen moeten samen het totaal vormen.';

  @override
  String get errorPayersTotal => 'Wat iedereen heeft betaald moet samen het totaal vormen.';

  @override
  String get categoryFood => 'Eten en drinken';

  @override
  String get categoryGroceries => 'Boodschappen';

  @override
  String get categoryTransport => 'Vervoer';

  @override
  String get categoryTravel => 'Reizen';

  @override
  String get categoryLodging => 'Overnachting';

  @override
  String get categoryRent => 'Huur';

  @override
  String get categoryUtilities => 'Nutsvoorzieningen';

  @override
  String get categoryEntertainment => 'Vrije tijd';

  @override
  String get categoryShopping => 'Winkelen';

  @override
  String get categoryHealth => 'Gezondheid';

  @override
  String get categoryGifts => 'Cadeaus';

  @override
  String get categoryTransfer => 'Overboeking';

  @override
  String get categoryOther => 'Overig';

  @override
  String get groupNew => 'Nieuwe groep';

  @override
  String get groupSwitch => 'Van groep wisselen';

  @override
  String get groupReorder => 'Slepen om te verplaatsen';

  @override
  String get groupCreate => 'Groep maken';

  @override
  String groupMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count personen',
      one: '1 persoon',
    );
    return '$_temp0';
  }

  @override
  String pillOwed(String amount) {
    return 'Je krijgt nog $amount';
  }

  @override
  String pillOwe(String amount) {
    return 'Je moet nog $amount betalen';
  }

  @override
  String get pillSettled => 'Alles verrekend';

  @override
  String get groupMissingTitle => 'Groep niet gevonden';

  @override
  String get groupMissingBody =>
      'Deze groep is verwijderd of de link is opnieuw ingesteld. Vraag iemand uit de groep om de nieuwe link.';

  @override
  String get groupLockedTitle => 'Deze groep is vergrendeld';

  @override
  String get groupLockedBody => 'Open de groep om je aan te melden of het wachtwoord in te voeren.';

  @override
  String get groupForget => 'Van dit apparaat verwijderen';

  @override
  String get groupLinkOtherServer =>
      'Deze link hoort bij een andere server. Maak verbinding met die server om de groep te openen.';

  @override
  String get openLinkTitle => 'Groepslink openen';

  @override
  String get openLinkBody => 'Plak een link die iemand met je heeft gedeeld om lid te worden van de groep.';

  @override
  String get openLinkLabel => 'Groepslink';

  @override
  String get openLinkAction => 'Openen';

  @override
  String get openLinkInvalid => 'Dit lijkt geen Balnana-groepslink te zijn.';

  @override
  String get groupName => 'Groepsnaam';

  @override
  String get groupNameHint => 'Reis naar Lissabon';

  @override
  String get groupCurrency => 'Valuta';

  @override
  String get groupCurrencyHelp =>
      'Alle uitgaven in deze groep gebruiken deze valuta. Je kunt die later niet meer wijzigen.';

  @override
  String groupCurrencyHelpNamed(String name) {
    return '$name. Alle uitgaven in deze groep gebruiken deze valuta. Je kunt die later niet meer wijzigen.';
  }

  @override
  String get currencyChoose => 'Kies een valuta';

  @override
  String get currencySearchHint => 'Zoek op code of naam';

  @override
  String get currencySuggested => 'Voorgesteld';

  @override
  String get currencyAll => 'Alle valuta';

  @override
  String currencyUseTyped(String code) {
    return '$code gebruiken';
  }

  @override
  String get currencyNoMatch => 'Geen valuta gevonden. Typ de drieletterige code om die te gebruiken.';

  @override
  String get groupSymbol => 'Symbool';

  @override
  String get groupSymbolChoose => 'Kies een symbool';

  @override
  String groupSymbolExample(String example) {
    return 'Bedragen zien eruit als $example';
  }

  @override
  String get groupColor => 'Kleur';

  @override
  String colorSwatch(int number, int count) {
    return 'Kleur $number van $count';
  }

  @override
  String get groupPeople => 'Mensen';

  @override
  String get groupYourName => 'Je naam';

  @override
  String groupPersonName(int number) {
    return 'Persoon $number';
  }

  @override
  String get groupAddPerson => 'Persoon toevoegen';

  @override
  String get groupPeopleHelp => 'Je kunt later meer mensen toevoegen, of ze kunnen lid worden via de link.';

  @override
  String get identityTitle => 'Wie ben jij?';

  @override
  String get identityBody =>
      'Kies je naam, zodat Balnana kan laten zien wat je nog moet betalen. Alleen dit apparaat onthoudt je keuze.';

  @override
  String get identityNew => 'Ik ben nieuw';

  @override
  String get identityNewTitle => 'Lid worden van deze groep';

  @override
  String get identityJoin => 'Lid worden';

  @override
  String get identityChange => 'Wie ben jij';

  @override
  String get identityNone => 'Nog niet gekozen';

  @override
  String get memberName => 'Naam';

  @override
  String memberYou(String name) {
    return '$name (jij)';
  }

  @override
  String get memberAdd => 'Persoon toevoegen';

  @override
  String get memberAddTitle => 'Iemand toevoegen';

  @override
  String get memberRename => 'Naam wijzigen';

  @override
  String get paymentDetailCopy => 'Kopiëren';

  @override
  String get errorNothingOwed => 'Diegene is je nu niets schuldig.';

  @override
  String get memberRenameTitle => 'Naam wijzigen';

  @override
  String memberRemoveTitle(String name) {
    return '$name verwijderen?';
  }

  @override
  String get memberRemoveBody => 'De uitgaven en het saldo van deze persoon blijven in de groep staan.';

  @override
  String get groupLinkCopied => 'Link gekopieerd. Iedereen met de link kan deze groep openen.';

  @override
  String get groupShare => 'Link delen';

  @override
  String groupShareMessage(String group) {
    return 'Doe mee met $group op Balnana en verdeel samen de uitgaven.';
  }

  @override
  String get groupSettings => 'Groepsinstellingen';

  @override
  String get groupEdit => 'Groep bewerken';

  @override
  String get groupSharing => 'Delen';

  @override
  String get groupCopyLink => 'Link kopiëren';

  @override
  String get groupShareLink => 'Groepslink delen';

  @override
  String groupQrLabel(String group) {
    return 'QR-code voor de link naar $group';
  }

  @override
  String get groupCopyLinkHelp => 'Iedereen met de link kan deze groep bekijken en bewerken.';

  @override
  String get groupCopyLinkHelpAccounts => 'Mensen met de link kunnen na aanmelding vragen om lid te worden.';

  @override
  String get groupLinkClosedHelp => 'Lid worden via de link staat uit. Nodig mensen uit via e-mail.';

  @override
  String get linkAccessTitle => 'Toegankelijk voor iedereen met de link';

  @override
  String get linkAccessHelp => 'Laat mensen zonder account de groep bekijken en bewerken.';

  @override
  String get linkClosedTitle => 'Lid worden via link blokkeren';

  @override
  String get linkClosedHelp => 'Alleen huidige leden en mensen die per e-mail zijn uitgenodigd kunnen erin';

  @override
  String get groupFeatures => 'Functies';

  @override
  String get groupFeaturesHelp =>
      'Uitgeschakeld kun je het niet meer aan uitgaven toevoegen. Wat er al is, blijft.';

  @override
  String get groupFeatureForeign => 'Andere valuta';

  @override
  String get groupFeatureForeignHelp => 'Uitgaven betaald in een andere valuta dan die van de groep';

  @override
  String get groupFeatureRecurring => 'Terugkerende uitgaven';

  @override
  String get groupFeatureRecurringHelp => 'Volgens een schema toegevoegd. Uitgeschakeld wachten de schema\'s';

  @override
  String get groupFeaturePlaces => 'Locaties';

  @override
  String get groupFeaturePlacesHelp => 'Waar een uitgave plaatsvond';

  @override
  String get groupFeatureReceipts => 'Bonnen';

  @override
  String get groupFeatureReceiptsHelp => 'Een foto van de bon';

  @override
  String get errorFeatureOff =>
      'Deze groep heeft dat uitgeschakeld. Je kunt het weer inschakelen in de groepsinstellingen.';

  @override
  String get resetLinkTitle => 'Link opnieuw instellen';

  @override
  String get resetLinkHelp => 'Maak een nieuwe link; de oude werkt dan niet meer.';

  @override
  String get resetLinkBody =>
      'De huidige link werkt voor niemand meer. Deel de nieuwe link met iedereen die toegang moet houden.';

  @override
  String get resetLinkAction => 'Opnieuw instellen';

  @override
  String get resetLinkDone => 'Link opnieuw ingesteld. Deel de nieuwe link.';

  @override
  String get groupThisDevice => 'Dit apparaat';

  @override
  String get groupData => 'Gegevens';

  @override
  String get categoriesTitle => 'Categorieën';

  @override
  String get categoriesHelp => 'Voeg eigen categorieën toe of verberg categorieën die je niet gebruikt.';

  @override
  String get categoriesOwn => 'Van deze groep';

  @override
  String get categoriesOwnEmpty => 'Deze groep heeft nog geen eigen categorieën.';

  @override
  String get categoriesBuiltIn => 'Standaard';

  @override
  String get categoriesBuiltInHelp =>
      'Verborgen categorieën worden niet aangeboden bij nieuwe uitgaven. Bestaande uitgaven houden hun categorie.';

  @override
  String get categoryAdd => 'Categorie toevoegen';

  @override
  String get categoryEdit => 'Categorie bewerken';

  @override
  String get categoryName => 'Naam';

  @override
  String get categoryDelete => 'Categorie verwijderen';

  @override
  String categoryDeleteTitle(String name) {
    return '$name verwijderen?';
  }

  @override
  String get categoryDeleteBody => 'Uitgaven in deze categorie hebben dan geen categorie meer.';

  @override
  String get categoryDeleteAction => 'Verwijderen';

  @override
  String get exportCsv => 'Exporteren als CSV';

  @override
  String get exportCsvHelp => 'Alle uitgaven en betalingen, voor een spreadsheet';

  @override
  String get exportCsvDone => 'Geëxporteerd';

  @override
  String get forgetTitle => 'Van dit apparaat verwijderen';

  @override
  String get forgetHelp => 'De groep blijft voor alle anderen op de server staan.';

  @override
  String get forgetBody => 'Je kunt de groep later weer openen met de link.';

  @override
  String get groupYou => 'Jij';

  @override
  String get leaveTitle => 'Groep verlaten';

  @override
  String get leaveHelp => 'Je uitgaven blijven staan; je kunt weer lid worden via de link.';

  @override
  String get leaveBody => 'De groep verdwijnt uit je lijst. Je uitgaven en saldo blijven in de groep staan.';

  @override
  String get leaveAction => 'Verlaten';

  @override
  String get tabExpenses => 'Uitgaven';

  @override
  String get heroWhoTitle => 'Wie ben jij in deze groep?';

  @override
  String get heroWhoBody => 'Kies je naam om te zien wat je moet betalen en wat je terugkrijgt.';

  @override
  String get heroWhoAction => 'Kiezen';

  @override
  String get heroJoinTitle => 'Je bekijkt deze groep';

  @override
  String get heroJoinBody => 'Word lid om uitgaven toe te voegen en te zien wat je nog moet betalen.';

  @override
  String get joinAction => 'Lid worden';

  @override
  String get heroOwed => 'Je krijgt nog';

  @override
  String get heroOwe => 'Je moet nog betalen';

  @override
  String get heroSettled => 'Je saldo is verrekend';

  @override
  String heroYouAre(String name) {
    return 'Jij bent $name';
  }

  @override
  String get expenseAdd => 'Uitgave toevoegen';

  @override
  String shortcutAddExpense(String group) {
    return 'Uitgave in $group';
  }

  @override
  String get widgetPickGroup => 'Welke groep tonen?';

  @override
  String get widgetNoGroups => 'Open eerst Balnana en voeg een groep toe.';

  @override
  String get expensesEmptyTitle => 'Nog geen uitgaven';

  @override
  String get expensesEmptyBody => 'Voeg de eerste uitgave toe. Balnana berekent wie aan wie moet betalen.';

  @override
  String get expensesSearchHint => 'Zoek in titels, notities en plaatsen';

  @override
  String get searchClear => 'Zoekopdracht wissen';

  @override
  String get expensesNoMatchTitle => 'Niets gevonden';

  @override
  String get expensesNoMatchBody => 'Probeer andere woorden of minder filters.';

  @override
  String get filterAnyone => 'Iedereen';

  @override
  String get filterAnyCategory => 'Elke categorie';

  @override
  String get filterClear => 'Filters wissen';

  @override
  String get periodAll => 'Altijd';

  @override
  String get periodThisMonth => 'Deze maand';

  @override
  String get periodLastMonth => 'Vorige maand';

  @override
  String get periodThisYear => 'Dit jaar';

  @override
  String get periodPickDays => 'Datums kiezen…';

  @override
  String get statsTitle => 'Uitgaven';

  @override
  String get statsTotal => 'Totaal uitgegeven';

  @override
  String statsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count uitgaven',
      one: '1 uitgave',
    );
    return '$_temp0';
  }

  @override
  String get statsByCategory => 'Per categorie';

  @override
  String get statsByMember => 'Betaald en aandeel per persoon';

  @override
  String get statsPaid => 'Betaald';

  @override
  String get statsShare => 'Aandeel';

  @override
  String get statsByMonth => 'Per maand';

  @override
  String get statsNoCategory => 'Geen categorie';

  @override
  String get statsEmptyTitle => 'Geen uitgaven';

  @override
  String get statsEmptyBody => 'Er zijn geen uitgaven in deze periode.';

  @override
  String get dateToday => 'Vandaag';

  @override
  String get dateYesterday => 'Gisteren';

  @override
  String expensePaidBy(String name, String amount) {
    return '$name heeft $amount betaald';
  }

  @override
  String expensePaidByMany(int count, String amount) {
    return '$count mensen hebben $amount betaald';
  }

  @override
  String expensePaidByName(String name) {
    return '$name heeft betaald';
  }

  @override
  String expensePaidByManyNames(int count) {
    return '$count mensen hebben betaald';
  }

  @override
  String expenseReceivedBy(String name, String amount) {
    return '$name heeft $amount ontvangen';
  }

  @override
  String expenseReceivedByName(String name) {
    return '$name heeft ontvangen';
  }

  @override
  String expenseReceivedByManyNames(int count) {
    return '$count mensen hebben ontvangen';
  }

  @override
  String expenseReceivedByMany(int count, String amount) {
    return '$count mensen hebben $amount ontvangen';
  }

  @override
  String get transactionRefund => 'Terugbetaling';

  @override
  String get transactionIncome => 'Inkomsten';

  @override
  String expenseDeleted(String title) {
    return '‘$title’ verwijderd';
  }

  @override
  String get expenseNew => 'Nieuwe uitgave';

  @override
  String get expenseEdit => 'Uitgave bewerken';

  @override
  String get expenseDelete => 'Verwijderen';

  @override
  String get expenseAmount => 'Bedrag';

  @override
  String get expenseTitle => 'Waar was het voor?';

  @override
  String get expenseTitleHint => 'Diner, kaartjes, taxi…';

  @override
  String get expenseAmountFromPayers => 'Totaal van wat iedereen heeft betaald';

  @override
  String expensePaidIn(String currency) {
    return 'Betaald in $currency';
  }

  @override
  String expenseRate(String from, String to) {
    return '1 $from in $to';
  }

  @override
  String expenseInGroupCurrency(String currency) {
    return 'Totaal in $currency';
  }

  @override
  String expenseForeignHelp(String currency) {
    return 'Saldi blijven in $currency. Vul de wisselkoers in of het omgerekende bedrag, bijvoorbeeld van je kaartafschrift.';
  }

  @override
  String expenseRateFrom(String source, String date) {
    return 'Koers van $source, $date.';
  }

  @override
  String get expenseNote => 'Notitie';

  @override
  String get expenseNoteHint => 'Optioneel';

  @override
  String get expenseLocation => 'Locatie';

  @override
  String get expenseLocationHint => 'Waar was het? (optioneel)';

  @override
  String get locationPickOnMap => 'Kiezen op de kaart';

  @override
  String get locationUseCurrent => 'Huidige locatie gebruiken';

  @override
  String get locationFinding => 'Je locatie zoeken…';

  @override
  String get locationChange => 'Wijzigen op de kaart';

  @override
  String get locationRemovePin => 'Markering verwijderen';

  @override
  String get locationOpenInMaps => 'Openen in kaarten';

  @override
  String get locationPickTitle => 'Locatie kiezen';

  @override
  String get locationPickHint => 'Tik op de kaart om een markering te plaatsen';

  @override
  String get locationPickDone => 'Klaar';

  @override
  String get locationShowMap => 'Kaart tonen';

  @override
  String get mapCredits => 'Kaartbronnen';

  @override
  String get locationDenied =>
      'Balnana heeft geen toestemming om je locatie te gebruiken. Je kunt dit toestaan via de instellingen van je apparaat of browser.';

  @override
  String get locationOff => 'Locatie is uitgeschakeld op dit apparaat.';

  @override
  String get locationUnavailable =>
      'Je locatie is niet gevonden. Probeer het opnieuw of plaats een markering op de kaart.';

  @override
  String get expenseReceipt => 'Bon';

  @override
  String get expenseHasReceipt => 'Heeft een foto van de bon';

  @override
  String get expenseHasLocation => 'Heeft een locatie';

  @override
  String get receiptTakePhoto => 'Foto maken';

  @override
  String get receiptChoose => 'Afbeelding kiezen';

  @override
  String get receiptRemove => 'Verwijderen';

  @override
  String get receiptView => 'Foto van de bon';

  @override
  String receiptNotSaved(String reason) {
    return 'De uitgave is opgeslagen, maar de foto van de bon niet. $reason';
  }

  @override
  String get expensePaidByLabel => 'Betaald door';

  @override
  String get expenseReceivedForLabel => 'Ontvangen voor';

  @override
  String get expenseReceivedByLabel => 'Ontvangen door';

  @override
  String get expenseMultiplePayers => 'Meerdere mensen';

  @override
  String get expenseSplit => 'Verdeling';

  @override
  String get splitEqual => 'Gelijk verdelen';

  @override
  String get splitExact => 'Bedragen';

  @override
  String get splitShares => 'Aandelen';

  @override
  String splitLeft(String amount) {
    return 'Nog $amount te verdelen';
  }

  @override
  String splitOver(String amount) {
    return '$amount te veel verdeeld';
  }

  @override
  String get conflictTitle => 'Elders gewijzigd';

  @override
  String get conflictReload => 'Opnieuw laden';

  @override
  String get expenseChangedElsewhere =>
      'Iemand anders heeft deze uitgave gewijzigd. Laad opnieuw om hun versie te zien; je wijzigingen hier gaan verloren.';

  @override
  String get expenseNewerTitle => 'Gemaakt met een nieuwere versie';

  @override
  String get expenseNewerBody => 'Werk Balnana bij om dit item te wijzigen.';

  @override
  String get suggestedPayments => 'Voorgestelde betalingen';

  @override
  String transferYouPay(String name) {
    return 'Jij betaalt $name';
  }

  @override
  String transferPaysYou(String name) {
    return '$name betaalt jou';
  }

  @override
  String transferPays(String from, String to) {
    return '$from betaalt $to';
  }

  @override
  String get recordPayment => 'Vastleggen';

  @override
  String get remindAction => 'Herinneren';

  @override
  String remindTitle(String name) {
    return '$name herinneren';
  }

  @override
  String get remindNotify => 'Melding sturen';

  @override
  String get remindNeedsPlan => 'Niet inbegrepen in het abonnement van deze groep';

  @override
  String get remindShare => 'Bericht delen';

  @override
  String remindSent(String name) {
    return 'Herinnering gestuurd naar $name';
  }

  @override
  String remindNoDevices(String name) {
    return '$name krijgt geen meldingen';
  }

  @override
  String get remindCopied => 'Herinnering gekopieerd';

  @override
  String reminderMessage(String payee, String amount, String group) {
    return 'Herinnering: je bent $payee $amount schuldig in $group.';
  }

  @override
  String activityGroupCreated(String who, String group) {
    return '$who heeft $group gemaakt';
  }

  @override
  String activityGroupUpdated(String who) {
    return '$who heeft de groepsgegevens gewijzigd';
  }

  @override
  String activityLinkReset(String who) {
    return '$who heeft de groepslink opnieuw ingesteld';
  }

  @override
  String activityLinkClosed(String who) {
    return '$who heeft lid worden via de link uitgezet';
  }

  @override
  String activityLinkOpened(String who) {
    return '$who heeft lid worden via de link aangezet';
  }

  @override
  String activityMemberAdded(String who, String name) {
    return '$who heeft $name toegevoegd';
  }

  @override
  String activityMemberRenamed(String who, String oldName, String name) {
    return '$who heeft $oldName hernoemd naar $name';
  }

  @override
  String activityMemberRemoved(String who, String name) {
    return '$who heeft $name verwijderd';
  }

  @override
  String activityCategoryAdded(String who, String name) {
    return '$who heeft de categorie $name toegevoegd';
  }

  @override
  String activityCategoryUpdated(String who) {
    return '$who heeft de categorieën gewijzigd';
  }

  @override
  String activityCategoryDeleted(String who, String name) {
    return '$who heeft de categorie $name verwijderd';
  }

  @override
  String activityMemberJoined(String name) {
    return '$name is lid geworden';
  }

  @override
  String activityExpenseAdded(String who, String title, String amount) {
    return '$who heeft ‘$title’ toegevoegd ($amount)';
  }

  @override
  String activityExpenseUpdated(String who, String title, String amount) {
    return '$who heeft ‘$title’ bewerkt ($amount)';
  }

  @override
  String activityExpenseDeleted(String who, String title) {
    return '$who heeft ‘$title’ verwijderd';
  }

  @override
  String activityExpenseRestored(String who, String title) {
    return '$who heeft ‘$title’ hersteld';
  }

  @override
  String activityPaymentAdded(String who, String from, String to, String amount) {
    return '$who heeft vastgelegd dat $from $amount aan $to heeft betaald';
  }

  @override
  String activityPaymentDeleted(String who, String amount) {
    return '$who heeft een betaling van $amount verwijderd';
  }

  @override
  String activityPaymentRestored(String who, String amount) {
    return '$who heeft een betaling van $amount hersteld';
  }

  @override
  String activityGroupImported(String who, int count, String source) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count items', one: '1 item');
    return '$who heeft $_temp0 geïmporteerd uit $source';
  }

  @override
  String activityReceiptAdded(String who, String title) {
    return '$who heeft een foto van de bon toegevoegd aan ‘$title’';
  }

  @override
  String activityReceiptRemoved(String who, String title) {
    return '$who heeft de foto van de bon verwijderd van ‘$title’';
  }

  @override
  String activityOther(String who) {
    return '$who heeft iets gewijzigd';
  }

  @override
  String get navGroups => 'Groepen';

  @override
  String get navActivity => 'Activiteit';

  @override
  String get navSettings => 'Instellingen';

  @override
  String get groupsEmptyTitle => 'Nog geen groepen';

  @override
  String get groupsEmptyBody => 'Groepen die je maakt of opent via een link, verschijnen hier.';

  @override
  String get groupsNoServerTitle => 'Verbind met een server';

  @override
  String get groupsNoServerBody =>
      'Balnana bewaart je groepen op een server die je kiest, bijvoorbeeld een server die je zelf beheert.';

  @override
  String get groupsNoServerAction => 'Server kiezen';

  @override
  String get groupsUnreachableTitle => 'Kan de server niet bereiken';

  @override
  String get groupsUnreachableBody => 'Controleer je verbinding of het serveradres in Instellingen.';

  @override
  String activityPartial(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count groepen konden niet worden geladen, dus de wijzigingen ontbreken.',
      one: 'Eén groep kon niet worden geladen, dus de wijzigingen ontbreken.',
    );
    return '$_temp0';
  }

  @override
  String get activityEmptyTitle => 'Nog niets te zien';

  @override
  String get activityEmptyBody => 'Nieuwe uitgaven en betalingen in je groepen verschijnen hier.';

  @override
  String get notFoundTitle => 'Pagina niet gevonden';

  @override
  String get notFoundBody => 'Dit adres leidt nergens naartoe in Balnana.';

  @override
  String get notFoundAction => 'Naar groepen';

  @override
  String get settingsAppearance => 'Weergave';

  @override
  String get settingsAccount => 'Account';

  @override
  String get accountRename => 'Naam wijzigen';

  @override
  String get passwordChange => 'Wachtwoord wijzigen';

  @override
  String get passwordChanged => 'Wachtwoord gewijzigd. Je bent afgemeld op andere apparaten.';

  @override
  String get passwordSet => 'Wachtwoord instellen';

  @override
  String get passwordSetHelp => 'Meld je aan met je e-mailadres of gebruikersnaam en een wachtwoord.';

  @override
  String get passwordSetDone => 'Wachtwoord ingesteld. Je bent afgemeld op andere apparaten.';

  @override
  String get passwordCurrent => 'Huidig wachtwoord';

  @override
  String get passwordNew => 'Nieuw wachtwoord';

  @override
  String get signOut => 'Afmelden';

  @override
  String get accountOAuthLinked => 'Je meldt je hiermee aan bij dit account. Tik om te verwijderen.';

  @override
  String get accountOAuthAdd => 'Toevoegen als aanmeldmethode';

  @override
  String accountOAuthAddTitle(String name) {
    return '$name toevoegen';
  }

  @override
  String accountOAuthAdded(String name) {
    return 'Je kunt je nu aanmelden met $name.';
  }

  @override
  String accountOAuthRemoveTitle(String name) {
    return '$name verwijderen?';
  }

  @override
  String accountOAuthRemoveBody(String name) {
    return 'Je kunt je dan niet meer aanmelden met $name, totdat je het opnieuw toevoegt.';
  }

  @override
  String get accountOAuthRemove => 'Verwijderen';

  @override
  String accountOAuthRemoved(String name) {
    return '$name verwijderd.';
  }

  @override
  String get confirmEmailTitle => 'Bevestig je e-mailadres';

  @override
  String confirmEmailBody(String email) {
    return 'Deze server vereist een bevestigd e-mailadres. Open de link die we naar $email hebben gestuurd.';
  }

  @override
  String get confirmEmailDone => 'Ik heb het bevestigd';

  @override
  String get confirmEmailResend => 'Link opnieuw sturen';

  @override
  String get confirmEmailNotYet => 'Nog niet bevestigd. Open de link in de e-mail.';

  @override
  String get settingsTheme => 'Thema';

  @override
  String get themeSystem => 'Standaard van apparaat';

  @override
  String get themeLight => 'Licht';

  @override
  String get themeDark => 'Donker';

  @override
  String get settingsDynamicColor => 'Kleuren van achtergrond';

  @override
  String get settingsDynamicColorSubtitle => 'Gebruik de kleuren van je apparaat in plaats van Balnana-geel.';

  @override
  String get settingsWallpaperGroups => 'Achtergrondkleuren in groepen';

  @override
  String get settingsWallpaperGroupsSubtitle =>
      'Ook groepen gebruiken de kleuren van je apparaat in plaats van hun eigen kleuren.';

  @override
  String get settingsPureBlack => 'Puur zwart';

  @override
  String get settingsPureBlackSubtitle => 'Een donkerder thema voor OLED-schermen';

  @override
  String get settingsMyShare => 'Mijn aandeel tonen';

  @override
  String get settingsMyShareSubtitle =>
      'Uitgaven tonen wat je hebt voorgeschoten of geleend, in plaats van het totaal.';

  @override
  String get settingsLanguage => 'Taal';

  @override
  String get languageSystem => 'Standaard van apparaat';

  @override
  String get settingsNotifications => 'Meldingen';

  @override
  String get settingsNotificationsSubtitle =>
      'Wanneer iemand een uitgave toevoegt, wijzigt of verwijdert waar jij bij betrokken bent';

  @override
  String get settingsNotificationsBlocked =>
      'Geblokkeerd in de telefooninstellingen. Sta daar meldingen voor Balnana toe om ze te zien.';

  @override
  String get settingsNotificationsBlockedBrowser =>
      'Niet toegestaan in deze browser: sta meldingen voor deze site toe in de instellingen om ze te zien';

  @override
  String get pushChannel => 'Uitgaven';

  @override
  String get pushChannelDescription =>
      'Wanneer iemand een uitgave toevoegt, wijzigt of verwijdert waar jij bij betrokken bent';

  @override
  String pushExpenseAdded(String who, String title, String amount) {
    return '$who heeft $title toegevoegd · $amount';
  }

  @override
  String pushExpenseEdited(String who, String title, String amount) {
    return '$who heeft $title gewijzigd · $amount';
  }

  @override
  String pushExpenseDeleted(String who, String title, String amount) {
    return '$who heeft $title verwijderd · $amount';
  }

  @override
  String pushExpenseAddedAnon(String title, String amount) {
    return '$title is toegevoegd · $amount';
  }

  @override
  String pushExpenseEditedAnon(String title, String amount) {
    return '$title is gewijzigd · $amount';
  }

  @override
  String pushExpenseDeletedAnon(String title, String amount) {
    return '$title is verwijderd · $amount';
  }

  @override
  String pushReminder(String who, String amount) {
    return '$who herinnert je eraan dat je $amount schuldig bent';
  }

  @override
  String pushPaymentAdded(String payer, String payee, String amount) {
    return '$payer heeft $payee $amount betaald';
  }

  @override
  String get settingsConnection => 'Verbinding';

  @override
  String get settingsServer => 'Server';

  @override
  String get serverNotSet => 'Niet ingesteld';

  @override
  String get settingsAbout => 'Over';

  @override
  String get aboutVersion => 'Versie';

  @override
  String get aboutLicenses => 'Open-sourcelicenties';

  @override
  String get aboutSource => 'Broncode';

  @override
  String get aboutSourceCopied => 'Browser openen lukte niet, dus de link is gekopieerd';

  @override
  String get serverTitle => 'Server';

  @override
  String get serverIntro =>
      'Vul het adres van een Balnana-server in. Iedereen kan er zelf een hosten; meestal is dit het adres waar de webapp opent.';

  @override
  String get serverUrlLabel => 'Serveradres';

  @override
  String get serverUrlHint => 'https://balnana.example.com';

  @override
  String get serverTest => 'Verbinding testen';

  @override
  String get serverSaveAnyway => 'Toch opslaan';

  @override
  String get serverReset => 'Standaard gebruiken';

  @override
  String serverDefault(String url) {
    return 'Standaard: $url';
  }

  @override
  String serverConnected(String version) {
    return 'Verbonden met Balnana $version';
  }

  @override
  String get serverModeLink => 'Groepen worden gedeeld via een privélink. Een account is niet nodig.';

  @override
  String get serverModeAccounts => 'Iedereen meldt zich aan met een account.';

  @override
  String get serverInsecure =>
      'Deze verbinding is niet versleuteld (http). Iedereen op het netwerk kan je gegevens lezen. Gebruik https voor servers buiten je thuisnetwerk.';

  @override
  String get serverErrorInvalid => 'Vul een webadres in, zoals balnana.example.com';

  @override
  String get serverErrorUnreachable => 'Verbinding mislukt. Controleer het adres en of de server actief is.';

  @override
  String get serverErrorNotBalnana => 'Er reageerde iets, maar het is geen Balnana-server.';

  @override
  String get serverSaved => 'Server opgeslagen';

  @override
  String get signIn => 'Aanmelden';

  @override
  String get groupSignInTitle => 'Meld je aan om deze groep te openen';

  @override
  String get groupSignInBody =>
      'Deze groep is alleen voor leden. Meld je aan om de groep te bekijken of lid te worden.';

  @override
  String get signInTitle => 'Welkom terug';

  @override
  String get signInBody => 'Meld je aan om je groepen te bekijken.';

  @override
  String get signInNoPassword =>
      'Op deze server melden mensen zich op een andere manier aan. Vraag de beheerder om hulp.';

  @override
  String get registerTitle => 'Maak je account aan';

  @override
  String get registerBody => 'Gebruik je groepen op al je apparaten.';

  @override
  String get registerAction => 'Account maken';

  @override
  String get registerHaveAccount => 'Ik heb al een account';

  @override
  String get signInNoAccount => 'Account maken';

  @override
  String get accountName => 'Je naam';

  @override
  String get accountNameHelp => 'Zo zien anderen je in hun groepen';

  @override
  String get accountEmail => 'E-mailadres';

  @override
  String get accountPassword => 'Wachtwoord';

  @override
  String get accountPasswordHelp => 'Minstens 8 tekens';

  @override
  String get passwordShow => 'Wachtwoord tonen';

  @override
  String get passwordHide => 'Wachtwoord verbergen';

  @override
  String get joinPickName => 'Andere naam kiezen';

  @override
  String joinTitle(String name) {
    return 'Lid worden van $name';
  }

  @override
  String get joinBody => 'Ben jij een van deze mensen? Kies jezelf om hun uitgaven over te nemen.';

  @override
  String get joinBodyNew => 'Word lid om uitgaven toe te voegen en je saldo te bekijken.';

  @override
  String get joinAsNew => 'Ik ben nieuw';

  @override
  String joinAsName(String name) {
    return 'Lid worden als $name';
  }

  @override
  String joinTaken(String names) {
    return 'Al lid geworden: $names';
  }

  @override
  String joinTakenCount(int count) {
    return '$count mensen zijn al lid geworden.';
  }

  @override
  String get commonContinue => 'Doorgaan';

  @override
  String get errorEmailOff => 'Deze server verstuurt geen e-mail.';

  @override
  String get errorInvalidToken => 'Deze link is verlopen of al gebruikt.';

  @override
  String get forgotPasswordTitle => 'Wachtwoord vergeten?';

  @override
  String get forgotPasswordBody => 'We sturen je een link per e-mail om een nieuw wachtwoord te kiezen.';

  @override
  String get forgotPasswordAction => 'Link sturen';

  @override
  String get forgotPasswordSent => 'Als er een account is voor dit adres, is de link onderweg.';

  @override
  String get resetPasswordTitle => 'Kies een nieuw wachtwoord';

  @override
  String get resetPasswordBody =>
      'Je wordt overal afgemeld. Daarna kun je je aanmelden met je nieuwe wachtwoord.';

  @override
  String get resetPasswordAction => 'Wachtwoord opslaan';

  @override
  String get resetPasswordDone => 'Wachtwoord gewijzigd. Meld je aan met je nieuwe wachtwoord.';

  @override
  String get verifyEmailTitle => 'Bevestig je e-mailadres';

  @override
  String get verifyEmailHelp => 'Zo kun je je wachtwoord opnieuw instellen als je het vergeet';

  @override
  String verifyEmailSent(String email) {
    return 'Bekijk je e-mail op $email voor de link.';
  }

  @override
  String get verifyEmailDone => 'E-mailadres bevestigd';

  @override
  String get verifyEmailDoneBody => 'Bedankt! Je e-mailadres is bevestigd.';

  @override
  String get verifyEmailFailed => 'Je e-mailadres kon niet worden bevestigd.';

  @override
  String get inviteByEmail => 'Uitnodigen via e-mail';

  @override
  String get inviteByEmailHelp => 'Stuur iemand een link om lid te worden';

  @override
  String get inviteAs => 'Lid worden als';

  @override
  String get inviteAsHelp => 'Die persoon kan de uitgaven van deze persoon overnemen.';

  @override
  String get inviteAsAnyone => 'Iemand nieuws';

  @override
  String get inviteSend => 'Uitnodiging sturen';

  @override
  String inviteSent(String email) {
    return 'Uitnodiging verstuurd naar $email.';
  }

  @override
  String inviteTitle(String name, String group) {
    return '$name heeft je uitgenodigd voor $group';
  }

  @override
  String inviteTitleAnonymous(String group) {
    return 'Je bent uitgenodigd voor $group';
  }

  @override
  String inviteBody(String email) {
    return 'Maak een account aan met $email om lid te worden, of meld je aan als je al een account hebt.';
  }

  @override
  String get inviteBodySignedIn => 'Word lid om uitgaven toe te voegen en je saldo te bekijken.';

  @override
  String get inviteAction => 'Uitnodiging openen';

  @override
  String get inviteMissingTitle => 'Deze uitnodiging werkt niet';

  @override
  String get inviteMissingBody => 'De uitnodiging is misschien verlopen of al gebruikt. Vraag om een nieuwe.';

  @override
  String get joinInvitedAs => 'Je bent uitgenodigd als deze persoon';

  @override
  String signInWith(String provider) {
    return 'Doorgaan met $provider';
  }

  @override
  String get signInOr => 'of';

  @override
  String get oauthFailedTitle => 'Aanmelden is niet gelukt';

  @override
  String get oauthPendingTitle => 'Dit e-mailadres heeft al een account';

  @override
  String oauthPendingBody(String provider, String email) {
    return 'Volgens $provider is $email van jou, maar een account met dit adres is nog niet bevestigd. Wat wil je doen?';
  }

  @override
  String get oauthPendingLink => 'Toevoegen aan dat account';

  @override
  String get oauthPendingLinkHelp => 'Vul het wachtwoord van dat account in. Dat wachtwoord blijft werken.';

  @override
  String get oauthPendingTakeOver => 'Dat account overnemen';

  @override
  String get oauthPendingTakeOverHelp =>
      'Het wachtwoord en andere aanmeldmethoden worden verwijderd. Iedereen die is aangemeld, wordt afgemeld.';

  @override
  String get oauthPendingNew => 'Nieuw account maken';

  @override
  String oauthPendingNewHelp(String email) {
    return 'Het andere account houdt zijn groepen, maar heeft $email dan niet meer.';
  }

  @override
  String get oauthPendingPassword => 'Wachtwoord van dat account';

  @override
  String get oauthPendingWrongPassword => 'Dat wachtwoord klopt niet.';

  @override
  String get oauthOtherServer =>
      'Deze aanmelding is gestart op een andere server dan de nu gekozen server. Meld je opnieuw aan.';

  @override
  String get oauthBackToSignIn => 'Terug naar aanmelden';

  @override
  String get errorOAuthFailed => 'Aanmelden is niet gelukt. Probeer het opnieuw.';

  @override
  String get errorEmailHasAccount =>
      'Er bestaat al een account met dit e-mailadres. Meld je aan en voeg deze aanmeldmethode toe via Instellingen.';

  @override
  String get errorIdentityTaken => 'Deze aanmeldmethode hoort al bij een ander account.';

  @override
  String get errorLastSignInMethod =>
      'Dit is je enige aanmeldmethode. Stel eerst een wachtwoord in of voeg een andere methode toe.';

  @override
  String get errorEmailUnverified => 'Bevestig eerst je e-mailadres.';

  @override
  String get errorOAuthCancelled => 'Aanmelden is geannuleerd.';

  @override
  String get importTitle => 'Importeren uit Settle Up';

  @override
  String get importAction => 'Importeren';

  @override
  String get importIntro =>
      'Exporteer de groep in Settle Up als CSV-bestand en kies het bestand hier. Uitgaven, betalingen en alle groepsleden worden meegenomen; de saldi blijven gelijk.';

  @override
  String get importChooseFile => 'CSV-bestand kiezen';

  @override
  String get importChooseOther => 'Ander bestand kiezen';

  @override
  String get importReading => 'Bestand lezen…';

  @override
  String importSummary(int expenses, int payments) {
    String _temp0 = intl.Intl.pluralLogic(
      expenses,
      locale: localeName,
      other: '$expenses uitgaven',
      one: '1 uitgave',
    );
    String _temp1 = intl.Intl.pluralLogic(
      payments,
      locale: localeName,
      other: '$payments betalingen',
      one: '1 betaling',
    );
    return '$_temp0, $_temp1';
  }

  @override
  String importDates(String from, String to) {
    return '$from tot $to';
  }

  @override
  String importCurrency(String currency) {
    return 'Valuta: $currency. Voor items in andere valuta worden de bedragen gebruikt die Settle Up heeft omgerekend.';
  }

  @override
  String importSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items met een bedrag van nul worden overgeslagen.',
      one: '1 item met een bedrag van nul wordt overgeslagen.',
    );
    return '$_temp0';
  }

  @override
  String get importWhoAreYou => 'Welke persoon ben jij?';

  @override
  String get importUntitled => 'Zonder titel';

  @override
  String get errorImportFile => 'Dit lijkt geen CSV-export uit Settle Up te zijn.';

  @override
  String get errorImportCurrency =>
      'Het bestand bevat geen items zonder wisselkoers, dus de groepsvaluta is niet duidelijk.';

  @override
  String get errorImportTooBig => 'Dit bestand is te groot om te importeren.';

  @override
  String get errorBadImage =>
      'Deze afbeelding kan niet worden gebruikt. Kies een JPEG-, PNG- of WebP-afbeelding.';

  @override
  String get errorReceiptTooBig => 'Deze afbeelding is te groot. Kies een afbeelding van minder dan 10 MB.';

  @override
  String get errorImportMe => 'Kies welke persoon jij bent.';

  @override
  String errorImportRow(int line, String reason) {
    return 'Regel $line van het bestand kan niet worden geïmporteerd: $reason';
  }

  @override
  String get errorImportAmount => 'een bedrag kan niet worden gelezen.';

  @override
  String get errorImportCounts => 'de namen en bedragen komen niet overeen.';

  @override
  String get errorImportDate => 'de datum kan niet worden gelezen.';

  @override
  String get errorImportType => 'het type is geen expense, transfer of income.';

  @override
  String get errorImportTransfer => 'voor een overboeking moet de ene persoon aan een ander betalen.';

  @override
  String get errorImportRowCurrency => 'het bedrag staat in een andere valuta en heeft geen wisselkoers.';

  @override
  String get adminSetupTitle => 'Deze server instellen';

  @override
  String get adminSetupBody =>
      'Kies een wachtwoord voor de beheerder. Daarmee beveilig je deze pagina met de serverinstellingen. Er is geen gebruikersnaam: iedereen met het wachtwoord kan de instellingen wijzigen.';

  @override
  String get adminSetupCode => 'Installatiecode';

  @override
  String get adminSetupCodeHelp =>
      'Deze server bevat al gegevens, dus bij het opstarten is een installatiecode in het logboek gezet. Met Docker: docker compose logs balnana';

  @override
  String get adminSetupAction => 'Wachtwoord instellen';

  @override
  String get adminPassword => 'Beheerderswachtwoord';

  @override
  String get adminPasswordRepeat => 'Wachtwoord herhalen';

  @override
  String get adminPasswordMismatch => 'De wachtwoorden komen niet overeen.';

  @override
  String get adminLoginTitle => 'Beheer';

  @override
  String get adminLoginBody => 'Vul het beheerderswachtwoord in om de serverinstellingen te wijzigen.';

  @override
  String get adminLoginAction => 'Aanmelden';

  @override
  String get adminSettingsTitle => 'Serverinstellingen';

  @override
  String get adminSaved => 'Instellingen opgeslagen. Ze zijn meteen actief.';

  @override
  String get adminSaveFailed => 'Er is niets opgeslagen. Controleer de gemarkeerde instellingen.';

  @override
  String get adminChangePassword => 'Beheerderswachtwoord wijzigen';

  @override
  String get adminPasswordCurrent => 'Huidig wachtwoord';

  @override
  String get adminPasswordNew => 'Nieuw wachtwoord';

  @override
  String get adminPasswordChanged => 'Wachtwoord gewijzigd. Andere beheerderssessies zijn afgemeld.';

  @override
  String get adminSignOut => 'Afmelden bij beheer';

  @override
  String get adminBackHome => 'Terug naar Balnana';

  @override
  String get adminRequireEmail => 'E-mailadres verplicht stellen';

  @override
  String get adminRequireEmailHelp =>
      'Als dit uitstaat, maken mensen een account met een gebruikersnaam en mogen ze het e-mailadres leeg laten. Ze kunnen zich met een van beide aanmelden.';

  @override
  String get adminRequireEmailUnused =>
      'Geldt alleen voor aanmelden met e-mailadres en wachtwoord, en dat staat uit.';

  @override
  String get accountUsername => 'Gebruikersnaam';

  @override
  String get accountUsernameHelp =>
      '3 tot 32 letters, cijfers, punten, streepjes of underscores. Je meldt je hiermee aan.';

  @override
  String get accountEmailOptional => 'E-mailadres (optioneel)';

  @override
  String get accountEmailOptionalHelp =>
      'Hiermee kun je groepsuitnodigingen ontvangen en een vergeten wachtwoord opnieuw instellen.';

  @override
  String get accountLogin => 'E-mailadres of gebruikersnaam';

  @override
  String get errorInvalidUsername =>
      'Gebruik 3 tot 32 letters, cijfers, punten, streepjes of underscores. Begin met een letter of cijfer.';

  @override
  String get errorUsernameTaken => 'Iemand gebruikt deze gebruikersnaam al.';

  @override
  String get adminDiscardTitle => 'Wijzigingen weggooien?';

  @override
  String get adminDiscardBody => 'Je wijzigingen aan de instellingen zijn niet opgeslagen.';

  @override
  String get adminDiscard => 'Weggooien';

  @override
  String adminLocked(String key) {
    return 'Ingesteld op de server via $key';
  }

  @override
  String adminDefault(String value) {
    return 'Standaard: $value';
  }

  @override
  String get adminSecretSaved => 'Opgeslagen. Typ een nieuwe waarde om deze te vervangen.';

  @override
  String get adminSecretRemoved => 'Wordt verwijderd zodra je opslaat.';

  @override
  String get adminSecretRemove => 'Opgeslagen waarde verwijderen';

  @override
  String get adminSectionGeneral => 'Algemeen';

  @override
  String get adminSectionAccess => 'Toegang';

  @override
  String get adminSectionMaps => 'Kaarten';

  @override
  String get adminSectionAccounts => 'Accounts';

  @override
  String get adminSectionAccountsBody => 'Deze instellingen gelden wanneer toegang via accounts verloopt.';

  @override
  String get adminSectionEmail => 'E-mail (SMTP)';

  @override
  String get adminSectionEmailBody => 'Adresbevestiging, wachtwoord opnieuw instellen en uitnodigingen.';

  @override
  String get adminSmtpOn => 'E-mail versturen';

  @override
  String get adminSectionGoogle => 'Aanmelden met Google';

  @override
  String adminSectionGoogleBody(String url) {
    return 'Registreer $url als omleidings-URI in de Google Cloud-console.';
  }

  @override
  String get adminGoogleOn => 'Aanmelden met Google aanbieden';

  @override
  String get adminGoogleOnHelp => 'Mensen melden zich aan met hun Google-account.';

  @override
  String get adminSectionOidc => 'Aanmelden met OpenID Connect';

  @override
  String adminSectionOidcBody(String url) {
    return 'Registreer $url als omleidings-URI bij de provider.';
  }

  @override
  String get adminOidcHelp =>
      'Elke OpenID Connect-provider, zoals Authentik, Keycloak of Dex. Voeg er zoveel toe als je wilt.';

  @override
  String get adminOidcAdd => 'Provider toevoegen';

  @override
  String get adminOidcRemove => 'Provider verwijderen';

  @override
  String get adminOidcNew => 'Nieuwe provider';

  @override
  String get adminOidcId => 'ID';

  @override
  String get adminOidcIdHelp =>
      'Kleine letters, cijfers en streepjes. Dit ID staat in de omleidings-URI en kan later niet worden gewijzigd.';

  @override
  String get adminOidcIdInvalid =>
      'Gebruik maximaal 32 kleine letters, cijfers en streepjes. Begin met een letter of cijfer.';

  @override
  String get adminOidcIdTaken => 'Een andere provider heeft dit ID al.';

  @override
  String get adminTrustEmail => 'E-mailadres vertrouwen';

  @override
  String get adminGoogleTrustEmailHelp =>
      'Als een Google-account met dit e-mailadres bestaat, meld je je daarmee aan. Staat dit uit, dan melden mensen zich aan met hun wachtwoord en voegen ze Google toe via Instellingen.';

  @override
  String get adminOidcTrustEmailHelp =>
      'Alleen voor een provider die je zelf beheert of vertrouwt om e-mailadressen te controleren. Staat dit uit, dan melden mensen met een account zich aan met hun wachtwoord en voegen ze de provider toe via Instellingen.';

  @override
  String get adminRequireVerified => 'Bevestigd e-mailadres verplicht stellen';

  @override
  String get adminRequireVerifiedHelp =>
      'Accounts kunnen de app pas gebruiken na bevestiging van hun e-mailadres. Een vertrouwde aanmeldmethode met hetzelfde adres neemt een onbevestigd account over. Staat dit uit, dan kiezen mensen zelf wat er gebeurt.';

  @override
  String get adminRequireVerifiedUnused => 'E-mail versturen is hiervoor nodig.';

  @override
  String get adminSectionAndroid => 'Android-app-links';

  @override
  String get adminSectionAndroidBody =>
      'Android-versies die voor deze server zijn gemaakt, openen links ervan in de app. Als je de bevestigingsvraag wilt overslaan, vul je de SHA-256-vingerafdrukken in van de certificaten waarmee die versies zijn ondertekend.';

  @override
  String get adminPublicUrl => 'Openbaar adres';

  @override
  String get adminPublicUrlHelp =>
      'Het adres waarop mensen deze server bereiken. Groepslinks en e-maillinks worden hiervan gemaakt.';

  @override
  String get adminSourceUrl => 'Link naar broncode';

  @override
  String get adminSourceUrlHelp =>
      'Waar mensen de broncode van deze server kunnen krijgen, zoals de AGPL-3.0-licentie vereist als je een aangepaste versie uitvoert.';

  @override
  String get adminAuthMode => 'Toegang';

  @override
  String get adminAuthModeLink => 'Groepslinks';

  @override
  String get adminAuthModeLinkHelp =>
      'Geen aanmelding nodig: iedereen heeft alleen de privélink van een groep nodig.';

  @override
  String get adminAuthModeAccounts => 'Accounts';

  @override
  String get adminAuthModeAccountsHelp =>
      'Mensen melden zich aan. Met een link kunnen alleen aangemelde mensen lid worden van een groep.';

  @override
  String get adminPasswordLogin => 'Aanmelden met e-mailadres en wachtwoord';

  @override
  String get adminPasswordForced =>
      'Blijft aan totdat aanmelden met Google of OpenID Connect is ingeschakeld, zodat er altijd een aanmeldmethode is.';

  @override
  String get adminSignup => 'Wie mag een account maken';

  @override
  String get adminSignupOpen => 'Iedereen';

  @override
  String get adminSignupOpenHelp => 'Iedereen die deze server kan bereiken, mag zich aanmelden.';

  @override
  String get adminSignupInvite => 'Uitgenodigde mensen';

  @override
  String get adminSignupInviteHelp =>
      'Alleen mensen die per e-mail voor een groep zijn uitgenodigd, mogen zich aanmelden, en alleen met het adres waar de uitnodiging naartoe is gestuurd. Met alleen een groepslink kan niemand lid worden. E-mailuitnodigingen moeten aanstaan.';

  @override
  String get adminSignupClosed => 'Niemand';

  @override
  String get adminSignupClosedHelp => 'Niemand mag zich aanmelden. Bestaande accounts blijven werken.';

  @override
  String get adminSignupHelp => 'Het eerste account kan altijd worden aangemaakt.';

  @override
  String get adminLinkGroups => 'Groepen mogen via een link worden geopend';

  @override
  String get adminLinkGroupsHelp =>
      'Groepsleden kunnen iedereen met de link toegang geven, zonder aanmelding.';

  @override
  String get adminSmtpHost => 'Mailserver';

  @override
  String get adminSmtpPort => 'Poort';

  @override
  String get adminSmtpUser => 'Gebruikersnaam';

  @override
  String get adminSmtpPassword => 'Wachtwoord';

  @override
  String get adminSmtpFrom => 'Afzender';

  @override
  String get adminSmtpFromHint => 'Balnana <balnana@example.com>';

  @override
  String get adminClientId => 'Client-ID';

  @override
  String get adminClientSecret => 'Clientgeheim';

  @override
  String get adminOidcIssuer => 'Uitgever-URL';

  @override
  String get adminOidcName => 'Naam op knop';

  @override
  String get adminOidcNameHelp => 'Wordt op de aanmeldpagina getoond als ‘Doorgaan met …’.';

  @override
  String get adminFingerprints => 'Certificaatvingerafdrukken';

  @override
  String get adminFingerprintsHelp =>
      'SHA-256, gescheiden door komma’s. Je vindt ze met keytool -list -v en apksigner verify --print-certs.';

  @override
  String get adminInvalidValue => 'Deze waarde is ongeldig.';

  @override
  String get adminInvalidUrl => 'Vul een volledig adres in dat begint met https:// of http://.';

  @override
  String get adminInvalidFrom =>
      'Vul een afzender in, zoals Balnana <balnana@example.com>; een e-mailadres is verplicht.';

  @override
  String get adminInvalidPort => 'Vul een poortnummer van 1 tot en met 65535 in.';

  @override
  String get adminInvalidRequired => 'Deze aanmeldprovider vereist dit.';

  @override
  String get adminInvalidFingerprint =>
      'Vul SHA-256-vingerafdrukken in met elk 64 hexadecimale tekens; dubbele punten zijn toegestaan.';

  @override
  String get adminNeedsSignIn =>
      'Accounts hebben een aanmeldmethode nodig: schakel aanmelden met e-mailadres en wachtwoord in of stel een provider in.';

  @override
  String get errorAdminRequired => 'Je beheerderssessie is verlopen. Meld je opnieuw aan.';

  @override
  String get errorAdminWrongPassword => 'Dat wachtwoord klopt niet.';

  @override
  String get errorInvalidSetupCode => 'Die installatiecode klopt niet. Zoek de code in het serverlogboek.';

  @override
  String get errorAlreadySetUp => 'Deze server is al ingesteld. Meld je aan met het beheerderswachtwoord.';

  @override
  String get linkOpening => 'Link openen…';

  @override
  String get linkForeignTitle => 'Deze link is voor een andere server';

  @override
  String linkForeignBody(String server) {
    return 'Deze app is verbonden met $server en de link hoort bij een andere server. Wijzig de server in Instellingen om de link te openen.';
  }

  @override
  String get linkInvalidTitle => 'Deze link kan niet worden geopend';

  @override
  String get linkInvalidBody => 'Dit is geen Balnana-link die deze app herkent.';

  @override
  String get linkGoHome => 'Naar groepen';

  @override
  String get linkOpenInBrowser => 'Openen in browser';

  @override
  String get privacyTitle => 'Privacybeleid';

  @override
  String get privacyIntro =>
      'Balnana is opensourcesoftware. De beheerder van de server waarmee deze app is verbonden, bepaalt waar je gegevens worden bewaard en is daarvoor verantwoordelijk. Op deze pagina lees je wat de software zelf opslaat en doet.';

  @override
  String get privacyStoredTitle => 'Wat wordt opgeslagen';

  @override
  String get privacyStoredBody =>
      'De groepen die je maakt of waarvan je lid wordt: hun namen, de namen en betaalgegevens van leden, uitgaven, betalingen, notities, eventuele foto’s van bonnen en de plekken die je aan uitgaven toevoegt. Met een account ook je naam, e-mailadres of gebruikersnaam, een hash van je wachtwoord (nooit het wachtwoord zelf) en de aanmeldprovider die je gebruikt, zoals Google. Als meldingen aanstaan, wordt ook een identificatie van je apparaat opgeslagen en het adres dat de pushdienst eraan heeft gegeven.';

  @override
  String get privacyUseTitle => 'Waarvoor wordt het gebruikt';

  @override
  String get privacyUseBody =>
      'Alleen om de app te laten werken: groepen aan hun leden tonen, saldi berekenen en de benodigde e-mails en meldingen versturen, bijvoorbeeld voor adresbevestiging, wachtwoordherstel en uitnodigingen. De app heeft geen advertenties of analysetools en verkoopt niets.';

  @override
  String get privacySharedTitle => 'Wie kan je gegevens zien';

  @override
  String get privacySharedBody =>
      'Iedereen in een groep kan de leden, uitgaven en geschiedenis zien. Als een groep via een link toegankelijk is, kan iedereen met de link die openen. Aanmelden met Google verloopt via Google. Meldingen lopen, als de beheerder ze inschakelt, via de pushdienst van je telefoon: Google Firebase Cloud Messaging of een andere UnifiedPush-dienst die je hebt geïnstalleerd, zoals ntfy. In de web-app gaan ze via de pushdienst van je browser. De inhoud van meldingen is onderweg versleuteld. Kaarten laden afbeeldingen van de kaartprovider die de beheerder heeft gekozen, standaard OpenFreeMap, tenzij dat is gewijzigd. Die provider ziet je netwerkadres en welk gebied je bekijkt. Je locatie wordt alleen gelezen als je op ‘Huidige locatie gebruiken’ tikt; alleen de locatie die je daarna bewaart, wordt opgeslagen.';

  @override
  String get privacyDeviceTitle => 'Op dit apparaat';

  @override
  String get privacyDeviceBody =>
      'De app bewaart het serveradres, je instellingen en een kopie van je groepen voor als je offline bent. Als je de app verwijdert, worden die gegevens gewist. Uitgaven en betalingen die je offline toevoegt, wachten hier tot ze zijn geüpload.';

  @override
  String get privacyDeleteTitle => 'Je gegevens verwijderen';

  @override
  String get privacyDeleteBody =>
      'Je kunt je account verwijderen via Instellingen. Je naam blijft dan in je groepen staan als lid dat niemand heeft geclaimd, zodat de saldi blijven kloppen. Groepen waar verder niemand bij kan, worden ook verwijderd. Elk lid van een groep kan de hele groep verwijderen via de groepsinstellingen. Verwijderde groepen en de foto\'s van verwijderde uitgaven worden na 30 dagen definitief gewist. Neem voor andere verzoeken contact op met de serverbeheerder.';

  @override
  String get privacyOperatorPolicy => 'Privacybeleid van de beheerder';

  @override
  String get privacyLink => 'Privacy';

  @override
  String get accountEmailAdd => 'E-mailadres toevoegen';

  @override
  String get accountEmailChange => 'E-mailadres wijzigen';

  @override
  String get accountEmailNew => 'E-mailadres';

  @override
  String get accountEmailVerifyNote =>
      'Je krijgt een link om het nieuwe adres te bevestigen. Tot die tijd blijft je huidige adres actief.';

  @override
  String get accountEmailPendingTitle => 'Bevestig je nieuwe e-mailadres';

  @override
  String accountEmailPendingHelp(String email) {
    return '$email vervangt je huidige adres zodra je de link opent die ernaartoe is gestuurd. Tik om de link opnieuw te sturen.';
  }

  @override
  String get accountEmailRemoveNote =>
      'Laat dit leeg om je adres te verwijderen. Je blijft je aanmelden met je gebruikersnaam.';

  @override
  String get accountEmailSaved => 'E-mailadres opgeslagen';

  @override
  String get accountEmailRemoved => 'E-mailadres verwijderd';

  @override
  String get accountConfirmPassword => 'Je wachtwoord';

  @override
  String get accountConfirmPasswordHelp => 'Om te bevestigen dat jij het bent.';

  @override
  String get errorEmailNeeded => 'Je meldt je aan met je e-mailadres, dus dat kan niet worden verwijderd.';

  @override
  String get accountDelete => 'Account verwijderen';

  @override
  String get accountDeleteHelp => 'Je account van deze server verwijderen';

  @override
  String get accountDeleteTitle => 'Je account verwijderen?';

  @override
  String get accountDeleteBody =>
      'Je account wordt definitief verwijderd en je wordt afgemeld. In je groepen blijft je naam staan als lid dat niemand heeft geclaimd, zodat de saldi blijven kloppen. Groepen waar verder niemand bij zit, worden verwijderd.';

  @override
  String get accountDeleteAction => 'Definitief verwijderen';

  @override
  String get accountDeleted => 'Je account is verwijderd.';

  @override
  String get accountDeletePageSignedOut => 'Meld je aan om je account op deze server te verwijderen.';

  @override
  String get accountDeletePageLinkMode =>
      'Deze server gebruikt geen accounts: een groepslink is genoeg. Als je een groep met alle gegevens wilt verwijderen, open je de groepsinstellingen en kies je Groep verwijderen.';

  @override
  String get groupDelete => 'Groep verwijderen';

  @override
  String get groupDeleteHelp => 'Verwijder de groep met alle uitgaven voor iedereen';

  @override
  String groupDeleteTitle(String name) {
    return '$name verwijderen?';
  }

  @override
  String get groupDeleteBody =>
      'De groep en alle uitgaven, betalingen en geschiedenis worden voor iedereen verwijderd. Dit kan niet ongedaan worden gemaakt. Typ de groepsnaam ter bevestiging.';

  @override
  String get groupDeleteName => 'Groepsnaam';

  @override
  String get groupDeleteAction => 'Definitief verwijderen';

  @override
  String get groupDeleted => 'Groep verwijderd';

  @override
  String get expenseDiscardTitle => 'Wijzigingen weggooien?';

  @override
  String get expenseDiscardBody => 'Je wijzigingen aan deze uitgave zijn niet opgeslagen.';

  @override
  String get expenseDiscard => 'Weggooien';

  @override
  String get adminPrivacyUrl => 'Link naar privacybeleid';

  @override
  String get adminPrivacyUrlHelp =>
      'Je privacybeleid, waar appwinkels om vragen. Als je dit leeg laat, toont de app een algemeen privacybeleid over wat Balnana opslaat.';

  @override
  String get adminMapTiles => 'Kaarttegels';

  @override
  String get adminMapSource => 'Kaartbron';

  @override
  String get adminMapSourceStyle => 'Vectorstijl';

  @override
  String get adminMapSourceStyleHelp =>
      'Kaarten op basis van een MapLibre-stijl, zoals die van OpenFreeMap. Deze is gratis en vereist geen sleutel.';

  @override
  String get adminMapSourceTiles => 'Rastertegels';

  @override
  String get adminMapSourceTilesHelp => 'Kaarten als tegelafbeeldingen, zoals die van OpenStreetMap.';

  @override
  String get adminMapSourceOff => 'Uit';

  @override
  String get adminMapSourceOffHelp => 'Geen kaarten. Uitgaven bewaren nog steeds plaatsnamen en punten.';

  @override
  String get adminMapStyle => 'Stijl-URL';

  @override
  String get adminMapStyleHelp =>
      'Het adres van een MapLibre style.json, zoals Liberty van OpenFreeMap (de standaard), Bright of Positron.';

  @override
  String get adminMapTilesHelp =>
      'Een URL-sjabloon voor rastertegels met z, x en y tussen accolades, zoals de standaard. De eigen servers van OpenStreetMap zijn alleen bedoeld voor licht gebruik; een drukke server kan beter een tegelaanbieder gebruiken.';

  @override
  String get adminMapAttribution => 'Bronvermelding kaart';

  @override
  String get adminMapAttributionHelp =>
      'Wordt op elke kaart getoond, zoals de kaartprovider vraagt. Als dit leeg is, toont een stijl de eigen bronvermelding en vermelden tegels OpenStreetMap.';

  @override
  String get adminSectionRates => 'Wisselkoersen';

  @override
  String get adminSectionRatesBody =>
      'Als een uitgave in een andere valuta is betaald, begint de app met de nieuwste koers. Koersen komen van Frankfurter, de gratis referentiekoersen van de Europese Centrale Bank, of van Open Exchange Rates als er een app-ID is. De server vraagt hooguit één keer per uur.';

  @override
  String get adminExchangeRates => 'Wisselkoersen opzoeken';

  @override
  String get adminExchangeRatesHelp => 'Uit: iedereen typt elke koers zelf.';

  @override
  String get adminOxrAppId => 'App-ID voor Open Exchange Rates';

  @override
  String get adminOxrAppIdHelp =>
      'Optioneel. Hiermee komen koersen van Open Exchange Rates, dat meer valuta kent; het gratis abonnement volstaat. Zonder, van Frankfurter.';

  @override
  String get adminInvalidMapTiles => 'Vul een http(s)-URL-sjabloon in met z, x en y tussen accolades.';

  @override
  String get adminUsers => 'Accounts';

  @override
  String get adminUsersSearch => 'Zoeken op naam, e-mail of gebruikersnaam';

  @override
  String adminUsersShown(int shown, int total) {
    return '$shown van $total accounts';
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
  String get adminUsersEmpty => 'Geen accounts gevonden.';

  @override
  String adminUserGroups(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count groepen',
      one: '1 groep',
      zero: 'Geen groepen',
    );
    return '$_temp0';
  }

  @override
  String get adminUserUnverified => 'niet bevestigd';

  @override
  String adminUserDeleteTitle(String name) {
    return 'Account van $name verwijderen?';
  }

  @override
  String get adminUserDeleteBody =>
      'Het account wordt definitief verwijderd en overal afgemeld. De naam blijft in de groepen staan als lid dat niemand heeft geclaimd; groepen waar verder niemand bij zit, worden verwijderd.';

  @override
  String get adminUserDeleted => 'Account verwijderd';

  @override
  String get commonDone => 'Klaar';

  @override
  String get crowdSearch => 'Mensen zoeken';

  @override
  String get crowdNoMatch => 'Niemand gevonden.';

  @override
  String get crowdAll => 'Iedereen';

  @override
  String get crowdNone => 'Niemand';

  @override
  String crowdChosen(int count, int total) {
    return '$count van $total gekozen';
  }

  @override
  String crowdShowMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Nog $count tonen',
      one: 'Nog 1 tonen',
    );
    return '$_temp0';
  }

  @override
  String get crowdShowFewer => 'Minder tonen';

  @override
  String get crowdSort => 'Sorteren';

  @override
  String crowdShowAll(int count) {
    return 'Alle $count tonen';
  }

  @override
  String get crowdBalances => 'Saldo van iedereen';

  @override
  String get crowdSomeoneElse => 'Iemand anders';

  @override
  String get crowdChoosePayers => 'Betalers kiezen';

  @override
  String get crowdFilterTitle => 'Van wie zijn de uitgaven?';

  @override
  String get myGroupsTitle => 'Mijn groepslinks';

  @override
  String get myGroupsExport => 'Mijn groepen exporteren';

  @override
  String get myGroupsExportHelp =>
      'Kopieer je groepslinks als back-up of om ze naar een ander apparaat over te zetten.';

  @override
  String get myGroupsPrivate =>
      'Houd deze links privé. Iedereen met een link kan de bijbehorende groep openen.';

  @override
  String get myGroupsCopy => 'Links kopiëren';

  @override
  String get myGroupsImport => 'Groepen importeren';

  @override
  String get myGroupsImportHelp =>
      'Plak groepslinks van deze server, één per regel. Bestaande groepen behouden hun plek en identiteit.';

  @override
  String get myGroupsLinks => 'Groepslinks';

  @override
  String get myGroupsImportAction => 'Links importeren';

  @override
  String get myGroupsInvalid => 'Vul geldige groepslinks in, één per regel. Er is niets geïmporteerd.';

  @override
  String get myGroupsServerChanged =>
      'De geselecteerde server is gewijzigd. Sluit dit venster en importeer de links op hun eigen server.';

  @override
  String myGroupsLimit(int count) {
    return 'Bewaar maximaal $count groepslinks per server. Er is niets geïmporteerd.';
  }

  @override
  String myGroupsImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nieuwe groepslinks geïmporteerd.',
      one: '1 nieuwe groepslink geïmporteerd.',
      zero: 'Deze groepen zijn al opgeslagen.',
    );
    return '$_temp0';
  }

  @override
  String get repeatSection => 'Herhalen';

  @override
  String get repeatNever => 'Eenmalig';

  @override
  String get repeatDaily => 'Dagelijks';

  @override
  String get repeatWeekly => 'Wekelijks';

  @override
  String get repeatMonthly => 'Maandelijks';

  @override
  String get repeatYearly => 'Jaarlijks';

  @override
  String get repeatEvery => 'Elke';

  @override
  String repeatUnitDay(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'dagen', one: 'dag');
    return '$_temp0';
  }

  @override
  String repeatUnitWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'weken', one: 'week');
    return '$_temp0';
  }

  @override
  String repeatUnitMonth(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'maanden', one: 'maand');
    return '$_temp0';
  }

  @override
  String repeatUnitYear(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'jaren', one: 'jaar');
    return '$_temp0';
  }

  @override
  String repeatIntervalDay(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Elke $count dagen',
      one: 'Elke dag',
    );
    return '$_temp0';
  }

  @override
  String repeatIntervalWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Elke $count weken',
      one: 'Elke week',
    );
    return '$_temp0';
  }

  @override
  String repeatIntervalMonth(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Elke $count maanden',
      one: 'Elke maand',
    );
    return '$_temp0';
  }

  @override
  String repeatIntervalYear(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Elke $count jaar',
      one: 'Elk jaar',
    );
    return '$_temp0';
  }

  @override
  String get repeatEndNone => 'Geen einddatum';

  @override
  String repeatEndOn(String date) {
    return 'Tot en met $date';
  }

  @override
  String get repeatEndClear => 'Einddatum verwijderen';

  @override
  String get repeatHelp =>
      'Wordt vanaf de bovenstaande datum automatisch op elke datum aan de groep toegevoegd. Datums in het verleden worden bij het opslaan ook toegevoegd.';

  @override
  String get repeatCustom => 'Aangepast schema';

  @override
  String get repeatDropReceiptTitle => 'Bon verwijderen?';

  @override
  String get repeatDropReceiptBody =>
      'Bij een terugkerende uitgave kan geen bon blijven staan. Je kunt wel bij elke toegevoegde uitgave een bon toevoegen.';

  @override
  String get repeatDropReceiptAction => 'Herhalen';

  @override
  String get recurringTitle => 'Terugkerende uitgaven';

  @override
  String get recurringHelp => 'Uitgaven die volgens een schema automatisch worden toegevoegd';

  @override
  String get recurringEmptyTitle => 'Geen terugkerende uitgaven';

  @override
  String get recurringEmptyBody =>
      'Huur, abonnementen en andere terugkerende kosten kunnen automatisch volgens schema worden toegevoegd.';

  @override
  String get recurringAdd => 'Terugkerende uitgave toevoegen';

  @override
  String get recurringEdit => 'Terugkerende uitgave bewerken';

  @override
  String recurringNext(String date) {
    return 'Volgende op $date';
  }

  @override
  String get recurringPaused => 'Gepauzeerd';

  @override
  String get recurringEnded => 'Beëindigd';

  @override
  String get recurringPause => 'Pauzeren';

  @override
  String get recurringResume => 'Hervatten';

  @override
  String get recurringDelete => 'Verwijderen';

  @override
  String get recurringDeleteTitle => 'Stoppen met herhalen?';

  @override
  String recurringDeleteBody(String title) {
    return '‘$title’ wordt niet meer toegevoegd. Uitgaven die al zijn toegevoegd, blijven staan.';
  }

  @override
  String get recurringDeleted => 'Terugkerende uitgave verwijderd';

  @override
  String get recurringFromSchedule => 'Toegevoegd door een terugkerende uitgave';

  @override
  String get recurringOpen => 'Schema wijzigen';

  @override
  String get recurringMissing => 'De terugkerende uitgave is verwijderd of niet meer beschikbaar.';

  @override
  String get errorTooManyDue =>
      'De startdatum ligt te ver in het verleden: er zouden in één keer meer dan 100 uitgaven worden toegevoegd.';

  @override
  String get errorInvalidEnd => 'De einddatum kan niet vóór de startdatum liggen.';

  @override
  String get errorInvalidRepeat => 'Vul een interval van 1 tot en met 999 dagen, weken, maanden of jaren in.';

  @override
  String get errorRecurringConflict =>
      'Iemand anders heeft deze terugkerende uitgave gewijzigd terwijl jij die bewerkte. Laad de pagina opnieuw om de wijzigingen te zien.';

  @override
  String activityRecurringCreated(String who, String title) {
    return '$who heeft ingesteld dat ‘$title’ wordt herhaald';
  }

  @override
  String activityRecurringUpdated(String who, String title) {
    return '$who heeft de terugkerende uitgave ‘$title’ gewijzigd';
  }

  @override
  String activityRecurringPaused(String who, String title) {
    return '$who heeft de terugkerende uitgave ‘$title’ gepauzeerd';
  }

  @override
  String activityRecurringPausedMemberLeft(String title) {
    return 'De terugkerende uitgave ‘$title’ is gepauzeerd omdat iemand die erbij hoorde de groep heeft verlaten';
  }

  @override
  String activityRecurringPausedFailed(String title) {
    return 'De terugkerende uitgave ‘$title’ is gepauzeerd omdat die niet kon worden toegevoegd';
  }

  @override
  String activityRecurringResumed(String who, String title) {
    return '$who heeft de terugkerende uitgave ‘$title’ hervat';
  }

  @override
  String activityRecurringDeleted(String who, String title) {
    return '$who is gestopt met de terugkerende uitgave ‘$title’';
  }

  @override
  String activityRecurringAdded(String title, String amount) {
    return '‘$title’ ($amount) is automatisch toegevoegd';
  }

  @override
  String get expenseRecurring => 'Toegevoegd door een terugkerende uitgave';

  @override
  String get adminPlans => 'Abonnementen';

  @override
  String get adminPayments => 'Betalingen';

  @override
  String get adminSectionBilling => 'Abonnementen en betalingen';

  @override
  String get adminSectionBillingBody =>
      'Abonnementen verhogen de limieten op wat deze server bewaart. Uitgaven delen en verrekenen blijft gratis.';

  @override
  String get adminBillingOn => 'Abonnementen en limieten';

  @override
  String get adminBillingOnHelp =>
      'Als dit uit staat, beperkt deze server niets en toont hij geen abonnementen.';

  @override
  String get adminBillingNeedsAccounts =>
      'Abonnementen hebben accounts nodig: zet de toegang eerst op accounts.';

  @override
  String get adminKofiUrl => 'Ko-fi-pagina';

  @override
  String get adminKofiUrlHelp =>
      'Waar mensen betalen. Alleen versies die externe betalingen toestaan, linken ernaar.';

  @override
  String adminKofiWebhook(String url) {
    return 'Webhook-URL om op Ko-fi in te vullen: $url';
  }

  @override
  String get adminKofiToken => 'Ko-fi-verificatietoken';

  @override
  String get adminKofiTokenHelp =>
      'Staat op de webhookpagina van Ko-fi. Zonder dit negeert deze server Ko-fi.';

  @override
  String adminUserPlanUntil(String plan, String date) {
    return '$plan tot $date';
  }

  @override
  String get errorReceiptUploadsDisabled => 'Je abonnement staat geen foto-uploads toe.';

  @override
  String get adminAutomaticPlans => 'Automatische abonnementen';

  @override
  String get adminAutomaticPlansHelp =>
      'Accounts krijgen automatisch het abonnement dat past bij of hun e-mailadres is bevestigd. Na bevestiging wisselt het abonnement meteen. Betaalde of handmatig toegekende abonnementen gaan voor. Zet foto’s op 0 om uploads te blokkeren, ook in groepen die onder het abonnement van een ander lid vallen.';

  @override
  String get adminUnverifiedPlan => 'Zonder bevestigd e-mailadres';

  @override
  String get adminVerifiedPlan => 'Met bevestigd e-mailadres';

  @override
  String get adminPlansHelp =>
      'Een nieuwe limiet geldt voor wat hierna wordt toegevoegd. Wat er al is, blijft. Laat leeg voor geen limiet.';

  @override
  String get adminPlanAdd => 'Abonnement toevoegen';

  @override
  String adminPlanDefaultName(String name) {
    return '$name (standaard)';
  }

  @override
  String adminPlanLimit(String label, String value) {
    return '$label: $value';
  }

  @override
  String adminPlanDays(int count) {
    return 'Dagen: $count';
  }

  @override
  String get adminProductsSection => 'Producten';

  @override
  String get adminProductsHelp =>
      'Een Ko-fi-betaling gaat naar het product met de winkelartikelcode, of anders naar het product zonder code waarvan het bedrag wordt gehaald. Een PayPal-product is een abonnementsplan of een eenmalige betaling.';

  @override
  String get adminProductAdd => 'Product toevoegen';

  @override
  String get adminProductEdit => 'Product bewerken';

  @override
  String adminProductAnyPayment(String amount) {
    return 'Elke betaling van minimaal $amount';
  }

  @override
  String get adminProductName => 'Winkelartikelcode';

  @override
  String get adminProductNameHelp =>
      'Het einde van de artikellink, ko-fi.com/s/<code>. Laat leeg om een fooi op bedrag te koppelen.';

  @override
  String get adminProductPlan => 'Abonnement';

  @override
  String get adminProductDays => 'Dagen';

  @override
  String get adminProductDaysHelp =>
      'Hoe lang één betaling geldig is. Opnieuw betalen komt bij de resterende tijd.';

  @override
  String get adminProductMinAmount => 'Minimumbedrag';

  @override
  String get adminProductCurrency => 'Valutacode';

  @override
  String get adminPlanId => 'ID';

  @override
  String get adminPlanIdHelp =>
      'Kleine letters, cijfers en koppeltekens. Dit kan later niet worden gewijzigd.';

  @override
  String get adminPlanName => 'Naam';

  @override
  String get adminPlanRank => 'Rang';

  @override
  String get adminPlanRankHelp => 'Een account met meerdere abonnementen krijgt dat met de hoogste rang.';

  @override
  String get adminPlanDefault => 'Standaardabonnement';

  @override
  String get adminPlanDefaultHelp => 'Voor elk account zonder ander abonnement.';

  @override
  String get adminPlanRemindersHelp =>
      'Groepen met dit abonnement kunnen met een melding aan betalen herinneren.';

  @override
  String adminPlanRemoveTitle(String name) {
    return '$name verwijderen?';
  }

  @override
  String adminPlanRemoveBody(String products) {
    return 'De bijbehorende producten verdwijnen ook en kunnen niet meer worden gekocht: $products';
  }

  @override
  String get adminEntitlementGranted => 'Gegeven door een beheerder';

  @override
  String get adminEntitlementRevoked => 'Ingetrokken';

  @override
  String get adminEntitlementForever => 'Geen einddatum';

  @override
  String adminEntitlementUntil(String date) {
    return 'Tot $date';
  }

  @override
  String adminEntitlementEnded(String date) {
    return 'Beëindigd op $date';
  }

  @override
  String get adminEntitlementsEmpty => 'Dit account heeft nog geen abonnementen.';

  @override
  String get adminEntitlementRevoke => 'Intrekken';

  @override
  String adminEntitlementRevokeTitle(String plan) {
    return '$plan intrekken?';
  }

  @override
  String adminEntitlementRevokeBody(String user) {
    return '$user verliest dit abonnement meteen. Dit kan niet ongedaan worden gemaakt.';
  }

  @override
  String get adminEntitlementNote => 'Notitie';

  @override
  String get adminEntitlementGrant => 'Abonnement geven';

  @override
  String get adminPaymentApplied => 'Toegepast';

  @override
  String get adminPaymentUnclaimed => 'Niet opgeëist';

  @override
  String get adminPaymentUnmatched => 'Niet gekoppeld';

  @override
  String get adminPaymentRefunded => 'Terugbetaald';

  @override
  String get adminPaymentsAll => 'Alle';

  @override
  String adminPaymentsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count betalingen',
      one: '1 betaling',
    );
    return '$_temp0';
  }

  @override
  String get adminPaymentsEmpty => 'Geen betalingen.';

  @override
  String get adminPaymentAssigned => 'Abonnement aan het account gegeven.';

  @override
  String get adminPaymentAssign => 'Aan een account geven';

  @override
  String get adminPaymentPickUser => 'Kies een account.';

  @override
  String get errorBillingOff => 'Deze server heeft geen abonnementen.';

  @override
  String get errorAlreadySponsored => 'Een ander lid heeft deze groep al geüpgraded.';

  @override
  String get errorPlanInUse => 'Accounts of producten gebruiken dit abonnement nog.';

  @override
  String get errorPaymentApplied => 'Deze betaling is al toegepast.';

  @override
  String get errorPaymentNotFound =>
      'Nog geen betaling met die ID. Heb je net betaald, probeer het dan over een minuut opnieuw.';

  @override
  String get errorPaymentNoPlan =>
      'Deze betaling past bij geen enkel abonnement. Vraag de serverbeheerder om haar toe te wijzen.';

  @override
  String get errorPaymentRefunded => 'Deze betaling is terugbetaald.';

  @override
  String get errorPayPalSubscribed => 'Je hebt dit abonnement al.';

  @override
  String get errorPayPalUnavailable => 'PayPal is nu niet bereikbaar. Probeer het later opnieuw.';

  @override
  String get errorInvalidPlan => 'Controleer de abonnementsinstellingen: er klopt iets niet.';

  @override
  String errorLimitReceipts(int max) {
    return 'Deze groep heeft de limiet van $max bonfoto\'s bereikt.';
  }

  @override
  String errorLimitRecurring(int max) {
    return 'Deze groep heeft de limiet van $max terugkerende uitgaven bereikt.';
  }

  @override
  String errorLimitJoinedGroups(int max) {
    return 'Je hebt je limiet van $max groepen bereikt.';
  }

  @override
  String errorLimitMembers(int max) {
    return 'Deze groep heeft de limiet van $max personen bereikt.';
  }

  @override
  String errorLimitSponsored(int max) {
    return 'Je abonnement kan maximaal $max groepen upgraden.';
  }

  @override
  String get errorLimitReminders => 'Het abonnement van deze groep bevat geen betalingsherinneringen.';

  @override
  String get errorLimitOther => 'Je hebt een limiet van deze server bereikt.';

  @override
  String get planTitle => 'Abonnement';

  @override
  String get planUnlimited => 'Geen limiet';

  @override
  String planUntil(String date) {
    return 'Tot $date';
  }

  @override
  String get planSettingsHelp => 'Wat deze server voor je bewaart';

  @override
  String get planIntro =>
      'Delen en verrekenen zijn altijd gratis. Een abonnement verandert alleen hoeveel deze server voor je bewaart.';

  @override
  String planUsage(int used, int limit) {
    return '$used van $limit';
  }

  @override
  String planUsed(int used) {
    return '$used in gebruik';
  }

  @override
  String get planLimits => 'Limieten';

  @override
  String get planLimitReceipts => 'Bonfoto\'s per groep';

  @override
  String get planLimitRecurring => 'Terugkerende uitgaven per groep';

  @override
  String get planLimitJoinedGroups => 'Groepen waarin je zit';

  @override
  String get planLimitMembers => 'Personen per groep';

  @override
  String get planLimitSponsored => 'Geüpgradede groepen';

  @override
  String get planLimitReminders => 'Betalingsherinneringen';

  @override
  String get planIncluded => 'Inbegrepen';

  @override
  String get planNotIncluded => 'Niet inbegrepen';

  @override
  String get planGet => 'Abonnement nemen';

  @override
  String get planKofi => 'Ko-fi';

  @override
  String get planKofiHelp =>
      'Koop een abonnement op Ko-fi en voeg de betaling hier toe met de transactie-ID.';

  @override
  String get planPaymentClaim => 'Ko-fi-betaling toevoegen';

  @override
  String get planPaymentClaimHelp => 'Met de transactie-ID van het Ko-fi-ontvangstbewijs.';

  @override
  String get planPaymentClaimField => 'Transactie-ID of betaallink';

  @override
  String get planPaymentClaimAction => 'Betaling toevoegen';

  @override
  String get planPaymentClaimed => 'Betaling toegevoegd';

  @override
  String planPayPalDays(int days) {
    return '$days dagen';
  }

  @override
  String get planPayPalManage => 'PayPal-abonnement beheren';

  @override
  String get planPayPalManageHelp => 'Wijzig of annuleer het op PayPal';

  @override
  String get planPayPalDone => 'Betaling ontvangen. Je abonnement is bijgewerkt.';

  @override
  String get planPayPalPending =>
      'PayPal verwerkt de betaling nog. Je abonnement wordt bijgewerkt zodra die rond is.';

  @override
  String get planPayPalCancelled => 'Betaling geannuleerd';

  @override
  String get planPayPalFailed => 'De PayPal-betaling is niet gelukt.';

  @override
  String groupSponsor(String plan) {
    return 'Deze groep upgraden naar $plan';
  }

  @override
  String groupSponsoredBy(String name) {
    return 'Geüpgraded door $name';
  }

  @override
  String get groupPlanReceipts => 'Bonfoto\'s';

  @override
  String get accountDeletePlayNote =>
      'Een Google Play-abonnement stopt niet met je account. Zeg het eerst op via Google Play.';

  @override
  String get planPlayManage => 'Abonnement beheren';

  @override
  String get planPlayManageHelp => 'Wijzigen of opzeggen via Google Play';

  @override
  String get planPlayFailed => 'Google Play kon de aankoop niet afronden.';

  @override
  String get planPlayPending => 'Je betaling wordt nog verwerkt. Het abonnement begint zodra die rond is.';

  @override
  String get planPlayOnHold =>
      'Je laatste betaling is mislukt. Werk je betaalmethode bij in Google Play om dit abonnement te houden.';

  @override
  String get planPlayHeldElsewhere =>
      'Dit Google Play-account heeft al een abonnement, dat mogelijk bij een ander Balnana-account hoort.';

  @override
  String get planPlayUnavailable => 'Google Play is niet bereikbaar. Probeer het later opnieuw.';

  @override
  String get errorInvalidPurchase => 'Google Play herkent deze aankoop niet.';

  @override
  String get errorPlayOtherAccount =>
      'Dit abonnement hoort bij een ander account. Log daarop in of zeg het op via Google Play.';

  @override
  String get errorPlayUnavailable => 'Google Play is niet bereikbaar. Probeer het zo opnieuw.';

  @override
  String get adminPlayPackage => 'Google Play-pakketnaam';

  @override
  String get adminPlayPackageHelp =>
      'De ID van de app op Google Play. Samen met het serviceaccount hieronder zet dit Google Play-abonnementen aan.';

  @override
  String get adminPlayServiceAccount => 'Google Play-serviceaccount';

  @override
  String get adminPlayServiceAccountHelp =>
      'De JSON-sleutel van een serviceaccount dat in Play Console bestellingen en abonnementen kan bekijken en beheren.';

  @override
  String get adminPlayPushAccount => 'Pub/Sub-pushaccount';

  @override
  String get adminPlayPushAccountHelp =>
      'Het e-mailadres van het serviceaccount waarmee Pub/Sub zijn leveringen ondertekent. Zonder dit komen verlengingen pas binnen als iemand de abonnementspagina opent.';

  @override
  String get adminPayPalClientId => 'PayPal-client-ID';

  @override
  String get adminPayPalClientIdHelp =>
      'Van een REST-app op developer.paypal.com. Laat leeg om PayPal uit te zetten.';

  @override
  String get adminPayPalSecret => 'PayPal-secret';

  @override
  String get adminPayPalWebhookId => 'PayPal-webhook-ID';

  @override
  String adminPayPalWebhook(String url) {
    return 'Voeg aan de PayPal-app een webhook toe voor betalings-, bestellings- en abonnementsgebeurtenissen en vul de ID in: $url';
  }

  @override
  String get adminPayPalSandbox => 'PayPal-sandbox';

  @override
  String get adminPayPalSandboxHelp =>
      'De PayPal-sandbox gebruiken, waar niets echt wordt betaald, met de gegevens van een sandbox-app.';

  @override
  String get adminPayPalRequired => 'PayPal heeft de client-ID, het secret en de webhook-ID samen nodig.';

  @override
  String adminPlayWebhook(String url) {
    return 'Pub/Sub-pusheindpunt, en ook de doelgroep: $url';
  }

  @override
  String get adminProductProvider => 'Betaald via';

  @override
  String get adminProductPlayId => 'Product-ID';

  @override
  String get adminProductPlayIdHelp =>
      'Zoals in Play Console staat. Google Play bepaalt wanneer elke betaling afloopt, dus er zijn geen dagen in te stellen.';

  @override
  String get adminProductPayPalId => 'Plan-ID of naam';

  @override
  String get adminProductPayPalIdHelp =>
      'De ID van een PayPal-abonnementsplan, beginnend met P-. Elke andere naam is een eenmalige betaling van het bedrag hieronder.';

  @override
  String get adminProductWithoutTrial => 'Plan-ID zonder proefperiode';

  @override
  String get adminProductWithoutTrialHelp =>
      'Optioneel. PayPal geeft de gratis proefperiode van een plan aan elk abonnement, dus accounts die er al een hadden, nemen in plaats daarvan dit plan: hetzelfde plan zonder proefperiode, beginnend met P-.';

  @override
  String get adminProductRemoveBody =>
      'Betalingen hiervoor worden niet meer aan accounts toegekend. Lopende abonnementen blijven gelden tot ze eindigen.';

  @override
  String get errorRecentSignIn =>
      'Log voor je veiligheid uit en opnieuw in, en probeer het dan nog een keer.';

  @override
  String get errorTooManyGroups => 'Dat zijn te veel groepen tegelijk.';

  @override
  String get errorInvalidTimeZone => 'De tijdzone van dit apparaat wordt niet herkend.';

  @override
  String get errorInvalidColor => 'Die kleur kan niet worden gebruikt.';

  @override
  String get errorPushOff => 'Deze server verstuurt geen meldingen.';

  @override
  String get refreshFailed => 'Bijwerken is mislukt. Dit is mogelijk verouderd.';

  @override
  String get sharePlanTitle => 'Groepsupgrades';

  @override
  String get sharePlanSettingsHelp => 'Kies welke groepen je met je abonnement upgradet';

  @override
  String get sharePlanHelp =>
      'Een geüpgradede groep krijgt de limieten van je abonnement, voor iedereen erin.';

  @override
  String groupSponsorHelp(String plan) {
    return 'Iedereen in de groep krijgt de limieten van je abonnement $plan.';
  }

  @override
  String get twoFactorTitle => 'Aanmelden in twee stappen';

  @override
  String get twoFactorTotp => 'Authenticator-app';

  @override
  String get twoFactorTotpHelp =>
      'Vraag om een code uit een authenticator-app wanneer je je aanmeldt met je wachtwoord';

  @override
  String get twoFactorConfirmBody => 'Voer je wachtwoord in om te wijzigen hoe je je aanmeldt.';

  @override
  String get twoFactorTotpScan =>
      'Scan deze code met je authenticator-app of typ de sleutel hieronder in de app. Voer daarna de zes cijfers in die de app toont.';

  @override
  String get twoFactorCode => 'Code';

  @override
  String get twoFactorTurnOn => 'Inschakelen';

  @override
  String get twoFactorTurnOff => 'Uitschakelen';

  @override
  String get twoFactorTotpOffBody =>
      'Bij het aanmelden wordt niet meer om een code uit je app gevraagd en je herstelcodes werken niet meer. Voer je wachtwoord in om dit uit te schakelen.';

  @override
  String get twoFactorRecoveryTitle => 'Herstelcodes';

  @override
  String get twoFactorRecoveryBody =>
      'Bewaar ze op een veilige plek. Met elke code kun je je één keer aanmelden als je je authenticator-app niet bij de hand hebt. Ze worden niet opnieuw getoond.';

  @override
  String get twoFactorRecoveryCopied => 'Herstelcodes gekopieerd';

  @override
  String get twoFactorEmail => 'Code per e-mail';

  @override
  String twoFactorEmailHelp(String email) {
    return 'Stuur een code naar $email wanneer je je aanmeldt met je wachtwoord';
  }

  @override
  String get signInCodeTotp => 'Voer de code uit je authenticator-app in.';

  @override
  String get signInCodeEmail => 'Voer de code in die we je per e-mail hebben gestuurd.';

  @override
  String get signInCodeEither =>
      'Voer de code uit je authenticator-app in, of laat er een per e-mail sturen.';

  @override
  String get signInCodeRecoveryHelp => 'Een herstelcode werkt ook.';

  @override
  String get signInCodeSend => 'Stuur me een code per e-mail';

  @override
  String get signInCodeResend => 'Code opnieuw sturen';

  @override
  String get signInCodeSent => 'Er is een code onderweg naar je e-mailadres. De code is 10 minuten geldig.';

  @override
  String get errorInvalidCode => 'Die code klopt niet of is verlopen.';

  @override
  String get adminSectionEnv => 'Omgevingsbestand';

  @override
  String get adminEnvOnly => 'Instellingen alleen uit .env lezen';

  @override
  String get adminEnvOnlyOn =>
      'Aan. De server leest deze instellingen alleen uit het .env-bestand en negeert wat hier is opgeslagen. Wijzig ze in dat bestand en start de server opnieuw.';

  @override
  String get adminEnvOnlyOff =>
      'Uit. Zet BALNANA_ENV_ONLY=true in het .env-bestand van de server om alle instellingen daaruit te lezen en te negeren wat hier is opgeslagen.';

  @override
  String adminEnvOnlyLocked(String key) {
    return 'Alleen $key in het .env-bestand van de server wijzigt dit';
  }

  @override
  String get adminExport => 'Exporteren als .env';

  @override
  String get adminExportHelp =>
      'Download de hier opgeslagen instellingen als regels voor het .env-bestand van de server';

  @override
  String get adminExportBody =>
      'Het bestand bevat alle opgeslagen instellingen, inclusief wachtwoorden en sleutels. Voer het beheerderswachtwoord in om het te downloaden.';

  @override
  String get adminExportDone => 'Instellingen geëxporteerd';

  @override
  String get planCompare => 'Abonnementen vergelijken';

  @override
  String get planCompareHelp => 'De limieten van elke groep volgen het abonnement dat de groep dekt.';

  @override
  String get planCompareFeature => 'Functie';

  @override
  String get planCompareScroll => 'Veeg opzij om alle abonnementen te vergelijken.';

  @override
  String get planCurrent => 'Huidig abonnement';

  @override
  String get groupPasswordTitle => 'Deze groep heeft een wachtwoord';

  @override
  String get groupPasswordBody => 'Voer het in om de groep te openen. Dit apparaat onthoudt het.';

  @override
  String get groupPasswordLockedHelp => 'Open haar en voer het wachtwoord in.';

  @override
  String get groupPassword => 'Groepswachtwoord';

  @override
  String get groupUnlock => 'Groep openen';

  @override
  String get groupPasswordWrong => 'Dat wachtwoord klopt niet.';

  @override
  String get groupPasswordOnHelp => 'Aan. De link alleen opent de groep niet meer.';

  @override
  String get groupPasswordOffHelp => 'Uit. Vraag om een wachtwoord voordat de link de groep opent.';

  @override
  String get groupPasswordSet => 'Wachtwoord instellen';

  @override
  String get groupPasswordChange => 'Wachtwoord wijzigen';

  @override
  String get groupPasswordNew => 'Nieuw wachtwoord';

  @override
  String get groupPasswordRemove => 'Verwijderen';

  @override
  String get groupPasswordHelp =>
      'Wie de groep via de link opent, voert het één keer per apparaat in, ook wie al in de groep zit. Deel het los van de link.';

  @override
  String get groupPasswordMembersHelp => 'Leden die met hun account zijn ingelogd hebben het niet nodig.';

  @override
  String get groupPasswordSetDone => 'Wachtwoord opgeslagen';

  @override
  String get groupPasswordRemoved => 'Wachtwoord verwijderd';

  @override
  String get errorPasswordRequired => 'Deze groep vraagt om haar wachtwoord.';

  @override
  String get errorLinkClosed =>
      'Alleen mensen die per e-mail zijn uitgenodigd kunnen lid worden van deze groep. Vraag een lid om je uit te nodigen.';

  @override
  String get joinLinkClosedTitle => 'Lid worden via de link staat uit';

  @override
  String get errorNoPassword => 'Deze groep heeft geen wachtwoord meer.';

  @override
  String activityGroupPasswordSet(String who) {
    return '$who heeft het groepswachtwoord ingesteld';
  }

  @override
  String activityGroupPasswordRemoved(String who) {
    return '$who heeft het groepswachtwoord verwijderd';
  }

  @override
  String get termsTitle => 'Servicevoorwaarden';

  @override
  String get termsAgreement =>
      'Door een account aan te maken, ga je akkoord met de servicevoorwaarden en het privacybeleid.';

  @override
  String get planTermsHelp =>
      'Door te betalen ga je akkoord met de servicevoorwaarden, ook met de regels voor opzeggen en terugbetalen.';

  @override
  String get adminTermsUrl => 'Link naar servicevoorwaarden';

  @override
  String get adminTermsUrlHelp =>
      'Je servicevoorwaarden, gelinkt waar mensen zich aanmelden en een abonnement nemen. Als je dit leeg laat, toont de app geen voorwaarden.';

  @override
  String get adminSectionIos => 'iOS-app';

  @override
  String get adminSectionIosBody =>
      'De iOS-app logt in met Apple en verkoopt abonnementen via de App Store voor de bundle-ID die hier is ingesteld.';

  @override
  String get adminAppleBundleId => 'iOS-bundle-ID';

  @override
  String get adminAppleBundleIdHelp =>
      'De bundle-ID van de iOS-app, zoals com.balnana.app. Hiermee gaat \'Log in met Apple\' aan in die app en, met facturering, App Store-abonnementen.';

  @override
  String get adminAppleTeamId => 'Apple-team-ID';

  @override
  String get adminAppleTeamIdHelp =>
      'De team-ID van het Apple-ontwikkelaarsaccount dat de iOS-app ondertekent, zoals A1B2C3D4E5. De app met de bundle-ID hierboven (com.balnana.app als die leeg is) opent dan de links van deze server.';

  @override
  String get adminAppStoreSandbox => 'Sandboxaankopen uit de App Store accepteren';

  @override
  String get adminAppStoreSandboxHelp =>
      'Accepteer ook aankopen uit de App Store-sandbox, waar TestFlight, Xcode en App Review kopen zonder te betalen. Nodig zolang Apple de app beoordeelt.';

  @override
  String adminAppStoreWebhook(String url) {
    return 'URL voor App Store Server Notifications V2, voor App Store Connect: $url';
  }

  @override
  String get planAppStoreManageHelp => 'Wijzig of annuleer het in de App Store';

  @override
  String get planAppStoreFailed => 'De App Store kon de aankoop niet voltooien.';

  @override
  String get planAppStorePending => 'De aankoop wacht op goedkeuring. Het abonnement begint zodra die er is.';

  @override
  String get planAppStoreUnavailable => 'Kan de App Store niet bereiken. Probeer het later opnieuw.';

  @override
  String get planAppStoreRenewal =>
      'De betaling wordt bij bevestiging via je Apple ID afgeschreven. Het abonnement wordt automatisch verlengd, tenzij je het minstens 24 uur voor het einde van de huidige periode opzegt. Beheer of annuleer het in je App Store-accountinstellingen.';

  @override
  String get planRestore => 'Aankopen herstellen';

  @override
  String get planRestoreHelp => 'Haal een abonnement terug dat met deze Apple ID is gekocht';

  @override
  String get planRestoreNone => 'Er is geen abonnement om te herstellen op deze Apple ID.';

  @override
  String get errorInvalidAppStorePurchase => 'De App Store herkent deze aankoop niet.';

  @override
  String get errorAppStoreOtherAccount =>
      'Dit abonnement hoort bij een ander account. Log daar in, of annuleer het in de App Store.';

  @override
  String get signInWithAppleFailed => 'Inloggen met Apple is niet afgerond. Probeer het opnieuw.';

  @override
  String get accountDeleteAppStoreNote =>
      'Een App Store-abonnement stopt niet met je account. Annuleer het eerst in de App Store.';

  @override
  String get adminProductAppStoreIdHelp =>
      'Zoals in App Store Connect staat, voor een automatisch verlengbaar abonnement. De App Store zegt wanneer elke betaling afloopt, dus er zijn geen dagen in te stellen.';

  @override
  String get viewOnlyLive => 'Alleen bekijken · Altijd actueel';

  @override
  String viewOnlyAsOf(String date) {
    return 'Alleen bekijken · Stand van $date';
  }

  @override
  String get viewRefresh => 'Vernieuwen';

  @override
  String get viewBalances => 'Saldi';

  @override
  String get viewEmptyBody => 'Uitgaven die aan de groep worden toegevoegd, verschijnen hier.';

  @override
  String get viewMissingTitle => 'Deze link werkt niet';

  @override
  String get viewMissingBody =>
      'Hij is uitgezet, of de groep is verwijderd. Vraag iemand in de groep om een nieuwe link.';

  @override
  String get viewExpiredTitle => 'Deze link is verlopen';

  @override
  String get viewExpiredBody => 'Vraag iemand in de groep om een nieuwe link.';

  @override
  String get viewPausedTitle => 'Deze link is gepauzeerd';

  @override
  String get viewPausedBody =>
      'Het abonnement van de groep bevat nu geen alleen-bekijkenlinks. De link werkt weer zodra dat wel zo is.';

  @override
  String get planLimitViewLink => 'Alleen-bekijkenlink';

  @override
  String get adminPlanViewLinkHelp =>
      'Groepen met dit abonnement kunnen een link delen waarmee iedereen de groep kan bekijken, zonder in te loggen.';

  @override
  String get errorLimitViewLink => 'Het abonnement van deze groep bevat geen alleen-bekijkenlink.';

  @override
  String get errorViewLinkExists => 'Deze groep heeft al een alleen-bekijkenlink.';

  @override
  String get errorInvalidShow => 'Een alleen-bekijkenlink moet saldi, uitgaven of statistieken tonen.';

  @override
  String get errorInvalidExpiry => 'Kies een einddatum in de toekomst.';

  @override
  String get viewLinkTitle => 'Alleen-bekijkenlink';

  @override
  String get viewLinkHelp => 'Laat iedereen de groep zien zonder lid te worden';

  @override
  String get viewLinkIntro =>
      'Iedereen met deze link kan de groep bekijken, zonder account en zonder lid te worden. Ze kunnen niets wijzigen. Een groep heeft steeds één link.';

  @override
  String get viewLinkCopied => 'Link gekopieerd. Iedereen die hem heeft, kan deze groep bekijken.';

  @override
  String get viewLinkNeedsPlan => 'Vereist een hoger abonnement';

  @override
  String get viewLinkNeedsPlanHelp => 'Het abonnement van deze groep bevat geen alleen-bekijkenlink.';

  @override
  String get viewLinkKind => 'Bijwerken';

  @override
  String get viewLinkLive => 'Altijd actueel';

  @override
  String get viewLinkLiveHelp => 'Toont de groep zoals die is wanneer iemand hem opent.';

  @override
  String get viewLinkSnapshot => 'Momentopname';

  @override
  String get viewLinkSnapshotHelp => 'Toont de groep zoals die nu is, en verandert nooit.';

  @override
  String viewLinkSnapshotOf(String date) {
    return 'Momentopname van $date';
  }

  @override
  String get viewLinkSnapshotMade =>
      'Latere wijzigingen zijn niet te zien. Zet deze link uit en maak een nieuwe om ze te tonen.';

  @override
  String get viewLinkShows => 'Wat hij toont';

  @override
  String get viewLinkShowNotes => 'Notities bij uitgaven';

  @override
  String get viewLinkShowPlaces => 'Locaties van uitgaven';

  @override
  String get viewLinkShowReceipts => 'Bonnetjesfoto’s';

  @override
  String get viewLinkReceiptsLiveOnly => 'Alleen altijd actuele links kunnen bonnetjesfoto’s tonen.';

  @override
  String get viewLinkSnapshotKeepsShown =>
      'Een momentopname bewaart dit alleen zolang het aan staat. Eenmaal uitgezet kan het niet meer aan.';

  @override
  String get viewLinkExpiry => 'Geldig tot';

  @override
  String get viewLinkNoExpiry => 'Geldig tot hij wordt uitgezet';

  @override
  String viewLinkExpiresOn(String date) {
    return 'Einde van $date';
  }

  @override
  String get viewLinkClearExpiry => 'Einddatum verwijderen';

  @override
  String get viewLinkCreate => 'Link maken';

  @override
  String get viewLinkPausedHelp =>
      'Niemand kan hem openen tot het abonnement van de groep weer alleen-bekijkenlinks bevat.';

  @override
  String viewLinkQrLabel(String group) {
    return 'QR-code van de alleen-bekijkenlink naar $group';
  }

  @override
  String viewLinkLastOpened(String date) {
    return 'Laatst geopend op $date';
  }

  @override
  String get viewLinkNeverOpened => 'Nog niet geopend';

  @override
  String get viewLinkTurnOff => 'Link uitzetten';

  @override
  String get viewLinkTurnOffHelp => 'Hij werkt dan niet meer. Een nieuwe link krijgt een ander adres.';

  @override
  String get viewLinkTurnOffTitle => 'Alleen-bekijkenlink uitzetten?';

  @override
  String get viewLinkTurnOffBody =>
      'Wie hem heeft, kan de groep niet meer bekijken. Dit kan niet ongedaan worden gemaakt.';

  @override
  String activityViewLinkCreated(String who) {
    return '$who heeft een alleen-bekijkenlink gemaakt';
  }

  @override
  String activityViewLinkChanged(String who) {
    return '$who heeft de alleen-bekijkenlink gewijzigd';
  }

  @override
  String activityViewLinkRevoked(String who) {
    return '$who heeft de alleen-bekijkenlink uitgezet';
  }

  @override
  String get planView => 'Abonnementen bekijken';

  @override
  String get planHeroTitle => 'Doe meer met een abonnement';

  @override
  String get planHeroShare => 'Eén persoon upgradet, de hele groep profiteert';

  @override
  String planHeroShareCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Upgrade tot $count groepen voor iedereen erin',
      one: 'Upgrade 1 groep voor iedereen erin',
    );
    return '$_temp0';
  }

  @override
  String get planHeroShareUnlimited => 'Upgrade zoveel groepen als je wilt voor iedereen erin';

  @override
  String planBenefits(String plan) {
    return 'Wat $plan toevoegt';
  }

  @override
  String planUpgradeTo(String plan) {
    return 'Upgraden naar $plan';
  }

  @override
  String planBuy(String plan) {
    return '$plan kopen';
  }

  @override
  String planPeriodMonths(int months) {
    String _temp0 = intl.Intl.pluralLogic(
      months,
      locale: localeName,
      other: '$months maanden',
      one: '1 maand',
    );
    return '$_temp0';
  }

  @override
  String planPeriodYears(int years) {
    String _temp0 = intl.Intl.pluralLogic(years, locale: localeName, other: '$years jaar', one: '1 jaar');
    return '$_temp0';
  }

  @override
  String get planAutoRenews => 'Abonnement, wordt automatisch verlengd';

  @override
  String get planOnceNote => 'Eenmalige betaling, wordt niet verlengd';

  @override
  String get planPriceAtPayPal => 'PayPal toont de prijs';

  @override
  String get planCancelAnytime => 'Altijd opzegbaar.';

  @override
  String get planFreeForever => 'Delen en verrekenen zijn altijd gratis.';

  @override
  String get planSupports => 'Betaalde abonnementen houden deze server draaiende.';

  @override
  String get planKofiBuy => 'Kopen op Ko-fi';

  @override
  String planUsageNow(String plan) {
    return 'Je gebruik ($plan)';
  }

  @override
  String get planPriceAtKofi => 'Ko-fi toont de prijs';

  @override
  String get adminProductDisplayPrice => 'Getoonde prijs';

  @override
  String get adminProductDisplayPriceHelp =>
      'Staat op de abonnementspagina, bijvoorbeeld US\$5. Verandert niet wat er wordt afgeschreven of hoe betalingen worden gekoppeld. Leeg gelaten wordt het bedrag hierboven getoond.';

  @override
  String adminProductShownPrice(String price) {
    return 'Getoond als $price';
  }
}
