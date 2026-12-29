// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get appTitle => 'Coba Lagi';

  @override
  String get whoIsPlaying => 'Siapa yang main?';

  @override
  String get editPlayer => 'Ubah pemain';

  @override
  String get addPlayer => 'Pemain baru';

  @override
  String get nickname => 'Nama panggilan';

  @override
  String get chooseAvatar => 'Pilih gambar';

  @override
  String get save => 'Simpan';

  @override
  String get cancel => 'Batal';

  @override
  String get delete => 'Hapus';

  @override
  String get ok => 'Oke';

  @override
  String greeting(String name) {
    return 'Hai, $name!';
  }

  @override
  String get play => 'Main';

  @override
  String get askAGrownUp => 'Minta bantuan orang dewasa';

  @override
  String parentGateQuestion(int a, int b) {
    return 'Berapa $a × $b?';
  }

  @override
  String get parentGateWrong => 'Belum tepat. Coba lagi.';

  @override
  String get parentArea => 'Area orang tua';

  @override
  String get language => 'Bahasa';

  @override
  String get languageSystem => 'Ikuti perangkat';

  @override
  String get plan => 'Versi';

  @override
  String get planFree => 'Reguler: 1 pemain';

  @override
  String planFull(int count) {
    return 'Sponsor: hingga $count pemain';
  }

  @override
  String appVersion(String version, String build) {
    return 'Versi aplikasi $version ($build)';
  }

  @override
  String progressTitle(String name) {
    return 'Perkembangan $name';
  }

  @override
  String get changeStartingIsland => 'Ubah planet awal';

  @override
  String get progressThisWeek => '7 hari terakhir';

  @override
  String get progressAllTime => 'Sejak awal';

  @override
  String progressPuzzles(int count) {
    return '$count teka-teki selesai';
  }

  @override
  String progressMinutes(int count) {
    return '$count menit bermain';
  }

  @override
  String progressLastPlayed(String date) {
    return 'Terakhir main: $date';
  }

  @override
  String get progressNotPlayed => 'Belum menyelesaikan teka-teki';

  @override
  String get progressIslands => 'Planet';

  @override
  String get statusNotStarted => 'Belum mulai';

  @override
  String get statusPractising => 'Sedang berlatih';

  @override
  String get statusMastered => 'Sudah dikuasai';

  @override
  String progressLevels(int solved, int total) {
    return '$solved dari $total level selesai';
  }

  @override
  String get progressSponsorOnly =>
      'Sponsor bisa melihat laporan perkembangan lengkap: teka-teki yang selesai, waktu bermain, dan kemajuan di setiap planet.';

  @override
  String get music => 'Musik latar';

  @override
  String get soundEffects => 'Efek suara';

  @override
  String get hintArrowsFollowRoad => 'Panah petunjuk mengikuti jalan';

  @override
  String get hintArrowsFollowRoadHint =>
      'Mati: panah menghadap ke atas, seperti di balok.';

  @override
  String get soundEffectsHint => 'Suara petunjuk tetap terdengar.';

  @override
  String get supportCobaLagi => 'Dukung Coba Lagi';

  @override
  String get debugPlanOverride => 'Debug: pakai versi lengkap';

  @override
  String get players => 'Pemain';

  @override
  String deletePlayerConfirm(String name) {
    return 'Hapus $name beserta semua progresnya?';
  }

  @override
  String get playerLimitReached =>
      'Versi ini hanya untuk satu pemain. Minta bantuan orang dewasa.';

  @override
  String get run => 'Jalan!';

  @override
  String get step => 'Satu langkah';

  @override
  String get reset => 'Mulai lagi';

  @override
  String get undo => 'Urungkan';

  @override
  String get redo => 'Kembalikan';

  @override
  String get clearBlocks => 'Hapus semua blok';

  @override
  String get removeBlock => 'Hapus blok ini';

  @override
  String get blockForward => 'Maju';

  @override
  String get blockTurnLeft => 'Belok kiri';

  @override
  String get blockTurnRight => 'Belok kanan';

  @override
  String get blockRepeat => 'Ulangi';

  @override
  String get blockStar => 'Blok buatanku';

  @override
  String get toMap => 'Ke peta';

  @override
  String get tryAgain => 'Coba lagi!';

  @override
  String get feedbackBumped => 'Ups, ada yang menghalangi.';

  @override
  String get feedbackStoppedShort => 'Hampir! Terus jalan sampai bendera.';

  @override
  String get feedbackOtherBoard =>
      'Peta itu berhasil! Peta ini berbeda, jadi lihat ke depan sebelum tiap langkah.';

  @override
  String get feedbackMissedStars => 'Kumpulkan semua bintang dulu.';

  @override
  String get feedbackTooManySteps =>
      'Langkahnya terlalu banyak! Coba lebih sedikit.';

  @override
  String get home => 'Beranda';

  @override
  String get conceptDirections => 'Arah';

  @override
  String get conceptSequencing => 'Langkah demi langkah';

  @override
  String get conceptLoops => 'Perulangan';

  @override
  String get conceptFunctions => 'Blok Ajaib';

  @override
  String get decisionAdvance => 'Planet baru terbuka!';

  @override
  String get decisionPractice => 'Ayo coba yang lain!';

  @override
  String get bonusAdventure => 'Petualangan bonus!';

  @override
  String get decisionReview => 'Ayo cari harta karun di planet sebelumnya.';

  @override
  String get decisionReturn => 'Kembali ke petualanganmu!';

  @override
  String get decisionMapComplete => 'Kamu sudah menjelajahi semua planet!';

  @override
  String get hint => 'Tunjukkan jalannya';

  @override
  String get hintNextPattern => 'Tunjukkan blok yang berulang';

  @override
  String get hintNextRing => 'Tunjukkan blok yang perlu diganti';

  @override
  String get repeatMore => 'Tambah satu kali';

  @override
  String get repeatFewer => 'Kurangi satu kali';

  @override
  String get dropBlocksHere => 'Taruh blok di sini';

  @override
  String get pretestWelcome => 'Hai, aku Koba! Ayo main pemanasan dulu!';

  @override
  String get pretestStart => 'Mulai';

  @override
  String get listenAgain => 'Dengar lagi';

  @override
  String get promptReading => 'Gambar mana yang cocok dengan tulisan ini?';

  @override
  String get promptCounting => 'Ada berapa?';

  @override
  String get promptSideLeft => 'Sentuh yang di sebelah kiri.';

  @override
  String get promptSideRight => 'Sentuh yang di sebelah kanan.';

  @override
  String get promptTurnLeft => 'Panah belok kiri. Sekarang menunjuk ke mana?';

  @override
  String get promptTurnRight => 'Panah belok kanan. Sekarang menunjuk ke mana?';

  @override
  String get promptPattern => 'Apa yang selanjutnya?';

  @override
  String get promptSequencing => 'Langkah mana yang sampai ke bendera?';

  @override
  String get pretestDone => 'Selesai! Petualanganmu dimulai sekarang.';

  @override
  String get startAdventure => 'Ayo!';

  @override
  String get wordSun => 'matahari';

  @override
  String get wordStar => 'bintang';

  @override
  String get wordHouse => 'rumah';

  @override
  String get wordCar => 'mobil';

  @override
  String get wordTree => 'pohon';

  @override
  String get wordBall => 'bola';

  @override
  String get wordFlower => 'bunga';

  @override
  String get wordBoat => 'perahu';

  @override
  String get wordBird => 'burung';

  @override
  String get wordCake => 'kue';

  @override
  String get colorRed => 'merah';

  @override
  String get colorBlue => 'biru';

  @override
  String get colorGreen => 'hijau';

  @override
  String get colorYellow => 'kuning';

  @override
  String wordsWithColor(String color, String object) {
    return '$object $color';
  }

  @override
  String get startingIsland => 'Planet awal';

  @override
  String get retakePretest => 'Main pemanasan lagi';

  @override
  String placementNowAt(String island) {
    return 'Sekarang di: $island';
  }

  @override
  String get placementNotYet => 'Belum main pemanasan';

  @override
  String get setByParent => 'diatur orang dewasa';

  @override
  String get cheerCelebrate1 => 'Hebat!';

  @override
  String get cheerCelebrate2 => 'Keren!';

  @override
  String get cheerCelebrate3 => 'Kamu berhasil!';

  @override
  String get cheerCelebrate4 => 'Super!';

  @override
  String get cheerCelebrate5 => 'Wah, bagus sekali!';

  @override
  String get cheerCelebrate6 => 'Luar biasa!';

  @override
  String get cheerEncourage1 => 'Pemikiran yang bagus!';

  @override
  String get cheerEncourage2 => 'Usaha yang bagus!';

  @override
  String get cheerEncourage3 => 'Ayo lanjut!';

  @override
  String get cheerEncourage4 => 'Terima kasih sudah mencoba!';

  @override
  String get cheerEncourage5 => 'Kamu hebat!';

  @override
  String get donateExplainer =>
      'Coba Lagi gratis. Donasi berapa pun membuka fitur sponsor untuk keluargamu dan membantu kami membuat lebih banyak petualangan.';

  @override
  String get donateUnavailable => 'Donasi tidak tersedia di perangkat ini.';

  @override
  String get restoreDonation => 'Pulihkan donasi sebelumnya';

  @override
  String get tipExplainer =>
      'Coba Lagi gratis. Tip berapa pun membuka fitur sponsor untuk keluargamu dan membantu kami membuat lebih banyak petualangan.';

  @override
  String get tipsUnavailable => 'Tip tidak tersedia di perangkat ini.';

  @override
  String get restorePurchases => 'Pulihkan pembelian';

  @override
  String get haveUnlockCode => 'Punya kode?';

  @override
  String get buyUnlockCode => 'Beli kode';

  @override
  String get buyUnlockCodeExplainer =>
      'Beli kode di situs kami. Kodenya dikirim lewat email; lalu masukkan lewat \"Punya kode?\".';

  @override
  String get unlockCode => 'Kode';

  @override
  String get useUnlockCode => 'Pakai kode';

  @override
  String get unlockCodeRejected =>
      'Kode itu tidak berlaku. Periksa lagi, lalu coba sekali lagi.';

  @override
  String get unlockCodeGithubOnly =>
      'Kode ini untuk aplikasi dari GitHub. Di aplikasi ini, dukungan lewat toko aplikasinya.';

  @override
  String get thanksForSupport => 'Terima kasih sudah mendukung Coba Lagi!';

  @override
  String get playGoal => 'Bantu aku sampai ke bendera!';

  @override
  String get playGoalStars => 'Kumpulkan semua bintang, lalu ke bendera!';

  @override
  String get playGoalLoops => 'Pakai blok ulangi untuk sampai ke bendera!';

  @override
  String get playGoalFunctions =>
      'Isi blok bintang, lalu pakai berkali-kali untuk sampai ke bendera!';

  @override
  String get playHowTo => 'Seret blok ke kotak putih, lalu tekan Jalan!';

  @override
  String get backToIsland => 'Kembali ke planet';

  @override
  String get continueAdventure => 'Lanjutkan petualangan';

  @override
  String levelNumber(int number) {
    return 'Level $number';
  }

  @override
  String get levelLocked => 'Belum terbuka';

  @override
  String get answerWas => 'Jawabannya yang ini!';

  @override
  String get conceptConditions => 'Lihat depan';

  @override
  String get blockUntilGoal => 'Ulangi sampai bendera';

  @override
  String get blockIfPathClear => 'Jika kosong';

  @override
  String get playGoalConditions =>
      'Lihat ke depan! Taruh balok maju di dalam balok mata. Ia maju hanya jika jalan di depan kosong. Blokmu harus berhasil di setiap peta!';

  @override
  String get checkForUpdates => 'Cek pembaruan';

  @override
  String get updateUpToDate => 'Coba Lagi sudah versi terbaru.';

  @override
  String get updateCheckFailed =>
      'Belum bisa mengecek pembaruan. Pastikan perangkat tersambung ke internet dan Coba Lagi dipasang dari Google Play.';

  @override
  String get updateAvailableParent => 'Versi terbaru Coba Lagi sudah tersedia.';

  @override
  String get updateLater => 'Nanti';

  @override
  String get updateNow => 'Perbarui';

  @override
  String get updateAvailableTitle => 'Pembaruan tersedia';

  @override
  String get updateAvailableBody =>
      'Versi terbaru Coba Lagi sudah tersedia. Minta bantuan orang dewasa untuk memperbarui aplikasi.';

  @override
  String get updateWithParent => 'Minta bantuan untuk memperbarui';

  @override
  String get updateContinue => 'Lanjut bermain';

  @override
  String get updateOpenFailed =>
      'Pembaruan belum bisa dibuka. Coba lagi atau lanjut bermain.';

  @override
  String get codeTab => 'Tab Kode';

  @override
  String get codeTabHint =>
      'Anak bisa mengetik kode selain memakai blok bergambar. Permainan pemanasan menyalakannya untuk anak yang sudah bisa membaca.';

  @override
  String get editorBlocks => 'Blok';

  @override
  String get editorCode => 'Kode';

  @override
  String get codeDrafts =>
      'Setiap editor menyimpan draf sendiri. Draf kode pertama berasal dari blokmu.';

  @override
  String get codeHelp => 'Panduan kode';

  @override
  String get codeSource => 'Kodemu';

  @override
  String get codeGuide =>
      'Ketuk perintah untuk menambahkannya, atau ketik sendiri. Nama perintah tetap sama dalam semua bahasa. Akhiri aksi dengan (); dan letakkan isi pengulangan serta pemeriksaan di antara kurung kurawal buka dan tutup. Jumlah pengulangan adalah 1–9. Buat Blok Ajaib dengan define star, lalu jalankan dengan star();. // memulai komentar. Setiap perintah dihitung sebagai satu blok, termasuk perintah di dalam kurung kurawal. Simpan angka dengan steps = 3; dan pakai move(steps); untuk maju sebanyak itu. Angka tetap sama sampai kamu menyimpan yang baru. Simpan sebelum memakainya. until_flag mengulang isi kurung kurawalnya sampai robot tiba di bendera, tanpa hitungan.';

  @override
  String get codeSyntax =>
      'Periksa nama perintah, tanda kurung, kurung kurawal, dan titik koma.';

  @override
  String get codeNumber => 'Pilih angka dari 1 sampai 9.';

  @override
  String get codeDuplicateStar => 'Gunakan satu bagian define star saja.';

  @override
  String get codeNestedStar =>
      'Letakkan define star di luar pengulangan dan pemeriksaan.';

  @override
  String get codeTooLarge =>
      'Coba program yang lebih pendek dengan lebih sedikit bagian bertingkat.';

  @override
  String get codeDisallowed =>
      'Gunakan perintah yang tersedia untuk teka-teki ini.';

  @override
  String get codeLimit => 'Coba kurangi perintah agar sesuai batas blok.';

  @override
  String get codeEmptyBody => 'Tambahkan perintah di dalam kurung kurawal.';

  @override
  String get codeEmptyStar =>
      'Tambahkan perintah ke define star sebelum memakai star();.';

  @override
  String get codeRecursiveStar =>
      'Gunakan langkah, belokan, pengulangan, atau pemeriksaan di dalam define star.';

  @override
  String get codeReady => 'Siap dijalankan';

  @override
  String get codeStart => 'Tambahkan perintah untuk mulai.';

  @override
  String codeLine(int line, String message) {
    return 'Baris $line: $message';
  }

  @override
  String codeRunningLine(int line) {
    return 'Menjalankan baris $line';
  }

  @override
  String get codeDefineStar => 'Buat blokku';

  @override
  String get conceptUntil => 'Sampai bendera';

  @override
  String get playGoalUntil =>
      'Pakai blok ulangi sampai bendera: blok itu terus jalan sendiri, jadi kamu tidak perlu menghitung!';

  @override
  String get conceptDebugging => 'Perbaiki!';

  @override
  String get playGoalDebugging =>
      'Ups, blok ini belum pas! Tekan Jalan, lihat apa yang terjadi, lalu betulkan.';

  @override
  String get conceptVariables => 'Kotak Langkah';

  @override
  String get blockSetSteps => 'Simpan langkah';

  @override
  String get blockMoveSteps => 'Pakai langkah';

  @override
  String get stepsFewer => 'Simpan angka lebih kecil';

  @override
  String get stepsMore => 'Simpan angka lebih besar';

  @override
  String get playGoalVariables =>
      'Simpan angka di Kotak Langkahmu, lalu pakai untuk maju sebanyak itu! Angkanya bisa dipakai lagi atau diganti. Sampai ke bendera dan kumpulkan semua bintang.';

  @override
  String stepBoxValue(String value) {
    return 'Kotak Langkah: $value';
  }

  @override
  String get codeUnsetSteps =>
      'Simpan angka dengan steps = 2; sebelum memakai move(steps);.';

  @override
  String get variableHint =>
      'Simpan angka dulu, lalu pakai kotak untuk maju. Angka tetap sama sampai kamu menggantinya.';

  @override
  String get tutorialTitle => 'Lihat aku!';

  @override
  String get tutorialWatchAgain => 'Lihat lagi';

  @override
  String get tutorialLetsPlay => 'Ayo main!';

  @override
  String get tutorialSkip => 'Lewati';

  @override
  String get storyTitle => 'Kapal bintang Koba';

  @override
  String get storyShelfIntro => 'Awal cerita';

  @override
  String get storyShelfNewPlanet => 'Planet baru';

  @override
  String get storyShelfEnding => 'Tangkinya penuh!';

  @override
  String get storyShelfFullAgain => 'Tangkinya penuh lagi';

  @override
  String get storyIntroFly =>
      'Ini kapal bintang Koba. Kapal ini terbang dengan bintang!';

  @override
  String get storyIntroWind =>
      'Wuusss! Angin angkasa meniup bintang dari tangkinya, ke semua planet.';

  @override
  String get storyIntroLand =>
      'Bintangnya habis, jadi kapalnya harus mendarat.';

  @override
  String get storyIntroBump => 'Ups, ada batu! Tidak apa-apa. Aku coba lagi!';

  @override
  String get storyIntroHelp =>
      'Ayo cari bintangnya bersama. Maukah kamu membantuku, Komandan?';

  @override
  String get storyFly =>
      'Tangkiku bertambah bintang! Ayo ke planet berikutnya!';

  @override
  String get storyArrivalDirections =>
      'Kapalnya mendarat di planet penuh papan petunjuk. Arahnya ke mana-mana!';

  @override
  String get storyArrivalDirectionsKoba =>
      'Aku harus ke mana? Tunjukkan dengan panah: maju, kiri, atau kanan!';

  @override
  String get storyArrivalSequencing =>
      'Di sini, bintangnya ada di sepanjang jalan yang berkelok-kelok.';

  @override
  String get storyArrivalSequencingKoba =>
      'Aku perlu semua langkahnya berurutan, satu per satu!';

  @override
  String get storyArrivalLoops =>
      'Di planet ini, jalannya maju, belok, maju, belok, terus berulang-ulang.';

  @override
  String get storyArrivalLoopsKoba =>
      'Banyak sekali langkahnya! Ada jalan pintas, tidak?';

  @override
  String get storyArrivalFunctions =>
      'Koba menemukan blok ajaib yang berkilau di tanah.';

  @override
  String get storyArrivalFunctionsKoba =>
      'Blok ini bisa mengingat gerakanku! Ajari sekali, lalu pakai berkali-kali.';

  @override
  String get storyArrivalConditions =>
      'Kabut tebal menutupi planet ini. Koba tidak bisa melihat jalannya!';

  @override
  String get storyArrivalConditionsKoba =>
      'Aku nyalakan lampuku dan melihat ke depan sebelum melangkah.';

  @override
  String get storyArrivalVariables =>
      'Di planet ini, Koba menemukan kotak kecil dengan angka.';

  @override
  String get storyArrivalVariablesKoba =>
      'Kotak ini mengingat angka! Angkanya bilang berapa langkah aku berjalan.';

  @override
  String get storyArrivalDebugging =>
      'Ada yang meninggalkan blok di jalan, semuanya tertukar.';

  @override
  String get storyArrivalDebuggingKoba =>
      'Blok ini belum pas. Ayo cari yang perlu dibetulkan!';

  @override
  String get storyArrivalUntil =>
      'Jauh, jauh sekali, ada bendera di ujung jalan yang panjang.';

  @override
  String get storyArrivalUntilKoba =>
      'Langkahnya terlalu banyak untuk dihitung! Aku jalan terus saja sampai bendera.';

  @override
  String get storyArrivalOtherwise =>
      'Jalannya bercabang dua. Di satu jalan ada semak!';

  @override
  String get storyArrivalOtherwiseKoba =>
      'Kalau jalannya kosong, aku maju. Kalau tidak, aku belok!';

  @override
  String get storyEnding =>
      'Bintang terakhir terbang pulang. Tangki Koba penuh!';

  @override
  String get storyEndingKoba =>
      'Terima kasih, Komandan! Kamu membantuku menemukan semua bintang.';

  @override
  String get storyEndingMore =>
      'Sekarang kita bisa terbang ke mana saja. Ayo terus bermain bersama!';

  @override
  String get storyFullAgain => 'Bintang-bintang terbang pulang ke tangki.';

  @override
  String get storyNewPlanet =>
      'Wuusss! Angin angkasa meniup beberapa bintang dari tangki, ke planet yang belum pernah ditemukan.';

  @override
  String get storyNewPlanetKoba =>
      'Planet baru! Maukah kamu membantuku mencari bintang lagi, Komandan?';

  @override
  String get storyThanksDirections =>
      'Penuh lagi! Terima kasih sudah mengajariku kiri dan kanan, Komandan!';

  @override
  String get storyThanksSequencing =>
      'Penuh lagi! Terima kasih sudah mengajariku langkah berurutan, Komandan!';

  @override
  String get storyThanksLoops =>
      'Penuh lagi! Terima kasih sudah mengajariku mengulang, Komandan!';

  @override
  String get storyThanksFunctions =>
      'Penuh lagi! Terima kasih sudah mengajariku Blok Ajaib, Komandan!';

  @override
  String get storyThanksConditions =>
      'Penuh lagi! Terima kasih sudah mengajariku melihat ke depan, Komandan!';

  @override
  String get storyThanksVariables =>
      'Penuh lagi! Terima kasih sudah mengajariku Kotak Langkah, Komandan!';

  @override
  String get storyThanksDebugging =>
      'Penuh lagi! Terima kasih sudah mengajariku membetulkan blok, Komandan!';

  @override
  String get storyThanksUntil =>
      'Penuh lagi! Terima kasih sudah mengajariku jalan sampai bendera, Komandan!';

  @override
  String get storyThanksOtherwise =>
      'Penuh lagi! Terima kasih sudah mengajariku apa yang dilakukan kalau tidak, Komandan!';

  @override
  String get watchHow => 'Lihat caranya';

  @override
  String get tutorialDirections =>
      'Ketuk blok panah untuk memberi tahu aku ke mana harus pergi: maju, belok kiri, belok kanan. Lalu tekan Jalan!';

  @override
  String get tutorialSequencing =>
      'Susun langkahnya berurutan, satu per satu, sampai ke bendera.';

  @override
  String get tutorialLoops =>
      'Langkahnya sama terus? Masukkan ke blok ulangi, lalu pilih berapa kali!';

  @override
  String get tutorialFunctions =>
      'Buat blok ajaibmu sendiri di baris bintang. Lalu pakai bintangnya berkali-kali!';

  @override
  String get tutorialConditions =>
      'Blok mata melihat ke depan. Kalau jalannya kosong, aku maju. Kalau tidak, aku menunggu. Jadi blok yang sama berhasil di setiap peta!';

  @override
  String get tutorialVariables =>
      'Simpan angka di Kotak Langkah. Lalu pakai langkah untuk berjalan sebanyak itu!';

  @override
  String get tutorialDebugging =>
      'Blok ini belum pas. Tekan Jalan dan perhatikan. Lalu ketuk blok yang perlu dibetulkan, dan ketuk blok yang tepat!';

  @override
  String get tutorialUntil =>
      'Ulangi sampai bendera terus jalan sendiri, jadi kamu tidak perlu menghitung!';

  @override
  String get hintPattern =>
      'Blok-blok ini muncul lagi dan lagi. Coba pakai blok pengulang!';

  @override
  String get hintAgain => 'Ketuk lampu lagi untuk melihat blok yang berulang!';

  @override
  String get hintLookHere =>
      'Lihat blok yang ada lampunya. Coba ganti blok itu!';

  @override
  String get hintLookHereMany =>
      'Lihat blok-blok yang ada lampunya. Coba ganti blok-blok itu!';

  @override
  String get turnMap => 'Putar peta';

  @override
  String boardNumber(int number) {
    return 'Peta $number';
  }

  @override
  String get tourPalette =>
      'Ini blok-blokmu. Ketuk satu, atau seret ke programmu.';

  @override
  String get tourProgram =>
      'Programmu ada di sini. Aku menjalankan bloknya berurutan, dari yang pertama. Ketuk blok untuk menggantinya.';

  @override
  String get tourGo => 'Tekan Jalan, dan aku mengikuti blok-blokmu!';

  @override
  String get tourStep =>
      'Tombol ini menjalankan satu blok setiap kali, jadi kamu bisa melihat dengan teliti.';

  @override
  String get tourReset => 'Yang ini membawaku kembali ke awal.';

  @override
  String get tourHint =>
      'Bingung? Setelah beberapa kali mencoba, lampu menyala. Setiap ketukan menunjukkan sedikit lagi: pertama jalannya, lalu blok mana yang perlu diganti. Tanda kecil di lampu menunjukkan apa yang berikutnya.';

  @override
  String get tourFollow =>
      'Ini memutar peta seperempat putaran setiap kali, jadi kamu bisa melihatnya dari sisiku.';

  @override
  String get tourBoards =>
      'Di sini ada beberapa peta. Ketuk titik untuk melihat tiap peta. Blokmu harus membawaku ke bendera di setiap peta!';

  @override
  String get tourListen =>
      'Ketuk speaker untuk mendengar lagi apa yang harus dilakukan.';

  @override
  String get tourWarmUpListen =>
      'Dengarkan pertanyaannya. Ketuk speaker untuk mendengarnya lagi.';

  @override
  String get tourWarmUpAnswer => 'Lalu ketuk gambar yang menurutmu benar!';

  @override
  String get tourWarmUpSteps =>
      'Jejak kaki menunjukkan sudah sejauh mana kamu bermain.';

  @override
  String get tourBlockForward => 'Panah hijau membuatku maju satu langkah.';

  @override
  String get tourBlockTurnLeft =>
      'Panah biru membuatku belok ke kiri, tanpa berpindah.';

  @override
  String get tourBlockTurnRight =>
      'Panah oranye membuatku belok ke kanan, tanpa berpindah.';

  @override
  String get tourBlockRepeat =>
      'Blok ulangi menjalankan blok di dalamnya berulang kali. Ketuk minus atau plus untuk memilih berapa kali.';

  @override
  String get tourBlockSetSteps =>
      'Kotak Langkah menyimpan jumlah langkah. Ketuk minus atau plus untuk mengubahnya.';

  @override
  String get tourBlockMoveSteps =>
      'Panah ini membuatku maju sebanyak angka di Kotak Langkah.';

  @override
  String get tourBlockIfPathClear =>
      'Blok mata melihat ke depan. Blok di dalamnya hanya berjalan kalau jalannya kosong.';

  @override
  String get tourBlockIfElse =>
      'Blok mata ini punya dua baris: baris atas berjalan kalau jalannya kosong, baris bawah kalau tidak.';

  @override
  String get tourBlockUntilGoal =>
      'Ulangi sampai bendera menjalankan blok di dalamnya terus-menerus, sampai aku tiba di bendera.';

  @override
  String get tourBlockStar =>
      'Blok bintang menjalankan blok di baris bintangmu: blok ajaib buatanmu sendiri.';

  @override
  String get tourNext => 'Lanjut';

  @override
  String get tourDone => 'Paham!';

  @override
  String get tourHelp => 'Bagaimana caranya?';

  @override
  String get breakTitle => 'Waktunya istirahat!';

  @override
  String get breakBody =>
      'Kamu sudah bermain dengan hebat. Istirahatkan matamu, coba peregangan, lalu main lagi nanti.';

  @override
  String get breakHome => 'Kembali ke pemain';

  @override
  String get breakContinue => 'Orang dewasa bisa melanjutkan';

  @override
  String get breakVoice =>
      'Waktunya istirahat! Kamu sudah bermain dengan hebat. Istirahatkan matamu, coba peregangan, lalu main lagi nanti.';

  @override
  String get breakReminder => 'Pengingat istirahat';

  @override
  String get breakReminderHint =>
      'Setelah bermain teka-teki selama ini, anak diajak istirahat. Hanya orang dewasa yang bisa melanjutkan.';

  @override
  String get breakOff => 'Mati';

  @override
  String breakMinutes(int minutes) {
    return '$minutes mnt';
  }

  @override
  String nextIslandSoon(int count, String island) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Cukup $count teka-teki lagi bisa membawamu ke $island!',
      one: 'Teka-teki berikutnya bisa membawamu ke $island!',
    );
    return '$_temp0';
  }

  @override
  String get conceptWarmUp => 'Pemanasan';

  @override
  String get warmUpCounting => 'Berhitung';

  @override
  String get warmUpColors => 'Warna';

  @override
  String get warmUpShapes => 'Bentuk';

  @override
  String get warmUpPatterns => 'Pola';

  @override
  String get warmUpSides => 'Kiri dan kanan';

  @override
  String get warmUpSteps => 'Langkah';

  @override
  String get warmUpReading => 'Membaca';

  @override
  String get warmUpPick => 'Pilih permainan!';

  @override
  String get warmUpDone => 'Hebat sekali mainnya! Main lagi?';

  @override
  String get playAgain => 'Main lagi';

  @override
  String get promptColorRed => 'Ketuk yang merah!';

  @override
  String get promptColorBlue => 'Ketuk yang biru!';

  @override
  String get promptColorGreen => 'Ketuk yang hijau!';

  @override
  String get promptColorYellow => 'Ketuk yang kuning!';

  @override
  String get promptShapeCircle => 'Ketuk lingkaran!';

  @override
  String get promptShapeSquare => 'Ketuk persegi!';

  @override
  String get promptShapeTriangle => 'Ketuk segitiga!';

  @override
  String get promptShapeHeart => 'Ketuk hati!';

  @override
  String playLevel(int number) {
    return 'Main level $number';
  }

  @override
  String get stickerBook => 'Buku stiker';

  @override
  String get stickerBookHello => 'Lihat semua stikermu!';

  @override
  String get stickersIslands => 'Planet';

  @override
  String get stickerNotYet => 'Belum didapat';

  @override
  String get stickerGold => 'Semua bintang terkumpul!';

  @override
  String get blockIfElse => 'Jika kosong, kalau tidak';

  @override
  String get otherwiseRowClear => 'Kalau jalannya kosong';

  @override
  String get otherwiseRowBlocked => 'Kalau tidak';

  @override
  String get conceptOtherwise => 'Kalau tidak';

  @override
  String get playGoalOtherwise =>
      'Pakai blok mata dengan dua baris: kalau jalannya kosong, melangkah. Kalau tidak, belok!';

  @override
  String get tutorialOtherwise =>
      'Mata melihat ke depan. Kalau jalannya kosong, melangkah. Kalau tidak, belok. Lalu semuanya diulang sampai bendera!';

  @override
  String starsEarned(int count) {
    return '$count dari 3 bintang';
  }

  @override
  String get progressFileTitle => 'Pindah ke perangkat lain';

  @override
  String progressFileHint(String name) {
    return 'Simpan progres $name ke file, lalu muat di Coba Lagi pada perangkat lain. Memuat hanya menambah yang sudah ada; tidak ada yang hilang.';
  }

  @override
  String get saveProgress => 'Simpan progres';

  @override
  String get loadProgress => 'Muat progres';

  @override
  String loadProgressConfirm(String fileName, String name) {
    return 'Tambahkan progres dari file $fileName ke $name? Bintang dan pelajaran yang selesai dari keduanya tetap disimpan.';
  }

  @override
  String get load => 'Muat';

  @override
  String get progressSaved => 'Progres disimpan';

  @override
  String get progressLoaded => 'Progres dimuat';

  @override
  String get progressFileNotProgress => 'File ini bukan progres Coba Lagi.';

  @override
  String get progressFileTooNew =>
      'File ini dari Coba Lagi yang lebih baru. Perbarui aplikasinya dulu.';

  @override
  String get loadPlayer => 'Muat pemain dari file';

  @override
  String get conceptExamples => 'Ajar Koba';

  @override
  String get playGoalExamples =>
      'Mata melihat benda di depan. Kalau kelihatan aman, melangkah. Kalau tidak, belok!';

  @override
  String get tutorialExamples =>
      'Kamu sudah menunjukkan gambar yang aman. Mata melihat ke depan. Kalau kelihatan aman, aku melangkah. Kalau tidak, aku belok, sampai bendera!';

  @override
  String get storyArrivalExamples =>
      'Benda-benda baru ada di jalan planet ini.';

  @override
  String get storyArrivalExamplesKoba =>
      'Ada yang aman dilewati, ada yang tidak. Ajar aku dengan gambar, nanti aku belajar!';

  @override
  String get storyThanksExamples =>
      'Penuh lagi! Terima kasih sudah mengajariku belajar dari contoh, Komandan!';

  @override
  String get sortSafe => 'Yang aman taruh di sini.';

  @override
  String get sortNotSafe => 'Yang ini tidak aman.';

  @override
  String get sortKobaTries => 'Aku coba yang baru.';

  @override
  String get sortKobaWrong =>
      'Aku menebak dari gambarnya. Gambarnya terlalu mirip.';

  @override
  String get sortMore => 'Gambar lagi';

  @override
  String get sortLetsGo => 'Ayo main!';

  @override
  String get tourSortPicture => 'Gambar baru. Taruh di kelompok yang pas.';

  @override
  String get tourSortSafe => 'Gambar yang aman masuk kelompok ini.';

  @override
  String get tourSortNot => 'Gambar yang tidak aman masuk kelompok ini.';

  @override
  String playerLoaded(String name) {
    return '$name sudah bergabung';
  }
}
