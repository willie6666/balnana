// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get appTitle => 'Balnana';

  @override
  String get commonCancel => 'Batal';

  @override
  String get commonRetry => 'Coba lagi';

  @override
  String get offlineBar =>
      'Offline. Menampilkan yang disimpan perangkat ini; pengeluaran dan pembayaran baru diunggah saat tersambung kembali.';

  @override
  String get getAppBar => 'Pasang aplikasi Android untuk akses lebih cepat dan widget layar utama.';

  @override
  String get getAppAction => 'Pasang';

  @override
  String get getAppDismiss => 'Tutup';

  @override
  String offlinePending(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count item menunggu diunggah.');
    return '$_temp0';
  }

  @override
  String get pendingSaved => 'Disimpan di perangkat ini. Akan diunggah saat Anda kembali online.';

  @override
  String get pendingWaiting => 'Menunggu diunggah';

  @override
  String pendingRefused(String error) {
    return 'Tidak diunggah: $error';
  }

  @override
  String get pendingDiscard => 'Buang';

  @override
  String get offlineNoReceipt =>
      'Foto struk tidak bisa disimpan saat offline. Hapus foto untuk menyimpan pengeluaran sekarang, atau coba lagi saat kembali online.';

  @override
  String get commonSave => 'Simpan';

  @override
  String get commonClear => 'Hapus';

  @override
  String get iconChoose => 'Pilih ikon';

  @override
  String get iconNone => 'Tanpa ikon';

  @override
  String get iconSearchHint => 'Cari, atau ketik emoji apa saja';

  @override
  String get iconUseTyped => 'Gunakan emoji ini';

  @override
  String get iconNoMatch => 'Ikon tidak ditemukan. Ketik emoji untuk menggunakannya.';

  @override
  String get iconSectionTravel => 'Perjalanan & tempat';

  @override
  String get iconSectionFood => 'Makanan & minuman';

  @override
  String get iconSectionActivities => 'Aktivitas';

  @override
  String get iconSectionHome => 'Rumah & tagihan';

  @override
  String get iconSectionPeople => 'Orang';

  @override
  String get iconSectionNature => 'Hewan & alam';

  @override
  String get iconSectionObjects => 'Uang & barang';

  @override
  String get iconSectionSymbols => 'Simbol';

  @override
  String get commonRemove => 'Hapus';

  @override
  String get commonUndo => 'Urungkan';

  @override
  String get someone => 'Seseorang';

  @override
  String get errorTooLarge => 'File ini terlalu besar untuk dikirim ke server.';

  @override
  String get errorBusy => 'Server sedang sibuk. Coba lagi sebentar.';

  @override
  String get errorTimeout => 'Pengiriman terlalu lama. Periksa koneksi Anda lalu coba lagi.';

  @override
  String get errorBadOrigin =>
      'Server tidak menerima login dari alamat ini. Pengelola server perlu memeriksa URL publiknya.';

  @override
  String get errorInvalidCategory => 'Kategori itu sudah dihapus. Pilih kategori lain.';

  @override
  String get errorBuiltinCategory => 'Kategori bawaan hanya bisa disembunyikan.';

  @override
  String get errorUnknownMember =>
      'Seseorang dalam pengeluaran ini sudah tidak ada di grup. Muat ulang lalu coba lagi.';

  @override
  String get errorNoPayers => 'Pilih siapa yang membayar.';

  @override
  String get errorPayerTotal => 'Jumlah yang dibayar setiap orang harus sama dengan total.';

  @override
  String get errorPayerTooSmall =>
      'Bagian pembayaran seseorang menjadi nol dalam mata uang grup. Periksa jumlahnya.';

  @override
  String get errorInvalidNote => 'Catatan terlalu panjang atau berisi karakter yang tidak dapat disimpan.';

  @override
  String get errorInvalidDate => 'Tanggal itu di luar rentang yang diperbolehkan.';

  @override
  String get errorGeneric => 'Terjadi kesalahan. Coba lagi.';

  @override
  String get errorNetwork => 'Tidak dapat terhubung ke server. Periksa koneksi Anda.';

  @override
  String get errorNotFound => 'Data ini sudah tidak ada.';

  @override
  String get errorRequired => 'Wajib diisi';

  @override
  String get errorInvalidName => 'Masukkan nama maksimal 100 karakter.';

  @override
  String get errorDuplicateName => 'Nama itu sudah digunakan anggota lain di grup ini.';

  @override
  String get errorTooManyMembers => 'Jumlah anggota grup ini sudah mencapai batas.';

  @override
  String get errorTooManyCategories => 'Jumlah kategori grup ini sudah mencapai batas.';

  @override
  String get errorDuplicateCategory => 'Grup ini sudah memiliki kategori dengan nama itu.';

  @override
  String get errorInvalidCurrency => 'Masukkan kode mata uang tiga huruf, misalnya USD.';

  @override
  String get errorInvalidTitle => 'Masukkan judul maksimal 200 karakter.';

  @override
  String get errorInvalidLocation => 'Masukkan nama tempat satu baris, maksimal 200 karakter.';

  @override
  String get errorInvalidSymbol => 'Masukkan simbol maksimal 8 karakter.';

  @override
  String get errorInvalidEmoji => 'Pilih satu emoji sebagai ikon.';

  @override
  String get errorMemberHasBalance => 'Lunasi saldo orang ini sebelum menghapusnya.';

  @override
  String get errorVersionConflict =>
      'Orang lain mengubah pengeluaran ini saat Anda mengeditnya. Muat ulang untuk melihat perubahan mereka.';

  @override
  String get errorSignInRequired => 'Login untuk melakukan ini.';

  @override
  String get errorRateLimited => 'Terlalu banyak permintaan. Tunggu sebentar lalu coba lagi.';

  @override
  String get errorNotAMember => 'Anda belum bergabung ke grup ini.';

  @override
  String get errorNotAllowed => 'Anda tidak diizinkan melakukan ini.';

  @override
  String get errorLinkGroupsOff => 'Server ini tidak mengizinkan grup dibuka hanya dengan tautan.';

  @override
  String get errorMemberClaimed => 'Seseorang sudah bergabung sebagai orang itu.';

  @override
  String get errorMemberLeft => 'Seseorang dalam pengeluaran ini sudah keluar dari grup.';

  @override
  String get errorInvalidEmail => 'Masukkan alamat email.';

  @override
  String get errorInvalidPassword => 'Gunakan 8 sampai 200 karakter.';

  @override
  String get errorEmailTaken => 'Akun dengan email itu sudah ada. Silakan login.';

  @override
  String get errorSignupClosed => 'Server ini tidak menerima pembuatan akun baru.';

  @override
  String get errorInvalidCredentials => 'Email dan kata sandi tidak cocok.';

  @override
  String get errorWrongPassword => 'Kata sandi Anda saat ini salah.';

  @override
  String get errorAccountsOff => 'Server ini tidak menggunakan akun.';

  @override
  String get errorInvalidAmount => 'Masukkan jumlah yang lebih besar dari nol.';

  @override
  String get errorTooManyDecimals => 'Terlalu banyak angka desimal untuk mata uang ini.';

  @override
  String get errorAmountTooLarge => 'Jumlah itu terlalu besar.';

  @override
  String get errorNoShares => 'Pilih setidaknya satu orang untuk berbagi biaya.';

  @override
  String get errorInvalidShare => 'Setiap porsi harus berupa angka.';

  @override
  String get errorExactTotal => 'Jumlahnya harus sama dengan total.';

  @override
  String get errorPayersTotal => 'Jumlah yang dibayar semua orang harus sama dengan total.';

  @override
  String get categoryFood => 'Makanan & minuman';

  @override
  String get categoryGroceries => 'Belanja bahan makanan';

  @override
  String get categoryTransport => 'Transportasi';

  @override
  String get categoryTravel => 'Perjalanan';

  @override
  String get categoryLodging => 'Penginapan';

  @override
  String get categoryRent => 'Sewa';

  @override
  String get categoryUtilities => 'Tagihan rumah';

  @override
  String get categoryEntertainment => 'Hiburan';

  @override
  String get categoryShopping => 'Belanja';

  @override
  String get categoryHealth => 'Kesehatan';

  @override
  String get categoryGifts => 'Hadiah';

  @override
  String get categoryTransfer => 'Transfer';

  @override
  String get categoryOther => 'Lainnya';

  @override
  String get groupNew => 'Grup baru';

  @override
  String get groupSwitch => 'Ganti grup';

  @override
  String get groupReorder => 'Seret untuk mengurutkan';

  @override
  String get groupCreate => 'Buat grup';

  @override
  String groupMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count orang', one: '1 orang');
    return '$_temp0';
  }

  @override
  String pillOwed(String amount) {
    return 'Anda akan menerima $amount';
  }

  @override
  String pillOwe(String amount) {
    return 'Anda harus membayar $amount';
  }

  @override
  String get pillSettled => 'Lunas';

  @override
  String get groupMissingTitle => 'Grup tidak ditemukan';

  @override
  String get groupMissingBody =>
      'Grup ini telah dihapus atau tautannya direset. Minta tautan baru kepada anggota grup.';

  @override
  String get groupLockedTitle => 'Grup ini terkunci';

  @override
  String get groupLockedBody => 'Buka untuk login atau memasukkan kata sandinya.';

  @override
  String get groupForget => 'Hapus dari perangkat ini';

  @override
  String get groupLinkOtherServer =>
      'Tautan ini berasal dari server lain. Hubungkan ke server tersebut untuk membukanya.';

  @override
  String get openLinkTitle => 'Buka tautan grup';

  @override
  String get openLinkBody => 'Tempel tautan yang dibagikan kepada Anda untuk bergabung ke grup mereka.';

  @override
  String get openLinkLabel => 'Tautan grup';

  @override
  String get openLinkAction => 'Buka';

  @override
  String get openLinkInvalid => 'Sepertinya ini bukan tautan grup Balnana.';

  @override
  String get groupName => 'Nama grup';

  @override
  String get groupNameHint => 'Liburan ke Lisbon';

  @override
  String get groupCurrency => 'Mata uang';

  @override
  String get groupCurrencyHelp =>
      'Semua pengeluaran dalam grup ini menggunakan mata uang ini. Mata uang tidak dapat diubah nanti.';

  @override
  String groupCurrencyHelpNamed(String name) {
    return '$name. Semua pengeluaran dalam grup ini menggunakan mata uang ini. Mata uang tidak dapat diubah nanti.';
  }

  @override
  String get currencyChoose => 'Pilih mata uang';

  @override
  String get currencySearchHint => 'Cari berdasarkan kode atau nama';

  @override
  String get currencySuggested => 'Disarankan';

  @override
  String get currencyAll => 'Semua mata uang';

  @override
  String currencyUseTyped(String code) {
    return 'Gunakan $code';
  }

  @override
  String get currencyNoMatch => 'Mata uang tidak ditemukan. Ketik kode tiga huruf untuk menggunakannya.';

  @override
  String get groupSymbol => 'Simbol';

  @override
  String get groupSymbolChoose => 'Pilih simbol';

  @override
  String groupSymbolExample(String example) {
    return 'Jumlah akan terlihat seperti $example';
  }

  @override
  String get groupColor => 'Warna';

  @override
  String colorSwatch(int number, int count) {
    return 'Warna $number dari $count';
  }

  @override
  String get groupPeople => 'Orang';

  @override
  String get groupYourName => 'Nama Anda';

  @override
  String groupPersonName(int number) {
    return 'Orang $number';
  }

  @override
  String get groupAddPerson => 'Tambah orang';

  @override
  String get groupPeopleHelp =>
      'Anda bisa menambahkan orang nanti, atau mereka dapat bergabung lewat tautan.';

  @override
  String get identityTitle => 'Siapa Anda?';

  @override
  String get identityBody =>
      'Pilih nama Anda agar Balnana dapat menunjukkan saldo Anda. Hanya perangkat ini yang mengingatnya.';

  @override
  String get identityNew => 'Saya orang baru';

  @override
  String get identityNewTitle => 'Bergabung ke grup ini';

  @override
  String get identityJoin => 'Bergabung';

  @override
  String get identityChange => 'Identitas Anda';

  @override
  String get identityNone => 'Belum dipilih';

  @override
  String get memberName => 'Nama';

  @override
  String memberYou(String name) {
    return '$name (Anda)';
  }

  @override
  String get memberAdd => 'Tambah orang';

  @override
  String get memberAddTitle => 'Tambah seseorang';

  @override
  String get memberRename => 'Ganti nama';

  @override
  String get paymentDetailCopy => 'Salin';

  @override
  String get errorNothingOwed => 'Saat ini dia tidak berutang apa pun padamu.';

  @override
  String get memberRenameTitle => 'Ganti nama';

  @override
  String memberRemoveTitle(String name) {
    return 'Hapus $name?';
  }

  @override
  String get memberRemoveBody => 'Pengeluaran dan saldo orang ini tetap ada di grup.';

  @override
  String get groupLinkCopied => 'Tautan disalin. Siapa pun yang memilikinya dapat membuka grup ini.';

  @override
  String get groupShare => 'Bagikan tautan';

  @override
  String groupShareMessage(String group) {
    return 'Gabung ke $group di Balnana untuk membagi pengeluaran bersama.';
  }

  @override
  String get groupSettings => 'Setelan grup';

  @override
  String get groupEdit => 'Edit grup';

  @override
  String get groupSharing => 'Berbagi';

  @override
  String get groupCopyLink => 'Salin tautan';

  @override
  String get groupShareLink => 'Bagikan tautan grup';

  @override
  String groupQrLabel(String group) {
    return 'Kode QR untuk tautan ke $group';
  }

  @override
  String get groupCopyLinkHelp => 'Siapa pun yang memiliki tautan dapat melihat dan mengedit grup ini.';

  @override
  String get groupCopyLinkHelpAccounts => 'Orang yang memiliki tautan dapat meminta bergabung setelah login.';

  @override
  String get groupLinkClosedHelp => 'Bergabung lewat tautan dinonaktifkan. Undang orang lewat email.';

  @override
  String get linkAccessTitle => 'Terbuka untuk siapa pun yang memiliki tautan';

  @override
  String get linkAccessHelp => 'Izinkan orang melihat dan mengedit tanpa akun';

  @override
  String get linkClosedTitle => 'Blokir bergabung lewat tautan';

  @override
  String get linkClosedHelp => 'Hanya anggota saat ini dan orang yang diundang lewat email yang bisa masuk';

  @override
  String get groupFeatures => 'Fitur';

  @override
  String get groupFeaturesHelp =>
      'Jika dimatikan, tidak bisa ditambahkan ke pengeluaran. Yang sudah ada tetap disimpan.';

  @override
  String get groupFeatureForeign => 'Mata uang lain';

  @override
  String get groupFeatureForeignHelp => 'Pengeluaran yang dibayar dengan mata uang selain mata uang grup';

  @override
  String get groupFeatureRecurring => 'Pengeluaran berulang';

  @override
  String get groupFeatureRecurringHelp => 'Ditambahkan sesuai jadwal. Jika dimatikan, jadwal menunggu';

  @override
  String get groupFeaturePlaces => 'Lokasi';

  @override
  String get groupFeaturePlacesHelp => 'Tempat pengeluaran terjadi';

  @override
  String get groupFeatureReceipts => 'Struk';

  @override
  String get groupFeatureReceiptsHelp => 'Foto struk';

  @override
  String get errorFeatureOff => 'Grup ini mematikannya. Bisa dinyalakan lagi di pengaturan grup.';

  @override
  String get resetLinkTitle => 'Reset tautan';

  @override
  String get resetLinkHelp => 'Buat tautan baru; tautan lama tidak akan berfungsi';

  @override
  String get resetLinkBody =>
      'Tautan saat ini akan berhenti berfungsi untuk semua orang. Bagikan tautan baru kepada orang yang seharusnya tetap punya akses.';

  @override
  String get resetLinkAction => 'Atur ulang';

  @override
  String get resetLinkDone => 'Tautan direset. Bagikan tautan yang baru.';

  @override
  String get groupThisDevice => 'Perangkat ini';

  @override
  String get groupData => 'Data';

  @override
  String get categoriesTitle => 'Kategori';

  @override
  String get categoriesHelp => 'Tambahkan kategori sendiri atau sembunyikan yang tidak digunakan';

  @override
  String get categoriesOwn => 'Kategori grup ini';

  @override
  String get categoriesOwnEmpty => 'Belum ada kategori khusus untuk grup ini.';

  @override
  String get categoriesBuiltIn => 'Bawaan';

  @override
  String get categoriesBuiltInHelp =>
      'Kategori tersembunyi tidak tersedia untuk pengeluaran baru. Pengeluaran yang sudah memakai kategori itu tetap menggunakannya.';

  @override
  String get categoryAdd => 'Tambah kategori';

  @override
  String get categoryEdit => 'Edit kategori';

  @override
  String get categoryName => 'Nama';

  @override
  String get categoryDelete => 'Hapus kategori';

  @override
  String categoryDeleteTitle(String name) {
    return 'Hapus $name?';
  }

  @override
  String get categoryDeleteBody => 'Pengeluaran dalam kategori ini tidak akan memiliki kategori.';

  @override
  String get categoryDeleteAction => 'Hapus';

  @override
  String get exportCsv => 'Ekspor sebagai CSV';

  @override
  String get exportCsvHelp => 'Semua pengeluaran dan pembayaran, untuk spreadsheet';

  @override
  String get exportCsvDone => 'Diekspor';

  @override
  String get forgetTitle => 'Hapus dari perangkat ini';

  @override
  String get forgetHelp => 'Grup tetap tersimpan di server untuk orang lain';

  @override
  String get forgetBody => 'Anda bisa membukanya lagi dengan tautan.';

  @override
  String get groupYou => 'Anda';

  @override
  String get leaveTitle => 'Keluar dari grup';

  @override
  String get leaveHelp => 'Pengeluaran Anda tetap ada; Anda bisa bergabung lagi lewat tautan';

  @override
  String get leaveBody => 'Grup akan hilang dari daftar Anda. Pengeluaran dan saldo Anda tetap ada di grup.';

  @override
  String get leaveAction => 'Keluar';

  @override
  String get tabExpenses => 'Pengeluaran';

  @override
  String get heroWhoTitle => 'Siapa Anda di grup ini?';

  @override
  String get heroWhoBody => 'Pilih nama Anda untuk melihat jumlah yang harus Anda bayar dan terima.';

  @override
  String get heroWhoAction => 'Pilih';

  @override
  String get heroJoinTitle => 'Anda sedang melihat grup ini';

  @override
  String get heroJoinBody =>
      'Bergabunglah untuk menambahkan pengeluaran dan melihat jumlah yang harus Anda bayar.';

  @override
  String get joinAction => 'Bergabung';

  @override
  String get heroOwed => 'Jumlah yang harus dibayarkan kepada Anda';

  @override
  String get heroOwe => 'Jumlah yang harus Anda bayar';

  @override
  String get heroSettled => 'Saldo Anda sudah lunas';

  @override
  String heroYouAre(String name) {
    return 'Anda adalah $name';
  }

  @override
  String get expenseAdd => 'Tambah pengeluaran';

  @override
  String shortcutAddExpense(String group) {
    return 'Tambah di $group';
  }

  @override
  String get widgetPickGroup => 'Tampilkan grup mana?';

  @override
  String get widgetNoGroups => 'Buka Balnana dan tambahkan grup terlebih dahulu.';

  @override
  String get expensesEmptyTitle => 'Belum ada pengeluaran';

  @override
  String get expensesEmptyBody =>
      'Tambahkan pengeluaran pertama, dan Balnana akan menghitung siapa berutang kepada siapa.';

  @override
  String get expensesSearchHint => 'Cari judul, catatan, dan tempat';

  @override
  String get searchClear => 'Hapus pencarian';

  @override
  String get expensesNoMatchTitle => 'Tidak ada yang cocok';

  @override
  String get expensesNoMatchBody => 'Coba kata lain atau kurangi filter.';

  @override
  String get filterAnyone => 'Siapa saja';

  @override
  String get filterAnyCategory => 'Kategori apa saja';

  @override
  String get filterClear => 'Hapus filter';

  @override
  String get periodAll => 'Sepanjang waktu';

  @override
  String get periodThisMonth => 'Bulan ini';

  @override
  String get periodLastMonth => 'Bulan lalu';

  @override
  String get periodThisYear => 'Tahun ini';

  @override
  String get periodPickDays => 'Pilih tanggal…';

  @override
  String get statsTitle => 'Pengeluaran';

  @override
  String get statsTotal => 'Total pengeluaran';

  @override
  String statsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pengeluaran',
      one: '1 pengeluaran',
    );
    return '$_temp0';
  }

  @override
  String get statsByCategory => 'Menurut kategori';

  @override
  String get statsByMember => 'Dibayar dan porsi tiap orang';

  @override
  String get statsPaid => 'Dibayar';

  @override
  String get statsShare => 'Porsi';

  @override
  String get statsByMonth => 'Menurut bulan';

  @override
  String get statsNoCategory => 'Tanpa kategori';

  @override
  String get statsEmptyTitle => 'Belum ada pengeluaran';

  @override
  String get statsEmptyBody => 'Tidak ada pengeluaran dalam periode ini.';

  @override
  String get dateToday => 'Hari ini';

  @override
  String get dateYesterday => 'Kemarin';

  @override
  String expensePaidBy(String name, String amount) {
    return '$name membayar $amount';
  }

  @override
  String expensePaidByMany(int count, String amount) {
    return '$count orang membayar $amount';
  }

  @override
  String expensePaidByName(String name) {
    return '$name membayar';
  }

  @override
  String expensePaidByManyNames(int count) {
    return '$count orang membayar';
  }

  @override
  String expenseReceivedBy(String name, String amount) {
    return '$name menerima $amount';
  }

  @override
  String expenseReceivedByName(String name) {
    return '$name menerima';
  }

  @override
  String expenseReceivedByManyNames(int count) {
    return '$count orang menerima';
  }

  @override
  String expenseReceivedByMany(int count, String amount) {
    return '$count orang menerima $amount';
  }

  @override
  String get transactionRefund => 'Pengembalian dana';

  @override
  String get transactionIncome => 'Pemasukan';

  @override
  String expenseDeleted(String title) {
    return '“$title” dihapus';
  }

  @override
  String get expenseNew => 'Pengeluaran baru';

  @override
  String get expenseEdit => 'Edit pengeluaran';

  @override
  String get expenseDelete => 'Hapus';

  @override
  String get expenseAmount => 'Jumlah';

  @override
  String get expenseTitle => 'Untuk apa?';

  @override
  String get expenseTitleHint => 'Makan malam, tiket, taksi…';

  @override
  String get expenseAmountFromPayers => 'Jumlah yang dibayar semua orang';

  @override
  String expensePaidIn(String currency) {
    return 'Dibayar dalam $currency';
  }

  @override
  String expenseRate(String from, String to) {
    return '1 $from dalam $to';
  }

  @override
  String expenseInGroupCurrency(String currency) {
    return 'Total dalam $currency';
  }

  @override
  String expenseForeignHelp(String currency) {
    return 'Saldo tetap dalam $currency. Masukkan kurs atau jumlah konversinya, misalnya seperti yang tertera di tagihan kartu.';
  }

  @override
  String expenseRateFrom(String source, String date) {
    return 'Kurs dari $source, $date.';
  }

  @override
  String get expenseNote => 'Catatan';

  @override
  String get expenseNoteHint => 'Opsional';

  @override
  String get expenseLocation => 'Lokasi';

  @override
  String get expenseLocationHint => 'Di mana? (opsional)';

  @override
  String get locationPickOnMap => 'Pilih di peta';

  @override
  String get locationUseCurrent => 'Gunakan lokasi saat ini';

  @override
  String get locationFinding => 'Mencari lokasi Anda…';

  @override
  String get locationChange => 'Ubah di peta';

  @override
  String get locationRemovePin => 'Hapus penanda';

  @override
  String get locationOpenInMaps => 'Buka di peta';

  @override
  String get locationPickTitle => 'Pilih lokasi';

  @override
  String get locationPickHint => 'Ketuk peta untuk menaruh penanda';

  @override
  String get locationPickDone => 'Selesai';

  @override
  String get locationShowMap => 'Tampilkan peta';

  @override
  String get mapCredits => 'Kredit peta';

  @override
  String get locationDenied =>
      'Balnana tidak diizinkan mengakses lokasi Anda. Anda bisa mengizinkannya di setelan perangkat atau browser.';

  @override
  String get locationOff => 'Lokasi dimatikan di perangkat ini.';

  @override
  String get locationUnavailable => 'Lokasi Anda tidak ditemukan. Coba lagi atau taruh penanda di peta.';

  @override
  String get expenseReceipt => 'Struk';

  @override
  String get expenseHasReceipt => 'Memiliki foto struk';

  @override
  String get expenseHasLocation => 'Memiliki lokasi';

  @override
  String get receiptTakePhoto => 'Ambil foto';

  @override
  String get receiptChoose => 'Pilih gambar';

  @override
  String get receiptRemove => 'Hapus';

  @override
  String get receiptView => 'Foto struk';

  @override
  String receiptNotSaved(String reason) {
    return 'Pengeluaran tersimpan, tetapi foto struknya tidak. $reason';
  }

  @override
  String get expensePaidByLabel => 'Dibayar oleh';

  @override
  String get expenseReceivedForLabel => 'Diterima untuk';

  @override
  String get expenseReceivedByLabel => 'Diterima oleh';

  @override
  String get expenseMultiplePayers => 'Beberapa orang';

  @override
  String get expenseSplit => 'Pembagian';

  @override
  String get splitEqual => 'Sama rata';

  @override
  String get splitExact => 'Jumlah';

  @override
  String get splitShares => 'Porsi';

  @override
  String splitLeft(String amount) {
    return '$amount belum dibagikan';
  }

  @override
  String splitOver(String amount) {
    return '$amount terlalu banyak';
  }

  @override
  String get conflictTitle => 'Diubah di tempat lain';

  @override
  String get conflictReload => 'Muat ulang';

  @override
  String get expenseChangedElsewhere =>
      'Orang lain mengubah pengeluaran ini. Muat ulang untuk melihat versi mereka dan membuang perubahan Anda di sini.';

  @override
  String get expenseNewerTitle => 'Dibuat dengan versi yang lebih baru';

  @override
  String get expenseNewerBody => 'Perbarui Balnana untuk mengubah entri ini.';

  @override
  String get suggestedPayments => 'Pembayaran yang disarankan';

  @override
  String transferYouPay(String name) {
    return 'Anda membayar $name';
  }

  @override
  String transferPaysYou(String name) {
    return '$name membayar Anda';
  }

  @override
  String transferPays(String from, String to) {
    return '$from membayar $to';
  }

  @override
  String get recordPayment => 'Catat';

  @override
  String get remindAction => 'Ingatkan';

  @override
  String remindTitle(String name) {
    return 'Ingatkan $name';
  }

  @override
  String get remindNotify => 'Kirim notifikasi';

  @override
  String get remindNeedsPlan => 'Tidak termasuk dalam paket grup ini';

  @override
  String get remindShare => 'Bagikan pesan';

  @override
  String remindSent(String name) {
    return 'Pengingat dikirim ke $name';
  }

  @override
  String remindNoDevices(String name) {
    return '$name tidak menerima notifikasi';
  }

  @override
  String get remindCopied => 'Pengingat disalin';

  @override
  String reminderMessage(String payee, String amount, String group) {
    return 'Pengingat: kamu berutang $amount ke $payee di $group.';
  }

  @override
  String activityGroupCreated(String who, String group) {
    return '$who membuat $group';
  }

  @override
  String activityGroupUpdated(String who) {
    return '$who mengubah detail grup';
  }

  @override
  String activityLinkReset(String who) {
    return '$who mereset tautan grup';
  }

  @override
  String activityLinkClosed(String who) {
    return '$who menonaktifkan bergabung lewat tautan';
  }

  @override
  String activityLinkOpened(String who) {
    return '$who mengaktifkan bergabung lewat tautan';
  }

  @override
  String activityMemberAdded(String who, String name) {
    return '$who menambahkan $name';
  }

  @override
  String activityMemberRenamed(String who, String oldName, String name) {
    return '$who mengganti nama $oldName menjadi $name';
  }

  @override
  String activityMemberRemoved(String who, String name) {
    return '$who menghapus $name';
  }

  @override
  String activityCategoryAdded(String who, String name) {
    return '$who menambahkan kategori $name';
  }

  @override
  String activityCategoryUpdated(String who) {
    return '$who mengubah kategori';
  }

  @override
  String activityCategoryDeleted(String who, String name) {
    return '$who menghapus kategori $name';
  }

  @override
  String activityMemberJoined(String name) {
    return '$name bergabung';
  }

  @override
  String activityExpenseAdded(String who, String title, String amount) {
    return '$who menambahkan “$title” ($amount)';
  }

  @override
  String activityExpenseUpdated(String who, String title, String amount) {
    return '$who mengedit “$title” ($amount)';
  }

  @override
  String activityExpenseDeleted(String who, String title) {
    return '$who menghapus “$title”';
  }

  @override
  String activityExpenseRestored(String who, String title) {
    return '$who memulihkan “$title”';
  }

  @override
  String activityPaymentAdded(String who, String from, String to, String amount) {
    return '$who mencatat bahwa $from membayar $to $amount';
  }

  @override
  String activityPaymentDeleted(String who, String amount) {
    return '$who menghapus pembayaran sebesar $amount';
  }

  @override
  String activityPaymentRestored(String who, String amount) {
    return '$who memulihkan pembayaran sebesar $amount';
  }

  @override
  String activityGroupImported(String who, int count, String source) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count entri', one: '1 entri');
    return '$who mengimpor $_temp0 dari $source';
  }

  @override
  String activityReceiptAdded(String who, String title) {
    return '$who menambahkan foto struk ke “$title”';
  }

  @override
  String activityReceiptRemoved(String who, String title) {
    return '$who menghapus foto struk dari “$title”';
  }

  @override
  String activityOther(String who) {
    return '$who membuat perubahan';
  }

  @override
  String get navGroups => 'Grup';

  @override
  String get navActivity => 'Aktivitas';

  @override
  String get navSettings => 'Setelan';

  @override
  String get groupsEmptyTitle => 'Belum ada grup';

  @override
  String get groupsEmptyBody => 'Grup yang Anda buat atau buka dari tautan akan muncul di sini.';

  @override
  String get groupsNoServerTitle => 'Hubungkan ke server';

  @override
  String get groupsNoServerBody =>
      'Balnana menyimpan grup Anda di server pilihan Anda, misalnya server yang Anda kelola sendiri.';

  @override
  String get groupsNoServerAction => 'Pilih server';

  @override
  String get groupsUnreachableTitle => 'Tidak dapat terhubung ke server';

  @override
  String get groupsUnreachableBody => 'Periksa koneksi atau alamat server di Setelan.';

  @override
  String activityPartial(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count grup tidak dapat dimuat, jadi perubahannya tidak ditampilkan.',
      one: 'Satu grup tidak dapat dimuat, jadi perubahannya tidak ditampilkan.',
    );
    return '$_temp0';
  }

  @override
  String get activityEmptyTitle => 'Belum ada aktivitas';

  @override
  String get activityEmptyBody => 'Pengeluaran dan pembayaran baru di grup Anda akan muncul di sini.';

  @override
  String get notFoundTitle => 'Halaman tidak ditemukan';

  @override
  String get notFoundBody => 'Alamat ini tidak mengarah ke halaman mana pun di Balnana.';

  @override
  String get notFoundAction => 'Buka grup';

  @override
  String get settingsAppearance => 'Tampilan';

  @override
  String get settingsAccount => 'Akun';

  @override
  String get accountRename => 'Ubah nama';

  @override
  String get passwordChange => 'Ubah kata sandi';

  @override
  String get passwordChanged => 'Kata sandi diubah. Perangkat lain telah dikeluarkan.';

  @override
  String get passwordSet => 'Buat kata sandi';

  @override
  String get passwordSetHelp => 'Login dengan email atau nama pengguna dan kata sandi';

  @override
  String get passwordSetDone => 'Kata sandi dibuat. Perangkat lain telah dikeluarkan.';

  @override
  String get passwordCurrent => 'Kata sandi saat ini';

  @override
  String get passwordNew => 'Kata sandi baru';

  @override
  String get signOut => 'Logout';

  @override
  String get accountOAuthLinked => 'Digunakan untuk login ke akun ini. Ketuk untuk menghapusnya.';

  @override
  String get accountOAuthAdd => 'Tambahkan metode login';

  @override
  String accountOAuthAddTitle(String name) {
    return 'Tambahkan $name';
  }

  @override
  String accountOAuthAdded(String name) {
    return 'Sekarang Anda dapat login dengan $name.';
  }

  @override
  String accountOAuthRemoveTitle(String name) {
    return 'Hapus $name?';
  }

  @override
  String accountOAuthRemoveBody(String name) {
    return 'Anda tidak dapat login dengan $name sampai menambahkannya kembali.';
  }

  @override
  String get accountOAuthRemove => 'Hapus';

  @override
  String accountOAuthRemoved(String name) {
    return '$name dihapus.';
  }

  @override
  String get confirmEmailTitle => 'Konfirmasi email Anda';

  @override
  String confirmEmailBody(String email) {
    return 'Server ini memerlukan email yang sudah dikonfirmasi. Buka tautan yang kami kirim ke $email.';
  }

  @override
  String get confirmEmailDone => 'Email sudah saya konfirmasi';

  @override
  String get confirmEmailResend => 'Kirim ulang tautan';

  @override
  String get confirmEmailNotYet => 'Belum dikonfirmasi. Buka tautan di email.';

  @override
  String get settingsTheme => 'Tema';

  @override
  String get themeSystem => 'Ikuti sistem';

  @override
  String get themeLight => 'Terang';

  @override
  String get themeDark => 'Gelap';

  @override
  String get settingsDynamicColor => 'Warna wallpaper';

  @override
  String get settingsDynamicColorSubtitle => 'Gunakan warna dari perangkat Anda, bukan kuning Balnana';

  @override
  String get settingsWallpaperGroups => 'Warna wallpaper di grup';

  @override
  String get settingsWallpaperGroupsSubtitle =>
      'Grup juga menggunakan warna dari perangkat Anda, bukan warnanya sendiri';

  @override
  String get settingsPureBlack => 'Hitam pekat';

  @override
  String get settingsPureBlackSubtitle => 'Tema gelap yang lebih pekat untuk layar OLED';

  @override
  String get settingsMyShare => 'Tampilkan porsi saya';

  @override
  String get settingsMyShareSubtitle =>
      'Pengeluaran menampilkan jumlah yang Anda pinjamkan atau pinjam, bukan totalnya';

  @override
  String get settingsLanguage => 'Bahasa';

  @override
  String get languageSystem => 'Ikuti sistem';

  @override
  String get settingsNotifications => 'Notifikasi';

  @override
  String get settingsNotificationsSubtitle =>
      'Saat seseorang menambahkan, mengubah, atau menghapus pengeluaran yang melibatkan Anda';

  @override
  String get settingsNotificationsBlocked =>
      'Diblokir di setelan ponsel: izinkan notifikasi Balnana di sana agar Anda dapat melihatnya';

  @override
  String get settingsNotificationsBlockedBrowser =>
      'Tidak diizinkan di browser ini: izinkan notifikasi untuk situs ini di pengaturannya agar terlihat';

  @override
  String get pushChannel => 'Pengeluaran';

  @override
  String get pushChannelDescription =>
      'Saat seseorang menambahkan, mengubah, atau menghapus pengeluaran yang melibatkan Anda';

  @override
  String pushExpenseAdded(String who, String title, String amount) {
    return '$who menambahkan $title · $amount';
  }

  @override
  String pushExpenseEdited(String who, String title, String amount) {
    return '$who mengubah $title · $amount';
  }

  @override
  String pushExpenseDeleted(String who, String title, String amount) {
    return '$who menghapus $title · $amount';
  }

  @override
  String pushExpenseAddedAnon(String title, String amount) {
    return '$title ditambahkan · $amount';
  }

  @override
  String pushExpenseEditedAnon(String title, String amount) {
    return '$title diubah · $amount';
  }

  @override
  String pushExpenseDeletedAnon(String title, String amount) {
    return '$title dihapus · $amount';
  }

  @override
  String pushReminder(String who, String amount) {
    return '$who mengingatkan bahwa kamu berutang $amount';
  }

  @override
  String pushPaymentAdded(String payer, String payee, String amount) {
    return '$payer membayar $payee $amount';
  }

  @override
  String get settingsConnection => 'Koneksi';

  @override
  String get settingsServer => 'Server';

  @override
  String get serverNotSet => 'Belum diatur';

  @override
  String get settingsAbout => 'Tentang';

  @override
  String get aboutVersion => 'Versi';

  @override
  String get aboutLicenses => 'Lisensi sumber terbuka';

  @override
  String get aboutSource => 'Kode sumber';

  @override
  String get aboutSourceCopied => 'Browser tidak dapat dibuka, jadi tautannya disalin';

  @override
  String get serverTitle => 'Server';

  @override
  String get serverIntro =>
      'Masukkan alamat server Balnana. Siapa pun dapat mengelola server; alamatnya biasanya sama dengan tempat aplikasi web dibuka.';

  @override
  String get serverUrlLabel => 'Alamat server';

  @override
  String get serverUrlHint => 'https://balnana.example.com';

  @override
  String get serverTest => 'Uji koneksi';

  @override
  String get serverSaveAnyway => 'Tetap simpan';

  @override
  String get serverReset => 'Gunakan default';

  @override
  String serverDefault(String url) {
    return 'Bawaan: $url';
  }

  @override
  String serverConnected(String version) {
    return 'Terhubung ke Balnana $version';
  }

  @override
  String get serverModeLink => 'Grup dibagikan melalui tautan pribadi. Tidak perlu akun.';

  @override
  String get serverModeAccounts => 'Orang login dengan akun.';

  @override
  String get serverInsecure =>
      'Alamat ini tidak terenkripsi (http). Orang lain di jaringan dapat membaca data Anda. Gunakan https untuk server di luar jaringan rumah Anda.';

  @override
  String get serverErrorInvalid => 'Masukkan alamat web, seperti balnana.example.com';

  @override
  String get serverErrorUnreachable => 'Tidak dapat terhubung. Periksa alamat dan pastikan server berjalan.';

  @override
  String get serverErrorNotBalnana => 'Ada respons, tetapi itu bukan server Balnana.';

  @override
  String get serverSaved => 'Server disimpan';

  @override
  String get signIn => 'Login';

  @override
  String get groupSignInTitle => 'Login untuk membuka grup ini';

  @override
  String get groupSignInBody => 'Grup ini hanya untuk anggotanya. Login untuk melihat atau bergabung.';

  @override
  String get signInTitle => 'Selamat datang kembali';

  @override
  String get signInBody => 'Login untuk melihat grup Anda.';

  @override
  String get signInNoPassword => 'Server ini menggunakan metode login lain. Tanyakan kepada pengelolanya.';

  @override
  String get registerTitle => 'Buat akun';

  @override
  String get registerBody => 'Akses grup Anda di semua perangkat.';

  @override
  String get registerAction => 'Buat akun';

  @override
  String get registerHaveAccount => 'Saya sudah punya akun';

  @override
  String get signInNoAccount => 'Buat akun';

  @override
  String get accountName => 'Nama Anda';

  @override
  String get accountNameHelp => 'Nama yang akan dilihat orang di grup Anda';

  @override
  String get accountEmail => 'Email';

  @override
  String get accountPassword => 'Kata sandi';

  @override
  String get accountPasswordHelp => 'Minimal 8 karakter';

  @override
  String get passwordShow => 'Tampilkan kata sandi';

  @override
  String get passwordHide => 'Sembunyikan kata sandi';

  @override
  String get joinPickName => 'Pilih nama lain';

  @override
  String joinTitle(String name) {
    return 'Bergabung ke $name';
  }

  @override
  String get joinBody =>
      'Apakah Anda salah satu dari orang ini? Pilih diri Anda untuk mengambil alih pengelolaan pengeluaran mereka.';

  @override
  String get joinBodyNew => 'Bergabunglah untuk menambahkan pengeluaran dan melihat saldo Anda.';

  @override
  String get joinAsNew => 'Saya orang baru';

  @override
  String joinAsName(String name) {
    return 'Bergabung sebagai $name';
  }

  @override
  String joinTaken(String names) {
    return 'Sudah bergabung: $names';
  }

  @override
  String joinTakenCount(int count) {
    return '$count orang sudah bergabung.';
  }

  @override
  String get commonContinue => 'Lanjutkan';

  @override
  String get errorEmailOff => 'Server ini tidak mengirim email.';

  @override
  String get errorInvalidToken => 'Tautan ini sudah kedaluwarsa atau pernah digunakan.';

  @override
  String get forgotPasswordTitle => 'Lupa kata sandi?';

  @override
  String get forgotPasswordBody =>
      'Kami akan mengirimkan tautan untuk membuat kata sandi baru ke email Anda.';

  @override
  String get forgotPasswordAction => 'Kirim tautan';

  @override
  String get forgotPasswordSent => 'Jika akun dengan alamat itu ada, tautan akan segera dikirim.';

  @override
  String get resetPasswordTitle => 'Buat kata sandi baru';

  @override
  String get resetPasswordBody =>
      'Anda akan logout dari semua perangkat, lalu dapat login dengan kata sandi baru.';

  @override
  String get resetPasswordAction => 'Simpan kata sandi';

  @override
  String get resetPasswordDone => 'Kata sandi diubah. Login dengan kata sandi baru Anda.';

  @override
  String get verifyEmailTitle => 'Konfirmasi email Anda';

  @override
  String get verifyEmailHelp => 'Agar Anda dapat mereset kata sandi jika lupa';

  @override
  String verifyEmailSent(String email) {
    return 'Periksa $email untuk menemukan tautannya.';
  }

  @override
  String get verifyEmailDone => 'Email dikonfirmasi';

  @override
  String get verifyEmailDoneBody => 'Terima kasih! Alamat email Anda sudah dikonfirmasi.';

  @override
  String get verifyEmailFailed => 'Email Anda tidak dapat dikonfirmasi';

  @override
  String get inviteByEmail => 'Undang lewat email';

  @override
  String get inviteByEmailHelp => 'Kirim tautan untuk bergabung kepada seseorang';

  @override
  String get inviteAs => 'Bergabung sebagai';

  @override
  String get inviteAsHelp => 'Orang itu dapat mengambil alih pengeluaran anggota ini';

  @override
  String get inviteAsAnyone => 'Orang baru';

  @override
  String get inviteSend => 'Kirim undangan';

  @override
  String inviteSent(String email) {
    return 'Undangan dikirim ke $email.';
  }

  @override
  String inviteTitle(String name, String group) {
    return '$name mengundang Anda ke $group';
  }

  @override
  String inviteTitleAnonymous(String group) {
    return 'Anda diundang ke $group';
  }

  @override
  String inviteBody(String email) {
    return 'Buat akun dengan $email untuk bergabung, atau login jika Anda sudah punya akun.';
  }

  @override
  String get inviteBodySignedIn => 'Bergabunglah untuk menambahkan pengeluaran dan melihat saldo Anda.';

  @override
  String get inviteAction => 'Buka undangan';

  @override
  String get inviteMissingTitle => 'Undangan ini tidak berfungsi';

  @override
  String get inviteMissingBody => 'Undangan mungkin sudah kedaluwarsa atau digunakan. Minta undangan baru.';

  @override
  String get joinInvitedAs => 'Anda diundang sebagai orang ini';

  @override
  String signInWith(String provider) {
    return 'Lanjutkan dengan $provider';
  }

  @override
  String get signInOr => 'atau';

  @override
  String get oauthFailedTitle => 'Anda tidak dapat login';

  @override
  String get oauthPendingTitle => 'Akun dengan email ini sudah ada';

  @override
  String oauthPendingBody(String provider, String email) {
    return '$provider menyatakan bahwa $email milik Anda, tetapi akun dengan email itu belum dikonfirmasi. Apa yang ingin dilakukan?';
  }

  @override
  String get oauthPendingLink => 'Tambahkan ke akun tersebut';

  @override
  String get oauthPendingLinkHelp =>
      'Masukkan kata sandi akun tersebut. Kata sandi itu akan tetap berfungsi.';

  @override
  String get oauthPendingTakeOver => 'Ambil alih akun tersebut';

  @override
  String get oauthPendingTakeOverHelp =>
      'Kata sandi dan metode login lainnya akan dihapus, dan semua sesi aktif akun itu akan dikeluarkan.';

  @override
  String get oauthPendingNew => 'Buat akun baru';

  @override
  String oauthPendingNewHelp(String email) {
    return 'Akun yang lama tetap memiliki grupnya, tetapi tidak lagi menggunakan $email.';
  }

  @override
  String get oauthPendingPassword => 'Kata sandi akun tersebut';

  @override
  String get oauthPendingWrongPassword => 'Kata sandi itu salah.';

  @override
  String get oauthOtherServer =>
      'Login ini dimulai di server yang berbeda dari server yang dipilih sekarang. Login lagi.';

  @override
  String get oauthBackToSignIn => 'Kembali ke login';

  @override
  String get errorOAuthFailed => 'Login gagal. Coba lagi.';

  @override
  String get errorEmailHasAccount =>
      'Akun dengan email ini sudah ada. Login ke akun tersebut, lalu tambahkan metode login ini di Setelan.';

  @override
  String get errorIdentityTaken => 'Metode login ini sudah terhubung ke akun lain.';

  @override
  String get errorLastSignInMethod =>
      'Ini satu-satunya metode login Anda. Buat kata sandi atau tambahkan metode lain terlebih dahulu.';

  @override
  String get errorEmailUnverified => 'Konfirmasi email Anda terlebih dahulu.';

  @override
  String get errorOAuthCancelled => 'Login dibatalkan.';

  @override
  String get importTitle => 'Impor dari Settle Up';

  @override
  String get importAction => 'Impor';

  @override
  String get importIntro =>
      'Di Settle Up, ekspor grup sebagai file CSV, lalu pilih file di sini. Pengeluaran, pembayaran, dan semua anggota grup akan ikut diimpor, dan saldo tetap sama.';

  @override
  String get importChooseFile => 'Pilih file CSV';

  @override
  String get importChooseOther => 'Pilih file lain';

  @override
  String get importReading => 'Membaca file…';

  @override
  String importSummary(int expenses, int payments) {
    String _temp0 = intl.Intl.pluralLogic(
      expenses,
      locale: localeName,
      other: '$expenses pengeluaran',
      one: '1 pengeluaran',
    );
    String _temp1 = intl.Intl.pluralLogic(
      payments,
      locale: localeName,
      other: '$payments pembayaran',
      one: '1 pembayaran',
    );
    return '$_temp0, $_temp1';
  }

  @override
  String importDates(String from, String to) {
    return '$from sampai $to';
  }

  @override
  String importCurrency(String currency) {
    return 'Mata uang: $currency. Entri dalam mata uang lain menggunakan jumlah hasil konversi Settle Up.';
  }

  @override
  String importSkipped(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count entri bernilai nol dilewati.',
      one: '1 entri bernilai nol dilewati.',
    );
    return '$_temp0';
  }

  @override
  String get importWhoAreYou => 'Yang mana diri Anda?';

  @override
  String get importUntitled => 'Tanpa judul';

  @override
  String get errorImportFile => 'File ini sepertinya bukan ekspor CSV Settle Up.';

  @override
  String get errorImportCurrency =>
      'File ini tidak memiliki entri tanpa kurs, jadi mata uang grup tidak dapat diketahui.';

  @override
  String get errorImportTooBig => 'File ini terlalu besar untuk diimpor.';

  @override
  String get errorBadImage => 'Gambar ini tidak dapat digunakan. Pilih gambar JPEG, PNG, atau WebP.';

  @override
  String get errorReceiptTooBig => 'Gambar ini terlalu besar. Pilih gambar di bawah 10 MB.';

  @override
  String get errorImportMe => 'Pilih orang yang merupakan diri Anda.';

  @override
  String errorImportRow(int line, String reason) {
    return 'Baris $line dalam file tidak dapat diimpor: $reason';
  }

  @override
  String get errorImportAmount => 'jumlah tidak dapat dibaca.';

  @override
  String get errorImportCounts => 'nama dan jumlahnya tidak cocok.';

  @override
  String get errorImportDate => 'tanggal tidak dapat dibaca.';

  @override
  String get errorImportType => 'jenisnya bukan pengeluaran, transfer, atau pemasukan.';

  @override
  String get errorImportTransfer => 'transfer harus memiliki satu orang yang membayar orang lain.';

  @override
  String get errorImportRowCurrency => 'jumlahnya dalam mata uang lain tanpa kurs.';

  @override
  String get adminSetupTitle => 'Siapkan server ini';

  @override
  String get adminSetupBody =>
      'Buat kata sandi untuk administrator. Kata sandi ini melindungi halaman tempat setelan server diatur. Tidak ada nama pengguna: siapa pun yang tahu kata sandinya dapat mengubah setelan.';

  @override
  String get adminSetupCode => 'Kode penyiapan';

  @override
  String get adminSetupCodeHelp =>
      'Server ini sudah menyimpan data, jadi kode penyiapan tercetak di log saat server dimulai. Dengan Docker: docker compose logs balnana';

  @override
  String get adminSetupAction => 'Buat kata sandi';

  @override
  String get adminPassword => 'Kata sandi administrator';

  @override
  String get adminPasswordRepeat => 'Ulangi kata sandi';

  @override
  String get adminPasswordMismatch => 'Kata sandi tidak cocok.';

  @override
  String get adminLoginTitle => 'Administrasi';

  @override
  String get adminLoginBody => 'Masukkan kata sandi administrator untuk mengubah setelan server ini.';

  @override
  String get adminLoginAction => 'Login';

  @override
  String get adminSettingsTitle => 'Setelan server';

  @override
  String get adminSaved => 'Setelan disimpan dan langsung berlaku.';

  @override
  String get adminSaveFailed => 'Tidak ada yang disimpan. Periksa setelan yang ditandai.';

  @override
  String get adminChangePassword => 'Ubah kata sandi administrator';

  @override
  String get adminPasswordCurrent => 'Kata sandi saat ini';

  @override
  String get adminPasswordNew => 'Kata sandi baru';

  @override
  String get adminPasswordChanged => 'Kata sandi diubah. Sesi administrator lain telah dikeluarkan.';

  @override
  String get adminSignOut => 'Logout dari administrasi';

  @override
  String get adminBackHome => 'Kembali ke Balnana';

  @override
  String get adminRequireEmail => 'Wajibkan alamat email';

  @override
  String get adminRequireEmailHelp =>
      'Jika dimatikan, orang dapat mendaftar dengan nama pengguna dan boleh tidak mengisi email. Mereka bisa login dengan salah satunya.';

  @override
  String get adminRequireEmailUnused =>
      'Hanya berlaku untuk login dengan email dan kata sandi, yang sedang dimatikan.';

  @override
  String get accountUsername => 'Nama pengguna';

  @override
  String get accountUsernameHelp =>
      '3 sampai 32 huruf, angka, titik, tanda hubung, atau garis bawah. Gunakan ini untuk login.';

  @override
  String get accountEmailOptional => 'Email (opsional)';

  @override
  String get accountEmailOptionalHelp =>
      'Digunakan untuk menerima undangan grup dan mereset kata sandi yang terlupa.';

  @override
  String get accountLogin => 'Email atau nama pengguna';

  @override
  String get errorInvalidUsername =>
      'Gunakan 3 sampai 32 huruf, angka, titik, tanda hubung, atau garis bawah. Harus diawali huruf atau angka.';

  @override
  String get errorUsernameTaken => 'Nama pengguna itu sudah digunakan.';

  @override
  String get adminDiscardTitle => 'Buang perubahan?';

  @override
  String get adminDiscardBody => 'Perubahan setelan Anda belum disimpan.';

  @override
  String get adminDiscard => 'Buang';

  @override
  String adminLocked(String key) {
    return 'Diatur di server dengan $key';
  }

  @override
  String adminDefault(String value) {
    return 'Bawaan: $value';
  }

  @override
  String get adminSecretSaved => 'Tersimpan. Ketik yang baru untuk menggantinya.';

  @override
  String get adminSecretRemoved => 'Akan dihapus saat Anda menyimpan.';

  @override
  String get adminSecretRemove => 'Hapus nilai yang tersimpan';

  @override
  String get adminSectionGeneral => 'Umum';

  @override
  String get adminSectionAccess => 'Akses';

  @override
  String get adminSectionMaps => 'Peta';

  @override
  String get adminSectionAccounts => 'Akun';

  @override
  String get adminSectionAccountsBody => 'Setelan ini berlaku jika akses menggunakan akun.';

  @override
  String get adminSectionEmail => 'Email (SMTP)';

  @override
  String get adminSectionEmailBody => 'Verifikasi alamat, reset kata sandi, dan undangan.';

  @override
  String get adminSmtpOn => 'Kirim email';

  @override
  String get adminSectionGoogle => 'Login dengan Google';

  @override
  String adminSectionGoogleBody(String url) {
    return 'Daftarkan $url sebagai URI pengalihan di konsol Google Cloud.';
  }

  @override
  String get adminGoogleOn => 'Sediakan login Google';

  @override
  String get adminGoogleOnHelp => 'Orang dapat login dengan akun Google mereka.';

  @override
  String get adminSectionOidc => 'Login dengan OpenID Connect';

  @override
  String adminSectionOidcBody(String url) {
    return 'Daftarkan $url sebagai URI pengalihan di penyedia.';
  }

  @override
  String get adminOidcHelp =>
      'Penyedia OpenID Connect apa pun, seperti Authentik, Keycloak, atau Dex. Tambahkan sebanyak yang Anda perlukan.';

  @override
  String get adminOidcAdd => 'Tambah penyedia';

  @override
  String get adminOidcRemove => 'Hapus penyedia';

  @override
  String get adminOidcNew => 'Penyedia baru';

  @override
  String get adminOidcId => 'ID';

  @override
  String get adminOidcIdHelp =>
      'Huruf kecil, angka, dan tanda hubung. ID ini menjadi bagian dari URI pengalihan dan tidak dapat diubah nanti.';

  @override
  String get adminOidcIdInvalid =>
      'Gunakan maksimal 32 huruf kecil, angka, dan tanda hubung. Harus diawali huruf atau angka.';

  @override
  String get adminOidcIdTaken => 'ID ini sudah digunakan penyedia lain.';

  @override
  String get adminTrustEmail => 'Percayai emailnya';

  @override
  String get adminGoogleTrustEmailHelp =>
      'Login Google dengan email yang sudah memiliki akun akan membuka akun tersebut. Jika dimatikan: mereka login dengan kata sandi lalu menambahkan Google di Setelan.';

  @override
  String get adminOidcTrustEmailHelp =>
      'Hanya untuk penyedia yang Anda kelola atau percayai untuk memeriksa email. Jika dimatikan: pemilik akun login dengan kata sandi lalu menambahkannya di Setelan.';

  @override
  String get adminRequireVerified => 'Wajibkan email terkonfirmasi';

  @override
  String get adminRequireVerifiedHelp =>
      'Akun tidak dapat menggunakan aplikasi sebelum mengonfirmasi email, dan login tepercaya dengan email yang sama akan mengambil alih akun yang belum dikonfirmasi. Jika dimatikan: orang dapat memilih tindakan.';

  @override
  String get adminRequireVerifiedUnused => 'Memerlukan pengiriman email.';

  @override
  String get adminSectionAndroid => 'Tautan aplikasi Android';

  @override
  String get adminSectionAndroidBody =>
      'Tautan dari versi Android yang dibuat untuk server ini akan terbuka di aplikasi. Agar tidak diminta setiap kali, cantumkan sidik jari SHA-256 sertifikat yang digunakan untuk menandatangani versi tersebut.';

  @override
  String get adminPublicUrl => 'Alamat publik';

  @override
  String get adminPublicUrlHelp =>
      'Alamat yang digunakan orang untuk mengakses server ini. Tautan grup dan email dibuat berdasarkan alamat ini.';

  @override
  String get adminSourceUrl => 'Tautan kode sumber';

  @override
  String get adminSourceUrlHelp =>
      'Tempat orang mendapatkan kode sumber server ini, sebagaimana diwajibkan lisensinya (AGPL-3.0) saat Anda menjalankan versi yang telah diubah.';

  @override
  String get adminAuthMode => 'Akses';

  @override
  String get adminAuthModeLink => 'Tautan grup';

  @override
  String get adminAuthModeLinkHelp => 'Tanpa login: siapa pun cukup memiliki tautan pribadi grup.';

  @override
  String get adminAuthModeAccounts => 'Akun';

  @override
  String get adminAuthModeAccountsHelp =>
      'Orang login, dan tautan hanya mengizinkan pengguna yang sudah login bergabung ke grup.';

  @override
  String get adminPasswordLogin => 'Login dengan email dan kata sandi';

  @override
  String get adminPasswordForced =>
      'Tetap aktif sampai login Google atau OpenID Connect diaktifkan, agar selalu ada cara untuk login.';

  @override
  String get adminSignup => 'Siapa yang boleh membuat akun';

  @override
  String get adminSignupOpen => 'Siapa saja';

  @override
  String get adminSignupOpenHelp => 'Siapa pun yang dapat mengakses server ini boleh mendaftar.';

  @override
  String get adminSignupInvite => 'Orang yang diundang';

  @override
  String get adminSignupInviteHelp =>
      'Hanya orang yang diundang ke grup lewat email yang boleh mendaftar, dan hanya dengan alamat email yang menerima undangan. Tautan grup saja tidak cukup untuk bergabung. Undangan memerlukan email aktif.';

  @override
  String get adminSignupClosed => 'Tidak seorang pun';

  @override
  String get adminSignupClosedHelp =>
      'Tidak ada yang boleh mendaftar. Akun yang sudah ada tetap dapat digunakan.';

  @override
  String get adminSignupHelp => 'Akun pertama selalu dapat dibuat.';

  @override
  String get adminLinkGroups => 'Grup dapat dibuka lewat tautan';

  @override
  String get adminLinkGroupsHelp =>
      'Anggota grup dapat mengizinkan siapa pun yang memiliki tautan untuk bergabung tanpa login.';

  @override
  String get adminSmtpHost => 'Server email';

  @override
  String get adminSmtpPort => 'Port';

  @override
  String get adminSmtpUser => 'Nama pengguna';

  @override
  String get adminSmtpPassword => 'Kata sandi';

  @override
  String get adminSmtpFrom => 'Pengirim';

  @override
  String get adminSmtpFromHint => 'Balnana <balnana@example.com>';

  @override
  String get adminClientId => 'ID klien';

  @override
  String get adminClientSecret => 'Rahasia klien';

  @override
  String get adminOidcIssuer => 'URL penerbit';

  @override
  String get adminOidcName => 'Nama tombol';

  @override
  String get adminOidcNameHelp => 'Ditampilkan sebagai \"Lanjutkan dengan …\" di halaman login.';

  @override
  String get adminFingerprints => 'Sidik jari sertifikat';

  @override
  String get adminFingerprintsHelp =>
      'SHA-256, pisahkan dengan koma. keytool -list -v dan apksigner verify --print-certs akan menampilkannya.';

  @override
  String get adminInvalidValue => 'Nilai ini tidak valid.';

  @override
  String get adminInvalidUrl => 'Masukkan alamat lengkap yang diawali https:// atau http://.';

  @override
  String get adminInvalidFrom =>
      'Masukkan pengirim seperti Balnana <balnana@example.com>; harus ada alamat email.';

  @override
  String get adminInvalidPort => 'Masukkan nomor port dari 1 sampai 65535.';

  @override
  String get adminInvalidRequired => 'Penyedia login ini memerlukannya.';

  @override
  String get adminInvalidFingerprint =>
      'Masukkan sidik jari SHA-256: masing-masing 64 digit heksadesimal, titik dua diperbolehkan.';

  @override
  String get adminNeedsSignIn =>
      'Akun memerlukan metode login: aktifkan login dengan email dan kata sandi, atau siapkan penyedia.';

  @override
  String get errorAdminRequired => 'Sesi administrator Anda berakhir. Login lagi.';

  @override
  String get errorAdminWrongPassword => 'Kata sandi itu salah.';

  @override
  String get errorInvalidSetupCode => 'Kode penyiapan itu salah. Cari kodenya di log server.';

  @override
  String get errorAlreadySetUp => 'Server ini sudah disiapkan. Login dengan kata sandi administratornya.';

  @override
  String get linkOpening => 'Membuka tautan…';

  @override
  String get linkForeignTitle => 'Tautan ini untuk server lain';

  @override
  String linkForeignBody(String server) {
    return 'Aplikasi ini terhubung ke $server, sedangkan tautan ini berasal dari server lain. Ganti server di Setelan untuk membukanya.';
  }

  @override
  String get linkInvalidTitle => 'Tautan ini tidak dapat dibuka';

  @override
  String get linkInvalidBody => 'Ini bukan tautan Balnana yang dikenali aplikasi ini.';

  @override
  String get linkGoHome => 'Buka grup';

  @override
  String get linkOpenInBrowser => 'Buka di browser';

  @override
  String get privacyTitle => 'Kebijakan privasi';

  @override
  String get privacyIntro =>
      'Balnana adalah perangkat lunak sumber terbuka. Pengelola server yang terhubung ke aplikasi ini menentukan tempat data Anda disimpan dan bertanggung jawab atasnya. Halaman ini menjelaskan data yang disimpan dan tindakan yang dilakukan oleh perangkat lunak ini.';

  @override
  String get privacyStoredTitle => 'Data yang disimpan';

  @override
  String get privacyStoredBody =>
      'Grup yang Anda buat atau ikuti: nama grup, nama dan info pembayaran anggota, pengeluaran, pembayaran, catatan, foto struk, dan tempat yang Anda tambahkan ke pengeluaran. Jika memiliki akun, data yang disimpan juga mencakup nama, alamat email atau nama pengguna, hash kata sandi (bukan kata sandinya), dan penyedia login yang digunakan, seperti Google. Jika notifikasi aktif, pengenal perangkat dan alamat yang diberikan oleh layanan push perangkat Anda juga disimpan.';

  @override
  String get privacyUseTitle => 'Cara data digunakan';

  @override
  String get privacyUseBody =>
      'Data hanya digunakan untuk menjalankan aplikasi: menampilkan grup kepada anggotanya, menghitung saldo, serta mengirim email dan notifikasi yang diperlukan aplikasi, seperti verifikasi alamat, reset kata sandi, dan undangan. Aplikasi ini tidak memiliki iklan atau analitik, dan tidak menjual data.';

  @override
  String get privacySharedTitle => 'Siapa yang dapat melihatnya';

  @override
  String get privacySharedBody =>
      'Semua anggota grup dapat melihat anggota, pengeluaran, dan riwayat grup. Jika grup dibuka lewat tautan, siapa pun yang memiliki tautan dapat membukanya. Login dengan Google diproses melalui Google. Jika pengelola mengaktifkan notifikasi, notifikasi dikirim melalui layanan push yang digunakan ponsel Anda: Firebase Cloud Messaging milik Google atau layanan UnifiedPush lain yang Anda pasang, seperti ntfy. Di aplikasi web, notifikasi dikirim melalui layanan push browser Anda. Isi notifikasi dienkripsi saat dikirim. Peta memuat gambar dari penyedia peta pilihan pengelola, yaitu OpenFreeMap jika belum diubah. Penyedia tersebut dapat melihat alamat jaringan Anda dan area yang Anda lihat. Lokasi Anda hanya dibaca saat Anda mengetuk \"Gunakan lokasi saat ini\", dan hanya titik yang kemudian Anda simpan yang disimpan.';

  @override
  String get privacyDeviceTitle => 'Di perangkat ini';

  @override
  String get privacyDeviceBody =>
      'Aplikasi menyimpan alamat server, setelan Anda, dan salinan grup untuk digunakan saat offline. Menghapus aplikasi akan menghapus data tersebut. Pengeluaran dan pembayaran yang ditambahkan saat offline menunggu di sini sampai terunggah.';

  @override
  String get privacyDeleteTitle => 'Menghapus data Anda';

  @override
  String get privacyDeleteBody =>
      'Anda dapat menghapus akun di Setelan. Nama Anda tetap ada di grup sebagai anggota yang belum diklaim agar saldo tetap sesuai, dan grup yang tidak dapat diakses orang lain akan ikut dihapus. Setiap anggota grup dapat menghapus seluruh grup dari setelannya. Grup yang dihapus dan foto pengeluaran yang dihapus akan dihapus permanen setelah 30 hari. Untuk hal lain, hubungi pengelola server.';

  @override
  String get privacyOperatorPolicy => 'Kebijakan privasi pengelola';

  @override
  String get privacyLink => 'Privasi';

  @override
  String get accountEmailAdd => 'Tambahkan alamat email';

  @override
  String get accountEmailChange => 'Ubah alamat email';

  @override
  String get accountEmailNew => 'Alamat email';

  @override
  String get accountEmailVerifyNote =>
      'Anda akan menerima tautan untuk mengonfirmasi alamat baru. Alamat saat ini tetap digunakan sampai saat itu.';

  @override
  String get accountEmailPendingTitle => 'Konfirmasi email baru Anda';

  @override
  String accountEmailPendingHelp(String email) {
    return '$email akan menggantikan alamat saat ini setelah Anda membuka tautan yang dikirim ke sana. Ketuk untuk mengirim ulang.';
  }

  @override
  String get accountEmailRemoveNote =>
      'Kosongkan untuk menghapus alamat email. Anda tetap dapat login dengan nama pengguna.';

  @override
  String get accountEmailSaved => 'Alamat email disimpan';

  @override
  String get accountEmailRemoved => 'Alamat email dihapus';

  @override
  String get accountConfirmPassword => 'Kata sandi Anda';

  @override
  String get accountConfirmPasswordHelp => 'Untuk memastikan bahwa ini benar-benar Anda.';

  @override
  String get errorEmailNeeded => 'Anda login dengan alamat email, jadi alamat itu tidak dapat dihapus.';

  @override
  String get accountDelete => 'Hapus akun';

  @override
  String get accountDeleteHelp => 'Hapus akun Anda dari server ini';

  @override
  String get accountDeleteTitle => 'Hapus akun Anda?';

  @override
  String get accountDeleteBody =>
      'Akun Anda akan dihapus permanen dan Anda akan logout. Nama Anda tetap ada di grup sebagai anggota yang belum diklaim agar saldo tetap sesuai. Grup yang tidak memiliki anggota lain akan dihapus.';

  @override
  String get accountDeleteAction => 'Hapus permanen';

  @override
  String get accountDeleted => 'Akun Anda telah dihapus.';

  @override
  String get accountDeletePageSignedOut => 'Login untuk menghapus akun Anda di server ini.';

  @override
  String get accountDeletePageLinkMode =>
      'Server ini tidak menggunakan akun: siapa pun cukup memiliki tautan grup. Untuk menghapus grup beserta semua isinya, buka setelan grup dan pilih Hapus grup.';

  @override
  String get groupDelete => 'Hapus grup';

  @override
  String get groupDeleteHelp => 'Hapus grup beserta semua pengeluarannya untuk semua orang';

  @override
  String groupDeleteTitle(String name) {
    return 'Hapus $name?';
  }

  @override
  String get groupDeleteBody =>
      'Grup beserta semua pengeluaran, pembayaran, dan riwayatnya akan dihapus untuk semua orang. Tindakan ini tidak dapat dibatalkan. Ketik nama grup untuk mengonfirmasi.';

  @override
  String get groupDeleteName => 'Nama grup';

  @override
  String get groupDeleteAction => 'Hapus permanen';

  @override
  String get groupDeleted => 'Grup dihapus';

  @override
  String get expenseDiscardTitle => 'Buang perubahan?';

  @override
  String get expenseDiscardBody => 'Perubahan pada pengeluaran ini belum disimpan.';

  @override
  String get expenseDiscard => 'Buang';

  @override
  String get adminPrivacyUrl => 'Tautan kebijakan privasi';

  @override
  String get adminPrivacyUrlHelp =>
      'Kebijakan privasi Anda, yang diminta oleh toko aplikasi. Jika dikosongkan, aplikasi menampilkan kebijakan umum tentang data yang disimpan Balnana.';

  @override
  String get adminMapTiles => 'Ubin peta';

  @override
  String get adminMapSource => 'Sumber peta';

  @override
  String get adminMapSourceStyle => 'Gaya vektor';

  @override
  String get adminMapSourceStyleHelp =>
      'Peta yang digambar dari gaya MapLibre, seperti OpenFreeMap, yang gratis dan tidak memerlukan kunci.';

  @override
  String get adminMapSourceTiles => 'Ubin raster';

  @override
  String get adminMapSourceTilesHelp => 'Peta yang ditampilkan dari gambar ubin, seperti OpenStreetMap.';

  @override
  String get adminMapSourceOff => 'Nonaktif';

  @override
  String get adminMapSourceOffHelp => 'Tanpa peta. Pengeluaran tetap menyimpan nama tempat dan titik lokasi.';

  @override
  String get adminMapStyle => 'URL gaya';

  @override
  String get adminMapStyleHelp =>
      'Alamat MapLibre style.json, seperti Liberty dari OpenFreeMap (default), Bright, atau Positron.';

  @override
  String get adminMapTilesHelp =>
      'Templat URL ubin raster dengan z, x, dan y dalam kurung kurawal, seperti default. Server OpenStreetMap hanya untuk penggunaan ringan; server yang ramai sebaiknya menggunakan penyedia ubin.';

  @override
  String get adminMapAttribution => 'Atribusi peta';

  @override
  String get adminMapAttributionHelp =>
      'Ditampilkan di setiap peta sesuai permintaan penyedia peta. Jika dikosongkan, gaya peta menampilkan atribusi yang ditentukannya, dan ubin mencantumkan OpenStreetMap.';

  @override
  String get adminSectionRates => 'Kurs mata uang';

  @override
  String get adminSectionRatesBody =>
      'Saat pengeluaran dibayar dengan mata uang lain, aplikasi memulai kursnya dari yang terbaru. Kurs berasal dari Frankfurter, kurs acuan gratis Bank Sentral Eropa, atau dari Open Exchange Rates jika ada ID aplikasi. Server bertanya paling banyak sekali per jam.';

  @override
  String get adminExchangeRates => 'Cari kurs mata uang';

  @override
  String get adminExchangeRatesHelp => 'Jika mati, setiap kurs diketik sendiri.';

  @override
  String get adminOxrAppId => 'ID aplikasi Open Exchange Rates';

  @override
  String get adminOxrAppIdHelp =>
      'Opsional. Jika ada, kurs berasal dari Open Exchange Rates yang punya lebih banyak mata uang; paket gratisnya cukup. Jika tidak, dari Frankfurter.';

  @override
  String get adminInvalidMapTiles => 'Masukkan templat URL http(s) dengan z, x, dan y dalam kurung kurawal.';

  @override
  String get adminUsers => 'Akun';

  @override
  String get adminUsersSearch => 'Cari berdasarkan nama, email, atau nama pengguna';

  @override
  String adminUsersShown(int shown, int total) {
    return '$shown dari $total akun';
  }

  @override
  String adminUsersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count akun', one: '1 akun');
    return '$_temp0';
  }

  @override
  String get adminUsersEmpty => 'Tidak ada akun yang cocok.';

  @override
  String adminUserGroups(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count grup',
      one: '1 grup',
      zero: 'Tidak ada grup',
    );
    return '$_temp0';
  }

  @override
  String get adminUserUnverified => 'belum diverifikasi';

  @override
  String adminUserDeleteTitle(String name) {
    return 'Hapus akun $name?';
  }

  @override
  String get adminUserDeleteBody =>
      'Akun akan dihapus permanen dan logout dari semua perangkat. Namanya tetap ada di grup sebagai anggota yang belum diklaim; grup yang tidak memiliki anggota lain akan dihapus.';

  @override
  String get adminUserDeleted => 'Akun dihapus';

  @override
  String get commonDone => 'Selesai';

  @override
  String get crowdSearch => 'Cari orang';

  @override
  String get crowdNoMatch => 'Tidak ada yang cocok.';

  @override
  String get crowdAll => 'Semua';

  @override
  String get crowdNone => 'Tidak ada';

  @override
  String crowdChosen(int count, int total) {
    return '$count dari $total dipilih';
  }

  @override
  String crowdShowMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count lagi', one: '1 lagi');
    return '$_temp0';
  }

  @override
  String get crowdShowFewer => 'Tampilkan lebih sedikit';

  @override
  String get crowdSort => 'Urutkan';

  @override
  String crowdShowAll(int count) {
    return 'Tampilkan semua $count';
  }

  @override
  String get crowdBalances => 'Saldo semua orang';

  @override
  String get crowdSomeoneElse => 'Orang lain';

  @override
  String get crowdChoosePayers => 'Pilih yang membayar';

  @override
  String get crowdFilterTitle => 'Pengeluaran siapa?';

  @override
  String get myGroupsTitle => 'Tautan grup saya';

  @override
  String get myGroupsExport => 'Ekspor grup saya';

  @override
  String get myGroupsExportHelp => 'Salin tautan grup untuk dicadangkan atau dipindahkan ke perangkat lain.';

  @override
  String get myGroupsPrivate => 'Jaga kerahasiaan tautan ini. Siapa pun yang memilikinya dapat membuka grup.';

  @override
  String get myGroupsCopy => 'Salin tautan';

  @override
  String get myGroupsImport => 'Impor grup';

  @override
  String get myGroupsImportHelp =>
      'Tempel tautan grup dari server ini, satu per baris. Grup yang sudah ada akan tetap pada posisi dan identitasnya.';

  @override
  String get myGroupsLinks => 'Tautan grup';

  @override
  String get myGroupsImportAction => 'Impor tautan';

  @override
  String get myGroupsInvalid => 'Masukkan tautan grup yang valid, satu per baris. Tidak ada yang diimpor.';

  @override
  String get myGroupsServerChanged =>
      'Server yang dipilih berubah. Tutup dialog ini dan impor tautannya di server asal.';

  @override
  String myGroupsLimit(int count) {
    return 'Simpan maksimal $count tautan grup per server. Tidak ada yang diimpor.';
  }

  @override
  String myGroupsImported(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tautan grup baru diimpor.',
      one: '1 tautan grup baru diimpor.',
      zero: 'Grup ini sudah tersimpan.',
    );
    return '$_temp0';
  }

  @override
  String get repeatSection => 'Pengulangan';

  @override
  String get repeatNever => 'Tidak berulang';

  @override
  String get repeatDaily => 'Harian';

  @override
  String get repeatWeekly => 'Mingguan';

  @override
  String get repeatMonthly => 'Bulanan';

  @override
  String get repeatYearly => 'Tahunan';

  @override
  String get repeatEvery => 'Setiap';

  @override
  String repeatUnitDay(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'hari', one: 'hari');
    return '$_temp0';
  }

  @override
  String repeatUnitWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'minggu', one: 'minggu');
    return '$_temp0';
  }

  @override
  String repeatUnitMonth(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'bulan', one: 'bulan');
    return '$_temp0';
  }

  @override
  String repeatUnitYear(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: 'tahun', one: 'tahun');
    return '$_temp0';
  }

  @override
  String repeatIntervalDay(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Setiap $count hari',
      one: 'Setiap hari',
    );
    return '$_temp0';
  }

  @override
  String repeatIntervalWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Setiap $count minggu',
      one: 'Setiap minggu',
    );
    return '$_temp0';
  }

  @override
  String repeatIntervalMonth(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Setiap $count bulan',
      one: 'Setiap bulan',
    );
    return '$_temp0';
  }

  @override
  String repeatIntervalYear(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Setiap $count tahun',
      one: 'Setiap tahun',
    );
    return '$_temp0';
  }

  @override
  String get repeatEndNone => 'Tanpa tanggal berakhir';

  @override
  String repeatEndOn(String date) {
    return 'Sampai $date';
  }

  @override
  String get repeatEndClear => 'Hapus tanggal berakhir';

  @override
  String get repeatHelp =>
      'Pengeluaran ditambahkan ke grup secara otomatis pada setiap tanggal, mulai dari tanggal di atas. Tanggal yang sudah lewat akan ditambahkan saat Anda menyimpan.';

  @override
  String get repeatCustom => 'Jadwal khusus';

  @override
  String get repeatDropReceiptTitle => 'Hapus struk?';

  @override
  String get repeatDropReceiptBody =>
      'Pengeluaran berulang tidak dapat menyimpan struk. Anda dapat menambahkan struk ke setiap pengeluaran yang dibuatnya.';

  @override
  String get repeatDropReceiptAction => 'Ulangi';

  @override
  String get recurringTitle => 'Pengeluaran berulang';

  @override
  String get recurringHelp => 'Pengeluaran yang ditambahkan secara otomatis sesuai jadwal';

  @override
  String get recurringEmptyTitle => 'Belum ada pengeluaran berulang';

  @override
  String get recurringEmptyBody =>
      'Sewa, langganan, dan biaya lain yang berulang dapat ditambahkan secara otomatis pada setiap tanggalnya.';

  @override
  String get recurringAdd => 'Tambah pengeluaran berulang';

  @override
  String get recurringEdit => 'Edit pengeluaran berulang';

  @override
  String recurringNext(String date) {
    return 'Berikutnya pada $date';
  }

  @override
  String get recurringPaused => 'Dijeda';

  @override
  String get recurringEnded => 'Berakhir';

  @override
  String get recurringPause => 'Jeda';

  @override
  String get recurringResume => 'Lanjutkan';

  @override
  String get recurringDelete => 'Hapus';

  @override
  String get recurringDeleteTitle => 'Hentikan pengulangan?';

  @override
  String recurringDeleteBody(String title) {
    return '“$title” tidak akan ditambahkan lagi. Pengeluaran yang sudah ditambahkan tetap ada.';
  }

  @override
  String get recurringDeleted => 'Pengeluaran berulang dihapus';

  @override
  String get recurringFromSchedule => 'Ditambahkan oleh pengeluaran berulang';

  @override
  String get recurringOpen => 'Ubah jadwal';

  @override
  String get recurringMissing => 'Pengeluaran berulang telah dihapus atau tidak lagi tersedia.';

  @override
  String get errorTooManyDue =>
      'Tanggal mulai terlalu lama di masa lalu: lebih dari 100 pengeluaran akan ditambahkan sekaligus.';

  @override
  String get errorInvalidEnd => 'Tanggal berakhir tidak boleh sebelum tanggal mulai.';

  @override
  String get errorInvalidRepeat => 'Ulangi setiap 1 sampai 999 hari, minggu, bulan, atau tahun.';

  @override
  String get errorRecurringConflict =>
      'Orang lain mengubah pengeluaran berulang ini saat Anda mengeditnya. Muat ulang untuk melihat perubahan mereka.';

  @override
  String activityRecurringCreated(String who, String title) {
    return '$who mengatur “$title” agar berulang';
  }

  @override
  String activityRecurringUpdated(String who, String title) {
    return '$who mengubah pengeluaran berulang “$title”';
  }

  @override
  String activityRecurringPaused(String who, String title) {
    return '$who menjeda pengeluaran berulang “$title”';
  }

  @override
  String activityRecurringPausedMemberLeft(String title) {
    return 'Pengeluaran berulang “$title” dijeda karena seseorang di dalamnya keluar dari grup';
  }

  @override
  String activityRecurringPausedFailed(String title) {
    return 'Pengeluaran berulang “$title” dijeda karena tidak dapat ditambahkan';
  }

  @override
  String activityRecurringResumed(String who, String title) {
    return '$who melanjutkan pengeluaran berulang “$title”';
  }

  @override
  String activityRecurringDeleted(String who, String title) {
    return '$who menghentikan pengeluaran berulang “$title”';
  }

  @override
  String activityRecurringAdded(String title, String amount) {
    return '“$title” ($amount) ditambahkan secara otomatis';
  }

  @override
  String get expenseRecurring => 'Ditambahkan oleh pengeluaran berulang';

  @override
  String get adminPlans => 'Paket';

  @override
  String get adminPayments => 'Pembayaran';

  @override
  String get adminSectionBilling => 'Paket dan pembayaran';

  @override
  String get adminSectionBillingBody =>
      'Paket menaikkan batas hal yang disimpan server ini. Membagi pengeluaran dan melunasi tetap gratis.';

  @override
  String get adminBillingOn => 'Paket dan batas';

  @override
  String get adminBillingOnHelp =>
      'Jika nonaktif, server ini tidak membatasi apa pun dan tidak menampilkan paket.';

  @override
  String get adminBillingNeedsAccounts => 'Paket memerlukan akun: ubah dulu mode akses ke akun.';

  @override
  String get adminKofiUrl => 'Halaman Ko-fi';

  @override
  String get adminKofiUrlHelp =>
      'Tempat orang membayar. Hanya versi yang mengizinkan pembayaran luar yang menautkannya.';

  @override
  String adminKofiWebhook(String url) {
    return 'URL webhook untuk Ko-fi: $url';
  }

  @override
  String get adminKofiToken => 'Token verifikasi Ko-fi';

  @override
  String get adminKofiTokenHelp =>
      'Tertera di halaman webhook Ko-fi. Tanpa token ini, server mengabaikan Ko-fi.';

  @override
  String adminUserPlanUntil(String plan, String date) {
    return '$plan hingga $date';
  }

  @override
  String get errorReceiptUploadsDisabled => 'Paket Anda tidak mengizinkan unggahan foto.';

  @override
  String get adminAutomaticPlans => 'Paket otomatis';

  @override
  String get adminAutomaticPlansHelp =>
      'Akun otomatis memakai paket sesuai status konfirmasi email-nya. Setelah email dikonfirmasi, paket langsung berganti. Paket berbayar atau yang diberikan manual diutamakan. Atur foto ke 0 untuk memblokir unggahan, termasuk di grup yang dicakup paket anggota lain.';

  @override
  String get adminUnverifiedPlan => 'Tanpa email terkonfirmasi';

  @override
  String get adminVerifiedPlan => 'Dengan email terkonfirmasi';

  @override
  String get adminPlansHelp =>
      'Batas baru berlaku untuk hal yang ditambahkan berikutnya. Yang sudah ada tetap tersimpan. Kosongkan jika tanpa batas.';

  @override
  String get adminPlanAdd => 'Tambah paket';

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
    return 'Hari: $count';
  }

  @override
  String get adminProductsSection => 'Produk';

  @override
  String get adminProductsHelp =>
      'Pembayaran Ko-fi masuk ke produk dengan kode item tokonya, atau jika tidak ada, ke produk tanpa kode yang jumlahnya tercapai. Produk PayPal adalah paket langganan atau pembayaran sekali.';

  @override
  String get adminProductAdd => 'Tambah produk';

  @override
  String get adminProductEdit => 'Edit produk';

  @override
  String adminProductAnyPayment(String amount) {
    return 'Pembayaran apa pun minimal $amount';
  }

  @override
  String get adminProductName => 'Kode item toko';

  @override
  String get adminProductNameHelp =>
      'Bagian akhir tautan item, ko-fi.com/s/<kode>. Kosongkan untuk mencocokkan tip berdasarkan jumlahnya.';

  @override
  String get adminProductPlan => 'Paket';

  @override
  String get adminProductDays => 'Hari';

  @override
  String get adminProductDaysHelp => 'Lama satu pembayaran berlaku. Pembayaran lagi menambah sisa waktu.';

  @override
  String get adminProductMinAmount => 'Jumlah minimum';

  @override
  String get adminProductCurrency => 'Kode mata uang';

  @override
  String get adminPlanId => 'ID';

  @override
  String get adminPlanIdHelp => 'Huruf kecil, angka, dan tanda hubung. Tidak dapat diubah nanti.';

  @override
  String get adminPlanName => 'Nama';

  @override
  String get adminPlanRank => 'Peringkat';

  @override
  String get adminPlanRankHelp => 'Akun dengan beberapa paket mendapat paket berperingkat tertinggi.';

  @override
  String get adminPlanDefault => 'Paket default';

  @override
  String get adminPlanDefaultHelp => 'Untuk setiap akun tanpa paket lain.';

  @override
  String get adminPlanRemindersHelp =>
      'Grup dengan paket ini dapat mengingatkan pembayaran lewat notifikasi.';

  @override
  String adminPlanRemoveTitle(String name) {
    return 'Hapus $name?';
  }

  @override
  String adminPlanRemoveBody(String products) {
    return 'Produknya ikut terhapus dan tidak dapat dibeli lagi: $products';
  }

  @override
  String get adminEntitlementGranted => 'Diberikan oleh administrator';

  @override
  String get adminEntitlementRevoked => 'Dicabut';

  @override
  String get adminEntitlementForever => 'Tanpa tanggal akhir';

  @override
  String adminEntitlementUntil(String date) {
    return 'Hingga $date';
  }

  @override
  String adminEntitlementEnded(String date) {
    return 'Berakhir $date';
  }

  @override
  String get adminEntitlementsEmpty => 'Akun ini belum memiliki paket.';

  @override
  String get adminEntitlementRevoke => 'Cabut';

  @override
  String adminEntitlementRevokeTitle(String plan) {
    return 'Cabut $plan?';
  }

  @override
  String adminEntitlementRevokeBody(String user) {
    return '$user langsung kehilangan paket ini. Tindakan ini tidak dapat dibatalkan.';
  }

  @override
  String get adminEntitlementNote => 'Catatan';

  @override
  String get adminEntitlementGrant => 'Beri paket';

  @override
  String get adminPaymentApplied => 'Diterapkan';

  @override
  String get adminPaymentUnclaimed => 'Belum diklaim';

  @override
  String get adminPaymentUnmatched => 'Tidak cocok';

  @override
  String get adminPaymentRefunded => 'Dikembalikan';

  @override
  String get adminPaymentsAll => 'Semua';

  @override
  String adminPaymentsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(count, locale: localeName, other: '$count pembayaran');
    return '$_temp0';
  }

  @override
  String get adminPaymentsEmpty => 'Tidak ada pembayaran.';

  @override
  String get adminPaymentAssigned => 'Paket diberikan ke akun.';

  @override
  String get adminPaymentAssign => 'Beri ke akun';

  @override
  String get adminPaymentPickUser => 'Pilih akun.';

  @override
  String get errorBillingOff => 'Server ini tidak memiliki paket.';

  @override
  String get errorAlreadySponsored => 'Anggota lain sudah meng-upgrade grup ini.';

  @override
  String get errorPlanInUse => 'Akun atau produk masih menggunakan paket ini.';

  @override
  String get errorPaymentApplied => 'Pembayaran ini sudah diterapkan.';

  @override
  String get errorPaymentNotFound =>
      'Belum ada pembayaran dengan ID itu. Jika baru saja membayar, coba lagi dalam satu menit.';

  @override
  String get errorPaymentNoPlan =>
      'Pembayaran ini tidak cocok dengan paket mana pun. Minta administrator server untuk menerapkannya.';

  @override
  String get errorPaymentRefunded => 'Pembayaran ini sudah dikembalikan.';

  @override
  String get errorPayPalSubscribed => 'Anda sudah memiliki langganan ini.';

  @override
  String get errorPayPalUnavailable => 'PayPal tidak dapat dihubungi saat ini. Coba lagi nanti.';

  @override
  String get errorInvalidPlan => 'Periksa setelan paket: ada yang tidak valid.';

  @override
  String errorLimitReceipts(int max) {
    return 'Grup ini telah mencapai batas $max foto struk.';
  }

  @override
  String errorLimitRecurring(int max) {
    return 'Grup ini telah mencapai batas $max pengeluaran berulang.';
  }

  @override
  String errorLimitJoinedGroups(int max) {
    return 'Anda telah mencapai batas $max grup.';
  }

  @override
  String errorLimitMembers(int max) {
    return 'Grup ini telah mencapai batas $max orang.';
  }

  @override
  String errorLimitSponsored(int max) {
    return 'Paket Anda dapat meng-upgrade maksimal $max grup.';
  }

  @override
  String get errorLimitReminders => 'Paket grup ini tidak termasuk pengingat pembayaran.';

  @override
  String get errorLimitOther => 'Anda telah mencapai batas server ini.';

  @override
  String get planTitle => 'Paket';

  @override
  String get planUnlimited => 'Tanpa batas';

  @override
  String planUntil(String date) {
    return 'Hingga $date';
  }

  @override
  String get planSettingsHelp => 'Hal yang disimpan server ini untuk Anda';

  @override
  String get planIntro =>
      'Membagi dan melunasi selalu gratis. Paket hanya mengubah seberapa banyak yang disimpan server ini untuk Anda.';

  @override
  String planUsage(int used, int limit) {
    return '$used dari $limit';
  }

  @override
  String planUsed(int used) {
    return '$used digunakan';
  }

  @override
  String get planLimits => 'Batas';

  @override
  String get planLimitReceipts => 'Foto struk per grup';

  @override
  String get planLimitRecurring => 'Pengeluaran berulang per grup';

  @override
  String get planLimitJoinedGroups => 'Grup yang Anda ikuti';

  @override
  String get planLimitMembers => 'Orang per grup';

  @override
  String get planLimitSponsored => 'Grup yang di-upgrade';

  @override
  String get planLimitReminders => 'Pengingat pembayaran';

  @override
  String get planIncluded => 'Termasuk';

  @override
  String get planNotIncluded => 'Tidak termasuk';

  @override
  String get planGet => 'Dapatkan paket';

  @override
  String get planKofi => 'Ko-fi';

  @override
  String get planKofiHelp =>
      'Beli paket di Ko-fi, lalu tambahkan pembayarannya di sini dengan ID transaksinya.';

  @override
  String get planPaymentClaim => 'Tambahkan pembayaran Ko-fi';

  @override
  String get planPaymentClaimHelp => 'Dengan ID transaksi dari tanda terima Ko-fi.';

  @override
  String get planPaymentClaimField => 'ID transaksi atau tautan pembayaran';

  @override
  String get planPaymentClaimAction => 'Tambahkan pembayaran';

  @override
  String get planPaymentClaimed => 'Pembayaran ditambahkan';

  @override
  String planPayPalDays(int days) {
    return '$days hari';
  }

  @override
  String get planPayPalManage => 'Kelola langganan PayPal';

  @override
  String get planPayPalManageHelp => 'Ubah atau batalkan di PayPal';

  @override
  String get planPayPalDone => 'Pembayaran diterima. Paket Anda sudah diperbarui.';

  @override
  String get planPayPalPending => 'PayPal masih memproses pembayaran. Paket Anda diperbarui setelah selesai.';

  @override
  String get planPayPalCancelled => 'Pembayaran dibatalkan';

  @override
  String get planPayPalFailed => 'Pembayaran PayPal tidak berhasil.';

  @override
  String groupSponsor(String plan) {
    return 'Upgrade grup ini ke $plan';
  }

  @override
  String groupSponsoredBy(String name) {
    return 'Di-upgrade oleh $name';
  }

  @override
  String get groupPlanReceipts => 'Foto struk';

  @override
  String get accountDeletePlayNote =>
      'Langganan Google Play tidak berakhir bersama akun Anda. Batalkan dulu di Google Play.';

  @override
  String get planPlayManage => 'Kelola langganan';

  @override
  String get planPlayManageHelp => 'Ubah atau batalkan di Google Play';

  @override
  String get planPlayFailed => 'Google Play tidak dapat menyelesaikan pembelian.';

  @override
  String get planPlayPending => 'Pembayaran Anda masih diproses. Paket dimulai setelah selesai.';

  @override
  String get planPlayOnHold =>
      'Pembayaran terakhir Anda gagal. Perbarui metode pembayaran di Google Play agar paket ini tetap aktif.';

  @override
  String get planPlayHeldElsewhere =>
      'Akun Google Play ini sudah memiliki langganan, yang mungkin milik akun Balnana lain.';

  @override
  String get planPlayUnavailable => 'Tidak dapat menghubungi Google Play. Coba lagi nanti.';

  @override
  String get errorInvalidPurchase => 'Google Play tidak mengenali pembelian ini.';

  @override
  String get errorPlayOtherAccount =>
      'Langganan ini milik akun lain. Masuk ke akun itu, atau batalkan di Google Play.';

  @override
  String get errorPlayUnavailable => 'Tidak dapat menghubungi Google Play. Coba lagi sebentar lagi.';

  @override
  String get adminPlayPackage => 'Nama paket Google Play';

  @override
  String get adminPlayPackageHelp =>
      'ID aplikasi di Google Play. Bersama akun layanan di bawah, ini mengaktifkan langganan Google Play.';

  @override
  String get adminPlayServiceAccount => 'Akun layanan Google Play';

  @override
  String get adminPlayServiceAccountHelp =>
      'Kunci JSON akun layanan yang dapat melihat dan mengelola pesanan serta langganan di Play Console.';

  @override
  String get adminPlayPushAccount => 'Akun push Pub/Sub';

  @override
  String get adminPlayPushAccountHelp =>
      'Email akun layanan yang dipakai Pub/Sub untuk menandatangani pengiriman. Tanpanya, perpanjangan baru tiba saat seseorang membuka halaman paket.';

  @override
  String get adminPayPalClientId => 'ID klien PayPal';

  @override
  String get adminPayPalClientIdHelp =>
      'Dari aplikasi REST di developer.paypal.com. Kosongkan untuk mematikan PayPal.';

  @override
  String get adminPayPalSecret => 'Secret PayPal';

  @override
  String get adminPayPalWebhookId => 'ID webhook PayPal';

  @override
  String adminPayPalWebhook(String url) {
    return 'Tambahkan webhook ke aplikasi PayPal untuk peristiwa pembayaran, pesanan, dan langganan, lalu masukkan ID-nya: $url';
  }

  @override
  String get adminPayPalSandbox => 'Sandbox PayPal';

  @override
  String get adminPayPalSandboxHelp =>
      'Gunakan sandbox PayPal, tempat tidak ada yang benar-benar dibayar, dengan kredensial aplikasi sandbox.';

  @override
  String get adminPayPalRequired => 'PayPal memerlukan ID klien, secret, dan ID webhook sekaligus.';

  @override
  String adminPlayWebhook(String url) {
    return 'Endpoint push Pub/Sub, sekaligus audiensnya: $url';
  }

  @override
  String get adminProductProvider => 'Dibayar lewat';

  @override
  String get adminProductPlayId => 'ID produk';

  @override
  String get adminProductPlayIdHelp =>
      'Seperti tertulis di Play Console. Google Play menentukan kapan setiap pembayaran berakhir, jadi tidak ada hari yang perlu diatur.';

  @override
  String get adminProductPayPalId => 'ID paket atau nama';

  @override
  String get adminProductPayPalIdHelp =>
      'ID paket langganan PayPal, diawali P-. Nama lain apa pun adalah pembayaran sekali sebesar jumlah di bawah.';

  @override
  String get adminProductWithoutTrial => 'ID paket tanpa uji coba';

  @override
  String get adminProductWithoutTrialHelp =>
      'Opsional. PayPal memberi uji coba gratis paket ke setiap langganan, jadi akun yang sudah pernah mendapatkannya berlangganan paket ini sebagai gantinya: paket yang sama tanpa uji coba, diawali P-.';

  @override
  String get adminProductRemoveBody =>
      'Pembayaran untuk produk ini tidak lagi diterapkan ke akun. Paket yang sudah dimiliki tetap berlaku hingga berakhir.';

  @override
  String get errorRecentSignIn => 'Demi keamanan, keluar lalu masuk lagi, kemudian coba sekali lagi.';

  @override
  String get errorTooManyGroups => 'Terlalu banyak grup sekaligus.';

  @override
  String get errorInvalidTimeZone => 'Zona waktu perangkat ini tidak dikenali.';

  @override
  String get errorInvalidColor => 'Warna itu tidak dapat digunakan.';

  @override
  String get errorPushOff => 'Server ini tidak mengirim notifikasi.';

  @override
  String get refreshFailed => 'Tidak dapat memperbarui. Ini mungkin sudah tidak terbaru.';

  @override
  String get sharePlanTitle => 'Upgrade grup';

  @override
  String get sharePlanSettingsHelp => 'Pilih grup yang akan di-upgrade dengan paket Anda';

  @override
  String get sharePlanHelp =>
      'Grup yang di-upgrade mendapat batas paket Anda, untuk semua orang di dalamnya.';

  @override
  String groupSponsorHelp(String plan) {
    return 'Semua anggota grup mendapat batas paket $plan Anda.';
  }

  @override
  String get twoFactorTitle => 'Login dua langkah';

  @override
  String get twoFactorTotp => 'Aplikasi autentikator';

  @override
  String get twoFactorTotpHelp => 'Minta kode dari aplikasi autentikator saat login dengan kata sandi';

  @override
  String get twoFactorConfirmBody => 'Masukkan kata sandi untuk mengubah cara Anda login.';

  @override
  String get twoFactorTotpScan =>
      'Pindai kode ini dengan aplikasi autentikator Anda, atau ketik kunci di bawah ke dalamnya. Lalu masukkan enam digit yang ditampilkan aplikasi.';

  @override
  String get twoFactorCode => 'Kode';

  @override
  String get twoFactorTurnOn => 'Aktifkan';

  @override
  String get twoFactorTurnOff => 'Nonaktifkan';

  @override
  String get twoFactorTotpOffBody =>
      'Login tidak akan lagi meminta kode dari aplikasi Anda, dan kode pemulihan Anda tidak akan berfungsi. Masukkan kata sandi untuk menonaktifkannya.';

  @override
  String get twoFactorRecoveryTitle => 'Kode pemulihan';

  @override
  String get twoFactorRecoveryBody =>
      'Simpan di tempat yang aman. Setiap kode dapat dipakai login satu kali saat aplikasi autentikator tidak ada. Kode ini tidak akan ditampilkan lagi.';

  @override
  String get twoFactorRecoveryCopied => 'Kode pemulihan disalin';

  @override
  String get twoFactorEmail => 'Kode lewat email';

  @override
  String twoFactorEmailHelp(String email) {
    return 'Kirim kode ke $email saat login dengan kata sandi';
  }

  @override
  String get signInCodeTotp => 'Masukkan kode dari aplikasi autentikator Anda.';

  @override
  String get signInCodeEmail => 'Masukkan kode yang kami kirim ke email Anda.';

  @override
  String get signInCodeEither =>
      'Masukkan kode dari aplikasi autentikator Anda, atau minta kode lewat email.';

  @override
  String get signInCodeRecoveryHelp => 'Kode pemulihan juga bisa dipakai.';

  @override
  String get signInCodeSend => 'Kirimi saya kode lewat email';

  @override
  String get signInCodeResend => 'Kirim ulang kode';

  @override
  String get signInCodeSent => 'Kode sedang dikirim ke email Anda. Berlaku selama 10 menit.';

  @override
  String get errorInvalidCode => 'Kode itu salah atau sudah kedaluwarsa.';

  @override
  String get adminSectionEnv => 'File lingkungan';

  @override
  String get adminEnvOnly => 'Baca pengaturan hanya dari .env';

  @override
  String get adminEnvOnlyOn =>
      'Aktif. Server membaca pengaturan ini hanya dari file .env dan mengabaikan yang disimpan di sini. Ubah di file itu lalu mulai ulang server.';

  @override
  String get adminEnvOnlyOff =>
      'Nonaktif. Setel BALNANA_ENV_ONLY=true di file .env server agar semua pengaturan dibaca dari sana dan yang disimpan di sini diabaikan.';

  @override
  String adminEnvOnlyLocked(String key) {
    return 'Hanya $key di file .env server yang mengubah ini';
  }

  @override
  String get adminExport => 'Ekspor sebagai .env';

  @override
  String get adminExportHelp => 'Unduh pengaturan yang disimpan di sini sebagai baris untuk file .env server';

  @override
  String get adminExportBody =>
      'File ini berisi semua pengaturan yang disimpan, termasuk kata sandi dan kunci. Masukkan kata sandi administrator untuk mengunduhnya.';

  @override
  String get adminExportDone => 'Pengaturan diekspor';

  @override
  String get planCompare => 'Bandingkan paket';

  @override
  String get planCompareHelp => 'Batas setiap grup mengikuti paket yang mencakup grup tersebut.';

  @override
  String get planCompareFeature => 'Fitur';

  @override
  String get planCompareScroll => 'Geser ke samping untuk membandingkan semua paket.';

  @override
  String get planCurrent => 'Paket saat ini';

  @override
  String get groupPasswordTitle => 'Grup ini punya kata sandi';

  @override
  String get groupPasswordBody => 'Masukkan untuk membuka grup. Perangkat ini akan mengingatnya.';

  @override
  String get groupPasswordLockedHelp => 'Buka dan masukkan kata sandinya.';

  @override
  String get groupPassword => 'Kata sandi grup';

  @override
  String get groupUnlock => 'Buka grup';

  @override
  String get groupPasswordWrong => 'Kata sandi itu salah.';

  @override
  String get groupPasswordOnHelp => 'Aktif. Tautan saja tidak lagi membuka grup.';

  @override
  String get groupPasswordOffHelp => 'Nonaktif. Minta kata sandi sebelum tautan membuka grup.';

  @override
  String get groupPasswordSet => 'Pasang kata sandi';

  @override
  String get groupPasswordChange => 'Ubah kata sandi';

  @override
  String get groupPasswordNew => 'Kata sandi baru';

  @override
  String get groupPasswordRemove => 'Hapus';

  @override
  String get groupPasswordHelp =>
      'Siapa pun yang membuka grup dari tautannya memasukkannya sekali di tiap perangkat, termasuk yang sudah ada di grup. Bagikan terpisah dari tautan.';

  @override
  String get groupPasswordMembersHelp => 'Anggota yang masuk ke akunnya tidak memerlukannya.';

  @override
  String get groupPasswordSetDone => 'Kata sandi disimpan';

  @override
  String get groupPasswordRemoved => 'Kata sandi dihapus';

  @override
  String get errorPasswordRequired => 'Grup ini memerlukan kata sandinya.';

  @override
  String get errorLinkClosed =>
      'Hanya orang yang diundang lewat email yang bisa bergabung ke grup ini. Minta anggota untuk mengundangmu.';

  @override
  String get joinLinkClosedTitle => 'Bergabung lewat tautan dinonaktifkan';

  @override
  String get errorNoPassword => 'Grup ini tidak lagi punya kata sandi.';

  @override
  String activityGroupPasswordSet(String who) {
    return '$who memasang kata sandi grup';
  }

  @override
  String activityGroupPasswordRemoved(String who) {
    return '$who menghapus kata sandi grup';
  }

  @override
  String get termsTitle => 'Ketentuan layanan';

  @override
  String get termsAgreement =>
      'Dengan membuat akun, Anda menyetujui ketentuan layanan dan kebijakan privasi.';

  @override
  String get planTermsHelp =>
      'Dengan membayar, Anda menyetujui ketentuan layanan, termasuk aturan pembatalan dan pengembalian dana.';

  @override
  String get adminTermsUrl => 'Tautan ketentuan layanan';

  @override
  String get adminTermsUrlHelp =>
      'Ketentuan layanan Anda, ditautkan di tempat orang mendaftar dan membeli paket. Jika dikosongkan, aplikasi tidak menampilkan ketentuan.';

  @override
  String get adminSectionIos => 'Aplikasi iOS';

  @override
  String get adminSectionIosBody =>
      'Aplikasi iOS masuk dengan Apple dan menjual langganan lewat App Store untuk bundle ID yang diatur di sini.';

  @override
  String get adminAppleBundleId => 'Bundle ID iOS';

  @override
  String get adminAppleBundleIdHelp =>
      'Bundle ID aplikasi iOS, misalnya com.balnana.app. Ini mengaktifkan Masuk dengan Apple di aplikasi tersebut dan, dengan penagihan, langganan App Store.';

  @override
  String get adminAppleTeamId => 'ID tim Apple';

  @override
  String get adminAppleTeamIdHelp =>
      'ID tim akun developer Apple yang menandatangani aplikasi iOS, misalnya A1B2C3D4E5. Aplikasi dengan Bundle ID di atas (com.balnana.app jika kosong) lalu membuka tautan server ini.';

  @override
  String get adminAppStoreSandbox => 'Terima pembelian sandbox App Store';

  @override
  String get adminAppStoreSandboxHelp =>
      'Terima juga pembelian dari sandbox App Store, tempat TestFlight, Xcode, dan peninjauan aplikasi membeli tanpa membayar. Diperlukan selama Apple meninjau aplikasi.';

  @override
  String adminAppStoreWebhook(String url) {
    return 'URL App Store Server Notifications V2 untuk App Store Connect: $url';
  }

  @override
  String get planAppStoreManageHelp => 'Ubah atau batalkan di App Store';

  @override
  String get planAppStoreFailed => 'App Store tidak dapat menyelesaikan pembelian.';

  @override
  String get planAppStorePending => 'Pembelian menunggu persetujuan. Paket dimulai setelah disetujui.';

  @override
  String get planAppStoreUnavailable => 'Tidak dapat menjangkau App Store. Coba lagi nanti.';

  @override
  String get planAppStoreRenewal =>
      'Pembayaran ditagihkan ke Apple ID Anda saat dikonfirmasi. Langganan diperpanjang otomatis kecuali dibatalkan paling lambat 24 jam sebelum periode saat ini berakhir. Kelola atau batalkan di pengaturan akun App Store Anda.';

  @override
  String get planRestore => 'Pulihkan pembelian';

  @override
  String get planRestoreHelp => 'Kembalikan langganan yang dibeli dengan Apple ID ini';

  @override
  String get planRestoreNone => 'Tidak ada langganan untuk dipulihkan di Apple ID ini.';

  @override
  String get errorInvalidAppStorePurchase => 'App Store tidak mengenali pembelian ini.';

  @override
  String get errorAppStoreOtherAccount =>
      'Langganan ini milik akun lain. Masuk ke akun itu, atau batalkan di App Store.';

  @override
  String get signInWithAppleFailed => 'Masuk dengan Apple tidak selesai. Coba lagi.';

  @override
  String get accountDeleteAppStoreNote =>
      'Langganan App Store tidak berakhir bersama akun Anda. Batalkan dulu di App Store.';

  @override
  String get adminProductAppStoreIdHelp =>
      'Seperti tertulis di App Store Connect, untuk langganan yang diperpanjang otomatis. App Store menyebutkan kapan setiap pembayaran berakhir, jadi tidak ada hari yang perlu diatur.';

  @override
  String get viewOnlyLive => 'Hanya lihat · Selalu terbaru';

  @override
  String viewOnlyAsOf(String date) {
    return 'Hanya lihat · Per $date';
  }

  @override
  String get viewRefresh => 'Muat ulang';

  @override
  String get viewBalances => 'Saldo';

  @override
  String get viewEmptyBody => 'Pengeluaran yang ditambahkan ke grup akan muncul di sini.';

  @override
  String get viewMissingTitle => 'Tautan ini tidak berfungsi';

  @override
  String get viewMissingBody =>
      'Tautan sudah dimatikan, atau grup sudah dihapus. Minta tautan baru kepada seseorang di grup.';

  @override
  String get viewExpiredTitle => 'Tautan ini sudah kedaluwarsa';

  @override
  String get viewExpiredBody => 'Minta tautan baru kepada seseorang di grup.';

  @override
  String get viewPausedTitle => 'Tautan ini dijeda';

  @override
  String get viewPausedBody =>
      'Paket grup saat ini tidak mencakup tautan hanya lihat. Tautan akan berfungsi lagi setelah paket mencakupnya.';

  @override
  String get planLimitViewLink => 'Tautan hanya lihat';

  @override
  String get adminPlanViewLinkHelp =>
      'Grup dengan paket ini dapat membagikan tautan yang menampilkan grup kepada siapa saja, tanpa masuk.';

  @override
  String get errorLimitViewLink => 'Paket grup ini tidak mencakup tautan hanya lihat.';

  @override
  String get errorViewLinkExists => 'Grup ini sudah punya tautan hanya lihat.';

  @override
  String get errorInvalidShow => 'Tautan hanya lihat harus menampilkan saldo, pengeluaran, atau statistik.';

  @override
  String get errorInvalidExpiry => 'Pilih tanggal berakhir di masa depan.';

  @override
  String get viewLinkTitle => 'Tautan hanya lihat';

  @override
  String get viewLinkHelp => 'Biarkan siapa saja melihat grup tanpa bergabung';

  @override
  String get viewLinkIntro =>
      'Siapa saja yang punya tautan ini dapat melihat grup, tanpa akun dan tanpa bergabung. Mereka tidak dapat mengubah apa pun. Satu grup hanya punya satu tautan dalam satu waktu.';

  @override
  String get viewLinkCopied => 'Tautan disalin. Siapa saja yang memilikinya dapat melihat grup ini.';

  @override
  String get viewLinkNeedsPlan => 'Perlu paket yang lebih tinggi';

  @override
  String get viewLinkNeedsPlanHelp => 'Paket grup ini tidak mencakup tautan hanya lihat.';

  @override
  String get viewLinkKind => 'Pembaruan';

  @override
  String get viewLinkLive => 'Selalu terbaru';

  @override
  String get viewLinkLiveHelp => 'Menampilkan grup sesuai keadaannya saat dibuka.';

  @override
  String get viewLinkSnapshot => 'Cuplikan';

  @override
  String get viewLinkSnapshotHelp => 'Menampilkan grup seperti sekarang, dan tidak pernah berubah.';

  @override
  String viewLinkSnapshotOf(String date) {
    return 'Cuplikan per $date';
  }

  @override
  String get viewLinkSnapshotMade =>
      'Perubahan setelahnya tidak muncul. Untuk menampilkannya, matikan tautan ini lalu buat yang baru.';

  @override
  String get viewLinkShows => 'Yang ditampilkan';

  @override
  String get viewLinkShowNotes => 'Catatan pengeluaran';

  @override
  String get viewLinkShowPlaces => 'Lokasi pengeluaran';

  @override
  String get viewLinkShowReceipts => 'Foto struk';

  @override
  String get viewLinkReceiptsLiveOnly =>
      'Hanya tautan yang selalu terbaru yang dapat menampilkan foto struk.';

  @override
  String get viewLinkSnapshotKeepsShown =>
      'Cuplikan hanya menyimpan ini selama aktif. Setelah dimatikan, tidak bisa diaktifkan lagi.';

  @override
  String get viewLinkExpiry => 'Berlaku sampai';

  @override
  String get viewLinkNoExpiry => 'Berlaku sampai dimatikan';

  @override
  String viewLinkExpiresOn(String date) {
    return 'Akhir $date';
  }

  @override
  String get viewLinkClearExpiry => 'Hapus tanggal berakhir';

  @override
  String get viewLinkCreate => 'Buat tautan';

  @override
  String get viewLinkPausedHelp =>
      'Tidak ada yang dapat membukanya sampai paket grup kembali mencakup tautan hanya lihat.';

  @override
  String viewLinkQrLabel(String group) {
    return 'Kode QR tautan hanya lihat untuk $group';
  }

  @override
  String viewLinkLastOpened(String date) {
    return 'Terakhir dibuka $date';
  }

  @override
  String get viewLinkNeverOpened => 'Belum pernah dibuka';

  @override
  String get viewLinkTurnOff => 'Matikan tautan';

  @override
  String get viewLinkTurnOffHelp => 'Tautan akan berhenti berfungsi. Tautan baru akan punya alamat lain.';

  @override
  String get viewLinkTurnOffTitle => 'Matikan tautan hanya lihat?';

  @override
  String get viewLinkTurnOffBody =>
      'Orang yang memilikinya tidak dapat melihat grup lagi. Tindakan ini tidak dapat dibatalkan.';

  @override
  String activityViewLinkCreated(String who) {
    return '$who membuat tautan hanya lihat';
  }

  @override
  String activityViewLinkChanged(String who) {
    return '$who mengubah tautan hanya lihat';
  }

  @override
  String activityViewLinkRevoked(String who) {
    return '$who mematikan tautan hanya lihat';
  }

  @override
  String get planView => 'Lihat paket';

  @override
  String get planHeroTitle => 'Lebih banyak dengan paket';

  @override
  String get planHeroShare => 'Satu orang upgrade, seluruh grup menikmati';

  @override
  String planHeroShareCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Upgrade hingga $count grup untuk semua anggotanya',
    );
    return '$_temp0';
  }

  @override
  String get planHeroShareUnlimited => 'Upgrade grup sebanyak yang Anda mau untuk semua anggotanya';

  @override
  String planBenefits(String plan) {
    return 'Tambahan dari $plan';
  }

  @override
  String planUpgradeTo(String plan) {
    return 'Upgrade ke $plan';
  }

  @override
  String planBuy(String plan) {
    return 'Beli $plan';
  }

  @override
  String planPeriodMonths(int months) {
    String _temp0 = intl.Intl.pluralLogic(months, locale: localeName, other: '$months bulan');
    return '$_temp0';
  }

  @override
  String planPeriodYears(int years) {
    String _temp0 = intl.Intl.pluralLogic(years, locale: localeName, other: '$years tahun');
    return '$_temp0';
  }

  @override
  String get planAutoRenews => 'Langganan, diperpanjang otomatis';

  @override
  String get planOnceNote => 'Sekali bayar, tidak diperpanjang';

  @override
  String get planPriceAtPayPal => 'Harga ditampilkan di PayPal';

  @override
  String get planCancelAnytime => 'Batalkan kapan saja.';

  @override
  String get planFreeForever => 'Membagi dan melunasi selalu gratis.';

  @override
  String get planSupports => 'Paket berbayar menjaga server ini tetap berjalan.';

  @override
  String get planKofiBuy => 'Beli di Ko-fi';

  @override
  String planUsageNow(String plan) {
    return 'Pemakaian Anda ($plan)';
  }

  @override
  String get planPriceAtKofi => 'Harga ditampilkan di Ko-fi';

  @override
  String get adminProductDisplayPrice => 'Harga yang ditampilkan';

  @override
  String get adminProductDisplayPriceHelp =>
      'Ditampilkan di halaman paket, misalnya US\$5. Tidak mengubah jumlah yang ditagih atau pencocokan pembayaran. Jika kosong, jumlah di atas yang ditampilkan.';

  @override
  String adminProductShownPrice(String price) {
    return 'Ditampilkan sebagai $price';
  }
}
