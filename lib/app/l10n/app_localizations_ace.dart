// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Achinese (`ace`).
class AppLocalizationsAce extends AppLocalizations {
  AppLocalizationsAce([String locale = 'ace']) : super(locale);

  @override
  String get appTitle => 'Coba Lagi';

  @override
  String get whoIsPlaying => 'Soe nyang meu\'en?';

  @override
  String get editPlayer => 'Gantoe ureueng meu\'en';

  @override
  String get addPlayer => 'Ureueng meu\'en baro';

  @override
  String get nickname => 'Nan julok';

  @override
  String get chooseAvatar => 'Pileh gamba';

  @override
  String get save => 'Keubah';

  @override
  String get cancel => 'Batal';

  @override
  String get delete => 'Sampoh';

  @override
  String get ok => 'Nyo';

  @override
  String greeting(String name) {
    return 'Hai, $name!';
  }

  @override
  String get play => 'Meu\'en';

  @override
  String get askAGrownUp => 'Lakee tulong bak ureueng tuha';

  @override
  String parentGateQuestion(int a, int b) {
    return 'Padum $a × $b?';
  }

  @override
  String get parentGateWrong => 'Goh lom beutoi. Cuba lom.';

  @override
  String get parentArea => 'Teumpat ureueng tuha';

  @override
  String get language => 'Bahsa';

  @override
  String get languageSystem => 'Ikot alat';

  @override
  String get plan => 'Versi';

  @override
  String get planFree => 'Biasa: 1 ureueng meu\'en';

  @override
  String planFull(int count) {
    return 'Sponsor: trok $count ureueng meu\'en';
  }

  @override
  String appVersion(String version, String build) {
    return 'Versi aplikasi $version ($build)';
  }

  @override
  String progressTitle(String name) {
    return 'Kamajuan $name';
  }

  @override
  String get changeStartingIsland => 'Gantoe planet phon';

  @override
  String get progressThisWeek => '7 uroe keu likot';

  @override
  String get progressAllTime => 'Nibak phon';

  @override
  String progressPuzzles(int count) {
    return '$count teka-teki ka lheueh';
  }

  @override
  String progressMinutes(int count) {
    return '$count meunet meu\'en';
  }

  @override
  String progressLastPlayed(String date) {
    return 'Akhe meu\'en: $date';
  }

  @override
  String get progressNotPlayed => 'Goh lom lheueh teka-teki';

  @override
  String get progressIslands => 'Planet';

  @override
  String get statusNotStarted => 'Goh lom phon';

  @override
  String get statusPractising => 'Teungoh meulateh';

  @override
  String get statusMastered => 'Ka meuphom';

  @override
  String progressLevels(int solved, int total) {
    return '$solved nibak $total level ka lheueh';
  }

  @override
  String get progressSponsorOnly =>
      'Sponsor jeuet kalon laporan kamajuan nyang lengkap: teka-teki nyang ka lheueh, watee meu\'en, ngon kamajuan bak tiep-tiep planet.';

  @override
  String get music => 'Musik';

  @override
  String get soundEffects => 'Bunyi';

  @override
  String get hintArrowsFollowRoad => 'Panah tunyok ikot jalan';

  @override
  String get hintArrowsFollowRoadHint =>
      'Mate: panah jih u ateuh, lagee bak blok.';

  @override
  String get soundEffectsHint => 'Su tunyok teutap jeuet deungo.';

  @override
  String get supportCobaLagi => 'Bantu Coba Lagi';

  @override
  String get debugPlanOverride => 'Debug: pake versi lengkap';

  @override
  String get players => 'Ureueng meu\'en';

  @override
  String deletePlayerConfirm(String name) {
    return 'Sampoh $name ngon mandum kamajuan jih?';
  }

  @override
  String get playerLimitReached =>
      'Versi nyoe keu sidroe ureueng meu\'en mantong. Lakee tulong bak ureueng tuha.';

  @override
  String get run => 'Jak!';

  @override
  String get step => 'Saboh langkah';

  @override
  String get reset => 'Phon lom';

  @override
  String get undo => 'Woe keu';

  @override
  String get redo => 'Ulang keu';

  @override
  String get clearBlocks => 'Sampoh mandum blok';

  @override
  String get removeBlock => 'Sampoh blok nyoe';

  @override
  String get blockForward => 'U keue';

  @override
  String get blockTurnLeft => 'Belok u wie';

  @override
  String get blockTurnRight => 'Belok u uneun';

  @override
  String get blockRepeat => 'Ulang';

  @override
  String get blockStar => 'Blok peugot lon';

