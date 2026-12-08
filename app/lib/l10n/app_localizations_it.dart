// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get appTitle => 'Balnana';

  @override
  String get commonCancel => 'Annulla';

  @override
  String get commonRetry => 'Riprova';

  @override
  String get offlineBar =>
      'Offline. Mostra ciò che questo dispositivo ha salvato; nuove spese e pagamenti verranno caricati alla riconnessione.';

  @override
  String get getAppBar =>
      'Scarica l\'app Android per un accesso più rapido e un widget nella schermata Home.';

  @override
  String get getAppAction => 'Scarica';

  @override
  String get getAppDismiss => 'Chiudi';

  @override
  String offlinePending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementi in attesa di caricamento.',
      one: '1 elemento in attesa di caricamento.',
    );
    return '$_temp0';
  }

  @override
  String get pendingSaved => 'Salvato su questo dispositivo. Verrà caricato quando tornerai online.';

  @override
  String get pendingWaiting => 'In attesa di caricamento';

  @override
  String pendingRefused(String error) {
    return 'Non caricato: $error';
  }

  @override
  String get pendingDiscard => 'Elimina';

  @override
  String get offlineNoReceipt =>
      'Una foto della ricevuta non può essere salvata offline. Rimuovi la foto per salvare la spesa ora, o riprova quando sarai di nuovo online.';

  @override
  String get commonSave => 'Salva';

  @override
  String get commonClear => 'Cancella';

  @override
  String get iconChoose => 'Scegli un\'icona';

  @override
  String get iconNone => 'Nessuna icona';

  @override
  String get iconSearchHint => 'Cerca o digita un\'emoji';

  @override
  String get iconUseTyped => 'Usa questa emoji';

  @override
  String get iconNoMatch => 'Nessuna icona corrisponde. Digita un\'emoji per usarla.';

  @override
  String get iconSectionTravel => 'Viaggi e luoghi';

  @override
  String get iconSectionFood => 'Cibo e bevande';

  @override
  String get iconSectionActivities => 'Attività';

  @override
  String get iconSectionHome => 'Casa e bollette';

  @override
  String get iconSectionPeople => 'Persone';

  @override
  String get iconSectionNature => 'Animali e natura';

  @override
  String get iconSectionObjects => 'Soldi e oggetti';

  @override
  String get iconSectionSymbols => 'Simboli';

  @override
  String get commonRemove => 'Rimuovi';

  @override
  String get commonUndo => 'Annulla';

  @override
  String get someone => 'Qualcuno';

  @override
  String get errorTooLarge => 'Il file è troppo grande per essere inviato al server.';

  @override
  String get errorBusy => 'Il server è occupato. Riprova tra poco.';

  @override
  String get errorTimeout => 'L\'invio ha richiesto troppo tempo. Controlla la connessione e riprova.';

  @override
  String get errorBadOrigin =>
      'Il server non accetta accessi da questo indirizzo. Chi lo gestisce dovrebbe controllare l\'URL pubblico.';

  @override
  String get errorInvalidCategory => 'La categoria è stata eliminata nel frattempo. Scegline un\'altra.';

  @override
  String get errorBuiltinCategory => 'Le categorie predefinite si possono solo nascondere.';

  @override
  String get errorUnknownMember =>
      'Una persona indicata qui non fa più parte del gruppo. Ricarica e riprova.';

  @override
  String get errorNoPayers => 'Scegli chi ha pagato.';

  @override
  String get errorPayerTotal => 'La somma di quanto ha pagato ciascuno deve corrispondere all\'importo.';

  @override
  String get errorPayerTooSmall =>
      'La quota pagata da qualcuno equivale a zero nella valuta del gruppo. Controlla gli importi.';

  @override
  String get errorInvalidNote => 'La nota è troppo lunga o contiene caratteri che non si possono salvare.';

  @override
  String get errorInvalidDate => 'La data non è compresa nell\'intervallo consentito.';

  @override
  String get errorGeneric => 'Qualcosa è andato storto. Riprova.';

  @override
  String get errorNetwork => 'Impossibile raggiungere il server. Controlla la connessione.';

  @override
  String get errorNotFound => 'Non esiste più.';

  @override
  String get errorRequired => 'Obbligatorio';

  @override
  String get errorInvalidName => 'Inserisci un nome di massimo 100 caratteri.';

  @override
  String get errorDuplicateName => 'Una persona in questo gruppo ha già questo nome.';

  @override
  String get errorTooManyMembers => 'Il gruppo ha raggiunto il numero massimo di persone.';

  @override
  String get errorTooManyCategories => 'Il gruppo ha raggiunto il numero massimo di categorie.';

  @override
  String get errorDuplicateCategory => 'Questo gruppo ha già una categoria con questo nome.';

  @override
  String get errorInvalidCurrency => 'Inserisci il codice valuta di tre lettere, ad esempio USD.';

  @override
  String get errorInvalidTitle => 'Inserisci un titolo di massimo 200 caratteri.';

  @override
  String get errorInvalidLocation =>
      'Inserisci il nome di un luogo su una sola riga, di massimo 200 caratteri.';

  @override
  String get errorInvalidSymbol => 'Inserisci un simbolo di massimo 8 caratteri.';

  @override
  String get errorInvalidEmoji => 'Scegli una sola emoji come icona.';

  @override
  String get errorMemberHasBalance => 'Prima di rimuovere questa persona, regolate i conti.';

  @override
  String get errorVersionConflict =>
      'Qualcun altro ha modificato questa spesa mentre la stavi modificando. Ricarica per vedere le modifiche.';

  @override
  String get errorSignInRequired => 'Accedi per farlo.';

  @override
  String get errorRateLimited => 'Troppe richieste. Aspetta un minuto e riprova.';

  @override
  String get errorNotAMember => 'Non fai ancora parte di questo gruppo.';

  @override
  String get errorNotAllowed => 'Non hai il permesso di farlo.';

  @override
  String get errorLinkGroupsOff => 'Questo server non permette di aprire i gruppi usando solo un link.';

  @override
  String get errorMemberClaimed => 'Qualcuno è già entrato come questa persona.';

  @override
  String get errorMemberLeft => 'Una persona di questo gruppo lo ha lasciato.';

  @override
  String get errorInvalidEmail => 'Inserisci un indirizzo email.';

  @override
  String get errorInvalidPassword => 'Usa da 8 a 200 caratteri.';

  @override
  String get errorEmailTaken => 'Esiste già un account con questo indirizzo email. Accedi.';

  @override
  String get errorSignupClosed => 'Questo server non accetta nuovi account.';

  @override
  String get errorInvalidCredentials => 'Email e password non corrispondono.';

  @override
  String get errorWrongPassword => 'La password attuale non è corretta.';

  @override
  String get errorAccountsOff => 'Questo server non usa account.';

  @override
  String get errorInvalidAmount => 'Inserisci un importo maggiore di zero.';

  @override
  String get errorTooManyDecimals => 'La valuta non consente così tante cifre decimali.';

  @override
  String get errorAmountTooLarge => 'L\'importo è troppo alto.';

  @override
  String get errorNoShares => 'Scegli almeno una persona con cui dividere la spesa.';

  @override
  String get errorInvalidShare => 'Ogni quota deve essere un numero.';

  @override
  String get errorExactTotal => 'Gli importi devono corrispondere al totale.';

  @override
  String get errorPayersTotal => 'La somma di quanto hanno pagato tutti deve corrispondere al totale.';

  @override
  String get categoryFood => 'Cibo e bevande';

  @override
  String get categoryGroceries => 'Spesa';

  @override
  String get categoryTransport => 'Trasporti';

  @override
  String get categoryTravel => 'Viaggi';

  @override
  String get categoryLodging => 'Alloggio';

  @override
  String get categoryRent => 'Affitto';

  @override
  String get categoryUtilities => 'Utenze';

  @override
  String get categoryEntertainment => 'Divertimento';

  @override
  String get categoryShopping => 'Acquisti';

  @override
  String get categoryHealth => 'Salute';

  @override
  String get categoryGifts => 'Regali';

  @override
  String get categoryTransfer => 'Trasferimento';

  @override
  String get categoryOther => 'Altro';

  @override
  String get groupNew => 'Nuovo gruppo';

  @override
  String get groupSwitch => 'Cambia gruppo';

  @override
  String get groupReorder => 'Trascina per riordinare';

  @override
  String get groupCreate => 'Crea gruppo';

  @override
  String groupMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count persone',
      one: '1 persona',
    );
    return '$_temp0';
  }

  @override
  String pillOwed(String amount) {
    return 'Ti devono $amount';
  }

  @override
  String pillOwe(String amount) {
    return 'Devi $amount';
  }

  @override
  String get pillSettled => 'Tutto saldato';

  @override
  String get groupMissingTitle => 'Gruppo non trovato';

  @override
  String get groupMissingBody =>
      'Il gruppo è stato eliminato o il suo link è stato reimpostato. Chiedi a qualcuno del gruppo il nuovo link.';

  @override
  String get groupLockedTitle => 'Questo gruppo è bloccato';

  @override
  String get groupLockedBody => 'Aprilo per accedere o inserire la sua password.';

  @override
  String get groupForget => 'Rimuovi da questo dispositivo';

  @override
  String get groupLinkOtherServer =>
      'Questo link appartiene a un altro server. Collegati a quel server per aprirlo.';

  @override
  String get openLinkTitle => 'Apri un link di gruppo';

  @override
  String get openLinkBody => 'Incolla un link che qualcuno ha condiviso con te per entrare nel suo gruppo.';

  @override
  String get openLinkLabel => 'Link del gruppo';

  @override
  String get openLinkAction => 'Apri';

  @override
  String get openLinkInvalid => 'Questo non sembra un link di gruppo Balnana.';

  @override
  String get groupName => 'Nome del gruppo';

  @override
  String get groupNameHint => 'Viaggio a Lisbona';

  @override
  String get groupCurrency => 'Valuta';

  @override
  String get groupCurrencyHelp =>
      'Tutte le spese del gruppo useranno questa valuta. In seguito non potrai cambiarla.';

  @override
  String groupCurrencyHelpNamed(String name) {
    return '$name. Tutte le spese del gruppo useranno questa valuta. In seguito non potrai cambiarla.';
  }

  @override
  String get currencyChoose => 'Scegli una valuta';

  @override
  String get currencySearchHint => 'Cerca per codice o nome';

  @override
  String get currencySuggested => 'Suggerite';

  @override
  String get currencyAll => 'Tutte le valute';

  @override
  String currencyUseTyped(String code) {
    return 'Usa $code';
  }

  @override
  String get currencyNoMatch => 'Nessuna valuta corrisponde. Digita il codice di tre lettere per usarla.';

  @override
  String get groupSymbol => 'Simbolo';

  @override
  String get groupSymbolChoose => 'Scegli un simbolo';

  @override
  String groupSymbolExample(String example) {
    return 'Gli importi saranno mostrati così: $example';
  }

  @override
  String get groupColor => 'Colore';

  @override
  String colorSwatch(int number, int count) {
    return 'Colore $number di $count';
  }

  @override
  String get groupPeople => 'Persone';

  @override
  String get groupYourName => 'Il tuo nome';

  @override
  String groupPersonName(int number) {
    return 'Persona $number';
  }

  @override
  String get groupAddPerson => 'Aggiungi persona';

  @override
  String get groupPeopleHelp =>
      'Potrai aggiungere altre persone in seguito, oppure potranno unirsi tramite il link.';

  @override
  String get identityTitle => 'Chi sei?';

  @override
  String get identityBody =>
      'Scegli il tuo nome così Balnana può mostrarti quanto devi. Solo questo dispositivo lo ricorderà.';

  @override
  String get identityNew => 'Sono una persona nuova';

  @override
  String get identityNewTitle => 'Unisciti a questo gruppo';

  @override
  String get identityJoin => 'Entra';

  @override
  String get identityChange => 'Chi sei';

  @override
  String get identityNone => 'Non hai ancora scelto';

  @override
  String get memberName => 'Nome';

  @override
  String memberYou(String name) {
    return '$name (tu)';
  }

  @override
  String get memberAdd => 'Aggiungi persona';

  @override
  String get memberAddTitle => 'Aggiungi una persona';

  @override
  String get memberRename => 'Rinomina';

  @override
  String get paymentDetailCopy => 'Copia';

  @override
  String get errorNothingOwed => 'Ora non ti deve niente.';

  @override
  String get memberRenameTitle => 'Rinomina';

  @override
  String memberRemoveTitle(String name) {
    return 'Rimuovere $name?';
  }

  @override
  String get memberRemoveBody => 'Le sue spese e il suo saldo resteranno nel gruppo.';

  @override
  String get groupLinkCopied => 'Link copiato. Chiunque lo abbia può aprire questo gruppo.';

  @override
  String get groupShare => 'Condividi link';

  @override
  String groupShareMessage(String group) {
    return 'Unisciti a $group su Balnana per dividere le spese insieme.';
  }

  @override
  String get groupSettings => 'Impostazioni del gruppo';

  @override
  String get groupEdit => 'Modifica gruppo';

  @override
  String get groupSharing => 'Condivisione';

  @override
  String get groupCopyLink => 'Copia link';

  @override
  String get groupShareLink => 'Condividi il link del gruppo';

  @override
  String groupQrLabel(String group) {
    return 'Codice QR del link a $group';
  }

  @override
  String get groupCopyLinkHelp => 'Chiunque abbia il link può vedere e modificare questo gruppo.';

  @override
  String get groupCopyLinkHelpAccounts =>
      'Chi ha il link può chiedere di unirsi dopo aver effettuato l\'accesso.';

  @override
  String get groupLinkClosedHelp => 'Unirsi tramite link è disattivato. Invita via email.';

  @override
  String get linkAccessTitle => 'Accessibile a chiunque abbia il link';

  @override
  String get linkAccessHelp => 'Consenti di vedere e modificare senza un account';

  @override
  String get linkClosedTitle => 'Blocca l\'accesso tramite link';

  @override
  String get linkClosedHelp => 'Possono entrare solo i membri attuali e chi è invitato via email';

  @override
  String get groupFeatures => 'Funzioni';

  @override
  String get groupFeaturesHelp =>
      'Se disattivato, non si può aggiungere alle spese. Quello che c\'è già resta.';

  @override
  String get groupFeatureForeign => 'Altre valute';

  @override
  String get groupFeatureForeignHelp => 'Spese pagate in una valuta diversa da quella del gruppo';

  @override
  String get groupFeatureRecurring => 'Spese ricorrenti';

  @override
  String get groupFeatureRecurringHelp =>
      'Aggiunte secondo una programmazione. Se disattivato, le programmazioni aspettano';

  @override
  String get groupFeaturePlaces => 'Luoghi';

  @override
  String get groupFeaturePlacesHelp => 'Dove è stata fatta una spesa';

  @override
  String get groupFeatureReceipts => 'Ricevute';

  @override
  String get groupFeatureReceiptsHelp => 'Una foto della ricevuta';

  @override
  String get errorFeatureOff =>
      'Questo gruppo l\'ha disattivato. Si può riattivare nelle impostazioni del gruppo.';

  @override
  String get resetLinkTitle => 'Reimposta link';

  @override
  String get resetLinkHelp => 'Crea un nuovo link; quello vecchio smetterà di funzionare';

  @override
  String get resetLinkBody =>
      'Il link attuale smetterà di funzionare per tutti. Condividi il nuovo link con chi deve mantenere l\'accesso.';

  @override
  String get resetLinkAction => 'Reimposta';

  @override
  String get resetLinkDone => 'Link reimpostato. Condividi quello nuovo.';

  @override
  String get groupThisDevice => 'Questo dispositivo';

  @override
  String get groupData => 'Dati';

  @override
  String get categoriesTitle => 'Categorie';

  @override
  String get categoriesHelp => 'Aggiungine di tue o nascondi quelle che non usi';

  @override
  String get categoriesOwn => 'Personalizzate per il gruppo';

  @override
  String get categoriesOwnEmpty => 'Non ci sono ancora categorie personalizzate per il gruppo.';

  @override
  String get categoriesBuiltIn => 'Predefinite';

  @override
  String get categoriesBuiltInHelp =>
      'Le categorie nascoste non saranno proposte per le nuove spese. Le spese che già le usano le manterranno.';

  @override
  String get categoryAdd => 'Aggiungi categoria';

  @override
  String get categoryEdit => 'Modifica categoria';

  @override
  String get categoryName => 'Nome';

  @override
  String get categoryDelete => 'Elimina categoria';

  @override
  String categoryDeleteTitle(String name) {
    return 'Eliminare $name?';
  }

  @override
  String get categoryDeleteBody => 'Le spese di questa categoria non avranno più una categoria.';

  @override
  String get categoryDeleteAction => 'Elimina';

  @override
  String get exportCsv => 'Esporta come CSV';

  @override
  String get exportCsvHelp => 'Tutte le spese e i pagamenti, in un foglio di calcolo';

  @override
  String get exportCsvDone => 'Esportato';

  @override
  String get forgetTitle => 'Rimuovi da questo dispositivo';

  @override
  String get forgetHelp => 'Il gruppo resterà sul server per tutti gli altri';

  @override
  String get forgetBody => 'Potrai riaprirlo usando il link.';

  @override
  String get groupYou => 'Tu';

  @override
  String get leaveTitle => 'Lascia il gruppo';

  @override
  String get leaveHelp => 'Le tue spese resteranno; potrai rientrare con il link';

  @override
  String get leaveBody =>
      'Il gruppo scomparirà dal tuo elenco. Le tue spese e il tuo saldo resteranno nel gruppo.';

  @override
  String get leaveAction => 'Esci';

  @override
  String get tabExpenses => 'Spese';

  @override
  String get heroWhoTitle => 'Chi sei in questo gruppo?';

  @override
  String get heroWhoBody => 'Scegli il tuo nome per vedere quanto devi e quanto ti devono.';

  @override
  String get heroWhoAction => 'Scegli';

  @override
  String get heroJoinTitle => 'Stai visualizzando questo gruppo';

  @override
  String get heroJoinBody => 'Entra per aggiungere spese e vedere quanto devi.';

  @override
  String get joinAction => 'Entra';

  @override
  String get heroOwed => 'Ti devono';

  @override
  String get heroOwe => 'Devi';

  @override
  String get heroSettled => 'Hai saldato tutto';

  @override
  String heroYouAre(String name) {
    return 'Sei $name';
  }

  @override
  String get expenseAdd => 'Aggiungi spesa';

  @override
  String shortcutAddExpense(String group) {
    return 'Spesa in $group';
  }

  @override
  String get widgetPickGroup => 'Quale gruppo mostrare?';

  @override
  String get widgetNoGroups => 'Apri Balnana e aggiungi prima un gruppo.';

  @override
  String get expensesEmptyTitle => 'Ancora nessuna spesa';

  @override
  String get expensesEmptyBody => 'Aggiungi la prima spesa: Balnana calcolerà chi deve a chi.';

  @override
  String get expensesSearchHint => 'Cerca tra titoli, note e luoghi';

  @override
  String get searchClear => 'Cancella ricerca';

  @override
  String get expensesNoMatchTitle => 'Nessun risultato';

  @override
  String get expensesNoMatchBody => 'Prova altre parole o riduci i filtri.';

  @override
  String get filterAnyone => 'Tutti';

  @override
  String get filterAnyCategory => 'Tutte le categorie';

  @override
  String get filterClear => 'Cancella filtri';

  @override
  String get periodAll => 'Sempre';

  @override
  String get periodThisMonth => 'Questo mese';

  @override
  String get periodLastMonth => 'Mese scorso';

  @override
  String get periodThisYear => 'Quest\'anno';

  @override
  String get periodPickDays => 'Scegli le date…';

  @override
  String get statsTitle => 'Spese';

  @override
  String get statsTotal => 'Totale speso';

  @override
  String statsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count spese', one: '1 spesa');
    return '$_temp0';
  }

  @override
  String get statsByCategory => 'Per categoria';

  @override
  String get statsByMember => 'Pagato e quota per persona';

  @override
  String get statsPaid => 'Pagato';

  @override
  String get statsShare => 'Quota';

  @override
  String get statsByMonth => 'Per mese';

  @override
  String get statsNoCategory => 'Nessuna categoria';

  @override
  String get statsEmptyTitle => 'Nessuna spesa';

  @override
  String get statsEmptyBody => 'Non ci sono spese in questo periodo.';

  @override
  String get dateToday => 'Oggi';

  @override
  String get dateYesterday => 'Ieri';

  @override
  String expensePaidBy(String name, String amount) {
    return '$name ha pagato $amount';
  }

  @override
  String expensePaidByMany(int count, String amount) {
    return '$count persone hanno pagato $amount';
  }

  @override
  String expensePaidByName(String name) {
    return '$name ha pagato';
  }

  @override
  String expensePaidByManyNames(int count) {
    return '$count persone hanno pagato';
  }

  @override
  String expenseReceivedBy(String name, String amount) {
    return '$name ha ricevuto $amount';
  }

  @override
  String expenseReceivedByName(String name) {
    return '$name ha ricevuto';
  }

  @override
  String expenseReceivedByManyNames(int count) {
    return '$count persone hanno ricevuto';
  }

  @override
  String expenseReceivedByMany(int count, String amount) {
    return '$count persone hanno ricevuto $amount';
  }

  @override
  String get transactionRefund => 'Rimborso';

  @override
  String get transactionIncome => 'Entrata';

  @override
  String expenseDeleted(String title) {
    return 'Eliminata “$title”';
  }

  @override
  String get expenseNew => 'Nuova spesa';

  @override
  String get expenseEdit => 'Modifica spesa';

  @override
  String get expenseDelete => 'Elimina';

  @override
  String get expenseAmount => 'Importo';

  @override
  String get expenseTitle => 'A cosa si riferisce?';

  @override
  String get expenseTitleHint => 'Cena, biglietti, taxi…';

  @override
  String get expenseAmountFromPayers => 'Totale pagato da tutti';

  @override
  String expensePaidIn(String currency) {
    return 'Pagato in $currency';
  }

  @override
  String expenseRate(String from, String to) {
    return '1 $from in $to';
  }

  @override
  String expenseInGroupCurrency(String currency) {
    return 'Totale in $currency';
  }

  @override
  String expenseForeignHelp(String currency) {
    return 'I saldi restano in $currency. Inserisci il tasso di cambio o l\'importo ottenuto, ad esempio quello riportato sull\'estratto conto.';
  }

  @override
  String expenseRateFrom(String source, String date) {
    return 'Tasso da $source, $date.';
  }

  @override
  String get expenseNote => 'Nota';

  @override
  String get expenseNoteHint => 'Facoltativa';

  @override
  String get expenseLocation => 'Luogo';

  @override
  String get expenseLocationHint => 'Dov\'era? (facoltativo)';

  @override
  String get locationPickOnMap => 'Scegli sulla mappa';

  @override
  String get locationUseCurrent => 'Usa la posizione attuale';

  @override
  String get locationFinding => 'Sto rilevando la tua posizione…';

  @override
  String get locationChange => 'Cambia sulla mappa';

  @override
  String get locationRemovePin => 'Rimuovi segnaposto';

  @override
  String get locationOpenInMaps => 'Apri nelle mappe';

  @override
  String get locationPickTitle => 'Scegli un luogo';

  @override
  String get locationPickHint => 'Tocca la mappa per aggiungere un segnaposto';

  @override
  String get locationPickDone => 'Fatto';

  @override
  String get locationShowMap => 'Mostra mappa';

  @override
  String get mapCredits => 'Crediti mappa';

  @override
  String get locationDenied =>
      'Balnana non può usare la tua posizione. Puoi consentire l\'accesso dalle impostazioni del dispositivo o del browser.';

  @override
  String get locationOff => 'La posizione è disattivata su questo dispositivo.';

  @override
  String get locationUnavailable =>
      'Impossibile rilevare la tua posizione. Riprova o aggiungi un segnaposto sulla mappa.';

  @override
  String get expenseReceipt => 'Ricevuta';

  @override
  String get expenseHasReceipt => 'Ha una foto della ricevuta';

  @override
  String get expenseHasLocation => 'Posizione salvata';

  @override
  String get receiptTakePhoto => 'Scatta una foto';

  @override
  String get receiptChoose => 'Scegli un\'immagine';

  @override
  String get receiptRemove => 'Rimuovi';

  @override
  String get receiptView => 'Foto della ricevuta';

  @override
  String receiptNotSaved(String reason) {
    return 'La spesa è stata salvata, ma non la foto della ricevuta. $reason';
  }

  @override
  String get expensePaidByLabel => 'Pagato da';

  @override
  String get expenseReceivedForLabel => 'Ricevuto per';

  @override
  String get expenseReceivedByLabel => 'Ricevuto da';

  @override
  String get expenseMultiplePayers => 'Più persone';

  @override
  String get expenseSplit => 'Ripartizione';

  @override
  String get splitEqual => 'In parti uguali';

  @override
  String get splitExact => 'Importi';

  @override
  String get splitShares => 'Quote';

  @override
  String splitLeft(String amount) {
    return 'Restano $amount da assegnare';
  }

  @override
  String splitOver(String amount) {
    return '$amount in eccesso';
  }

  @override
  String get conflictTitle => 'Modificata altrove';

  @override
  String get conflictReload => 'Ricarica';

  @override
  String get expenseChangedElsewhere =>
      'Qualcun altro ha modificato questa spesa. Ricaricando vedrai la sua versione e perderai le modifiche apportate qui.';

  @override
  String get expenseNewerTitle => 'Creato con una versione più recente';

  @override
  String get expenseNewerBody => 'Aggiorna Balnana per modificare questa voce.';

  @override
  String get suggestedPayments => 'Pagamenti suggeriti';

  @override
  String transferYouPay(String name) {
    return 'Paghi $name';
  }

  @override
  String transferPaysYou(String name) {
    return '$name ti paga';
  }

  @override
  String transferPays(String from, String to) {
    return '$from paga $to';
  }

  @override
  String get recordPayment => 'Registra';

  @override
  String get remindAction => 'Ricorda';

  @override
  String remindTitle(String name) {
    return 'Ricorda a $name';
  }

  @override
  String get remindNotify => 'Invia una notifica';

  @override
  String get remindNeedsPlan => 'Non incluso nel piano di questo gruppo';

  @override
  String get remindShare => 'Condividi un messaggio';

  @override
  String remindSent(String name) {
    return 'Promemoria inviato a $name';
  }

  @override
  String remindNoDevices(String name) {
    return '$name non riceve notifiche';
  }

  @override
  String get remindCopied => 'Promemoria copiato';

  @override
  String reminderMessage(String payee, String amount, String group) {
    return 'Promemoria: devi $amount a $payee in $group.';
  }

  @override
  String activityGroupCreated(String who, String group) {
    return '$who ha creato $group';
  }

  @override
  String activityGroupUpdated(String who) {
    return '$who ha modificato i dettagli del gruppo';
  }

  @override
  String activityLinkReset(String who) {
    return '$who ha reimpostato il link del gruppo';
  }

  @override
  String activityLinkClosed(String who) {
    return '$who ha disattivato l\'accesso tramite link';
  }

  @override
  String activityLinkOpened(String who) {
    return '$who ha riattivato l\'accesso tramite link';
  }

  @override
  String activityMemberAdded(String who, String name) {
    return '$who ha aggiunto $name';
  }

  @override
  String activityMemberRenamed(String who, String oldName, String name) {
    return '$who ha rinominato $oldName in $name';
  }

  @override
  String activityMemberRemoved(String who, String name) {
    return '$who ha rimosso $name';
  }

  @override
  String activityCategoryAdded(String who, String name) {
    return '$who ha aggiunto la categoria $name';
  }

  @override
  String activityCategoryUpdated(String who) {
    return '$who ha modificato le categorie';
  }

  @override
  String activityCategoryDeleted(String who, String name) {
    return '$who ha eliminato la categoria $name';
  }

  @override
  String activityMemberJoined(String name) {
    return '$name ha raggiunto il gruppo';
  }

  @override
  String activityExpenseAdded(String who, String title, String amount) {
    return '$who ha aggiunto “$title” ($amount)';
  }

  @override
  String activityExpenseUpdated(String who, String title, String amount) {
    return '$who ha modificato “$title” ($amount)';
  }

  @override
  String activityExpenseDeleted(String who, String title) {
    return '$who ha eliminato “$title”';
  }

  @override
  String activityExpenseRestored(String who, String title) {
    return '$who ha ripristinato “$title”';
  }

  @override
  String activityPaymentAdded(String who, String from, String to, String amount) {
    return '$who ha registrato il pagamento di $amount da $from a $to';
  }

  @override
  String activityPaymentDeleted(String who, String amount) {
    return '$who ha eliminato un pagamento di $amount';
  }

  @override
  String activityPaymentRestored(String who, String amount) {
    return '$who ha ripristinato un pagamento di $amount';
  }

  @override
  String activityGroupImported(String who, int count, String source) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count voci', one: '1 voce');
    return '$who ha importato $_temp0 da $source';
  }

  @override
  String activityReceiptAdded(String who, String title) {
    return '$who ha aggiunto una foto della ricevuta a “$title”';
  }

  @override
  String activityReceiptRemoved(String who, String title) {
    return '$who ha rimosso la foto della ricevuta da “$title”';
  }

  @override
  String activityOther(String who) {
    return '$who ha apportato una modifica';
  }

  @override
  String get navGroups => 'Gruppi';

  @override
  String get navActivity => 'Attività';

  @override
  String get navSettings => 'Impostazioni';

  @override
  String get groupsEmptyTitle => 'Ancora nessun gruppo';

  @override
  String get groupsEmptyBody => 'I gruppi che crei o apri da un link compariranno qui.';

  @override
  String get groupsNoServerTitle => 'Collegati a un server';

  @override
  String get groupsNoServerBody =>
      'Balnana conserva i tuoi gruppi su un server che scegli tu, anche uno che gestisci in autonomia.';

  @override
  String get groupsNoServerAction => 'Scegli server';

  @override
  String get groupsUnreachableTitle => 'Impossibile raggiungere il server';

  @override
  String get groupsUnreachableBody =>
      'Controlla la connessione o l\'indirizzo del server nelle impostazioni.';

  @override
  String activityPartial(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Non è stato possibile caricare $count gruppi, quindi mancano le relative modifiche.',
      one: 'Non è stato possibile caricare un gruppo, quindi mancano le sue modifiche.',
    );
    return '$_temp0';
  }

  @override
  String get activityEmptyTitle => 'Ancora niente';

  @override
  String get activityEmptyBody => 'Le nuove spese e i pagamenti dei tuoi gruppi compariranno qui.';

  @override
  String get notFoundTitle => 'Pagina non trovata';

  @override
  String get notFoundBody => 'Questo indirizzo non porta da nessuna parte in Balnana.';

  @override
  String get notFoundAction => 'Vai ai gruppi';

  @override
  String get settingsAppearance => 'Aspetto';

  @override
  String get settingsAccount => 'Account';

  @override
  String get accountRename => 'Cambia nome';

  @override
  String get passwordChange => 'Cambia password';

  @override
  String get passwordChanged => 'Password modificata. La sessione è stata chiusa sugli altri dispositivi.';

  @override
  String get passwordSet => 'Imposta una password';

  @override
  String get passwordSetHelp => 'Accedi con la tua email o il tuo nome utente e una password';

  @override
  String get passwordSetDone => 'Password impostata. La sessione è stata chiusa sugli altri dispositivi.';

  @override
  String get passwordCurrent => 'Password attuale';

  @override
  String get passwordNew => 'Nuova password';

  @override
  String get signOut => 'Esci';

  @override
  String get accountOAuthLinked => 'Usi questo metodo per accedere. Tocca per rimuoverlo.';

  @override
  String get accountOAuthAdd => 'Aggiungi un metodo di accesso';

  @override
  String accountOAuthAddTitle(String name) {
    return 'Aggiungi $name';
  }

  @override
  String accountOAuthAdded(String name) {
    return 'Ora puoi accedere con $name.';
  }

  @override
  String accountOAuthRemoveTitle(String name) {
    return 'Rimuovere $name?';
  }

  @override
  String accountOAuthRemoveBody(String name) {
    return 'Non potrai accedere con $name finché non lo aggiungerai di nuovo.';
  }

  @override
  String get accountOAuthRemove => 'Rimuovi';

  @override
  String accountOAuthRemoved(String name) {
    return '$name rimosso.';
  }

  @override
  String get confirmEmailTitle => 'Conferma la tua email';

  @override
  String confirmEmailBody(String email) {
    return 'Questo server richiede un indirizzo email confermato. Apri il link che abbiamo inviato a $email.';
  }

  @override
  String get confirmEmailDone => 'L\'ho confermato';

  @override
  String get confirmEmailResend => 'Invia di nuovo il link';

  @override
  String get confirmEmailNotYet => 'Non è ancora confermato. Apri il link nell\'email.';

  @override
  String get settingsTheme => 'Tema';

  @override
  String get themeSystem => 'Predefinito di sistema';

  @override
  String get themeLight => 'Chiaro';

  @override
  String get themeDark => 'Scuro';

  @override
  String get settingsDynamicColor => 'Colori dello sfondo';

  @override
  String get settingsDynamicColorSubtitle => 'Usa i colori del dispositivo al posto del giallo Balnana';

  @override
  String get settingsWallpaperGroups => 'Colori dello sfondo nei gruppi';

  @override
  String get settingsWallpaperGroupsSubtitle =>
      'Usa anche nei gruppi i colori del dispositivo al posto dei colori personalizzati';

  @override
  String get settingsPureBlack => 'Nero assoluto';

  @override
  String get settingsPureBlackSubtitle => 'Un tema scuro ancora più scuro per gli schermi OLED';

  @override
  String get settingsMyShare => 'Mostra la mia quota';

  @override
  String get settingsMyShareSubtitle =>
      'Le spese mostrano quanto hai anticipato o la tua quota, invece del totale';

  @override
  String get settingsLanguage => 'Lingua';

  @override
  String get languageSystem => 'Predefinita di sistema';

  @override
  String get settingsNotifications => 'Notifiche';

  @override
  String get settingsNotificationsSubtitle =>
      'Quando qualcuno aggiunge, modifica o elimina una spesa a cui partecipi';

  @override
  String get settingsNotificationsBlocked =>
      'Bloccate nelle impostazioni del telefono: consenti le notifiche di Balnana per visualizzarle';

  @override
  String get settingsNotificationsBlockedBrowser =>
      'Non consentite in questo browser: consenti le notifiche di questo sito nelle sue impostazioni per vederle';

  @override
  String get pushChannel => 'Spese';

  @override
  String get pushChannelDescription =>
      'Quando qualcuno aggiunge, modifica o elimina una spesa a cui partecipi';

  @override
  String pushExpenseAdded(String who, String title, String amount) {
    return '$who ha aggiunto $title · $amount';
  }

  @override
  String pushExpenseEdited(String who, String title, String amount) {
    return '$who ha modificato $title · $amount';
  }

  @override
  String pushExpenseDeleted(String who, String title, String amount) {
    return '$who ha eliminato $title · $amount';
  }

  @override
  String pushExpenseAddedAnon(String title, String amount) {
    return 'Nuova spesa: $title · $amount';
  }

  @override
  String pushExpenseEditedAnon(String title, String amount) {
    return 'Spesa modificata: $title · $amount';
  }

  @override
  String pushExpenseDeletedAnon(String title, String amount) {
    return 'Spesa eliminata: $title · $amount';
  }

  @override
  String pushReminder(String who, String amount) {
    return '$who ti ricorda che gli devi $amount';
  }

  @override
  String pushPaymentAdded(String payer, String payee, String amount) {
    return '$payer ha pagato $payee $amount';
  }

  @override
  String get settingsConnection => 'Connessione';

  @override
  String get settingsServer => 'Server';

  @override
  String get serverNotSet => 'Non impostato';

  @override
  String get settingsAbout => 'Informazioni';

  @override
  String get aboutVersion => 'Versione';

  @override
  String get aboutLicenses => 'Licenze open source';

  @override
  String get aboutSource => 'Codice sorgente';

  @override
  String get aboutSourceCopied => 'Impossibile aprire il browser: il link è stato copiato';

  @override
  String get serverTitle => 'Server';

  @override
  String get serverIntro =>
      'Inserisci l\'indirizzo di un server Balnana. Chiunque può gestirne uno; di solito l\'indirizzo è quello da cui si apre la sua app web.';

  @override
  String get serverUrlLabel => 'Indirizzo del server';

  @override
  String get serverUrlHint => 'https://balnana.example.com';

  @override
  String get serverTest => 'Verifica connessione';

  @override
  String get serverSaveAnyway => 'Salva comunque';

  @override
  String get serverReset => 'Usa quello predefinito';

  @override
  String serverDefault(String url) {
    return 'Predefinito: $url';
  }

  @override
  String serverConnected(String version) {
    return 'Connesso a Balnana $version';
  }

  @override
  String get serverModeLink => 'I gruppi si condividono con un link privato. Non serve un account.';

  @override
  String get serverModeAccounts => 'Le persone accedono con un account.';

  @override
  String get serverInsecure =>
      'Questo indirizzo non è crittografato (http). Chiunque sia sulla rete potrebbe leggere i tuoi dati. Usa https per i server fuori dalla tua rete domestica.';

  @override
  String get serverErrorInvalid => 'Inserisci un indirizzo web, ad esempio balnana.example.com';

  @override
  String get serverErrorUnreachable =>
      'Impossibile connettersi. Controlla l\'indirizzo e che il server sia in funzione.';

  @override
  String get serverErrorNotBalnana => 'Il server ha risposto, ma non è un server Balnana.';

  @override
  String get serverSaved => 'Server salvato';

  @override
  String get signIn => 'Accedi';

  @override
  String get groupSignInTitle => 'Accedi per aprire questo gruppo';

  @override
  String get groupSignInBody => 'Questo gruppo è riservato ai suoi membri. Accedi per vederlo o unirti.';

  @override
  String get signInTitle => 'Bentornato';

  @override
  String get signInBody => 'Accedi per vedere i tuoi gruppi.';

  @override
  String get signInNoPassword => 'Questo server usa un altro metodo di accesso. Chiedi a chi lo gestisce.';

  @override
  String get registerTitle => 'Crea il tuo account';

  @override
  String get registerBody => 'Tieni i tuoi gruppi su ogni dispositivo.';

  @override
  String get registerAction => 'Crea account';

  @override
  String get registerHaveAccount => 'Ho già un account';

  @override
  String get signInNoAccount => 'Crea un account';

  @override
  String get accountName => 'Il tuo nome';

  @override
  String get accountNameHelp => 'Il nome che vedranno le persone nei tuoi gruppi';

  @override
  String get accountEmail => 'Email';

  @override
  String get accountPassword => 'Password';

  @override
  String get accountPasswordHelp => 'Almeno 8 caratteri';

  @override
  String get passwordShow => 'Mostra password';

  @override
  String get passwordHide => 'Nascondi password';

  @override
  String get joinPickName => 'Scegli un altro nome';

  @override
  String joinTitle(String name) {
    return 'Unisciti a $name';
  }

  @override
  String get joinBody => 'Fai parte di questo elenco? Scegli il tuo nome per prendere in carico le spese.';

  @override
  String get joinBodyNew => 'Entra per aggiungere spese e vedere il tuo saldo.';

  @override
  String get joinAsNew => 'Sono una persona nuova';

  @override
  String joinAsName(String name) {
    return 'Entra come $name';
  }

  @override
  String joinTaken(String names) {
    return 'Già nel gruppo: $names';
  }

  @override
  String joinTakenCount(int count) {
    return '$count persone sono già entrate.';
  }

  @override
  String get commonContinue => 'Continua';

  @override
  String get errorEmailOff => 'Questo server non invia email.';

  @override
  String get errorInvalidToken => 'Questo link è scaduto o è già stato usato.';

  @override
  String get forgotPasswordTitle => 'Hai dimenticato la password?';

  @override
  String get forgotPasswordBody => 'Ti invieremo un link per scegliere una nuova password.';

  @override
  String get forgotPasswordAction => 'Invia link';

  @override
  String get forgotPasswordSent => 'Se esiste un account con questo indirizzo, riceverai un link a breve.';

  @override
  String get resetPasswordTitle => 'Scegli una nuova password';

  @override
  String get resetPasswordBody =>
      'La sessione verrà chiusa ovunque; poi potrai accedere con la nuova password.';

  @override
  String get resetPasswordAction => 'Salva password';

  @override
  String get resetPasswordDone => 'Password modificata. Accedi con la nuova password.';

  @override
  String get verifyEmailTitle => 'Conferma la tua email';

  @override
  String get verifyEmailHelp => 'Così potrai reimpostare la password se la dimentichi';

  @override
  String verifyEmailSent(String email) {
    return 'Controlla $email: troverai un link.';
  }

  @override
  String get verifyEmailDone => 'Email confermata';

  @override
  String get verifyEmailDoneBody => 'Grazie! Il tuo indirizzo è stato confermato.';

  @override
  String get verifyEmailFailed => 'Impossibile confermare la tua email';

  @override
  String get inviteByEmail => 'Invita via email';

  @override
  String get inviteByEmailHelp => 'Invia a qualcuno un link per unirsi';

  @override
  String get inviteAs => 'Entra come';

  @override
  String get inviteAsHelp => 'Potrà prendere in carico le spese di questa persona';

  @override
  String get inviteAsAnyone => 'Una persona nuova';

  @override
  String get inviteSend => 'Invia invito';

  @override
  String inviteSent(String email) {
    return 'Invito inviato a $email.';
  }

  @override
  String inviteTitle(String name, String group) {
    return '$name ti ha invitato a $group';
  }

  @override
  String inviteTitleAnonymous(String group) {
    return 'Hai ricevuto un invito a $group';
  }

  @override
  String inviteBody(String email) {
    return 'Crea un account con $email per unirti, oppure accedi se ne hai già uno.';
  }

  @override
  String get inviteBodySignedIn => 'Entra per aggiungere spese e vedere il tuo saldo.';

  @override
  String get inviteAction => 'Apri invito';

  @override
  String get inviteMissingTitle => 'Questo invito non funziona';

  @override
  String get inviteMissingBody => 'Potrebbe essere scaduto o già utilizzato. Chiedi un nuovo invito.';

  @override
  String get joinInvitedAs => 'L’invito è per questa persona';

  @override
  String signInWith(String provider) {
    return 'Continua con $provider';
  }

  @override
  String get signInOr => 'oppure';

  @override
  String get oauthFailedTitle => 'Impossibile accedere';

  @override
  String get oauthPendingTitle => 'Esiste già un account con questa email';

  @override
  String oauthPendingBody(String provider, String email) {
    return '$provider dice che $email è il tuo indirizzo, ma l\'account con questa email non è stato confermato. Cosa vuoi fare?';
  }

  @override
  String get oauthPendingLink => 'Aggiungi a quell\'account';

  @override
  String get oauthPendingLinkHelp =>
      'Inserisci la password di quell\'account. La sua password continuerà a funzionare.';

  @override
  String get oauthPendingTakeOver => 'Prendi il controllo di quell\'account';

  @override
  String get oauthPendingTakeOverHelp =>
      'La sua password e gli altri metodi di accesso verranno rimossi e tutte le sessioni attive verranno chiuse.';

  @override
  String get oauthPendingNew => 'Crea un nuovo account';

  @override
  String oauthPendingNewHelp(String email) {
    return 'L\'altro account manterrà i suoi gruppi, ma non avrà più $email.';
  }

  @override
  String get oauthPendingPassword => 'Password di quell\'account';

  @override
  String get oauthPendingWrongPassword => 'La password non è corretta.';

  @override
  String get oauthOtherServer =>
      'L\'accesso è stato avviato su un server diverso da quello selezionato. Accedi di nuovo.';

  @override
  String get oauthBackToSignIn => 'Torna all\'accesso';

  @override
  String get errorOAuthFailed => 'Impossibile accedere. Riprova.';

  @override
  String get errorEmailHasAccount =>
      'Esiste già un account con questa email. Accedi e aggiungi questo metodo di accesso dalle impostazioni.';

  @override
  String get errorIdentityTaken => 'Questo metodo di accesso è già associato a un altro account.';

  @override
  String get errorLastSignInMethod =>
      'Questo è il tuo unico metodo di accesso. Prima imposta una password o aggiungine un altro.';

  @override
  String get errorEmailUnverified => 'Prima conferma la tua email.';

  @override
  String get errorOAuthCancelled => 'Accesso annullato.';

  @override
  String get importTitle => 'Importa da Settle Up';

  @override
  String get importAction => 'Importa';

  @override
  String get importIntro =>
      'In Settle Up, esporta il gruppo come file CSV e poi seleziona qui il file. Verranno importati le spese, i pagamenti e tutti i membri del gruppo; i saldi resteranno invariati.';

  @override
  String get importChooseFile => 'Scegli file CSV';

  @override
  String get importChooseOther => 'Scegli un altro file';

  @override
  String get importReading => 'Lettura del file…';

  @override
  String importSummary(int expenses, int payments) {
    String _temp0 = intl.Intl.pluralLogic(
      expenses,
      locale: localeName,
      other: '$expenses spese',
      one: '1 spesa',
    );
    String _temp1 = intl.Intl.pluralLogic(
      payments,
      locale: localeName,
      other: '$payments pagamenti',
      one: '1 pagamento',
    );
    return '$_temp0, $_temp1';
  }

  @override
  String importDates(String from, String to) {
    return '$from–$to';
  }

  @override
  String importCurrency(String currency) {
    return 'Valuta: $currency. Per le voci in altre valute vengono usati gli importi convertiti da Settle Up.';
  }

  @override
  String importSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count voci con importo zero escluse.',
      one: '1 voce con importo zero esclusa.',
    );
    return '$_temp0';
  }

  @override
  String get importWhoAreYou => 'Quale persona sei?';

  @override
  String get importUntitled => 'Senza titolo';

  @override
  String get errorImportFile => 'Questo non sembra un file CSV esportato da Settle Up.';

  @override
  String get errorImportCurrency =>
      'Il file non contiene voci senza tasso di cambio, quindi non è possibile determinare la valuta del gruppo.';

  @override
  String get errorImportTooBig => 'Il file è troppo grande per essere importato.';

  @override
  String get errorBadImage => 'Impossibile usare questa immagine. Scegli un\'immagine JPEG, PNG o WebP.';

  @override
  String get errorReceiptTooBig => 'L\'immagine è troppo grande. Scegline una inferiore a 10 MB.';

  @override
  String get errorImportMe => 'Scegli quale persona sei.';

  @override
  String errorImportRow(int line, String reason) {
    return 'Impossibile importare la riga $line del file: $reason';
  }

  @override
  String get errorImportAmount => 'impossibile leggere un importo.';

  @override
  String get errorImportCounts => 'i nomi e gli importi non corrispondono.';

  @override
  String get errorImportDate => 'impossibile leggere la data.';

  @override
  String get errorImportType => 'il tipo non è spesa, trasferimento o entrata.';

  @override
  String get errorImportTransfer => 'un trasferimento richiede una persona che paga un\'altra.';

  @override
  String get errorImportRowCurrency => 'è in un\'altra valuta senza un tasso di cambio.';

  @override
  String get adminSetupTitle => 'Configura questo server';

  @override
  String get adminSetupBody =>
      'Scegli una password per l\'amministratore. Protegge questa pagina, dove si trovano le impostazioni del server. Non c\'è un nome utente: chi conosce la password può modificare le impostazioni.';

  @override
  String get adminSetupCode => 'Codice di configurazione';

  @override
  String get adminSetupCodeHelp =>
      'Il server contiene già dei dati, quindi all\'avvio ha stampato un codice di configurazione nel log. Con Docker: docker compose logs balnana';

  @override
  String get adminSetupAction => 'Imposta password';

  @override
  String get adminPassword => 'Password amministratore';

  @override
  String get adminPasswordRepeat => 'Ripeti la password';

  @override
  String get adminPasswordMismatch => 'Le password non corrispondono.';

  @override
  String get adminLoginTitle => 'Amministrazione';

  @override
  String get adminLoginBody =>
      'Inserisci la password amministratore per modificare le impostazioni del server.';

  @override
  String get adminLoginAction => 'Accedi';

  @override
  String get adminSettingsTitle => 'Impostazioni del server';

  @override
  String get adminSaved => 'Impostazioni salvate. Sono applicate subito.';

  @override
  String get adminSaveFailed => 'Non è stato salvato nulla. Controlla le impostazioni evidenziate.';

  @override
  String get adminChangePassword => 'Cambia password amministratore';

  @override
  String get adminPasswordCurrent => 'Password attuale';

  @override
  String get adminPasswordNew => 'Nuova password';

  @override
  String get adminPasswordChanged =>
      'Password modificata. Le altre sessioni amministratore sono state chiuse.';

  @override
  String get adminSignOut => 'Esci dall\'amministrazione';

  @override
  String get adminBackHome => 'Torna a Balnana';

  @override
  String get adminRequireEmail => 'Richiedi un indirizzo email';

  @override
  String get adminRequireEmailHelp =>
      'Se disattivato, ci si registra con un nome utente e si può omettere l\'indirizzo email. Si può accedere con entrambi.';

  @override
  String get adminRequireEmailUnused =>
      'Si applica solo all\'accesso con email e password, che è disattivato.';

  @override
  String get accountUsername => 'Nome utente';

  @override
  String get accountUsernameHelp =>
      'Da 3 a 32 lettere, numeri, punti, trattini o trattini bassi. Lo userai per accedere.';

  @override
  String get accountEmailOptional => 'Email (facoltativa)';

  @override
  String get accountEmailOptionalHelp =>
      'Serve per ricevere inviti ai gruppi e reimpostare una password dimenticata.';

  @override
  String get accountLogin => 'Email o nome utente';

  @override
  String get errorInvalidUsername =>
      'Usa da 3 a 32 lettere, numeri, punti, trattini o trattini bassi. Inizia con una lettera o un numero.';

  @override
  String get errorUsernameTaken => 'Questo nome utente è già in uso.';

  @override
  String get adminDiscardTitle => 'Annullare le modifiche?';

  @override
  String get adminDiscardBody => 'Le modifiche alle impostazioni non sono state salvate.';

  @override
  String get adminDiscard => 'Annulla';

  @override
  String adminLocked(String key) {
    return 'Impostato sul server da $key';
  }

  @override
  String adminDefault(String value) {
    return 'Predefinito: $value';
  }

  @override
  String get adminSecretSaved => 'Salvato. Inseriscine uno nuovo per sostituirlo.';

  @override
  String get adminSecretRemoved => 'Verrà rimosso al salvataggio.';

  @override
  String get adminSecretRemove => 'Rimuovi valore salvato';

  @override
  String get adminSectionGeneral => 'Generale';

  @override
  String get adminSectionAccess => 'Accesso';

  @override
  String get adminSectionMaps => 'Mappe';

  @override
  String get adminSectionAccounts => 'Account';

  @override
  String get adminSectionAccountsBody =>
      'Queste impostazioni si applicano quando l\'accesso è impostato su account.';

  @override
  String get adminSectionEmail => 'Email (SMTP)';

  @override
  String get adminSectionEmailBody => 'Verifica degli indirizzi, reimpostazione delle password e inviti.';

  @override
  String get adminSmtpOn => 'Invia email';

  @override
  String get adminSectionGoogle => 'Accedi con Google';

  @override
  String adminSectionGoogleBody(String url) {
    return 'Registra $url come URI di reindirizzamento nella console Google Cloud.';
  }

  @override
  String get adminGoogleOn => 'Offri l\'accesso con Google';

  @override
  String get adminGoogleOnHelp => 'Le persone accedono con il loro account Google.';

  @override
  String get adminSectionOidc => 'Accedi con OpenID Connect';

  @override
  String adminSectionOidcBody(String url) {
    return 'Registra $url come URI di reindirizzamento presso il provider.';
  }

  @override
  String get adminOidcHelp =>
      'Un qualsiasi provider OpenID Connect, come Authentik, Keycloak o Dex. Puoi aggiungerne quanti vuoi.';

  @override
  String get adminOidcAdd => 'Aggiungi provider';

  @override
  String get adminOidcRemove => 'Rimuovi provider';

  @override
  String get adminOidcNew => 'Nuovo provider';

  @override
  String get adminOidcId => 'ID';

  @override
  String get adminOidcIdHelp =>
      'Lettere minuscole, numeri e trattini. Fa parte dell\'URI di reindirizzamento e non si può cambiare in seguito.';

  @override
  String get adminOidcIdInvalid =>
      'Usa lettere minuscole, numeri e trattini. Inizia con una lettera o un numero e usa al massimo 32 caratteri.';

  @override
  String get adminOidcIdTaken => 'Un altro provider usa già questo ID.';

  @override
  String get adminTrustEmail => 'Considera attendibile l\'email';

  @override
  String get adminGoogleTrustEmailHelp =>
      'Se un account usa già questa email, l\'accesso con Google apre quell\'account. Se disattivato, si accede con la password e si aggiunge Google dalle impostazioni.';

  @override
  String get adminOidcTrustEmailHelp =>
      'Usalo solo per un provider che gestisci o di cui ti fidi per la verifica delle email. Se disattivato, chi ha già un account accede con la password e lo aggiunge dalle impostazioni.';

  @override
  String get adminRequireVerified => 'Richiedi un\'email confermata';

  @override
  String get adminRequireVerifiedHelp =>
      'Non si può usare l\'app finché l\'email non è confermata. Un accesso attendibile con la stessa email può subentrare a un account non confermato. Se disattivato, si può scegliere cosa fare.';

  @override
  String get adminRequireVerifiedUnused => 'Richiede l\'invio di email.';

  @override
  String get adminSectionAndroid => 'Link app Android';

  @override
  String get adminSectionAndroidBody =>
      'Le versioni Android create per questo server aprono i suoi link nell\'app. Per evitare la richiesta di conferma, elenca le impronte SHA-256 dei certificati usati per firmare quelle versioni.';

  @override
  String get adminPublicUrl => 'Indirizzo pubblico';

  @override
  String get adminPublicUrlHelp =>
      'L\'indirizzo usato dalle persone per raggiungere il server. Da questo vengono creati i link ai gruppi e quelli nelle email.';

  @override
  String get adminSourceUrl => 'Link al codice sorgente';

  @override
  String get adminSourceUrlHelp =>
      'Dove trovare il codice sorgente del server, come richiede la licenza (AGPL-3.0) quando esegui una versione modificata.';

  @override
  String get adminAuthMode => 'Accesso';

  @override
  String get adminAuthModeLink => 'Link di gruppo';

  @override
  String get adminAuthModeLinkHelp => 'Senza accesso: basta il link privato del gruppo.';

  @override
  String get adminAuthModeAccounts => 'Account';

  @override
  String get adminAuthModeAccountsHelp =>
      'Le persone accedono con un account; il link permette solo a chi ha effettuato l\'accesso di unirsi al gruppo.';

  @override
  String get adminPasswordLogin => 'Accesso con email e password';

  @override
  String get adminPasswordForced =>
      'Resta attivo finché non abiliti l\'accesso con Google o OpenID Connect, così ci sarà sempre un modo per accedere.';

  @override
  String get adminSignup => 'Chi può creare un account';

  @override
  String get adminSignupOpen => 'Tutti';

  @override
  String get adminSignupOpenHelp => 'Chiunque raggiunga questo server può registrarsi.';

  @override
  String get adminSignupInvite => 'Persone invitate';

  @override
  String get adminSignupInviteHelp =>
      'Solo le persone invitate a un gruppo via email possono registrarsi, e solo con l\'indirizzo a cui è stato inviato l\'invito. I soli link di gruppo non danno accesso. Per gli inviti deve essere attiva la posta elettronica.';

  @override
  String get adminSignupClosed => 'Nessuno';

  @override
  String get adminSignupClosedHelp =>
      'Nessuno può registrarsi. Gli account esistenti continuano a funzionare.';

  @override
  String get adminSignupHelp => 'Il primo account si può sempre creare.';

  @override
  String get adminLinkGroups => 'I gruppi si possono aprire con un link';

  @override
  String get adminLinkGroupsHelp =>
      'I membri dei gruppi possono consentire l\'accesso a chiunque abbia il link, senza effettuare l\'accesso.';

  @override
  String get adminSmtpHost => 'Server di posta';

  @override
  String get adminSmtpPort => 'Porta';

  @override
  String get adminSmtpUser => 'Nome utente';

  @override
  String get adminSmtpPassword => 'Password';

  @override
  String get adminSmtpFrom => 'Mittente';

  @override
  String get adminSmtpFromHint => 'Balnana <balnana@example.com>';

  @override
  String get adminClientId => 'ID client';

  @override
  String get adminClientSecret => 'Chiave segreta client';

  @override
  String get adminOidcIssuer => 'URL dell\'emittente';

  @override
  String get adminOidcName => 'Nome del pulsante';

  @override
  String get adminOidcNameHelp => 'Mostrato come “Continua con…” nella pagina di accesso.';

  @override
  String get adminFingerprints => 'Impronte dei certificati';

  @override
  String get adminFingerprintsHelp =>
      'SHA-256, separate da virgole. Puoi visualizzarle con keytool -list -v e apksigner verify --print-certs.';

  @override
  String get adminInvalidValue => 'Questo valore non è valido.';

  @override
  String get adminInvalidUrl => 'Inserisci un indirizzo completo che inizi con https:// o http://.';

  @override
  String get adminInvalidFrom =>
      'Inserisci un mittente come Balnana <balnana@example.com>; deve includere un indirizzo email.';

  @override
  String get adminInvalidPort => 'Inserisci un numero di porta da 1 a 65535.';

  @override
  String get adminInvalidRequired => 'Il provider di accesso richiede questo campo.';

  @override
  String get adminInvalidFingerprint =>
      'Inserisci le impronte SHA-256: 64 cifre esadecimali ciascuna, sono ammessi i due punti.';

  @override
  String get adminNeedsSignIn =>
      'Gli account devono avere un metodo di accesso: attiva email e password o configura un provider.';

  @override
  String get errorAdminRequired => 'La sessione amministratore è terminata. Accedi di nuovo.';

  @override
  String get errorAdminWrongPassword => 'La password non è corretta.';

  @override
  String get errorInvalidSetupCode =>
      'Il codice di configurazione non è corretto. Cercalo nel log del server.';

  @override
  String get errorAlreadySetUp =>
      'Questo server è già stato configurato. Accedi con la password amministratore.';

  @override
  String get linkOpening => 'Apertura del link…';

  @override
  String get linkForeignTitle => 'Questo link è per un altro server';

  @override
  String linkForeignBody(String server) {
    return 'L\'app è collegata a $server, ma il link appartiene a un server diverso. Cambia server nelle impostazioni per aprirlo.';
  }

  @override
  String get linkInvalidTitle => 'Impossibile aprire questo link';

  @override
  String get linkInvalidBody => 'Non è un link Balnana riconosciuto da questa app.';

  @override
  String get linkGoHome => 'Vai ai gruppi';

  @override
  String get linkOpenInBrowser => 'Apri nel browser';

  @override
  String get privacyTitle => 'Informativa sulla privacy';

  @override
  String get privacyIntro =>
      'Balnana è un software open source. Chi gestisce il server a cui si collega questa app (il suo operatore) decide dove vengono conservati i tuoi dati ed è responsabile di questi. Questa pagina descrive i dati che il software conserva e il suo funzionamento.';

  @override
  String get privacyStoredTitle => 'Cosa viene conservato';

  @override
  String get privacyStoredBody =>
      'I gruppi che crei o a cui ti unisci: i loro nomi, i nomi dei membri e i loro dati di pagamento, le spese, i pagamenti, le note, le eventuali foto delle ricevute e i luoghi aggiunti alle spese. Con un account vengono conservati anche il tuo nome, il tuo indirizzo email o nome utente, l\'hash della tua password (mai la password stessa) e il provider di accesso che usi, come Google. Se le notifiche sono attive, vengono conservati un identificativo del dispositivo e l\'indirizzo fornito dal suo servizio di notifiche push.';

  @override
  String get privacyUseTitle => 'Come vengono usati';

  @override
  String get privacyUseBody =>
      'Solo per far funzionare l\'app: mostrare ogni gruppo ai suoi membri, calcolare i saldi e inviare le email e le notifiche necessarie, ad esempio per verificare gli indirizzi, reimpostare le password e inviare gli inviti. L\'app non ha pubblicità né strumenti di analisi e non vende nulla.';

  @override
  String get privacySharedTitle => 'Chi può vederli';

  @override
  String get privacySharedBody =>
      'Tutti i membri di un gruppo vedono i suoi membri, le spese e la cronologia. Se un gruppo è accessibile tramite link, chiunque abbia il link può aprirlo. L\'accesso con Google passa da Google; le notifiche, se attivate dall\'operatore, passano dal servizio push usato dal telefono: Firebase Cloud Messaging di Google o un servizio UnifiedPush installato da te, come ntfy. Nell\'app web passano dal servizio push del browser. Il contenuto delle notifiche è crittografato durante l\'invio. Le mappe caricano le immagini dal provider scelto dall\'operatore, OpenFreeMap se non è stato cambiato: il provider vede il tuo indirizzo di rete e l\'area che visualizzi. La posizione viene rilevata solo quando tocchi “Usa la posizione attuale” e viene salvato solo il punto che scegli di mantenere.';

  @override
  String get privacyDeviceTitle => 'Su questo dispositivo';

  @override
  String get privacyDeviceBody =>
      'L\'app conserva l\'indirizzo del server, le tue impostazioni e una copia dei gruppi per quando sei offline. Disinstallando l\'app, questi dati vengono rimossi. Le spese e i pagamenti aggiunti offline restano qui finché non vengono caricati.';

  @override
  String get privacyDeleteTitle => 'Eliminazione dei dati';

  @override
  String get privacyDeleteBody =>
      'Puoi eliminare il tuo account dalle impostazioni. Nei tuoi gruppi il tuo nome resterà associato a un membro non rivendicato, così i saldi continueranno a tornare; i gruppi a cui nessun altro può accedere verranno eliminati. Qualsiasi membro di un gruppo può eliminare l\'intero gruppo dalle sue impostazioni. I gruppi eliminati e le foto delle spese eliminate vengono cancellati definitivamente dopo 30 giorni. Per qualsiasi altra richiesta, contatta l\'operatore del server.';

  @override
  String get privacyOperatorPolicy => 'Informativa sulla privacy dell\'operatore';

  @override
  String get privacyLink => 'Privacy';

  @override
  String get accountEmailAdd => 'Aggiungi indirizzo email';

  @override
  String get accountEmailChange => 'Cambia indirizzo email';

  @override
  String get accountEmailNew => 'Indirizzo email';

  @override
  String get accountEmailVerifyNote =>
      'Riceverai un link per confermare il nuovo indirizzo. Quello attuale resterà valido fino ad allora.';

  @override
  String get accountEmailPendingTitle => 'Conferma il nuovo indirizzo email';

  @override
  String accountEmailPendingHelp(String email) {
    return '$email sostituirà il tuo indirizzo attuale quando aprirai il link che ti abbiamo inviato. Tocca per inviarlo di nuovo.';
  }

  @override
  String get accountEmailRemoveNote =>
      'Lascialo vuoto per rimuovere l\'indirizzo. Potrai continuare ad accedere con il nome utente.';

  @override
  String get accountEmailSaved => 'Indirizzo email salvato';

  @override
  String get accountEmailRemoved => 'Indirizzo email rimosso';

  @override
  String get accountConfirmPassword => 'La tua password';

  @override
  String get accountConfirmPasswordHelp => 'Per confermare che sei tu.';

  @override
  String get errorEmailNeeded => 'Accedi con il tuo indirizzo email, quindi non puoi rimuoverlo.';

  @override
  String get accountDelete => 'Elimina account';

  @override
  String get accountDeleteHelp => 'Rimuovi il tuo account da questo server';

  @override
  String get accountDeleteTitle => 'Eliminare il tuo account?';

  @override
  String get accountDeleteBody =>
      'Il tuo account verrà eliminato definitivamente e la tua sessione verrà chiusa. Nei gruppi il tuo nome resterà associato a un membro non rivendicato, così i saldi continueranno a tornare. I gruppi senza altri membri verranno eliminati.';

  @override
  String get accountDeleteAction => 'Elimina definitivamente';

  @override
  String get accountDeleted => 'Il tuo account è stato eliminato.';

  @override
  String get accountDeletePageSignedOut => 'Accedi per eliminare il tuo account su questo server.';

  @override
  String get accountDeletePageLinkMode =>
      'Questo server non usa account: basta il link del gruppo. Per eliminare un gruppo con tutto ciò che contiene, apri le impostazioni del gruppo e scegli Elimina gruppo.';

  @override
  String get groupDelete => 'Elimina gruppo';

  @override
  String get groupDeleteHelp => 'Elimina il gruppo e tutte le sue spese per tutti';

  @override
  String groupDeleteTitle(String name) {
    return 'Eliminare $name?';
  }

  @override
  String get groupDeleteBody =>
      'Il gruppo e tutte le sue spese, i pagamenti e la cronologia verranno eliminati per tutti. Non puoi annullare l\'operazione. Digita il nome del gruppo per confermare.';

  @override
  String get groupDeleteName => 'Nome del gruppo';

  @override
  String get groupDeleteAction => 'Elimina definitivamente';

  @override
  String get groupDeleted => 'Gruppo eliminato';

  @override
  String get expenseDiscardTitle => 'Annullare le modifiche?';

  @override
  String get expenseDiscardBody => 'Le modifiche a questa spesa non sono state salvate.';

  @override
  String get expenseDiscard => 'Annulla';

  @override
  String get adminPrivacyUrl => 'Link all\'informativa sulla privacy';

  @override
  String get adminPrivacyUrlHelp =>
      'L\'informativa sulla privacy richiesta dagli app store. Se il campo è vuoto, l\'app ne mostra una generale sui dati conservati da Balnana.';

  @override
  String get adminMapTiles => 'Tasselli della mappa';

  @override
  String get adminMapSource => 'Fonte della mappa';

  @override
  String get adminMapSourceStyle => 'Stile vettoriale';

  @override
  String get adminMapSourceStyleHelp =>
      'Mappe disegnate da uno stile MapLibre, come quello di OpenFreeMap, gratuito e senza chiave.';

  @override
  String get adminMapSourceTiles => 'Tasselli raster';

  @override
  String get adminMapSourceTilesHelp =>
      'Mappe mostrate come immagini di tasselli, come quelle di OpenStreetMap.';

  @override
  String get adminMapSourceOff => 'Disattivata';

  @override
  String get adminMapSourceOffHelp =>
      'Nessuna mappa. Le spese conserveranno comunque i nomi dei luoghi e le coordinate.';

  @override
  String get adminMapStyle => 'URL dello stile';

  @override
  String get adminMapStyleHelp =>
      'L\'indirizzo di un file style.json di MapLibre, come Liberty (predefinito), Bright o Positron di OpenFreeMap.';

  @override
  String get adminMapTilesHelp =>
      'Un modello di URL per i tasselli raster con z, x e y tra parentesi graffe, come quello predefinito. I server di OpenStreetMap sono destinati a un uso limitato; per un server con molto traffico usa un provider di tasselli.';

  @override
  String get adminMapAttribution => 'Attribuzione della mappa';

  @override
  String get adminMapAttributionHelp =>
      'Mostrata su ogni mappa, come richiesto dal provider. Se il campo è vuoto, uno stile mostra i crediti specificati e i tasselli riportano OpenStreetMap.';

  @override
  String get adminSectionRates => 'Tassi di cambio';

  @override
  String get adminSectionRatesBody =>
      'Quando una spesa è pagata in un\'altra valuta, l\'app parte dal tasso più recente. I tassi vengono da Frankfurter, i tassi di riferimento gratuiti della Banca centrale europea, o da Open Exchange Rates se c\'è un ID app. Il server chiede al massimo una volta all\'ora.';

  @override
  String get adminExchangeRates => 'Cerca i tassi di cambio';

  @override
  String get adminExchangeRatesHelp => 'Se disattivato, ogni tasso si scrive a mano.';

  @override
  String get adminOxrAppId => 'ID app di Open Exchange Rates';

  @override
  String get adminOxrAppIdHelp =>
      'Facoltativo. Con un ID, i tassi vengono da Open Exchange Rates, che ha più valute; basta il piano gratuito. Senza, da Frankfurter.';

  @override
  String get adminInvalidMapTiles => 'Inserisci un modello di URL http(s) con z, x e y tra parentesi graffe.';

  @override
  String get adminUsers => 'Account';

  @override
  String get adminUsersSearch => 'Cerca per nome, email o nome utente';

  @override
  String adminUsersShown(int shown, int total) {
    return '$shown di $total account';
  }

  @override
  String adminUsersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count account',
      one: '1 account',
    );
    return '$_temp0';
  }

  @override
  String get adminUsersEmpty => 'Nessun account corrisponde.';

  @override
  String adminUserGroups(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gruppi',
      one: '1 gruppo',
      zero: 'Nessun gruppo',
    );
    return '$_temp0';
  }

  @override
  String get adminUserUnverified => 'non verificato';

  @override
  String adminUserDeleteTitle(String name) {
    return 'Eliminare l\'account di $name?';
  }

  @override
  String get adminUserDeleteBody =>
      'L\'account verrà eliminato definitivamente e la sessione chiusa su tutti i dispositivi. Il suo nome resterà nei gruppi associato a un membro non rivendicato; i gruppi senza altri membri verranno eliminati.';

  @override
  String get adminUserDeleted => 'Account eliminato';

  @override
  String get commonDone => 'Fatto';

  @override
  String get crowdSearch => 'Cerca persone';

  @override
  String get crowdNoMatch => 'Nessuna corrispondenza.';

  @override
  String get crowdAll => 'Tutti';

  @override
  String get crowdNone => 'Nessuno';

  @override
  String crowdChosen(int count, int total) {
    return 'Selezione: $count su $total';
  }

  @override
  String crowdShowMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count altre persone',
      one: '1 altra persona',
    );
    return '$_temp0';
  }

  @override
  String get crowdShowFewer => 'Mostra meno';

  @override
  String get crowdSort => 'Ordina';

  @override
  String crowdShowAll(int count) {
    return 'Mostra tutti $count';
  }

  @override
  String get crowdBalances => 'Saldo di tutti';

  @override
  String get crowdSomeoneElse => 'Qualcun altro';

  @override
  String get crowdChoosePayers => 'Scegli chi paga';

  @override
  String get crowdFilterTitle => 'Spese di chi?';

  @override
  String get myGroupsTitle => 'I miei link di gruppo';

  @override
  String get myGroupsExport => 'Esporta i miei gruppi';

  @override
  String get myGroupsExportHelp =>
      'Copia i link dei tuoi gruppi per conservarne una copia o trasferirli su un altro dispositivo.';

  @override
  String get myGroupsPrivate =>
      'Tieni privati questi link. Chiunque ne abbia uno può aprire il gruppo corrispondente.';

  @override
  String get myGroupsCopy => 'Copia link';

  @override
  String get myGroupsImport => 'Importa gruppi';

  @override
  String get myGroupsImportHelp =>
      'Incolla i link dei gruppi di questo server, uno per riga. I gruppi già presenti mantengono posizione e identità.';

  @override
  String get myGroupsLinks => 'Link dei gruppi';

  @override
  String get myGroupsImportAction => 'Importa link';

  @override
  String get myGroupsInvalid => 'Inserisci link di gruppo validi, uno per riga. Non è stato importato nulla.';

  @override
  String get myGroupsServerChanged =>
      'Il server selezionato è cambiato. Chiudi questa finestra e importa i link dal server a cui appartengono.';

  @override
  String myGroupsLimit(int count) {
    return 'Mantieni al massimo $count link di gruppo per server. Non è stato importato nulla.';
  }

  @override
  String myGroupsImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Importati $count nuovi link di gruppo.',
      one: 'Importato 1 nuovo link di gruppo.',
      zero: 'Questi gruppi sono già salvati.',
    );
    return '$_temp0';
  }

  @override
  String get repeatSection => 'Ripetizione';

  @override
  String get repeatNever => 'Non si ripete';

  @override
  String get repeatDaily => 'Ogni giorno';

  @override
  String get repeatWeekly => 'Ogni settimana';

  @override
  String get repeatMonthly => 'Ogni mese';

  @override
  String get repeatYearly => 'Ogni anno';

  @override
  String get repeatEvery => 'Ogni';

  @override
  String repeatUnitDay(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'giorni', one: 'giorno');
    return '$_temp0';
  }

  @override
  String repeatUnitWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'settimane', one: 'settimana');
    return '$_temp0';
  }

  @override
  String repeatUnitMonth(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'mesi', one: 'mese');
    return '$_temp0';
  }

  @override
  String repeatUnitYear(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'anni', one: 'anno');
    return '$_temp0';
  }

  @override
  String repeatIntervalDay(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ogni $count giorni',
      one: 'Ogni giorno',
    );
    return '$_temp0';
  }

  @override
  String repeatIntervalWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ogni $count settimane',
      one: 'Ogni settimana',
    );
    return '$_temp0';
  }

  @override
  String repeatIntervalMonth(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ogni $count mesi',
      one: 'Ogni mese',
    );
    return '$_temp0';
  }

  @override
  String repeatIntervalYear(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ogni $count anni',
      one: 'Ogni anno',
    );
    return '$_temp0';
  }

  @override
  String get repeatEndNone => 'Nessuna data di fine';

  @override
  String repeatEndOn(String date) {
    return 'Fino al $date';
  }

  @override
  String get repeatEndClear => 'Rimuovi la data di fine';

  @override
  String get repeatHelp =>
      'La spesa verrà aggiunta automaticamente al gruppo alle date previste, a partire dalla data qui sopra. Quando salvi, verranno aggiunte anche le spese con date già passate.';

  @override
  String get repeatCustom => 'Programmazione personalizzata';

  @override
  String get repeatDropReceiptTitle => 'Rimuovere la ricevuta?';

  @override
  String get repeatDropReceiptBody =>
      'Una spesa ricorrente non può avere una ricevuta. Puoi aggiungerne una a ogni spesa che genera.';

  @override
  String get repeatDropReceiptAction => 'Ripeti';

  @override
  String get recurringTitle => 'Spese ricorrenti';

  @override
  String get recurringHelp => 'Spese che vengono aggiunte automaticamente secondo una pianificazione';

  @override
  String get recurringEmptyTitle => 'Nessuna spesa ricorrente';

  @override
  String get recurringEmptyBody =>
      'Affitto, abbonamenti e altre spese ricorrenti possono essere aggiunti automaticamente alle date previste.';

  @override
  String get recurringAdd => 'Aggiungi spesa ricorrente';

  @override
  String get recurringEdit => 'Modifica spesa ricorrente';

  @override
  String recurringNext(String date) {
    return 'Prossima: $date';
  }

  @override
  String get recurringPaused => 'In pausa';

  @override
  String get recurringEnded => 'Terminata';

  @override
  String get recurringPause => 'Sospendi';

  @override
  String get recurringResume => 'Riprendi';

  @override
  String get recurringDelete => 'Elimina';

  @override
  String get recurringDeleteTitle => 'Interrompere la ripetizione?';

  @override
  String recurringDeleteBody(String title) {
    return '“$title” non verrà più aggiunta. Le spese già generate resteranno.';
  }

  @override
  String get recurringDeleted => 'Spesa ricorrente eliminata';

  @override
  String get recurringFromSchedule => 'Aggiunta da una spesa ricorrente';

  @override
  String get recurringOpen => 'Modifica la pianificazione';

  @override
  String get recurringMissing => 'La spesa ricorrente è stata eliminata o non è più disponibile.';

  @override
  String get errorTooManyDue =>
      'La data di inizio è troppo lontana nel passato: verrebbero aggiunte più di 100 spese in una volta.';

  @override
  String get errorInvalidEnd => 'La data di fine non può precedere quella di inizio.';

  @override
  String get errorInvalidRepeat => 'Ripeti ogni 1–999 giorni, settimane, mesi o anni.';

  @override
  String get errorRecurringConflict =>
      'Qualcun altro ha modificato questa spesa ricorrente mentre la stavi modificando. Ricarica per vedere le modifiche.';

  @override
  String activityRecurringCreated(String who, String title) {
    return '$who ha impostato la ripetizione di “$title”';
  }

  @override
  String activityRecurringUpdated(String who, String title) {
    return '$who ha modificato la spesa ricorrente “$title”';
  }

  @override
  String activityRecurringPaused(String who, String title) {
    return '$who ha sospeso la spesa ricorrente “$title”';
  }

  @override
  String activityRecurringPausedMemberLeft(String title) {
    return 'La spesa ricorrente “$title” è stata sospesa perché una persona del gruppo lo ha lasciato';
  }

  @override
  String activityRecurringPausedFailed(String title) {
    return 'La spesa ricorrente “$title” è stata sospesa perché non è stato possibile aggiungerla';
  }

  @override
  String activityRecurringResumed(String who, String title) {
    return '$who ha ripreso la spesa ricorrente “$title”';
  }

  @override
  String activityRecurringDeleted(String who, String title) {
    return '$who ha interrotto la spesa ricorrente “$title”';
  }

  @override
  String activityRecurringAdded(String title, String amount) {
    return '“$title” ($amount) è stata aggiunta automaticamente';
  }

  @override
  String get expenseRecurring => 'Aggiunta da una spesa ricorrente';

  @override
  String get adminPlans => 'Piani';

  @override
  String get adminPayments => 'Pagamenti';

  @override
  String get adminSectionBilling => 'Piani e pagamenti';

  @override
  String get adminSectionBillingBody =>
      'I piani alzano i limiti di ciò che questo server conserva. Dividere le spese e saldare restano gratuiti.';

  @override
  String get adminBillingOn => 'Piani e limiti';

  @override
  String get adminBillingOnHelp => 'Se disattivato, questo server non limita nulla e non mostra piani.';

  @override
  String get adminBillingNeedsAccounts =>
      'I piani richiedono gli account: prima imposta la modalità di accesso su account.';

  @override
  String get adminKofiUrl => 'Pagina Ko-fi';

  @override
  String get adminKofiUrlHelp =>
      'Dove si effettua il pagamento. Solo le versioni che consentono pagamenti esterni vi rimandano.';

  @override
  String adminKofiWebhook(String url) {
    return 'URL webhook da inserire su Ko-fi: $url';
  }

  @override
  String get adminKofiToken => 'Token di verifica Ko-fi';

  @override
  String get adminKofiTokenHelp =>
      'Si trova nella pagina webhook di Ko-fi. Senza di esso, questo server ignora Ko-fi.';

  @override
  String adminUserPlanUntil(String plan, String date) {
    return '$plan fino al $date';
  }

  @override
  String get errorReceiptUploadsDisabled => 'Il tuo piano non consente di caricare foto.';

  @override
  String get adminAutomaticPlans => 'Piani automatici';

  @override
  String get adminAutomaticPlansHelp =>
      'Gli account usano automaticamente il piano previsto per lo stato di conferma della loro email. Confermando l\'email il piano cambia subito. I piani a pagamento o assegnati manualmente hanno la precedenza. Imposta le foto a 0 per bloccare i caricamenti, anche nei gruppi coperti dal piano di un altro membro.';

  @override
  String get adminUnverifiedPlan => 'Senza email confermata';

  @override
  String get adminVerifiedPlan => 'Con email confermata';

  @override
  String get adminPlansHelp =>
      'Un nuovo limite vale per ciò che viene aggiunto dopo. Quello che c\'è resta. Lascia vuoto per nessun limite.';

  @override
  String get adminPlanAdd => 'Aggiungi piano';

  @override
  String adminPlanDefaultName(String name) {
    return '$name (predefinito)';
  }

  @override
  String adminPlanLimit(String label, String value) {
    return '$label: $value';
  }

  @override
  String adminPlanDays(int count) {
    return 'Giorni: $count';
  }

  @override
  String get adminProductsSection => 'Prodotti';

  @override
  String get adminProductsHelp =>
      'Un pagamento Ko-fi va al prodotto con il suo codice articolo del negozio, altrimenti a quello senza codice di cui raggiunge l\'importo. Un prodotto PayPal è un piano di abbonamento o un pagamento singolo.';

  @override
  String get adminProductAdd => 'Aggiungi prodotto';

  @override
  String get adminProductEdit => 'Modifica prodotto';

  @override
  String adminProductAnyPayment(String amount) {
    return 'Qualsiasi pagamento di almeno $amount';
  }

  @override
  String get adminProductName => 'Codice articolo del negozio';

  @override
  String get adminProductNameHelp =>
      'La parte finale del link dell\'articolo, ko-fi.com/s/<codice>. Lascia vuoto per abbinare una mancia in base all\'importo.';

  @override
  String get adminProductPlan => 'Piano';

  @override
  String get adminProductDays => 'Giorni';

  @override
  String get adminProductDaysHelp =>
      'Quanto dura un pagamento. Un nuovo pagamento si aggiunge al tempo rimasto.';

  @override
  String get adminProductMinAmount => 'Importo minimo';

  @override
  String get adminProductCurrency => 'Codice valuta';

  @override
  String get adminPlanId => 'ID';

  @override
  String get adminPlanIdHelp => 'Lettere minuscole, cifre e trattini. Non si può cambiare in seguito.';

  @override
  String get adminPlanName => 'Nome';

  @override
  String get adminPlanRank => 'Grado';

  @override
  String get adminPlanRankHelp => 'Un account con più piani ottiene quello con il grado più alto.';

  @override
  String get adminPlanDefault => 'Piano predefinito';

  @override
  String get adminPlanDefaultHelp => 'Per ogni account senza un altro piano.';

  @override
  String get adminPlanRemindersHelp =>
      'I gruppi con questo piano possono ricordare i pagamenti con una notifica.';

  @override
  String adminPlanRemoveTitle(String name) {
    return 'Rimuovere $name?';
  }

  @override
  String adminPlanRemoveBody(String products) {
    return 'I suoi prodotti vengono rimossi insieme e non si potranno più acquistare: $products';
  }

  @override
  String get adminEntitlementGranted => 'Assegnato da un amministratore';

  @override
  String get adminEntitlementRevoked => 'Revocato';

  @override
  String get adminEntitlementForever => 'Nessuna data di fine';

  @override
  String adminEntitlementUntil(String date) {
    return 'Fino al $date';
  }

  @override
  String adminEntitlementEnded(String date) {
    return 'Terminato il $date';
  }

  @override
  String get adminEntitlementsEmpty => 'Questo account non ha ancora piani.';

  @override
  String get adminEntitlementRevoke => 'Revoca';

  @override
  String adminEntitlementRevokeTitle(String plan) {
    return 'Revocare $plan?';
  }

  @override
  String adminEntitlementRevokeBody(String user) {
    return '$user perde subito questo piano. L\'azione non può essere annullata.';
  }

  @override
  String get adminEntitlementNote => 'Nota';

  @override
  String get adminEntitlementGrant => 'Assegna piano';

  @override
  String get adminPaymentApplied => 'Applicato';

  @override
  String get adminPaymentUnclaimed => 'Non rivendicato';

  @override
  String get adminPaymentUnmatched => 'Non abbinato';

  @override
  String get adminPaymentRefunded => 'Rimborsato';

  @override
  String get adminPaymentsAll => 'Tutti';

  @override
  String adminPaymentsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pagamenti',
      one: '1 pagamento',
    );
    return '$_temp0';
  }

  @override
  String get adminPaymentsEmpty => 'Nessun pagamento.';

  @override
  String get adminPaymentAssigned => 'Piano assegnato all\'account.';

  @override
  String get adminPaymentAssign => 'Assegna a un account';

  @override
  String get adminPaymentPickUser => 'Scegli un account.';

  @override
  String get errorBillingOff => 'Questo server non ha piani.';

  @override
  String get errorAlreadySponsored => 'Un altro membro ha già fatto l\'upgrade di questo gruppo.';

  @override
  String get errorPlanInUse => 'Account o prodotti usano ancora questo piano.';

  @override
  String get errorPaymentApplied => 'Questo pagamento è già stato applicato.';

  @override
  String get errorPaymentNotFound =>
      'Ancora nessun pagamento con questo ID. Se hai appena pagato, riprova tra un minuto.';

  @override
  String get errorPaymentNoPlan =>
      'Questo pagamento non corrisponde a nessun piano. Chiedi all\'amministratore del server di applicarlo.';

  @override
  String get errorPaymentRefunded => 'Questo pagamento è stato rimborsato.';

  @override
  String get errorPayPalSubscribed => 'Hai già questo abbonamento.';

  @override
  String get errorPayPalUnavailable => 'Al momento PayPal non è raggiungibile. Riprova più tardi.';

  @override
  String get errorInvalidPlan => 'Controlla le impostazioni del piano: qualcosa non è valido.';

  @override
  String errorLimitReceipts(int max) {
    return 'Questo gruppo ha raggiunto il limite di $max foto di ricevute.';
  }

  @override
  String errorLimitRecurring(int max) {
    return 'Questo gruppo ha raggiunto il limite di $max spese ricorrenti.';
  }

  @override
  String errorLimitJoinedGroups(int max) {
    return 'Hai raggiunto il limite di $max gruppi.';
  }

  @override
  String errorLimitMembers(int max) {
    return 'Questo gruppo ha raggiunto il limite di $max persone.';
  }

  @override
  String errorLimitSponsored(int max) {
    return 'Il tuo piano può fare l\'upgrade di massimo $max gruppi.';
  }

  @override
  String get errorLimitReminders => 'Il piano di questo gruppo non include i promemoria di pagamento.';

  @override
  String get errorLimitOther => 'Hai raggiunto un limite di questo server.';

  @override
  String get planTitle => 'Piano';

  @override
  String get planUnlimited => 'Nessun limite';

  @override
  String planUntil(String date) {
    return 'Fino al $date';
  }

  @override
  String get planSettingsHelp => 'Ciò che questo server conserva per te';

  @override
  String get planIntro =>
      'Dividere e saldare sono sempre gratuiti. Un piano cambia solo quanto questo server conserva per te.';

  @override
  String planUsage(int used, int limit) {
    return '$used di $limit';
  }

  @override
  String planUsed(int used) {
    return '$used in uso';
  }

  @override
  String get planLimits => 'Limiti';

  @override
  String get planLimitReceipts => 'Foto di ricevute per gruppo';

  @override
  String get planLimitRecurring => 'Spese ricorrenti per gruppo';

  @override
  String get planLimitJoinedGroups => 'Gruppi di cui fai parte';

  @override
  String get planLimitMembers => 'Persone per gruppo';

  @override
  String get planLimitSponsored => 'Gruppi con upgrade';

  @override
  String get planLimitReminders => 'Promemoria di pagamento';

  @override
  String get planIncluded => 'Incluso';

  @override
  String get planNotIncluded => 'Non incluso';

  @override
  String get planGet => 'Ottieni un piano';

  @override
  String get planKofi => 'Ko-fi';

  @override
  String get planKofiHelp =>
      'Acquista un piano su Ko-fi, poi aggiungi qui il pagamento con il suo ID transazione.';

  @override
  String get planPaymentClaim => 'Aggiungi un pagamento Ko-fi';

  @override
  String get planPaymentClaimHelp => 'Con l\'ID transazione della ricevuta di Ko-fi.';

  @override
  String get planPaymentClaimField => 'ID transazione o link del pagamento';

  @override
  String get planPaymentClaimAction => 'Aggiungi pagamento';

  @override
  String get planPaymentClaimed => 'Pagamento aggiunto';

  @override
  String planPayPalDays(int days) {
    return '$days giorni';
  }

  @override
  String get planPayPalManage => 'Gestisci l\'abbonamento PayPal';

  @override
  String get planPayPalManageHelp => 'Modificalo o annullalo su PayPal';

  @override
  String get planPayPalDone => 'Pagamento ricevuto. Il tuo piano è aggiornato.';

  @override
  String get planPayPalPending =>
      'PayPal sta ancora elaborando il pagamento. Il piano si aggiornerà una volta completato.';

  @override
  String get planPayPalCancelled => 'Pagamento annullato';

  @override
  String get planPayPalFailed => 'Il pagamento PayPal non è andato a buon fine.';

  @override
  String groupSponsor(String plan) {
    return 'Passa questo gruppo a $plan';
  }

  @override
  String groupSponsoredBy(String name) {
    return 'Upgrade di $name';
  }

  @override
  String get groupPlanReceipts => 'Foto di ricevute';

  @override
  String get accountDeletePlayNote =>
      'Un abbonamento Google Play non termina con il tuo account. Annullalo prima su Google Play.';

  @override
  String get planPlayManage => 'Gestisci abbonamento';

  @override
  String get planPlayManageHelp => 'Modificalo o annullalo su Google Play';

  @override
  String get planPlayFailed => 'Google Play non è riuscito a completare l\'acquisto.';

  @override
  String get planPlayPending =>
      'Il pagamento è ancora in elaborazione. Il piano inizierà appena andrà a buon fine.';

  @override
  String get planPlayOnHold =>
      'L\'ultimo pagamento non è andato a buon fine. Aggiorna il metodo di pagamento su Google Play per mantenere questo piano.';

  @override
  String get planPlayHeldElsewhere =>
      'Questo account Google Play ha già un abbonamento, che potrebbe appartenere a un altro account Balnana.';

  @override
  String get planPlayUnavailable => 'Impossibile raggiungere Google Play. Riprova più tardi.';

  @override
  String get errorInvalidPurchase => 'Google Play non riconosce questo acquisto.';

  @override
  String get errorPlayOtherAccount =>
      'Questo abbonamento appartiene a un altro account. Accedi a quello o annullalo su Google Play.';

  @override
  String get errorPlayUnavailable => 'Impossibile raggiungere Google Play. Riprova tra poco.';

  @override
  String get adminPlayPackage => 'Nome del pacchetto Google Play';

  @override
  String get adminPlayPackageHelp =>
      'L\'ID dell\'app su Google Play. Insieme all\'account di servizio qui sotto, attiva gli abbonamenti Google Play.';

  @override
  String get adminPlayServiceAccount => 'Account di servizio Google Play';

  @override
  String get adminPlayServiceAccountHelp =>
      'La chiave JSON di un account di servizio che può vedere e gestire ordini e abbonamenti in Play Console.';

  @override
  String get adminPlayPushAccount => 'Account push Pub/Sub';

  @override
  String get adminPlayPushAccountHelp =>
      'L\'email dell\'account di servizio con cui Pub/Sub firma i suoi invii. Senza, i rinnovi arrivano solo quando qualcuno apre la pagina del piano.';

  @override
  String get adminPayPalClientId => 'ID client PayPal';

  @override
  String get adminPayPalClientIdHelp =>
      'Da un\'app REST su developer.paypal.com. Lascia vuoto per disattivare PayPal.';

  @override
  String get adminPayPalSecret => 'Secret PayPal';

  @override
  String get adminPayPalWebhookId => 'ID webhook PayPal';

  @override
  String adminPayPalWebhook(String url) {
    return 'Aggiungi all\'app PayPal un webhook per gli eventi di pagamento, ordine e abbonamento, e inserisci il suo ID: $url';
  }

  @override
  String get adminPayPalSandbox => 'Sandbox PayPal';

  @override
  String get adminPayPalSandboxHelp =>
      'Usa la sandbox di PayPal, dove non si paga davvero nulla, con le credenziali di un\'app sandbox.';

  @override
  String get adminPayPalRequired => 'PayPal richiede insieme ID client, secret e ID webhook.';

  @override
  String adminPlayWebhook(String url) {
    return 'Endpoint push Pub/Sub, e anche il suo pubblico: $url';
  }

  @override
  String get adminProductProvider => 'Pagato con';

  @override
  String get adminProductPlayId => 'ID prodotto';

  @override
  String get adminProductPlayIdHelp =>
      'Come scritto in Play Console. Google Play indica quando termina ogni pagamento, quindi non ci sono giorni da impostare.';

  @override
  String get adminProductPayPalId => 'ID piano o nome';

  @override
  String get adminProductPayPalIdHelp =>
      'L\'ID di un piano di abbonamento PayPal, che inizia con P-. Qualsiasi altro nome è un pagamento singolo dell\'importo qui sotto.';

  @override
  String get adminProductWithoutTrial => 'ID piano senza prova';

  @override
  String get adminProductWithoutTrialHelp =>
      'Facoltativo. PayPal dà la prova gratuita di un piano a ogni abbonamento, quindi gli account che ne hanno già avuta una si abbonano invece a questo piano: lo stesso piano senza prova, che inizia con P-.';

  @override
  String get adminProductRemoveBody =>
      'I pagamenti per questo prodotto non verranno più applicati agli account. I piani già attivi restano fino alla scadenza.';

  @override
  String get errorRecentSignIn => 'Per sicurezza, esci e accedi di nuovo, poi riprova.';

  @override
  String get errorTooManyGroups => 'Sono troppi gruppi in una volta.';

  @override
  String get errorInvalidTimeZone => 'Il fuso orario di questo dispositivo non è riconosciuto.';

  @override
  String get errorInvalidColor => 'Questo colore non può essere usato.';

  @override
  String get errorPushOff => 'Questo server non invia notifiche.';

  @override
  String get refreshFailed => 'Aggiornamento non riuscito. Questi dati potrebbero non essere aggiornati.';

  @override
  String get sharePlanTitle => 'Upgrade dei gruppi';

  @override
  String get sharePlanSettingsHelp => 'Scegli quali gruppi passare al tuo piano';

  @override
  String get sharePlanHelp => 'Un gruppo con l\'upgrade ha i limiti del tuo piano, per tutti i suoi membri.';

  @override
  String groupSponsorHelp(String plan) {
    return 'Tutti nel gruppo ottengono i limiti del tuo piano $plan.';
  }

  @override
  String get twoFactorTitle => 'Accesso in due passaggi';

  @override
  String get twoFactorTotp => 'App di autenticazione';

  @override
  String get twoFactorTotpHelp =>
      'Chiedi un codice di un\'app di autenticazione quando accedi con la password';

  @override
  String get twoFactorConfirmBody => 'Inserisci la password per cambiare il modo in cui accedi.';

  @override
  String get twoFactorTotpScan =>
      'Scansiona questo codice con la tua app di autenticazione, oppure inserisci nell\'app la chiave qui sotto. Poi inserisci le sei cifre mostrate dall\'app.';

  @override
  String get twoFactorCode => 'Codice';

  @override
  String get twoFactorTurnOn => 'Attiva';

  @override
  String get twoFactorTurnOff => 'Disattiva';

  @override
  String get twoFactorTotpOffBody =>
      'All\'accesso non verrà più chiesto un codice della tua app e i codici di recupero smetteranno di funzionare. Inserisci la password per disattivarla.';

  @override
  String get twoFactorRecoveryTitle => 'Codici di recupero';

  @override
  String get twoFactorRecoveryBody =>
      'Conservali in un posto sicuro. Ognuno ti fa accedere una volta quando non hai la tua app di autenticazione. Non verranno mostrati di nuovo.';

  @override
  String get twoFactorRecoveryCopied => 'Codici di recupero copiati';

  @override
  String get twoFactorEmail => 'Codice via email';

  @override
  String twoFactorEmailHelp(String email) {
    return 'Invia un codice a $email quando accedi con la password';
  }

  @override
  String get signInCodeTotp => 'Inserisci il codice della tua app di autenticazione.';

  @override
  String get signInCodeEmail => 'Inserisci il codice che ti abbiamo inviato via email.';

  @override
  String get signInCodeEither =>
      'Inserisci il codice della tua app di autenticazione, oppure fattene inviare uno via email.';

  @override
  String get signInCodeRecoveryHelp => 'Va bene anche un codice di recupero.';

  @override
  String get signInCodeSend => 'Inviami un codice via email';

  @override
  String get signInCodeResend => 'Invia di nuovo il codice';

  @override
  String get signInCodeSent => 'Ti abbiamo inviato un codice via email. È valido per 10 minuti.';

  @override
  String get errorInvalidCode => 'Il codice non è corretto o è scaduto.';

  @override
  String get adminSectionEnv => 'File di ambiente';

  @override
  String get adminEnvOnly => 'Leggi le impostazioni solo da .env';

  @override
  String get adminEnvOnlyOn =>
      'Attivo. Il server legge queste impostazioni solo dal suo file .env e ignora ciò che è stato salvato qui. Modificale in quel file e riavvia il server.';

  @override
  String get adminEnvOnlyOff =>
      'Non attivo. Imposta BALNANA_ENV_ONLY=true nel file .env del server per leggere tutte le impostazioni da lì e ignorare ciò che è salvato qui.';

  @override
  String adminEnvOnlyLocked(String key) {
    return 'Solo $key nel file .env del server cambia questa impostazione';
  }

  @override
  String get adminExport => 'Esporta come .env';

  @override
  String get adminExportHelp => 'Scarica le impostazioni salvate qui come righe per il file .env del server';

  @override
  String get adminExportBody =>
      'Il file contiene tutte le impostazioni salvate, comprese password e chiavi. Inserisci la password di amministratore per scaricarlo.';

  @override
  String get adminExportDone => 'Impostazioni esportate';

  @override
  String get planCompare => 'Confronta i piani';

  @override
  String get planCompareHelp => 'I limiti di ogni gruppo dipendono dal piano che lo copre.';

  @override
  String get planCompareFeature => 'Funzionalità';

  @override
  String get planCompareScroll => 'Scorri lateralmente per confrontare tutti i piani.';

  @override
  String get planCurrent => 'Piano attuale';

  @override
  String get groupPasswordTitle => 'Questo gruppo ha una password';

  @override
  String get groupPasswordBody => 'Inseriscila per aprire il gruppo. Questo dispositivo la ricorderà.';

  @override
  String get groupPasswordLockedHelp => 'Aprilo e inserisci la sua password.';

  @override
  String get groupPassword => 'Password del gruppo';

  @override
  String get groupUnlock => 'Apri gruppo';

  @override
  String get groupPasswordWrong => 'La password non è corretta.';

  @override
  String get groupPasswordOnHelp => 'Attiva. Il link da solo non apre più il gruppo.';

  @override
  String get groupPasswordOffHelp => 'Disattiva. Chiedi una password prima che il link apra il gruppo.';

  @override
  String get groupPasswordSet => 'Imposta una password';

  @override
  String get groupPasswordChange => 'Cambia la password';

  @override
  String get groupPasswordNew => 'Nuova password';

  @override
  String get groupPasswordRemove => 'Rimuovi';

  @override
  String get groupPasswordHelp =>
      'Chi apre il gruppo dal suo link la inserisce una volta su ogni dispositivo, anche chi è già nel gruppo. Condividila separatamente dal link.';

  @override
  String get groupPasswordMembersHelp => 'I membri che accedono con il proprio account non ne hanno bisogno.';

  @override
  String get groupPasswordSetDone => 'Password salvata';

  @override
  String get groupPasswordRemoved => 'Password rimossa';

  @override
  String get errorPasswordRequired => 'Questo gruppo richiede la sua password.';

  @override
  String get errorLinkClosed =>
      'Solo chi è invitato via email può unirsi a questo gruppo. Chiedi a un membro di invitarti.';

  @override
  String get joinLinkClosedTitle => 'Unirsi tramite link è disattivato';

  @override
  String get errorNoPassword => 'Questo gruppo non ha più una password.';

  @override
  String activityGroupPasswordSet(String who) {
    return '$who ha impostato la password del gruppo';
  }

  @override
  String activityGroupPasswordRemoved(String who) {
    return '$who ha rimosso la password del gruppo';
  }

  @override
  String get termsTitle => 'Termini di servizio';

  @override
  String get termsAgreement =>
      'Creando un account, accetti i termini di servizio e l\'informativa sulla privacy.';

  @override
  String get planTermsHelp =>
      'Pagando, accetti i termini di servizio, comprese le regole su disdetta e rimborsi.';

  @override
  String get adminTermsUrl => 'Link ai termini di servizio';

  @override
  String get adminTermsUrlHelp =>
      'I tuoi termini di servizio, collegati dove le persone si registrano e acquistano un piano. Se il campo è vuoto, l\'app non mostra termini.';

  @override
  String get adminSectionIos => 'App iOS';

  @override
  String get adminSectionIosBody =>
      'L\'app iOS accede con Apple e vende abbonamenti tramite l\'App Store per il bundle ID impostato qui.';

  @override
  String get adminAppleBundleId => 'Bundle ID iOS';

  @override
  String get adminAppleBundleIdHelp =>
      'Il bundle ID dell\'app iOS, ad esempio com.balnana.app. Attiva «Accedi con Apple» in quell\'app e, con la fatturazione, gli abbonamenti App Store.';

  @override
  String get adminAppleTeamId => 'ID team Apple';

  @override
  String get adminAppleTeamIdHelp =>
      'L\'ID team dell\'account sviluppatore Apple che firma l\'app iOS, ad esempio A1B2C3D4E5. L\'app con il bundle ID qui sopra (com.balnana.app se vuoto) apre così i link di questo server.';

  @override
  String get adminAppStoreSandbox => 'Accetta acquisti sandbox dell\'App Store';

  @override
  String get adminAppStoreSandboxHelp =>
      'Accetta anche gli acquisti dalla sandbox dell\'App Store, dove TestFlight, Xcode e la revisione delle app acquistano senza pagare. Necessario mentre Apple esamina l\'app.';

  @override
  String adminAppStoreWebhook(String url) {
    return 'URL di App Store Server Notifications V2, per App Store Connect: $url';
  }

  @override
  String get planAppStoreManageHelp => 'Modificalo o annullalo nell\'App Store';

  @override
  String get planAppStoreFailed => 'L\'App Store non è riuscito a completare l\'acquisto.';

  @override
  String get planAppStorePending =>
      'L\'acquisto è in attesa di approvazione. Il piano inizia appena viene approvato.';

  @override
  String get planAppStoreUnavailable => 'Impossibile raggiungere l\'App Store. Riprova più tardi.';

  @override
  String get planAppStoreRenewal =>
      'Il pagamento viene addebitato sul tuo ID Apple alla conferma. L\'abbonamento si rinnova automaticamente a meno che non venga annullato almeno 24 ore prima della fine del periodo in corso. Puoi gestirlo o annullarlo nelle impostazioni del tuo account App Store.';

  @override
  String get planRestore => 'Ripristina acquisti';

  @override
  String get planRestoreHelp => 'Recupera un abbonamento acquistato con questo ID Apple';

  @override
  String get planRestoreNone => 'Nessun abbonamento da ripristinare su questo ID Apple.';

  @override
  String get errorInvalidAppStorePurchase => 'L\'App Store non riconosce questo acquisto.';

  @override
  String get errorAppStoreOtherAccount =>
      'Questo abbonamento appartiene a un altro account. Accedi a quello, oppure annullalo nell\'App Store.';

  @override
  String get signInWithAppleFailed => 'L\'accesso con Apple non è stato completato. Riprova.';

  @override
  String get accountDeleteAppStoreNote =>
      'Un abbonamento App Store non termina con il tuo account. Annullalo prima nell\'App Store.';

  @override
  String get adminProductAppStoreIdHelp =>
      'Come indicato in App Store Connect, per un abbonamento a rinnovo automatico. L\'App Store indica quando termina ogni pagamento, quindi non ci sono giorni da impostare.';

  @override
  String get viewOnlyLive => 'Sola lettura · Sempre aggiornato';

  @override
  String viewOnlyAsOf(String date) {
    return 'Sola lettura · Al $date';
  }

  @override
  String get viewRefresh => 'Aggiorna';

  @override
  String get viewBalances => 'Saldi';

  @override
  String get viewEmptyBody => 'Le spese aggiunte al gruppo appariranno qui.';

  @override
  String get viewMissingTitle => 'Questo link non funziona';

  @override
  String get viewMissingBody =>
      'È stato disattivato, oppure il gruppo è stato eliminato. Chiedi un nuovo link a qualcuno del gruppo.';

  @override
  String get viewExpiredTitle => 'Questo link è scaduto';

  @override
  String get viewExpiredBody => 'Chiedi un nuovo link a qualcuno del gruppo.';

  @override
  String get viewPausedTitle => 'Questo link è in pausa';

  @override
  String get viewPausedBody =>
      'Il piano del gruppo al momento non include i link in sola lettura. Il link tornerà a funzionare quando li includerà.';

  @override
  String get planLimitViewLink => 'Link in sola lettura';

  @override
  String get adminPlanViewLinkHelp =>
      'I gruppi con questo piano possono condividere un link che mostra il gruppo a chiunque, senza accedere.';

  @override
  String get errorLimitViewLink => 'Il piano di questo gruppo non include un link in sola lettura.';

  @override
  String get errorViewLinkExists => 'Questo gruppo ha già un link in sola lettura.';

  @override
  String get errorInvalidShow => 'Un link in sola lettura deve mostrare saldi, spese o statistiche.';

  @override
  String get errorInvalidExpiry => 'Scegli una data di fine futura.';

  @override
  String get viewLinkTitle => 'Link in sola lettura';

  @override
  String get viewLinkHelp => 'Permetti a chiunque di vedere il gruppo senza unirsi';

  @override
  String get viewLinkIntro =>
      'Chiunque abbia questo link può vedere il gruppo, senza account e senza unirsi. Non può modificare nulla. Un gruppo ha un solo link alla volta.';

  @override
  String get viewLinkCopied => 'Link copiato. Chiunque lo abbia può vedere questo gruppo.';

  @override
  String get viewLinkNeedsPlan => 'Richiede un piano superiore';

  @override
  String get viewLinkNeedsPlanHelp => 'Il piano di questo gruppo non include un link in sola lettura.';

  @override
  String get viewLinkKind => 'Aggiornamenti';

  @override
  String get viewLinkLive => 'Sempre aggiornato';

  @override
  String get viewLinkLiveHelp => 'Mostra il gruppo com’è ogni volta che viene aperto.';

  @override
  String get viewLinkSnapshot => 'Istantanea';

  @override
  String get viewLinkSnapshotHelp => 'Mostra il gruppo com’è adesso e non cambia mai.';

  @override
  String viewLinkSnapshotOf(String date) {
    return 'Istantanea del $date';
  }

  @override
  String get viewLinkSnapshotMade =>
      'Le modifiche successive non compaiono. Per mostrarle, disattiva questo link e creane uno nuovo.';

  @override
  String get viewLinkShows => 'Cosa mostra';

  @override
  String get viewLinkShowNotes => 'Note delle spese';

  @override
  String get viewLinkShowPlaces => 'Luoghi delle spese';

  @override
  String get viewLinkShowReceipts => 'Foto delle ricevute';

  @override
  String get viewLinkReceiptsLiveOnly =>
      'Solo i link sempre aggiornati possono mostrare le foto delle ricevute.';

  @override
  String get viewLinkSnapshotKeepsShown =>
      'Un’istantanea conserva questo solo finché è attivo. Una volta disattivato, non si può riattivare.';

  @override
  String get viewLinkExpiry => 'Valido fino a';

  @override
  String get viewLinkNoExpiry => 'Valido finché non viene disattivato';

  @override
  String viewLinkExpiresOn(String date) {
    return 'Fine del $date';
  }

  @override
  String get viewLinkClearExpiry => 'Rimuovi data di fine';

  @override
  String get viewLinkCreate => 'Crea link';

  @override
  String get viewLinkPausedHelp =>
      'Nessuno può aprirlo finché il piano del gruppo non include di nuovo i link in sola lettura.';

  @override
  String viewLinkQrLabel(String group) {
    return 'Codice QR del link in sola lettura a $group';
  }

  @override
  String viewLinkLastOpened(String date) {
    return 'Ultima apertura il $date';
  }

  @override
  String get viewLinkNeverOpened => 'Non ancora aperto';

  @override
  String get viewLinkTurnOff => 'Disattiva link';

  @override
  String get viewLinkTurnOffHelp => 'Smette di funzionare. Un nuovo link avrebbe un indirizzo diverso.';

  @override
  String get viewLinkTurnOffTitle => 'Disattivare il link in sola lettura?';

  @override
  String get viewLinkTurnOffBody =>
      'Chi lo ha non potrà più vedere il gruppo. L’operazione non può essere annullata.';

  @override
  String activityViewLinkCreated(String who) {
    return '$who ha creato un link in sola lettura';
  }

  @override
  String activityViewLinkChanged(String who) {
    return '$who ha modificato il link in sola lettura';
  }

  @override
  String activityViewLinkRevoked(String who) {
    return '$who ha disattivato il link in sola lettura';
  }

  @override
  String get planView => 'Vedi i piani';

  @override
  String get planHeroTitle => 'Fai di più con un piano';

  @override
  String get planHeroShare => 'Una persona fa l’upgrade, ne beneficia tutto il gruppo';

  @override
  String planHeroShareCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Fai l’upgrade di un massimo di $count gruppi per tutti i loro membri',
      one: 'Fai l’upgrade di 1 gruppo per tutti i suoi membri',
    );
    return '$_temp0';
  }

  @override
  String get planHeroShareUnlimited => 'Fai l’upgrade di quanti gruppi vuoi per tutti i loro membri';

  @override
  String planBenefits(String plan) {
    return 'Cosa aggiunge $plan';
  }

  @override
  String planUpgradeTo(String plan) {
    return 'Passa a $plan';
  }

  @override
  String planBuy(String plan) {
    return 'Acquista $plan';
  }

  @override
  String planPeriodMonths(int months) {
    String _temp0 = intl.Intl.pluralLogic(months, locale: localeName, other: '$months mesi', one: '1 mese');
    return '$_temp0';
  }

  @override
  String planPeriodYears(int years) {
    String _temp0 = intl.Intl.pluralLogic(years, locale: localeName, other: '$years anni', one: '1 anno');
    return '$_temp0';
  }

  @override
  String get planAutoRenews => 'Abbonamento con rinnovo automatico';

  @override
  String get planOnceNote => 'Pagamento unico, senza rinnovo';

  @override
  String get planPriceAtPayPal => 'Il prezzo è indicato su PayPal';

  @override
  String get planCancelAnytime => 'Annulla quando vuoi.';

  @override
  String get planFreeForever => 'Dividere e saldare sono sempre gratuiti.';

  @override
  String get planSupports => 'I piani a pagamento mantengono attivo questo server.';

  @override
  String get planKofiBuy => 'Acquista su Ko-fi';

  @override
  String planUsageNow(String plan) {
    return 'Il tuo utilizzo ($plan)';
  }

  @override
  String get planPriceAtKofi => 'Il prezzo è indicato su Ko-fi';

  @override
  String get adminProductDisplayPrice => 'Prezzo mostrato';

  @override
  String get adminProductDisplayPriceHelp =>
      'Mostrato nella pagina dei piani, ad esempio US\$5. Non cambia l’importo addebitato né l’abbinamento dei pagamenti. Se vuoto, viene mostrato l’importo qui sopra.';

  @override
  String adminProductShownPrice(String price) {
    return 'Mostrato come $price';
  }
}