  @override
  String get toMap => 'U peta';

  @override
  String get tryAgain => 'Cuba lom!';

  @override
  String get feedbackBumped => 'Ups, na nyang theun.';

  @override
  String get feedbackStoppedShort => 'Ka toe! Jak laju trok u bandera.';

  @override
  String get feedbackOtherBoard =>
      'Peta nyan ka jeuet! Peta nyoe laen, jadi kalon u keue sigohlom tiep langkah.';

  @override
  String get feedbackMissedStars => 'Peusapat mandum bintang dilee.';

  @override
  String get feedbackTooManySteps =>
      'Langkah jih le that! Cuba nyang leubeh bacut.';

  @override
  String get home => 'Rumoh';

  @override
  String get conceptDirections => 'Arah';

  @override
  String get conceptSequencing => 'Langkah sa-sa';

  @override
  String get conceptLoops => 'Ulang-ulang';

  @override
  String get conceptFunctions => 'Blok Ajaib';

  @override
  String get decisionAdvance => 'Planet baro ka teuhah!';

  @override
  String get decisionPractice => 'Jak tacuba nyang laen!';

  @override
  String get bonusAdventure => 'Petualangan bonus!';

  @override
  String get decisionReview => 'Jak tamita harta karun bak planet nyang ilee.';

  @override
  String get decisionReturn => 'Woe u petualangan kah!';

  @override
  String get decisionMapComplete => 'Kah ka jak u mandum planet!';

  @override
  String get hint => 'Tunyok jalan jih';

  @override
  String get hintNextPattern => 'Tunyok blok nyang meu-ulang';

  @override
  String get hintNextRing => 'Tunyok blok nyang peureulee gantoe';

  @override
  String get repeatMore => 'Tamah sigo';

  @override
  String get repeatFewer => 'Kureueng sigo';

  @override
  String get dropBlocksHere => 'Boh blok keunoe';

  @override
  String get pretestWelcome => 'Hai, lon Koba! Jak tameu\'en pemanasan dilee!';

  @override
  String get pretestStart => 'Phon';

  @override
  String get listenAgain => 'Deungo lom';

  @override
  String get promptReading => 'Gamba toh nyang pah ngon tuleh nyoe?';

  @override
  String get promptCounting => 'Padum boh?';

  @override
  String get promptSideLeft => 'Pencet nyang di wie.';

  @override
  String get promptSideRight => 'Pencet nyang di uneun.';

  @override
  String get promptTurnLeft => 'Panah belok u wie. Jinoe jih tunyok u pat?';

  @override
  String get promptTurnRight => 'Panah belok u uneun. Jinoe jih tunyok u pat?';

  @override
  String get promptPattern => 'Peue nyang treuk?';

  @override
  String get promptSequencing => 'Langkah toh nyang trok u bandera?';

  @override
  String get pretestDone => 'Ka lheueh! Petualangan kah phon jinoe.';

  @override
  String get startAdventure => 'Jak!';

  @override
  String get wordSun => 'mata uroe';

  @override
  String get wordStar => 'bintang';

  @override
  String get wordHouse => 'rumoh';

  @override
  String get wordCar => 'moto';

  @override
  String get wordTree => 'bak kayee';

  @override
  String get wordBall => 'bola';

  @override
  String get wordFlower => 'bungong';

  @override
  String get wordBoat => 'peuraho';

  @override
  String get wordBird => 'cicem';

  @override
  String get wordCake => 'kue';

  @override
  String get colorRed => 'mirah';

  @override
  String get colorBlue => 'biru';

  @override
  String get colorGreen => 'ijo';

  @override
  String get colorYellow => 'kuneng';

  @override
  String wordsWithColor(String color, String object) {
    return '$object $color';
  }

  @override
  String get startingIsland => 'Planet phon';

  @override
  String get retakePretest => 'Meu\'en pemanasan lom';

  @override
  String placementNowAt(String island) {
    return 'Jinoe di: $island';
  }

  @override
  String get placementNotYet => 'Goh lom meu\'en pemanasan';

  @override
  String get setByParent => 'ato le ureueng tuha';

  @override
  String get cheerCelebrate1 => 'Hebat!';

  @override
  String get cheerCelebrate2 => 'Get that!';

  @override
  String get cheerCelebrate3 => 'Kah ka jeuet!';

  @override
  String get cheerCelebrate4 => 'Super!';

  @override
  String get cheerCelebrate5 => 'Wah, get that!';

  @override
  String get cheerCelebrate6 => 'Get lumpah!';

  @override
  String get cheerEncourage1 => 'Akal nyang get!';

  @override
  String get cheerEncourage2 => 'Buet nyang get!';

  @override
  String get cheerEncourage3 => 'Jak laju!';

  @override
  String get cheerEncourage4 => 'Teurimong gaseh ka kacuba!';

  @override
  String get cheerEncourage5 => 'Kah hebat!';

  @override
  String get donateExplainer =>
      'Coba Lagi gratis. Donasi padum mantong jeuet peuhah fitur sponsor keu keluarga droeneuh, ngon bantu kamoe peugot leubeh le petualangan.';

  @override
  String get donateUnavailable => 'Donasi hana bak alat nyoe.';

  @override
  String get restoreDonation => 'Peuwoe donasi nyang ilee';

  @override
  String get tipExplainer =>
      'Coba Lagi gratis. Tip padum mantong jeuet peuhah fitur sponsor keu keluarga droeneuh, ngon bantu kamoe peugot leubeh le petualangan.';

  @override
  String get tipsUnavailable => 'Tip hana bak alat nyoe.';

  @override
  String get restorePurchases => 'Peuwoe nyang ka teubloe';

  @override
  String get haveUnlockCode => 'Na kode?';

  @override
  String get buyUnlockCode => 'Bloe kode';

  @override
  String get buyUnlockCodeExplainer =>
      'Bloe kode bak web kamoe. Kode jikirim lewat email; lheueh nyan tamong lewat \"Na kode?\".';

  @override
  String get unlockCode => 'Kode';

  @override
  String get useUnlockCode => 'Pake kode';

  @override
  String get unlockCodeRejected =>
      'Kode nyan hana jeuet. Neupareksa lom, lheueh nyan neucuba sigo treuk.';

  @override
  String get unlockCodeGithubOnly =>
      'Kode nyoe keu aplikasi nibak GitHub. Bak aplikasi nyoe, bantu lewat toko aplikasi.';

  @override
  String get thanksForSupport => 'Teurimong gaseh ka neudukung Coba Lagi!';

  @override
  String get playGoal => 'Bantu lon trok u bandera!';

  @override
  String get playGoalStars => 'Peusapat mandum bintang, lheueh nyan u bandera!';

  @override
  String get playGoalLoops => 'Pake blok ulang keu trok u bandera!';

  @override
  String get playGoalFunctions =>
      'Pasoe blok bintang, lheueh nyan pake le go keu trok u bandera!';

  @override
  String get playHowTo => 'Tarek blok u kotak puteh, lheueh nyan pencet Jak!';

  @override
  String get backToIsland => 'Woe u planet';

  @override
  String get continueAdventure => 'Terus petualangan';

  @override
  String levelNumber(int number) {
    return 'Level $number';
  }

  @override
  String get levelLocked => 'Goh lom teuhah';

  @override
  String get answerWas => 'Jaweueb jih nyoe!';

  @override
  String get conceptConditions => 'Kalon u keue';

  @override
  String get blockUntilGoal => 'Ulang trok u bandera';

  @override
  String get blockIfPathClear => 'Meunyo soh';

  @override
  String get playGoalConditions =>
      'Kalon u keue! Boh blok u keue lam blok mata. Jih cuma jak u keue meunyo jalan di keue soh. Blok kah beu jeuet bak tiep-tiep peta!';

  @override
  String get checkForUpdates => 'Kalon versi baro';

  @override
  String get updateUpToDate => 'Coba Lagi ka versi paleng baro.';

  @override
  String get updateCheckFailed =>
      'Goh lom jeuet takalon versi baro. Peupaseti alat ka meusambong internet dan Coba Lagi dipasang dari Google Play.';

  @override
  String get updateAvailableParent => 'Versi baro Coba Lagi ka na.';

  @override
  String get updateLater => 'Eunteuk';

  @override
  String get updateNow => 'Peubaro';

  @override
  String get updateAvailableTitle => 'Na versi baro';

  @override
  String get updateAvailableBody =>
      'Versi baro Coba Lagi ka na. Lakee tulong bak ureueng tuha keu peubaro aplikasi.';

  @override
  String get updateWithParent => 'Lakee tulong keu peubaro';

  @override
  String get updateContinue => 'Terus meu\'en';

  @override
  String get updateOpenFailed =>
      'Peubaro goh lom jeuet peuhah. Cuba lom atawa terus meu\'en.';

  @override
  String get codeTab => 'Tab Kode';

  @override
  String get codeTabHint =>
      'Aneuk jeuet ketik kode, kon blok gamba mantong. Pemanasan jipeuudep nyan keu aneuk nyang ka jeuet beuet.';

  @override
  String get editorBlocks => 'Blok';

  @override
  String get editorCode => 'Kode';

  @override
  String get codeDrafts =>
      'Tiep editor jikeubah draf droe. Draf kode phon teuka nibak blok kah.';

  @override
  String get codeHelp => 'Cara kode';

  @override
  String get codeSource => 'Kode kah';

  @override
  String get codeGuide =>
      'Pencet peurintah keu tamah, atawa ketik keudroe. Nan peurintah teutap saban bak bahsa pat mantong. Tamah (); bak akhe aksi, ngon boh isi ulang ngon pareksa lam kurung kurawal buka ngon tutop. Ulang nyan 1–9 go. Peugot Blok Ajaib ngon define star, lheueh nyan peujalan ngon star();. // phon komentar. Tiep peurintah jingeutong sa blok, meunan cit nyang lam kurung kurawal. Keubah angka ngon steps = 3; ngon pake move(steps); keu jak u keue saban le nyan. Angka teutap saban trok kah keubah nyang baro. Keubah dilee sigohlom pake. until_flag jiulang isi kurong kurawal jih trok robot trok u bandera, hana peureulee bileung.';

  @override
  String get codeSyntax =>
      'Pareksa nan peurintah, kurung, kurung kurawal, ngon titik koma.';

  @override
  String get codeNumber => 'Pileh angka nibak 1 trok 9.';

  @override
  String get codeDuplicateStar => 'Pake saboh bagian define star mantong.';

  @override
  String get codeNestedStar => 'Boh define star di luwa ulang ngon pareksa.';

  @override
  String get codeTooLarge =>
      'Cuba program nyang leubeh paneuk, ngon bacut bagian meususon.';

  @override
  String get codeDisallowed => 'Pake peurintah nyang na keu teka-teki nyoe.';

  @override
  String get codeLimit =>
      'Cuba kureueng peurintah supaya pah ngon bateue blok.';

  @override
  String get codeEmptyBody => 'Tamah peurintah lam kurung kurawal.';

  @override
  String get codeEmptyStar =>
      'Tamah peurintah u define star sigohlom pake star();.';

  @override
  String get codeRecursiveStar =>
      'Pake langkah, belok, ulang, atawa pareksa lam define star.';

  @override
  String get codeReady => 'Ka siap keu jalan';

  @override
  String get codeStart => 'Tamah peurintah keu phon.';

  @override
  String codeLine(int line, String message) {
    return 'Baris $line: $message';
  }

  @override
  String codeRunningLine(int line) {
    return 'Teungoh jalan baris $line';
  }

  @override
  String get codeDefineStar => 'Peugot blok lon';

  @override
  String get conceptUntil => 'Trok u bandera';

  @override
  String get playGoalUntil =>
      'Pake blok ulang trok u bandera: blok nyan jak laju keudroe, jadi kah hana peureulee bileung!';

  @override
  String get conceptDebugging => 'Peugot!';

  @override
  String get playGoalDebugging =>
      'Ups, blok nyoe goh lom pah! Pencet Jak, kalon peue nyang teujadi, lheueh nyan peugot.';

  @override
  String get conceptVariables => 'Kotak Langkah';

  @override
  String get blockSetSteps => 'Keubah langkah';

  @override
  String get blockMoveSteps => 'Pake langkah';

  @override
  String get stepsFewer => 'Keubah angka nyang leubeh ubit';

  @override
  String get stepsMore => 'Keubah angka nyang leubeh rayek';

  @override
  String get playGoalVariables =>
      'Keubah angka lam Kotak Langkah kah, lheueh nyan pake keu jak u keue saban le nyan! Angka jih jeuet pake lom atawa gantoe. Trok u bandera ngon peusapat mandum bintang.';

  @override
  String stepBoxValue(String value) {
    return 'Kotak Langkah: $value';
  }

  @override
  String get codeUnsetSteps =>
      'Keubah angka ngon steps = 2; sigohlom pake move(steps);.';

  @override
  String get variableHint =>
      'Keubah angka dilee, lheueh nyan pake kotak keu jak u keue. Angka teutap saban trok kah gantoe.';

  @override
  String get tutorialTitle => 'Kalon lon!';

  @override
  String get tutorialWatchAgain => 'Kalon lom';

  @override
  String get tutorialLetsPlay => 'Jak tameu\'en!';

  @override
  String get tutorialSkip => 'Liwat';

  @override
  String get storyTitle => 'Kapai bintang Koba';

  @override
  String get storyShelfIntro => 'Phon cerita';

  @override
  String get storyShelfNewPlanet => 'Planet baro';

  @override
  String get storyShelfEnding => 'Tangki jih ka peunoh!';

  @override
  String get storyShelfFullAgain => 'Tangki jih peunoh lom';

  @override
  String get storyIntroFly =>
      'Nyoe kapai bintang Koba. Kapai nyoe theureubang ngon bintang!';

  @override
  String get storyIntroWind =>
      'Wuusss! Angen angkasa jipup bintang nibak tangki jih, u mandum planet.';

  @override
  String get storyIntroLand => 'Bintang jih ka habeh, jadi kapai jih beutron.';

  @override
  String get storyIntroBump => 'Ups, na batee! Hana peue. Lon cuba lom!';

  @override
  String get storyIntroHelp =>
      'Jak tamita bintang jih sajan-sajan. Tem kah bantu lon, Komandan?';

  @override
  String get storyFly =>
      'Bintang lam tangki lon ka leubeh! Jak u planet nyang treuk!';

  @override
  String get storyArrivalDirections =>
      'Kapai jih tron bak planet nyang peunoh papan tunyok. Arah jih u pat-pat mantong!';

  @override
  String get storyArrivalDirectionsKoba =>
      'Lon beujak u pat? Tunyok ngon panah: u keue, u wie, atawa u uneun!';

  @override
  String get storyArrivalSequencing =>
      'Di sinoe, bintang jih na sapanjang jalan nyang meubelok-belok.';

  @override
  String get storyArrivalSequencingKoba =>
      'Lon peureulee mandum langkah jih meu-urot, sa-sa!';

  @override
  String get storyArrivalLoops =>
      'Bak planet nyoe, jalan jih u keue, belok, u keue, belok, meu-ulang-ulang.';

  @override
  String get storyArrivalLoopsKoba =>
      'Le that langkah jih! Na jalan pintas, hana?';

  @override
  String get storyArrivalFunctions =>
      'Koba jiteumee blok ajaib nyang meukilat bak tanoh.';

  @override
  String get storyArrivalFunctionsKoba =>
      'Blok nyoe jeuet ingat gerakan lon! Peurunoe sigo, lheueh nyan pake le go.';

  @override
  String get storyArrivalConditions =>
      'Kabut teubai jitop planet nyoe. Koba hana jeuet jikalon jalan jih!';

  @override
  String get storyArrivalConditionsKoba =>
      'Lon peuudep lampu lon, lheueh nyan lon kalon u keue sigohlom lon jak.';

  @override
  String get storyArrivalVariables =>
      'Bak planet nyoe, Koba jiteumee kotak ubit ngon angka.';

  @override
  String get storyArrivalVariablesKoba =>
      'Kotak nyoe ingat angka! Angka jih peugah padum langkah lon jak.';

  @override
  String get storyArrivalDebugging =>
      'Na nyang tinggai blok bak jalan, mandum ka meutuka.';

  @override
  String get storyArrivalDebuggingKoba =>
      'Blok nyoe goh lom pah. Jak tamita nyang peureulee peugot!';

  @override
  String get storyArrivalUntil =>
      'Jeuoh, jeuoh that, na bandera bak ujong jalan nyang panyang.';

  @override
  String get storyArrivalUntilKoba =>
      'Langkah jih le that keu bileung! Lon jak laju mantong trok u bandera.';

  @override
  String get storyArrivalOtherwise =>
      'Jalan jih meucabang dua. Bak saboh jalan na semak!';

  @override
  String get storyArrivalOtherwiseKoba =>
      'Meunyo jalan jih soh, lon jak u keue. Meunyo hana, lon belok!';

  @override
  String get storyEnding =>
      'Bintang akhe ka theureubang woe. Tangki Koba ka peunoh!';

  @override
  String get storyEndingKoba =>
      'Teurimong gaseh, Komandan! Kah ka kabantu lon meuteumee mandum bintang.';

  @override
  String get storyEndingMore =>
      'Jinoe tanyoe jeuet theureubang u pat mantong. Jak tameu\'en laju sajan-sajan!';

  @override
  String get storyFullAgain => 'Bintang-bintang theureubang woe u tangki.';

  @override
  String get storyNewPlanet =>
      'Wuusss! Angen angkasa jipup padum boh bintang nibak tangki, u planet nyang goh lom meuteumee.';

  @override
  String get storyNewPlanetKoba =>
      'Planet baro! Tem kah bantu lon mita bintang lom, Komandan?';

  @override
  String get storyThanksDirections =>
      'Peunoh lom! Teurimong gaseh ka kapeurunoe lon wie ngon uneun, Komandan!';

  @override
  String get storyThanksSequencing =>
      'Peunoh lom! Teurimong gaseh ka kapeurunoe lon langkah meu-urot, Komandan!';

  @override
  String get storyThanksLoops =>
      'Peunoh lom! Teurimong gaseh ka kapeurunoe lon meu-ulang, Komandan!';

  @override
  String get storyThanksFunctions =>
      'Peunoh lom! Teurimong gaseh ka kapeurunoe lon Blok Ajaib, Komandan!';

  @override
  String get storyThanksConditions =>
      'Peunoh lom! Teurimong gaseh ka kapeurunoe lon kalon u keue, Komandan!';

  @override
  String get storyThanksVariables =>
      'Peunoh lom! Teurimong gaseh ka kapeurunoe lon Kotak Langkah, Komandan!';

  @override
  String get storyThanksDebugging =>
      'Peunoh lom! Teurimong gaseh ka kapeurunoe lon peugot blok, Komandan!';

  @override
  String get storyThanksUntil =>
      'Peunoh lom! Teurimong gaseh ka kapeurunoe lon jak trok u bandera, Komandan!';

  @override
  String get storyThanksOtherwise =>
      'Peunoh lom! Teurimong gaseh ka kapeurunoe lon peue nyang lon peugot meunyo hana, Komandan!';

  @override
  String get watchHow => 'Kalon cara jih';

  @override
  String get tutorialDirections =>
      'Pencet blok panah keu peugah bak lon u pat lon beujak: u keue, belok u wie, belok u uneun. Lheueh nyan pencet Jak!';

  @override
  String get tutorialSequencing =>
      'Suson langkah jih meu-urot, sa-sa, trok u bandera.';

  @override
  String get tutorialLoops =>
      'Langkah jih saban laju? Pasoe lam blok ulang, lheueh nyan pileh padum go!';

  @override
  String get tutorialFunctions =>
      'Peugot blok ajaib kah keudroe bak baris bintang. Lheueh nyan pake bintang jih le go!';

  @override
  String get tutorialConditions =>
      'Blok mata jikalon u keue. Meunyo jalan jih soh, lon jak u keue. Meunyo hana, lon preh. Jadi blok nyang saban jeuet bak tiep-tiep peta!';

  @override
  String get tutorialVariables =>
      'Keubah angka lam Kotak Langkah. Lheueh nyan pake langkah keu jak saban le nyan!';

  @override
  String get tutorialDebugging =>
      'Blok nyoe goh lom pah. Pencet Jak ngon kalon beugot. Lheueh nyan pencet blok nyang peureulee peugot, ngon pencet blok nyang beutoi!';

  @override
  String get tutorialUntil =>
      'Ulang trok u bandera jijak laju keudroe, jadi kah hana peureulee bileung!';

  @override
  String get hintPattern =>
      'Blok-blok nyoe teuka lom ngon lom. Cuba pake blok ulang!';

  @override
  String get hintAgain => 'Pencet lampu lom keu kalon blok nyang meu-ulang!';

  @override
  String get hintLookHere =>
      'Kalon blok nyang na lampu. Cuba gantoe blok nyan!';

  @override
  String get hintLookHereMany =>
      'Kalon blok-blok nyang na lampu. Cuba gantoe blok-blok nyan!';

  @override
  String get turnMap => 'Puta peta';

  @override
  String boardNumber(int number) {
    return 'Peta $number';
  }

  @override
  String get tourPalette =>
      'Nyoe blok-blok kah. Pencet saboh, atawa tarek u program kah.';

  @override
  String get tourProgram =>
      'Program kah na di sinoe. Lon peujalan blok jih meu-urot, nibak nyang phon. Pencet blok keu gantoe.';

  @override
  String get tourGo => 'Pencet Jak, ngon lon ikot blok-blok kah!';

  @override
  String get tourStep =>
      'Tombol nyoe peujalan saboh blok tiep go, jadi kah jeuet kalon beugot.';

  @override
  String get tourReset => 'Nyang nyoe ba lon woe u phon.';

  @override
  String get tourHint =>
      'Bingong? Lheueh padum go cuba, lampu jipeuudep. Tiep go pencet, leumah bacut treuk: phon jalan jih, lheueh nyan blok toh nyang peureulee gantoe. Tanda ubit bak lampu peuleumah peue nyang treuk.';

  @override
  String get tourFollow =>
      'Nyoe puta peta seperempat putaran tiep go, jadi kah jeuet kalon nibak sisi lon.';

  @override
  String get tourBoards =>
      'Di sinoe na padum boh peta. Pencet titik keu kalon tiep peta. Blok kah beu ba lon trok u bandera bak tiep-tiep peta!';

  @override
  String get tourListen =>
      'Pencet speaker keu deungo lom peue nyang beupeugot.';

  @override
  String get tourWarmUpListen =>
      'Deungo soalan jih. Pencet speaker keu deungo lom.';

  @override
  String get tourWarmUpAnswer =>
      'Lheueh nyan pencet gamba nyang kah pike beutoi!';

  @override
  String get tourWarmUpSteps => 'Tapak gaki tunyok padum jeuoh kah ka meu\'en.';

  @override
  String get tourBlockForward => 'Panah ijo peujak lon u keue saboh langkah.';

  @override
  String get tourBlockTurnLeft =>
      'Panah biru peubelok lon u wie, hana meupinah.';

  @override
  String get tourBlockTurnRight =>
      'Panah oranye peubelok lon u uneun, hana meupinah.';

  @override
  String get tourBlockRepeat =>
      'Blok ulang peujalan blok lam jih meu-ulang. Pencet kureueng atawa tamah keu pileh padum go.';

  @override
  String get tourBlockSetSteps =>
      'Kotak Langkah jikeubah padum langkah. Pencet kureueng atawa tamah keu gantoe.';

  @override
  String get tourBlockMoveSteps =>
      'Panah nyoe peujak lon u keue saban angka lam Kotak Langkah.';

  @override
  String get tourBlockIfPathClear =>
      'Blok mata kalon u keue. Blok lam jih jak meunyo jalan jih soh mantong.';

  @override
  String get tourBlockIfElse =>
      'Blok mata nyoe na dua baris: baris ateuh jak meunyo jalan jih soh, baris yup meunyo hana.';

  @override
  String get tourBlockUntilGoal =>
      'Ulang trok u bandera peujalan blok lam jih laju-laju, trok lon trok u bandera.';

  @override
  String get tourBlockStar =>
      'Blok bintang peujalan blok bak baris bintang kah: blok ajaib peugot kah keudroe.';

  @override
  String get tourNext => 'Treuk';

  @override
  String get tourDone => 'Ka meuphom!';

  @override
  String get tourHelp => 'Pakri cara jih?';

  @override
  String get breakTitle => 'Watee piyoh!';

  @override
  String get breakBody =>
      'Kah ka meu\'en ngon hebat. Piyoh mata kah, cuba meuregang, lheueh nyan meu\'en lom teuma.';

  @override
  String get breakHome => 'Woe u ureueng meu\'en';

  @override
  String get breakContinue => 'Ureueng tuha jeuet terus';

  @override
  String get breakVoice =>
      'Watee piyoh! Kah ka meu\'en ngon hebat. Piyoh mata kah, cuba meuregang, lheueh nyan meu\'en lom teuma.';

  @override
  String get breakReminder => 'Peuingat piyoh';

  @override
  String get breakReminderHint =>
      'Lheueh meu\'en teka-teki treb nyoe, aneuk teujak piyoh. Ureueng tuha mantong nyang jeuet terus.';

  @override
  String get breakOff => 'Mate';

  @override
  String breakMinutes(int minutes) {
    return '$minutes mnt';
  }

  @override
  String nextIslandSoon(int count, String island) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Cuma $count teka-teki treuk jeuet ba kah u $island!',
      one: 'Teka-teki nyang treuk jeuet ba kah u $island!',
    );
    return '$_temp0';
  }

  @override
  String get conceptWarmUp => 'Pemanasan';

  @override
  String get warmUpCounting => 'Bileung';

  @override
  String get warmUpColors => 'Warna';

  @override
  String get warmUpShapes => 'Bentuk';

  @override
  String get warmUpPatterns => 'Pola';

  @override
  String get warmUpSides => 'Wie ngon uneun';

  @override
  String get warmUpSteps => 'Langkah';

  @override
  String get warmUpReading => 'Beuet';

  @override
  String get warmUpPick => 'Pileh meu\'en!';

  @override
  String get warmUpDone => 'Hebat that meu\'en kah! Meu\'en lom?';

  @override
  String get playAgain => 'Meu\'en lom';

  @override
  String get promptColorRed => 'Pencet nyang mirah!';

  @override
  String get promptColorBlue => 'Pencet nyang biru!';

  @override
  String get promptColorGreen => 'Pencet nyang ijo!';

  @override
  String get promptColorYellow => 'Pencet nyang kuneng!';

  @override
  String get promptShapeCircle => 'Pencet lingkaran!';

  @override
  String get promptShapeSquare => 'Pencet persegi!';

  @override
  String get promptShapeTriangle => 'Pencet segitiga!';

  @override
  String get promptShapeHeart => 'Pencet ate!';

  @override
  String playLevel(int number) {
    return 'Meu\'en level $number';
  }

  @override
  String get stickerBook => 'Buku stiker';

  @override
  String get stickerBookHello => 'Kalon mandum stiker kah!';

  @override
  String get stickersIslands => 'Planet';

  @override
  String get stickerNotYet => 'Goh lom meuteumee';

  @override
  String get stickerGold => 'Mandum bintang ka meuteumee!';

  @override
  String get blockIfElse => 'Meunyo soh, meunyo hana';

  @override
  String get otherwiseRowClear => 'Meunyo jalan jih soh';

  @override
  String get otherwiseRowBlocked => 'Meunyo hana';

  @override
  String get conceptOtherwise => 'Meunyo hana';

  @override
  String get playGoalOtherwise =>
      'Pake blok mata ngon dua baris: meunyo jalan jih soh, saboh langkah. Meunyo hana, belok!';

  @override
  String get tutorialOtherwise =>
      'Mata kalon u keue. Meunyo jalan jih soh, saboh langkah. Meunyo hana, belok. Lheueh nyan mandum meu-ulang trok u bandera!';

  @override
  String starsEarned(int count) {
    return '$count nibak 3 bintang';
  }

  @override
  String get progressFileTitle => 'Pinah u alat laen';

  @override
  String progressFileHint(String name) {
    return 'Keubah kamajuan $name lam file, lheueh nyan peuhah bak Coba Lagi lam alat laen. Peuhah nyan mantong tamah bak nyang ka na; hana nyang gadoh.';
  }

  @override
  String get saveProgress => 'Keubah kamajuan';

  @override
  String get loadProgress => 'Peuhah kamajuan';

  @override
  String loadProgressConfirm(String fileName, String name) {
    return 'Tamah kamajuan nibak file $fileName u $name? Bintang ngon pelajaran nyang ka lheueh nibak dua jih teutap meukeubah.';
  }

  @override
  String get load => 'Peuhah';

  @override
  String get progressSaved => 'Kamajuan ka meukeubah';

  @override
  String get progressLoaded => 'Kamajuan ka meupeuhah';

  @override
  String get progressFileNotProgress => 'File nyoe kon kamajuan Coba Lagi.';

  @override
  String get progressFileTooNew =>
      'File nyoe nibak Coba Lagi nyang leubeh baro. Peubaro aplikasi dilee.';

  @override
  String get loadPlayer => 'Peuhah ureueng meu\'en nibak file';

  @override
  String get conceptExamples => 'Peurunoe Koba';

  @override
  String get playGoalExamples =>
      'Mata kalon barang di keue. Meunyo leumah aman, saboh langkah. Meunyo hana, belok!';

  @override
  String get tutorialExamples =>
      'Kah ka tunyok gamba nyang aman. Mata kalon u keue. Meunyo leumah aman, lon jak. Meunyo hana, lon belok, trok u bandera!';

  @override
  String get storyArrivalExamples => 'Na barang baro bak jalan planet nyoe.';

  @override
  String get storyArrivalExamplesKoba =>
      'Na nyang aman lewat, na nyang hana. Peurunoe lon ngon gamba, lon meurunoe!';

  @override
  String get storyThanksExamples =>
      'Peunoh lom! Teurimong gaseh ka kapeurunoe lon meurunoe nibak conto, Komandan!';

  @override
  String get sortSafe => 'Nyang aman boh keunoe.';

  @override
  String get sortNotSafe => 'Nyang nyoe hana aman.';

  @override
  String get sortKobaTries => 'Lon cuba nyang baro.';

  @override
  String get sortKobaWrong => 'Lon tebak nibak gamba. Gamba jih saban that.';

  @override
  String get sortMore => 'Gamba lom';

  @override
  String get sortLetsGo => 'Jak meu\'en!';

  @override
  String get tourSortPicture => 'Gamba baro. Boh lam kelompok nyang pah.';

  @override
  String get tourSortSafe => 'Gamba nyang aman tamong kelompok nyoe.';

  @override
  String get tourSortNot => 'Gamba nyang hana aman tamong kelompok nyoe.';

  @override
  String playerLoaded(String name) {
    return '$name ka tamong';
  }
}
