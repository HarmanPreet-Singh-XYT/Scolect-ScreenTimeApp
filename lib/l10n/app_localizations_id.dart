// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get appWindowTitle =>
      'Scolect - Lacak Waktu Layar & Penggunaan Aplikasi';

  @override
  String get appName => 'Scolect';

  @override
  String get appTitle => 'Waktu Layar Produktif';

  @override
  String get sidebarTitle => 'Waktu Layar';

  @override
  String get sidebarSubtitle => 'Sumber Terbuka';

  @override
  String get startupDataStoreWarningTitle =>
      'Data penggunaan Anda tidak dapat dimuat';

  @override
  String startupDataStoreWarningBody(String path) {
    return 'Scolect tidak dapat membuka penyimpanan datanya, sehingga waktu layar tidak sedang direkam. Detail telah disimpan ke $path.';
  }

  @override
  String get trayShowWindow => 'Tampilkan Jendela';

  @override
  String get trayStartFocusMode => 'Mulai Mode Fokus';

  @override
  String get trayStopFocusMode => 'Hentikan Mode Fokus';

  @override
  String get trayReports => 'Laporan';

  @override
  String get trayAlertsLimits => 'Peringatan & Batasan';

  @override
  String get trayApplications => 'Aplikasi';

  @override
  String get trayDisableNotifications => 'Nonaktifkan Notifikasi';

  @override
  String get trayEnableNotifications => 'Aktifkan Notifikasi';

  @override
  String get trayVersionPrefix => 'Versi: ';

  @override
  String trayVersion(String version) {
    return 'Versi: $version';
  }

  @override
  String get trayExit => 'Keluar';

  @override
  String get navOverview => 'Ringkasan';

  @override
  String get navApplications => 'Aplikasi';

  @override
  String get navAlertsLimits => 'Peringatan & Batasan';

  @override
  String get navReports => 'Laporan';

  @override
  String get navFocusMode => 'Mode Fokus';

  @override
  String get navBrowser => 'Peramban';

  @override
  String get navSettings => 'Pengaturan';

  @override
  String get navHelp => 'Bantuan';

  @override
  String get navPrivate => 'Pribadi';

  @override
  String get helpTitle => 'Bantuan';

  @override
  String get faqCategoryGeneral => 'Pertanyaan Umum';

  @override
  String get faqCategoryApplications => 'Manajemen Aplikasi';

  @override
  String get faqCategoryReports => 'Analitik Penggunaan & Laporan';

  @override
  String get faqCategoryAlerts => 'Peringatan & Batasan';

  @override
  String get faqCategoryFocusMode => 'Mode Fokus & Timer Pomodoro';

  @override
  String get faqCategorySettings => 'Pengaturan & Kustomisasi';

  @override
  String get faqCategoryBrowser => 'Ekstensi Browser';

  @override
  String get faqCategoryTroubleshooting => 'Pemecahan Masalah';

  @override
  String get faqGeneralQ1 => 'Bagaimana aplikasi ini melacak waktu layar?';

  @override
  String get faqGeneralA1 =>
      'Aplikasi memantau penggunaan perangkat Anda secara real-time, melacak waktu yang dihabiskan pada berbagai aplikasi. Ini memberikan wawasan komprehensif tentang kebiasaan digital Anda, termasuk total waktu layar, waktu produktif, dan penggunaan aplikasi spesifik.';

  @override
  String get faqGeneralQ2 => 'Apa yang membuat aplikasi \'Produktif\'?';

  @override
  String get faqGeneralA2 =>
      'Anda dapat menandai aplikasi sebagai produktif secara manual di bagian \'Aplikasi\'. Aplikasi produktif berkontribusi pada Skor Produktif Anda, yang menghitung persentase waktu layar yang dihabiskan untuk aplikasi terkait pekerjaan atau bermanfaat.';

  @override
  String get faqGeneralQ3 => 'Seberapa akurat pelacakan waktu layar?';

  @override
  String get faqGeneralA3 =>
      'Aplikasi menggunakan pelacakan tingkat sistem untuk memberikan pengukuran yang tepat dari penggunaan perangkat Anda. Ini menangkap waktu foreground untuk setiap aplikasi dengan dampak baterai minimal.';

  @override
  String get faqGeneralQ4 =>
      'Bisakah saya menyesuaikan kategorisasi aplikasi saya?';

  @override
  String get faqGeneralA4 =>
      'Tentu saja! Anda dapat membuat kategori khusus, menetapkan aplikasi ke kategori tertentu, dan dengan mudah memodifikasi penetapan ini di bagian \'Aplikasi\'. Ini membantu menciptakan analitik penggunaan yang lebih bermakna.';

  @override
  String get faqGeneralQ5 =>
      'Wawasan apa yang bisa saya dapatkan dari aplikasi ini?';

  @override
  String get faqGeneralA5 =>
      'Aplikasi menawarkan wawasan komprehensif termasuk Skor Produktif, pola penggunaan berdasarkan waktu, penggunaan aplikasi terperinci, pelacakan sesi fokus, dan analitik visual seperti grafik dan diagram lingkaran untuk membantu Anda memahami dan meningkatkan kebiasaan digital Anda.';

  @override
  String get faqGeneralQ6 =>
      'Bahasa apa saja yang didukung dan bagaimana cara mengubah bahasa?';

  @override
  String get faqGeneralA6 =>
      'Bahasa dapat diubah di Pengaturan pada bagian Umum — semua bahasa yang tersedia tercantum di sana. Terjemahan dibuat oleh AI dari bahasa Inggris, jadi beberapa mungkin kurang sempurna. Jika Anda menemukan kesalahan, Anda dapat melaporkannya lewat tombol Laporkan Bug di Pengaturan, atau membuka issue di GitHub. Kontribusi terjemahan sangat diterima!';

  @override
  String get faqAppsQ1 =>
      'Bagaimana cara menyembunyikan aplikasi tertentu dari pelacakan?';

  @override
  String get faqAppsA1 =>
      'Di bagian \'Aplikasi\', Anda dapat mengaktifkan/menonaktifkan visibilitas aplikasi.';

  @override
  String get faqAppsQ2 => 'Bisakah saya mencari dan memfilter aplikasi saya?';

  @override
  String get faqAppsA2 =>
      'Ya, bagian Aplikasi mencakup fungsi pencarian dan opsi filter. Anda dapat memfilter aplikasi berdasarkan kategori, status produktivitas, status pelacakan, dan visibilitas.';

  @override
  String get faqAppsQ3 => 'Opsi pengeditan apa yang tersedia untuk aplikasi?';

  @override
  String get faqAppsA3 =>
      'Untuk setiap aplikasi, Anda dapat mengedit: penetapan kategori, status produktivitas, pelacakan penggunaan, visibilitas dalam laporan, dan menetapkan batasan waktu harian individual.';

  @override
  String get faqAppsQ4 => 'Bagaimana kategori aplikasi ditentukan?';

  @override
  String get faqAppsA4 =>
      'Kategori awal disarankan oleh sistem, tetapi Anda memiliki kontrol penuh untuk membuat, memodifikasi, dan menetapkan kategori khusus berdasarkan alur kerja dan preferensi Anda.';

  @override
  String get faqAppsQ5 =>
      'Mengapa aplikasi menampilkan waktu yang sangat singkat atau nol?';

  @override
  String get faqAppsA5 =>
      'Pelacakan dimulai sejak aplikasi pertama kali terdeteksi di latar depan. Jika Anda baru saja memasang Scolect, riwayat penggunaan tidak tersedia — hanya waktu mulai sekarang yang dicatat. Waktu yang sangat singkat biasanya berarti Anda hanya sebentar beralih ke aplikasi tersebut lalu pindah lagi.';

  @override
  String get faqReportsQ1 => 'Jenis laporan apa yang tersedia?';

  @override
  String get faqReportsA1 =>
      'Laporan mencakup: Total waktu layar, Waktu produktif, Aplikasi paling sering digunakan, Sesi fokus, Grafik waktu layar harian, Diagram lingkaran pembagian kategori, Penggunaan aplikasi terperinci, Tren penggunaan mingguan, dan Analisis pola penggunaan berdasarkan waktu.';

  @override
  String get faqReportsQ2 => 'Seberapa detail laporan penggunaan aplikasi?';

  @override
  String get faqReportsA2 =>
      'Laporan penggunaan aplikasi terperinci menunjukkan: Nama aplikasi, Kategori, Total waktu yang dihabiskan, Status produktivitas, dan menawarkan bagian \'Tindakan\' dengan wawasan lebih dalam seperti ringkasan penggunaan, batasan harian, tren penggunaan, dan metrik produktivitas.';

  @override
  String get faqReportsQ3 =>
      'Bisakah saya menganalisis tren penggunaan saya dari waktu ke waktu?';

  @override
  String get faqReportsA3 =>
      'Ya! Aplikasi menyediakan perbandingan minggu-ke-minggu, menampilkan grafik penggunaan selama beberapa minggu terakhir, penggunaan harian rata-rata, sesi terpanjang, dan total mingguan untuk membantu Anda melacak kebiasaan digital Anda.';

  @override
  String get faqReportsQ4 => 'Apa itu analisis \'Pola Penggunaan\'?';

  @override
  String get faqReportsA4 =>
      'Pola Penggunaan memecah waktu layar Anda menjadi segmen pagi, siang, sore, dan malam. Ini membantu Anda memahami kapan Anda paling aktif di perangkat dan mengidentifikasi area potensial untuk perbaikan.';

  @override
  String get faqAlertsQ1 => 'Seberapa detail batasan waktu layar?';

  @override
  String get faqAlertsA1 =>
      'Anda dapat menetapkan batasan waktu layar harian keseluruhan dan batasan aplikasi individual. Batasan dapat dikonfigurasi dalam jam dan menit, dengan opsi untuk mengatur ulang atau menyesuaikan sesuai kebutuhan.';

  @override
  String get faqAlertsQ2 => 'Opsi notifikasi apa yang tersedia?';

  @override
  String get faqAlertsA2 =>
      'Aplikasi menawarkan beberapa jenis notifikasi: Peringatan sistem saat Anda melebihi waktu layar, Peringatan sering pada interval yang dapat disesuaikan (1, 5, 15, 30, atau 60 menit), dan tombol untuk mode fokus, waktu layar, dan notifikasi khusus aplikasi.';

  @override
  String get faqAlertsQ3 => 'Bisakah saya menyesuaikan peringatan batasan?';

  @override
  String get faqAlertsA3 =>
      'Ya, Anda dapat menyesuaikan frekuensi peringatan, mengaktifkan/menonaktifkan jenis peringatan tertentu, dan menetapkan batasan berbeda untuk waktu layar keseluruhan dan aplikasi individual.';

  @override
  String get faqAlertsQ4 =>
      'Bisakah saya menetapkan batas berbeda untuk aplikasi yang berbeda?';

  @override
  String get faqAlertsA4 =>
      'Bisa. Di bagian Aplikasi, buka panel edit aplikasi mana pun dan tetapkan batas harian khusus untuk aplikasi itu. Anda juga dapat menetapkan batas langsung dari bagian Peringatan & Batasan. Setiap aplikasi memiliki batas dan siklus reset sendiri yang independen.';

  @override
  String get faqFocusQ1 => 'Jenis Mode Fokus apa yang tersedia?';

  @override
  String get faqFocusA1 =>
      'Mode yang tersedia termasuk Deep Work (sesi fokus lebih lama), Quick Tasks (pekerjaan singkat), dan Mode Membaca. Setiap mode membantu Anda menyusun waktu kerja dan istirahat secara efektif.';

  @override
  String get faqFocusQ2 => 'Seberapa fleksibel Timer Pomodoro?';

  @override
  String get faqFocusA2 =>
      'Timer sangat dapat disesuaikan. Anda dapat menyesuaikan durasi kerja, lama istirahat pendek, dan durasi istirahat panjang. Opsi tambahan termasuk mulai otomatis untuk sesi berikutnya dan pengaturan notifikasi.';

  @override
  String get faqFocusQ3 => 'Apa yang ditampilkan riwayat Mode Fokus?';

  @override
  String get faqFocusA3 =>
      'Riwayat Mode Fokus melacak sesi fokus harian, menampilkan jumlah sesi per hari, grafik tren, durasi sesi rata-rata, total waktu fokus, dan diagram lingkaran distribusi waktu yang memecah sesi kerja, istirahat pendek, dan istirahat panjang.';

  @override
  String get faqFocusQ4 => 'Bisakah saya melacak kemajuan sesi fokus saya?';

  @override
  String get faqFocusA4 =>
      'Aplikasi menampilkan UI timer melingkar dengan tombol putar/jeda, muat ulang, dan pengaturan. Anda dapat dengan mudah melacak dan mengelola sesi fokus Anda dengan kontrol intuitif.';

  @override
  String get faqSettingsQ1 => 'Opsi kustomisasi apa yang tersedia?';

  @override
  String get faqSettingsA1 =>
      'Kustomisasi mencakup pemilihan tema (Sistem, Terang, Gelap), pengaturan bahasa, perilaku startup, kontrol notifikasi komprehensif, dan opsi manajemen data seperti menghapus data atau mengatur ulang pengaturan.';

  @override
  String get faqSettingsQ2 =>
      'Bagaimana cara memberikan umpan balik atau melaporkan masalah?';

  @override
  String get faqSettingsA2 =>
      'Di bagian bawah bagian Pengaturan, Anda akan menemukan tombol untuk Laporkan Bug, Kirim Umpan Balik, atau Hubungi Dukungan. Ini akan mengarahkan Anda ke saluran dukungan yang sesuai.';

  @override
  String get faqSettingsQ3 =>
      'Apa yang terjadi ketika saya menghapus data saya?';

  @override
  String get faqSettingsA3 =>
      'Menghapus data akan mengatur ulang semua statistik penggunaan Anda, riwayat sesi fokus, dan pengaturan khusus. Ini berguna untuk memulai dari awal atau pemecahan masalah.';

  @override
  String get faqSettingsQ4 =>
      'Bagaimana cara melaporkan bug atau mengirim umpan balik?';

  @override
  String get faqSettingsA4 =>
      'Gulir ke bagian bawah halaman Pengaturan — Anda akan menemukan tombol Laporkan Bug, Kirim Umpan Balik, dan Hubungi Dukungan. Tombol-tombol ini membuka tautan terkait di browser Anda. Anda juga dapat membuka issue langsung di repositori GitHub Scolect.';

  @override
  String get faqBrowserQ1 => 'Apa yang dilacak oleh ekstensi browser?';

  @override
  String get faqBrowserA1 =>
      'Ekstensi melacak domain setiap situs web yang Anda kunjungi dan berapa lama Anda berada di sana, termasuk jumlah kunjungan per domain per hari. Semua data disimpan secara lokal di penyimpanan browser Anda — tidak ada yang keluar dari perangkat Anda.';

  @override
  String get faqBrowserQ2 =>
      'Apa saja mode ekstensi (Mandiri, Hanya Pelacak, Hibrida)?';

  @override
  String get faqBrowserA2 =>
      'Mode Mandiri menjalankan ekstensi secara independen dengan dasbor sendiri dan tanpa koneksi ke aplikasi desktop. Mode Hanya Pelacak mengirim data penggunaan browser Anda ke aplikasi desktop Scolect untuk digabungkan dengan pelacakan aplikasi native, tetapi dasbor ekstensi tidak digunakan. Mode Hibrida melakukan keduanya — ekstensi memiliki dasbor sendiri dan juga menyinkronkan data ke aplikasi desktop.';

  @override
  String get faqBrowserQ3 =>
      'Bagaimana ekstensi terhubung ke aplikasi desktop?';

  @override
  String get faqBrowserA3 =>
      'Aplikasi desktop menjalankan server HTTP lokal pada port 46000 (dapat diatur di Pengaturan). Saat ekstensi berada dalam mode Hanya Pelacak atau Hibrida, ekstensi secara berkala mengirim data penjelajahan Anda ke alamat tersebut. Kedua aplikasi harus berjalan di komputer yang sama. Jika aplikasi desktop tidak terbuka, ekstensi tetap melacak secara lokal dan akan menyinkronkan saat koneksi berikutnya terjalin.';

  @override
  String get faqBrowserQ4 => 'Mengapa sebuah situs web diblokir?';

  @override
  String get faqBrowserA4 =>
      'Situs diblokir saat telah mencapai batas waktu hariannya dan pemblokiran diaktifkan untuk batas tersebut. Anda akan melihat halaman pemblokiran dengan hitung mundur hingga tengah malam, saat batas direset. Untuk membuka blokir segera, buka Peringatan & Batasan di aplikasi desktop lalu naikkan atau hapus batas untuk situs itu, atau nonaktifkan pemblokiran.';

  @override
  String get faqBrowserQ5 =>
      'Apakah ekstensi melacak dalam mode penyamaran / pribadi?';

  @override
  String get faqBrowserA5 =>
      'Tidak. Secara default, ekstensi Chrome tidak memiliki akses ke tab penyamaran. Jika Anda secara eksplisit memberi ekstensi akses ke mode penyamaran di pengaturan ekstensi Chrome, ekstensi juga akan melacak tab tersebut — namun ini nonaktif secara default demi menghormati privasi Anda.';

  @override
  String get faqBrowserQ6 =>
      'Di mana saya bisa melihat data penggunaan situs web saya?';

  @override
  String get faqBrowserA6 =>
      'Buka dasbor ekstensi dengan mengklik ikon Scolect di bilah alat browser dan memilih Buka Dasbor, atau dengan membuka halaman indeks ekstensi. Tab Situs Web menampilkan semua domain yang dilacak beserta waktu yang dihabiskan, jumlah kunjungan, dan grafik riwayat 7 hari untuk setiap situs. Anda juga dapat mengekspor data ini ke Excel.';

  @override
  String get faqTroubleQ1 => 'Data tidak muncul, kesalahan hive tidak terbuka';

  @override
  String get faqTroubleA1 =>
      'Masalah ini diketahui, perbaikan sementara adalah menghapus data melalui pengaturan dan jika tidak berhasil maka pergi ke Dokumen dan hapus file berikut jika ada - harman_screentime_app_usage_box.hive dan harman_screentime_app_usage.lock, Anda juga disarankan untuk memperbarui aplikasi ke versi terbaru.';

  @override
  String get faqTroubleQ2 =>
      'Aplikasi terbuka setiap startup, apa yang harus dilakukan?';

  @override
  String get faqTroubleA2 =>
      'Ini adalah masalah yang diketahui yang terjadi pada Windows 10, perbaikan sementara adalah mengaktifkan Luncurkan sebagai Diminimalkan di pengaturan sehingga diluncurkan sebagai Diminimalkan.';

  @override
  String get faqTroubleQ3 =>
      'Ekstensi browser tidak menampilkan data situs web apa pun';

  @override
  String get faqTroubleA3 =>
      'Pastikan Anda telah mengunjungi setidaknya satu situs web sejak memasang ekstensi — tidak ada data historis sebelum pemasangan. Periksa apakah ekstensi memiliki izin yang diperlukan (ekstensi membutuhkan akses ke semua URL untuk melacak waktu). Jika dasbor terbuka tetapi kosong, coba tutup lalu buka kembali tab dasbor. Jika masalah berlanjut, coba hapus lalu pasang ulang ekstensi.';

  @override
  String get faqTroubleQ4 =>
      'Ekstensi dan aplikasi desktop tidak tersinkronisasi';

  @override
  String get faqTroubleA4 =>
      'Pastikan aplikasi desktop sedang berjalan dan mode ekstensi diatur ke Hanya Pelacak atau Hibrida (bukan Mandiri). Periksa nomor port di kedua tempat — Pengaturan aplikasi desktop dan Pengaturan ekstensi harus menampilkan port yang sama (default 46000). Firewall atau antivirus dapat memblokir koneksi lokal; coba nonaktifkan sementara untuk menguji. Ekstensi akan menampilkan indikator koneksi saat sinkronisasi aktif.';

  @override
  String get usageAnalytics => 'Analitik Penggunaan';

  @override
  String get last7Days => '7 Hari Terakhir';

  @override
  String get lastMonth => 'Bulan Lalu';

  @override
  String get last3Months => '3 Bulan Terakhir';

  @override
  String get lifetime => 'Selamanya';

  @override
  String get custom => 'Kustom';

  @override
  String get loadingAnalyticsData => 'Memuat data analitik...';

  @override
  String get tryAgain => 'Coba Lagi';

  @override
  String get failedToInitialize =>
      'Gagal menginisialisasi analitik. Silakan mulai ulang aplikasi.';

  @override
  String unexpectedError(String error) {
    return 'Terjadi kesalahan tak terduga: $error. Silakan coba lagi nanti.';
  }

  @override
  String errorLoadingAnalytics(String error) {
    return 'Kesalahan memuat data analitik: $error. Silakan periksa koneksi Anda dan coba lagi.';
  }

  @override
  String get customDialogTitle => 'Kustom';

  @override
  String get dateRange => 'Rentang Tanggal:';

  @override
  String get specificDate => 'Tanggal Spesifik';

  @override
  String get startDate => 'Tanggal Mulai: ';

  @override
  String get endDate => 'Tanggal Akhir: ';

  @override
  String get date => 'Tanggal';

  @override
  String get cancel => 'Batal';

  @override
  String get apply => 'Terapkan';

  @override
  String get ok => 'OK';

  @override
  String get invalidDateRange => 'Rentang Tanggal Tidak Valid';

  @override
  String get startDateBeforeEndDate =>
      'Tanggal mulai harus sebelum atau sama dengan tanggal akhir.';

  @override
  String get totalScreenTime => 'Total Waktu Layar';

  @override
  String get productiveTime => 'Waktu Produktif';

  @override
  String get mostUsedApp => 'Aplikasi Paling Sering Digunakan';

  @override
  String get focusSessions => 'Sesi Fokus';

  @override
  String positiveComparison(String percent) {
    return '+$percent% vs periode sebelumnya';
  }

  @override
  String negativeComparison(String percent) {
    return '$percent% vs periode sebelumnya';
  }

  @override
  String iconLabel(String title) {
    return 'Ikon $title';
  }

  @override
  String get dailyScreenTime => 'WAKTU LAYAR HARIAN';

  @override
  String get categoryBreakdown => 'RINCIAN KATEGORI';

  @override
  String get noDataAvailable => 'Tidak ada data tersedia';

  @override
  String sectionLabel(String title) {
    return 'Bagian $title';
  }

  @override
  String get detailedApplicationUsage => 'Penggunaan Aplikasi Terperinci';

  @override
  String get searchApplications => 'Cari aplikasi';

  @override
  String get nameHeader => 'Nama';

  @override
  String get categoryHeader => 'Kategori';

  @override
  String get totalTimeHeader => 'Total Waktu';

  @override
  String get productivityHeader => 'Produktivitas';

  @override
  String get actionsHeader => 'Tindakan';

  @override
  String sortByOption(String option) {
    return 'Urutkan berdasarkan: $option';
  }

  @override
  String get sortByName => 'Nama';

  @override
  String get sortByCategory => 'Kategori';

  @override
  String get sortByUsage => 'Penggunaan';

  @override
  String get productive => 'Produktif';

  @override
  String get nonProductive => 'Non-Produktif';

  @override
  String get noApplicationsMatch =>
      'Tidak ada aplikasi yang cocok dengan kriteria pencarian Anda';

  @override
  String get viewDetails => 'Lihat detail';

  @override
  String get usageSummary => 'Ringkasan Penggunaan';

  @override
  String get usageOverPastWeek => 'Penggunaan Selama Seminggu Terakhir';

  @override
  String get usagePatternByTimeOfDay => 'Pola Penggunaan Berdasarkan Waktu';

  @override
  String get patternAnalysis => 'Analisis Pola';

  @override
  String get today => 'Hari Ini';

  @override
  String get dailyLimit => 'Batasan Harian';

  @override
  String get noLimit => 'Tidak ada batasan';

  @override
  String get usageTrend => 'Tren Penggunaan';

  @override
  String get productivity => 'Produktivitas';

  @override
  String get increasing => 'Meningkat';

  @override
  String get decreasing => 'Menurun';

  @override
  String get stable => 'Stabil';

  @override
  String get avgDailyUsage => 'Rata-rata Penggunaan Harian';

  @override
  String get longestSession => 'Sesi terlama';

  @override
  String get weeklyTotal => 'Total Mingguan';

  @override
  String get noHistoricalData => 'Tidak ada data historis tersedia';

  @override
  String get morning => 'Pagi (6-12)';

  @override
  String get afternoon => 'Siang (12-5)';

  @override
  String get evening => 'Sore (5-9)';

  @override
  String get night => 'Malam (9-6)';

  @override
  String get usageInsights => 'Wawasan Penggunaan';

  @override
  String get limitStatus => 'Status Batasan';

  @override
  String get close => 'Tutup';

  @override
  String primaryUsageTime(String appName, String timeOfDay) {
    return 'Anda terutama menggunakan $appName selama $timeOfDay.';
  }

  @override
  String significantIncrease(String percentage) {
    return 'Penggunaan Anda telah meningkat secara signifikan ($percentage%) dibandingkan periode sebelumnya.';
  }

  @override
  String get trendingUpward =>
      'Penggunaan Anda cenderung meningkat dibandingkan periode sebelumnya.';

  @override
  String significantDecrease(String percentage) {
    return 'Penggunaan Anda telah menurun secara signifikan ($percentage%) dibandingkan periode sebelumnya.';
  }

  @override
  String get trendingDownward =>
      'Penggunaan Anda cenderung menurun dibandingkan periode sebelumnya.';

  @override
  String get consistentUsage =>
      'Penggunaan Anda telah konsisten dibandingkan periode sebelumnya.';

  @override
  String get markedAsProductive =>
      'Ini ditandai sebagai aplikasi produktif dalam pengaturan Anda.';

  @override
  String get markedAsNonProductive =>
      'Ini ditandai sebagai aplikasi non-produktif dalam pengaturan Anda.';

  @override
  String mostActiveTime(String time) {
    return 'Waktu paling aktif Anda adalah sekitar $time.';
  }

  @override
  String get noLimitSet =>
      'Tidak ada batasan penggunaan yang ditetapkan untuk aplikasi ini.';

  @override
  String get limitReached =>
      'Anda telah mencapai batasan harian untuk aplikasi ini.';

  @override
  String aboutToReachLimit(String remainingTime) {
    return 'Anda hampir mencapai batasan harian dengan hanya $remainingTime tersisa.';
  }

  @override
  String percentOfLimitUsed(int percent, String remainingTime) {
    return 'Anda telah menggunakan $percent% dari batasan harian dengan $remainingTime tersisa.';
  }

  @override
  String remainingTime(String time) {
    return 'Anda memiliki $time tersisa dari batasan harian Anda.';
  }

  @override
  String get todayChart => 'Hari Ini';

  @override
  String hourPeriodAM(int hour) {
    return '$hour Pagi';
  }

  @override
  String hourPeriodPM(int hour) {
    return '$hour Sore';
  }

  @override
  String durationHoursMinutes(int hours, int minutes) {
    return '${hours}j ${minutes}m';
  }

  @override
  String durationMinutesOnly(int minutes) {
    return '${minutes}m';
  }

  @override
  String get alertsLimitsTitle => 'Peringatan & Batasan';

  @override
  String get notificationsSettings => 'Pengaturan Notifikasi';

  @override
  String get overallScreenTimeLimit => 'Batasan Waktu Layar Keseluruhan';

  @override
  String get applicationLimits => 'Batasan Aplikasi';

  @override
  String get popupAlerts => 'Peringatan Pop-up';

  @override
  String get frequentAlerts => 'Peringatan Sering';

  @override
  String get soundAlerts => 'Peringatan Suara';

  @override
  String get systemAlerts => 'Peringatan Sistem';

  @override
  String get dailyTotalLimit => 'Batasan Total Harian: ';

  @override
  String get hours => 'Jam';

  @override
  String get minutes => 'Menit';

  @override
  String get currentUsage => 'Penggunaan Saat Ini: ';

  @override
  String get tableName => 'Nama';

  @override
  String get tableCategory => 'Kategori';

  @override
  String get tableDailyLimit => 'Batasan Harian';

  @override
  String get tableCurrentUsage => 'Penggunaan Saat Ini';

  @override
  String get tableStatus => 'Status';

  @override
  String get tableActions => 'Tindakan';

  @override
  String get addLimit => 'Tambah Batasan';

  @override
  String get noApplicationsToDisplay => 'Tidak ada aplikasi untuk ditampilkan';

  @override
  String get statusActive => 'Aktif';

  @override
  String get statusOff => 'Mati';

  @override
  String get durationNone => 'Tidak ada';

  @override
  String get addApplicationLimit => 'Tambah Batasan Aplikasi';

  @override
  String get selectApplication => 'Pilih Aplikasi';

  @override
  String get selectApplicationPlaceholder => 'Pilih sebuah aplikasi';

  @override
  String get enableLimit => 'Aktifkan Batasan: ';

  @override
  String editLimitTitle(String appName) {
    return 'Edit Batasan: $appName';
  }

  @override
  String failedToLoadData(String error) {
    return 'Gagal memuat data: $error';
  }

  @override
  String get resetSettingsTitle => 'Atur Ulang Pengaturan?';

  @override
  String get resetSettingsContent =>
      'Jika Anda mengatur ulang pengaturan, Anda tidak akan dapat memulihkannya. Apakah Anda ingin mengatur ulang?';

  @override
  String get resetAll => 'Atur Ulang Semua';

  @override
  String get refresh => 'Segarkan';

  @override
  String get save => 'Simpan';

  @override
  String get add => 'Tambah';

  @override
  String get error => 'Kesalahan';

  @override
  String get retry => 'Coba Lagi';

  @override
  String get applicationsTitle => 'Aplikasi';

  @override
  String get searchApplication => 'Cari Aplikasi';

  @override
  String get tracking => 'Dilacak';

  @override
  String get hiddenVisible => 'Tersembunyi/Terlihat';

  @override
  String get selectCategory => 'Pilih Kategori';

  @override
  String get allCategories => 'Semua';

  @override
  String get tableScreenTime => 'Waktu Layar';

  @override
  String get tableTracking => 'Pelacakan';

  @override
  String get tableHidden => 'Tersembunyi';

  @override
  String get tableEdit => 'Edit';

  @override
  String editAppTitle(String appName) {
    return 'Edit $appName';
  }

  @override
  String get categorySection => 'Kategori';

  @override
  String get customCategory => 'Kustom';

  @override
  String get customCategoryPlaceholder => 'Masukkan nama kategori kustom';

  @override
  String get uncategorized => 'Tidak Dikategorikan';

  @override
  String get isProductive => 'Produktif';

  @override
  String get trackUsage => 'Lacak Penggunaan';

  @override
  String get visibleInReports => 'Terlihat dalam Laporan';

  @override
  String get timeLimitsSection => 'Batasan Waktu';

  @override
  String get enableDailyLimit => 'Aktifkan Batasan Harian';

  @override
  String get setDailyTimeLimit => 'Atur batasan waktu harian:';

  @override
  String get saveChanges => 'Simpan Perubahan';

  @override
  String errorLoadingData(String error) {
    return 'Kesalahan memuat data ringkasan: $error';
  }

  @override
  String get focusModeTitle => 'Mode Fokus';

  @override
  String get historySection => 'Riwayat';

  @override
  String get trendsSection => 'Tren';

  @override
  String get timeDistributionSection => 'Distribusi Waktu';

  @override
  String get sessionHistorySection => 'Riwayat Sesi';

  @override
  String get workSession => 'Sesi Kerja';

  @override
  String get shortBreak => 'Istirahat Pendek';

  @override
  String get longBreak => 'Istirahat Panjang';

  @override
  String get dateHeader => 'Tanggal';

  @override
  String get durationHeader => 'Durasi';

  @override
  String get monday => 'Senin';

  @override
  String get tuesday => 'Selasa';

  @override
  String get wednesday => 'Rabu';

  @override
  String get thursday => 'Kamis';

  @override
  String get friday => 'Jumat';

  @override
  String get saturday => 'Sabtu';

  @override
  String get sunday => 'Minggu';

  @override
  String get focusModeSettingsTitle => 'Pengaturan Mode Fokus';

  @override
  String get modeCustom => 'Kustom';

  @override
  String get modeDeepWork => 'Deep Work (60 menit)';

  @override
  String get modeQuickTasks => 'Tugas Cepat (25 menit)';

  @override
  String get modeReading => 'Membaca (45 menit)';

  @override
  String workDurationLabel(int minutes) {
    return 'Durasi Kerja: $minutes menit';
  }

  @override
  String shortBreakLabel(int minutes) {
    return 'Istirahat Pendek';
  }

  @override
  String longBreakLabel(int minutes) {
    return 'Istirahat Panjang';
  }

  @override
  String get autoStartNextSession => 'Mulai otomatis sesi berikutnya';

  @override
  String get blockDistractions => 'Blokir gangguan selama mode fokus';

  @override
  String get enableNotifications => 'Aktifkan notifikasi';

  @override
  String get saved => 'Tersimpan';

  @override
  String errorLoadingFocusModeData(String error) {
    return 'Kesalahan memuat data mode fokus: $error';
  }

  @override
  String get overviewTitle => 'Ringkasan Hari Ini';

  @override
  String get startFocusMode => 'Mulai Mode Fokus';

  @override
  String get loadingProductivityData => 'Memuat data produktivitas Anda...';

  @override
  String get noActivityDataAvailable => 'Belum ada data aktivitas tersedia';

  @override
  String get startUsingApplications =>
      'Mulai gunakan aplikasi Anda untuk melacak waktu layar dan produktivitas.';

  @override
  String get refreshData => 'Segarkan Data';

  @override
  String get topApplications => 'Aplikasi Teratas';

  @override
  String get noAppUsageDataAvailable =>
      'Belum ada data penggunaan aplikasi tersedia';

  @override
  String get noApplicationDataAvailable => 'Tidak ada data aplikasi tersedia';

  @override
  String get noCategoryDataAvailable => 'Tidak ada data kategori tersedia';

  @override
  String get noApplicationLimitsSet =>
      'Tidak ada batasan aplikasi yang ditetapkan';

  @override
  String get screenLabel => 'Layar';

  @override
  String get timeLabel => 'Waktu';

  @override
  String get productiveLabel => 'Produktif';

  @override
  String get scoreLabel => 'Skor';

  @override
  String get defaultNone => 'Tidak ada';

  @override
  String get defaultTime => '0j 0m';

  @override
  String get defaultCount => '0';

  @override
  String get unknownApp => 'Tidak dikenal';

  @override
  String get settingsTitle => 'Pengaturan';

  @override
  String get generalSection => 'Umum';

  @override
  String get notificationsSection => 'Notifikasi';

  @override
  String get dataSection => 'Data';

  @override
  String get versionSection => 'Versi';

  @override
  String get languageTitle => 'Bahasa';

  @override
  String get languageDescription => 'Bahasa aplikasi';

  @override
  String get startupBehaviourTitle => 'Perilaku Startup';

  @override
  String get startupBehaviourDescription => 'Luncurkan saat startup OS';

  @override
  String get launchMinimizedTitle => 'Luncurkan sebagai Diminimalkan';

  @override
  String get launchMinimizedDescription =>
      'Mulai aplikasi di System Tray (Direkomendasikan untuk Windows 10)';

  @override
  String get browserExtensionTitle => 'Ekstensi Peramban';

  @override
  String get browserExtensionDescription =>
      'Izinkan ekstensi peramban Scolect untuk terhubung dan menyinkronkan data penggunaan situs web';

  @override
  String get crashReportingTitle => 'Pelaporan Kerusakan';

  @override
  String get crashReportingDescription =>
      'Kirim laporan kerusakan anonim untuk membantu meningkatkan Scolect. Tidak termasuk data pribadi atau riwayat penggunaan.';

  @override
  String get notificationsTitle => 'Notifikasi';

  @override
  String get notificationsAllDescription => 'Semua notifikasi aplikasi';

  @override
  String get focusModeNotificationsTitle => 'Mode Fokus';

  @override
  String get focusModeNotificationsDescription =>
      'Semua Notifikasi untuk mode fokus';

  @override
  String get screenTimeNotificationsTitle => 'Waktu Layar';

  @override
  String get screenTimeNotificationsDescription =>
      'Semua Notifikasi untuk pembatasan waktu layar';

  @override
  String get appScreenTimeNotificationsTitle => 'Waktu Layar Aplikasi';

  @override
  String get appScreenTimeNotificationsDescription =>
      'Semua Notifikasi untuk pembatasan waktu layar aplikasi';

  @override
  String get frequentAlertsTitle => 'Interval Peringatan Sering';

  @override
  String get frequentAlertsDescription =>
      'Atur interval untuk notifikasi sering (menit)';

  @override
  String get clearDataTitle => 'Hapus Data';

  @override
  String get clearDataDescription =>
      'Hapus semua riwayat dan data terkait lainnya';

  @override
  String get resetSettingsTitle2 => 'Atur Ulang Pengaturan';

  @override
  String get resetSettingsDescription => 'Atur ulang semua pengaturan';

  @override
  String get versionTitle => 'Versi';

  @override
  String get versionDescription => 'Versi aplikasi saat ini';

  @override
  String get contactButton => 'Kontak';

  @override
  String get reportBugButton => 'Laporkan Bug';

  @override
  String get submitFeedbackButton => 'Kirim Umpan Balik';

  @override
  String get githubButton => 'Github';

  @override
  String get clearDataDialogTitle => 'Hapus Data?';

  @override
  String get clearDataDialogContent =>
      'Ini akan menghapus semua riwayat dan data terkait. Anda tidak akan dapat memulihkannya. Apakah Anda ingin melanjutkan?';

  @override
  String get clearDataButtonLabel => 'Hapus Data';

  @override
  String get resetSettingsDialogTitle => 'Atur Ulang Pengaturan?';

  @override
  String get resetSettingsDialogContent =>
      'Ini akan mengatur ulang semua pengaturan ke nilai default. Apakah Anda ingin melanjutkan?';

  @override
  String get resetButtonLabel => 'Atur Ulang';

  @override
  String get cancelButton => 'Batal';

  @override
  String couldNotLaunchUrl(String url) {
    return 'Tidak dapat membuka $url';
  }

  @override
  String errorMessage(String message) {
    return 'Kesalahan: $message';
  }

  @override
  String get chart_focusTrends => 'Tren Fokus';

  @override
  String get chart_sessionCount => 'Jumlah Sesi';

  @override
  String get chart_avgDuration => 'Rata-rata Durasi';

  @override
  String get chart_totalFocus => 'Total Fokus';

  @override
  String get chart_yAxis_sessions => 'Sesi';

  @override
  String get chart_yAxis_minutes => 'Menit';

  @override
  String get chart_yAxis_value => 'Nilai';

  @override
  String get chart_monthOverMonthChange => 'Perubahan bulan ke bulan: ';

  @override
  String get chart_customRange => 'Rentang Kustom';

  @override
  String get day_monday => 'Senin';

  @override
  String get day_mondayShort => 'Sen';

  @override
  String get day_mondayAbbr => 'Sn';

  @override
  String get day_tuesday => 'Selasa';

  @override
  String get day_tuesdayShort => 'Sel';

  @override
  String get day_tuesdayAbbr => 'Sl';

  @override
  String get day_wednesday => 'Rabu';

  @override
  String get day_wednesdayShort => 'Rab';

  @override
  String get day_wednesdayAbbr => 'Rb';

  @override
  String get day_thursday => 'Kamis';

  @override
  String get day_thursdayShort => 'Kam';

  @override
  String get day_thursdayAbbr => 'Km';

  @override
  String get day_friday => 'Jumat';

  @override
  String get day_fridayShort => 'Jum';

  @override
  String get day_fridayAbbr => 'Jm';

  @override
  String get day_saturday => 'Sabtu';

  @override
  String get day_saturdayShort => 'Sab';

  @override
  String get day_saturdayAbbr => 'Sb';

  @override
  String get day_sunday => 'Minggu';

  @override
  String get day_sundayShort => 'Min';

  @override
  String get day_sundayAbbr => 'Mg';

  @override
  String time_hours(int count) {
    return '${count}j';
  }

  @override
  String time_hoursMinutes(int hours, int minutes) {
    return '${hours}j ${minutes}m';
  }

  @override
  String time_minutesFormat(String count) {
    return '$count menit';
  }

  @override
  String tooltip_dateScreenTime(String date, int hours, int minutes) {
    return '$date: ${hours}j ${minutes}m';
  }

  @override
  String tooltip_hoursFormat(String count) {
    return '$count jam';
  }

  @override
  String get month_january => 'Januari';

  @override
  String get month_januaryShort => 'Jan';

  @override
  String get month_february => 'Februari';

  @override
  String get month_februaryShort => 'Feb';

  @override
  String get month_march => 'Maret';

  @override
  String get month_marchShort => 'Mar';

  @override
  String get month_april => 'April';

  @override
  String get month_aprilShort => 'Apr';

  @override
  String get month_may => 'Mei';

  @override
  String get month_mayShort => 'Mei';

  @override
  String get month_june => 'Juni';

  @override
  String get month_juneShort => 'Jun';

  @override
  String get month_july => 'Juli';

  @override
  String get month_julyShort => 'Jul';

  @override
  String get month_august => 'Agustus';

  @override
  String get month_augustShort => 'Agu';

  @override
  String get month_september => 'September';

  @override
  String get month_septemberShort => 'Sep';

  @override
  String get month_october => 'Oktober';

  @override
  String get month_octoberShort => 'Okt';

  @override
  String get month_november => 'November';

  @override
  String get month_novemberShort => 'Nov';

  @override
  String get month_december => 'Desember';

  @override
  String get month_decemberShort => 'Des';

  @override
  String get categoryAll => 'Semua';

  @override
  String get categoryProductivity => 'Produktivitas';

  @override
  String get categoryDevelopment => 'Pengembangan';

  @override
  String get categorySocialMedia => 'Media Sosial';

  @override
  String get categoryEntertainment => 'Hiburan';

  @override
  String get categoryGaming => 'Permainan';

  @override
  String get categoryCommunication => 'Komunikasi';

  @override
  String get categoryWebBrowsing => 'Penjelajahan Web';

  @override
  String get categoryCreative => 'Kreatif';

  @override
  String get categoryEducation => 'Pendidikan';

  @override
  String get categoryUtility => 'Utilitas';

  @override
  String get categoryUncategorized => 'Tidak Dikategorikan';

  @override
  String get categoryNews => 'Berita';

  @override
  String get categoryShopping => 'Belanja';

  @override
  String get categoryFinance => 'Keuangan';

  @override
  String get categoryHealthFitness => 'Kesehatan & Kebugaran';

  @override
  String get categoryTravel => 'Perjalanan';

  @override
  String get categoryMusic => 'Musik';

  @override
  String get categorySports => 'Olahraga';

  @override
  String get categoryFoodDrink => 'Makanan & Minuman';

  @override
  String get categoryReference => 'Referensi';

  @override
  String get categorySearch => 'Pencarian';

  @override
  String get categorySecurity => 'Keamanan';

  @override
  String get categoryAITools => 'Alat AI';

  @override
  String get categoryBusiness => 'Bisnis';

  @override
  String get categoryAdult => 'Dewasa';

  @override
  String get categoryDating => 'Kencan';

  @override
  String get categoryGambling => 'Perjudian';

  @override
  String get categoryBlogsPublishing => 'Blog & Penerbitan';

  @override
  String get categoryJobsCareers => 'Pekerjaan & Karier';

  @override
  String get categoryGovernment => 'Pemerintah';

  @override
  String get categoryBooksReading => 'Buku & Bacaan';

  @override
  String get categorySystem => 'Sistem';

  @override
  String get categoryLifestyle => 'Gaya Hidup';

  @override
  String get categoryRealEstate => 'Properti';

  @override
  String get categoryPhotography => 'Fotografi';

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
  String get appAppleCalendar => 'Kalender';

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
  String get appCalculator => 'Kalkulator';

  @override
  String get appNotes => 'Catatan';

  @override
  String get appSystemPreferences => 'Preferensi Sistem';

  @override
  String get appTaskManager => 'Task Manager';

  @override
  String get appFileExplorer => 'File Explorer';

  @override
  String get appDropbox => 'Dropbox';

  @override
  String get appGoogleDrive => 'Google Drive';

  @override
  String get loadingApplication => 'Memuat aplikasi...';

  @override
  String get loadingData => 'Memuat data...';

  @override
  String get reportsError => 'Kesalahan';

  @override
  String get reportsRetry => 'Coba Lagi';

  @override
  String get backupRestoreSection => 'Cadangan & Pemulihan';

  @override
  String get backupRestoreTitle => 'Cadangan & Pemulihan';

  @override
  String get exportDataTitle => 'Ekspor Data';

  @override
  String get exportDataDescription => 'Buat cadangan semua data Anda';

  @override
  String get importDataTitle => 'Impor Data';

  @override
  String get importDataDescription => 'Pulihkan dari file cadangan';

  @override
  String get exportButton => 'Ekspor';

  @override
  String get importButton => 'Impor';

  @override
  String get closeButton => 'Tutup';

  @override
  String get noButton => 'Tidak';

  @override
  String get shareButton => 'Bagikan';

  @override
  String get exportStarting => 'Memulai ekspor...';

  @override
  String get exportSuccessful => 'Ekspor Berhasil';

  @override
  String get exportFailed => 'Ekspor Gagal';

  @override
  String get exportComplete => 'Ekspor Selesai';

  @override
  String get shareFailed => 'Gagal membagikan file';

  @override
  String get shareBackupQuestion =>
      'Apakah Anda ingin membagikan file cadangan?';

  @override
  String get importStarting => 'Memulai impor...';

  @override
  String get importSuccessful => 'Impor berhasil!';

  @override
  String get importFailed => 'Impor gagal';

  @override
  String get importOptionsTitle => 'Opsi Impor';

  @override
  String get importOptionsQuestion => 'Bagaimana Anda ingin mengimpor data?';

  @override
  String get replaceModeTitle => 'Ganti';

  @override
  String get replaceModeDescription => 'Ganti semua data yang ada';

  @override
  String get mergeModeTitle => 'Gabung';

  @override
  String get mergeModeDescription => 'Gabungkan dengan data yang ada';

  @override
  String get appendModeTitle => 'Tambah';

  @override
  String get appendModeDescription => 'Hanya tambahkan catatan baru';

  @override
  String get warningTitle => '⚠️ Peringatan';

  @override
  String get replaceWarningMessage =>
      'Ini akan mengganti SEMUA data Anda yang ada. Apakah Anda yakin ingin melanjutkan?';

  @override
  String get replaceAllButton => 'Ganti Semua';

  @override
  String get fileLabel => 'File';

  @override
  String get sizeLabel => 'Ukuran';

  @override
  String get recordsLabel => 'Catatan';

  @override
  String get usageRecordsLabel => 'Catatan penggunaan';

  @override
  String get focusSessionsLabel => 'Sesi fokus';

  @override
  String get appMetadataLabel => 'Metadata aplikasi';

  @override
  String get updatedLabel => 'Diperbarui';

  @override
  String get skippedLabel => 'Dilewati';

  @override
  String get activityTrackingSection => 'Pelacakan Aktivitas';

  @override
  String get idleDetectionTitle => 'Deteksi Tidak Aktif';

  @override
  String get idleDetectionDescription => 'Berhenti melacak saat tidak aktif';

  @override
  String get keepActiveDuringMediaTitle => 'Tetap Aktif Saat Putar Media';

  @override
  String get keepActiveDuringMediaDescription =>
      'Abaikan jeda tidak aktif saat video atau audio sedang diputar (mis. YouTube, Netflix)';

  @override
  String get pauseOnWindowBlurTitle => 'Jeda Saat Jendela Kehilangan Fokus';

  @override
  String get pauseOnWindowBlurDescription =>
      'Jeda pelacakan saat jendela peramban kehilangan fokus';

  @override
  String get ignoreWindowBlurOnMediaTitle =>
      'Abaikan Hilang Fokus Jendela Saat Putar Media';

  @override
  String get ignoreWindowBlurOnMediaDescription =>
      'Tetap aktifkan pelacakan saat berpindah layar selama video atau audio diputar';

  @override
  String get pauseOnTabUnfocusTitle => 'Jeda Saat Pindah / Lepas Fokus Tab';

  @override
  String get pauseOnTabUnfocusDescription =>
      'Jeda pelacakan saat tab tidak aktif atau berada di latar belakang';

  @override
  String get idleTimeoutTitle => 'Batas Waktu Tidak Aktif';

  @override
  String idleTimeoutDescription(String timeout) {
    return 'Waktu sebelum dianggap idle ($timeout)';
  }

  @override
  String get advancedWarning =>
      'Fitur lanjutan dapat meningkatkan penggunaan sumber daya. Aktifkan hanya jika diperlukan.';

  @override
  String get monitorAudioTitle => 'Pantau Audio Sistem';

  @override
  String get monitorAudioDescription =>
      'Deteksi aktivitas dari pemutaran audio';

  @override
  String get audioSensitivityTitle => 'Sensitivitas Audio';

  @override
  String audioSensitivityDescription(String value) {
    return 'Ambang batas deteksi ($value)';
  }

  @override
  String get monitorControllersTitle => 'Pantau Kontroler Game';

  @override
  String get monitorControllersDescription => 'Deteksi kontroler Xbox/XInput';

  @override
  String get monitorHIDTitle => 'Pantau Perangkat HID';

  @override
  String get monitorHIDDescription =>
      'Deteksi roda kemudi, tablet, perangkat khusus';

  @override
  String get setIdleTimeoutTitle => 'Atur Batas Waktu Idle';

  @override
  String get idleTimeoutDialogDescription =>
      'Pilih berapa lama menunggu sebelum menganggap Anda idle:';

  @override
  String get seconds30 => '30 detik';

  @override
  String get minute1 => '1 menit';

  @override
  String get minutes2 => '2 menit';

  @override
  String get minutes5 => '5 menit';

  @override
  String get minutes10 => '10 menit';

  @override
  String get customOption => 'Kustom';

  @override
  String get customDurationTitle => 'Durasi Kustom';

  @override
  String get minutesLabel => 'Menit';

  @override
  String get secondsLabel => 'Detik';

  @override
  String get minAbbreviation => 'mnt';

  @override
  String get secAbbreviation => 'dtk';

  @override
  String totalLabel(String duration) {
    return 'Total: $duration';
  }

  @override
  String minimumError(String value) {
    return 'Minimum adalah $value';
  }

  @override
  String maximumError(String value) {
    return 'Maksimum adalah $value';
  }

  @override
  String rangeInfo(String min, String max) {
    return 'Rentang: $min - $max';
  }

  @override
  String get saveButton => 'Simpan';

  @override
  String timeFormatSeconds(int seconds) {
    return '${seconds}dtk';
  }

  @override
  String get timeFormatMinute => '1 mnt';

  @override
  String timeFormatMinutes(int minutes) {
    return '$minutes mnt';
  }

  @override
  String timeFormatMinutesSeconds(int minutes, int seconds) {
    return '$minutes mnt ${seconds}dtk';
  }

  @override
  String get themeLight => 'Terang';

  @override
  String get themeDark => 'Gelap';

  @override
  String get themeSystem => 'Sistem';

  @override
  String get themeTitle => 'Tema';

  @override
  String get themeDescription => 'Tema warna aplikasi';

  @override
  String get voiceGenderTitle => 'Jenis Kelamin Suara';

  @override
  String get voiceGenderDescription =>
      'Pilih jenis kelamin suara untuk notifikasi timer';

  @override
  String get voiceGenderMale => 'Pria';

  @override
  String get voiceGenderFemale => 'Wanita';

  @override
  String get alertsLimitsSubtitle =>
      'Kelola batas waktu layar dan notifikasi Anda';

  @override
  String get applicationsSubtitle => 'Kelola aplikasi yang dilacak';

  @override
  String applicationCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aplikasi',
    );
    return '$_temp0';
  }

  @override
  String get noApplicationsFound => 'Tidak ada aplikasi ditemukan';

  @override
  String get tryAdjustingFilters => 'Coba sesuaikan filter Anda';

  @override
  String get configureAppSettings => 'Konfigurasi pengaturan aplikasi';

  @override
  String get behaviorSection => 'Perilaku';

  @override
  String helpSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pertanyaan di 7 kategori',
    );
    return '$_temp0';
  }

  @override
  String get searchForHelp => 'Cari bantuan...';

  @override
  String get quickNavGeneral => 'Umum';

  @override
  String get quickNavApps => 'Aplikasi';

  @override
  String get quickNavReports => 'Laporan';

  @override
  String get quickNavFocus => 'Fokus';

  @override
  String get noResultsFound => 'Tidak ada hasil ditemukan';

  @override
  String get tryDifferentKeywords => 'Coba cari dengan kata kunci yang berbeda';

  @override
  String get clearSearch => 'Hapus Pencarian';

  @override
  String get greetingMorning => 'Selamat pagi! Ini ringkasan aktivitas Anda.';

  @override
  String get greetingAfternoon =>
      'Selamat siang! Ini ringkasan aktivitas Anda.';

  @override
  String get greetingEvening => 'Selamat malam! Ini ringkasan aktivitas Anda.';

  @override
  String get screenTimeProgress => 'Waktu\nLayar';

  @override
  String get productiveScoreProgress => 'Skor\nProduktivitas';

  @override
  String get focusModeSubtitle => 'Tetap fokus, jadilah produktif';

  @override
  String get thisWeek => 'Minggu Ini';

  @override
  String get sessions => 'Sesi';

  @override
  String get totalTime => 'Total Waktu';

  @override
  String get avgLength => 'Rata-rata Durasi';

  @override
  String get focusTime => 'Waktu Fokus';

  @override
  String get paused => 'Dijeda';

  @override
  String get shortBreakStatus => 'Istirahat Pendek';

  @override
  String get longBreakStatus => 'Istirahat Panjang';

  @override
  String get readyToFocus => 'Siap untuk Fokus';

  @override
  String get focus => 'Fokus';

  @override
  String get restartSession => 'Mulai Ulang Sesi';

  @override
  String get skipToNext => 'Lompat ke Berikutnya';

  @override
  String get settings => 'Pengaturan';

  @override
  String sessionsCompleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sesi selesai',
    );
    return '$_temp0';
  }

  @override
  String get focusModePreset => 'Preset Mode Fokus';

  @override
  String get focusDuration => 'Durasi Fokus';

  @override
  String minutesFormat(int minutes) {
    return '$minutes mnt';
  }

  @override
  String get shortBreakDuration => 'Istirahat Pendek';

  @override
  String get longBreakDuration => 'Istirahat Panjang';

  @override
  String get enableSounds => 'Aktifkan Suara';

  @override
  String get focus_mode_this_week => 'Minggu Ini';

  @override
  String get focus_mode_best_day => 'Hari Terbaik';

  @override
  String focus_mode_sessions_count(int count) {
    return '$count sesi';
  }

  @override
  String get focus_mode_no_data_yet => 'Belum ada data';

  @override
  String get chart_current => 'Saat Ini';

  @override
  String get chart_previous => 'Sebelumnya';

  @override
  String get permission_error => 'Kesalahan Izin';

  @override
  String get notification_permission_denied => 'Izin Notifikasi Ditolak';

  @override
  String get notification_permission_denied_message =>
      'ScreenTime memerlukan izin notifikasi untuk mengirimkan peringatan dan pengingat.\n\nApakah Anda ingin membuka Pengaturan Sistem untuk mengaktifkan notifikasi?';

  @override
  String get notification_permission_denied_hint =>
      'Buka Pengaturan Sistem untuk mengaktifkan notifikasi ScreenTime.';

  @override
  String get notification_permission_required => 'Izin Notifikasi Diperlukan';

  @override
  String get notification_permission_required_message =>
      'ScreenTime memerlukan izin untuk mengirimkan notifikasi kepada Anda.';

  @override
  String get open_settings => 'Buka Pengaturan';

  @override
  String get allow_notifications => 'Izinkan Notifikasi';

  @override
  String get permission_allowed => 'Diizinkan';

  @override
  String get permission_denied => 'Ditolak';

  @override
  String get permission_not_set => 'Tidak Diatur';

  @override
  String get on => 'Aktif';

  @override
  String get off => 'Nonaktif';

  @override
  String get enable_notification_permission_hint =>
      'Aktifkan izin notifikasi untuk menerima peringatan';

  @override
  String minutes_format(int minutes) {
    return '$minutes menit';
  }

  @override
  String get chart_average => 'Rata-rata';

  @override
  String get chart_peak => 'Puncak';

  @override
  String get chart_lowest => 'Terendah';

  @override
  String get active => 'Aktif';

  @override
  String get disabled => 'Dinonaktifkan';

  @override
  String get advanced_options => 'Opsi Lanjutan';

  @override
  String get sync_ready => 'Sinkronisasi Siap';

  @override
  String get success => 'Sukses';

  @override
  String get destructive_badge => 'Destruktif';

  @override
  String get recommended_badge => 'Direkomendasikan';

  @override
  String get safe_badge => 'Aman';

  @override
  String get overview => 'Ikhtisar';

  @override
  String get patterns => 'Pola';

  @override
  String get apps => 'Aplikasi';

  @override
  String get sortAscending => 'Urutkan Naik';

  @override
  String get sortDescending => 'Urutkan Turun';

  @override
  String applicationsShowing(int count) {
    return '$count aplikasi ditampilkan';
  }

  @override
  String valueLabel(String value) {
    return 'Nilai: $value';
  }

  @override
  String appsCount(int count) {
    return '$count aplikasi';
  }

  @override
  String categoriesCount(int count) {
    return '$count kategori';
  }

  @override
  String get systemNotificationsDisabled =>
      'Notifikasi sistem dinonaktifkan. Aktifkan di Pengaturan Sistem untuk peringatan fokus.';

  @override
  String get openSystemSettings => 'Buka Pengaturan Sistem';

  @override
  String get appNotificationsDisabled =>
      'Notifikasi dinonaktifkan di pengaturan aplikasi. Aktifkan untuk menerima peringatan fokus.';

  @override
  String get goToSettings => 'Buka Pengaturan';

  @override
  String get focusModeNotificationsDisabled =>
      'Notifikasi mode fokus dinonaktifkan. Aktifkan untuk menerima peringatan sesi.';

  @override
  String get notificationsDisabled => 'Notifikasi Dinonaktifkan';

  @override
  String get dontShowAgain => 'Jangan tampilkan lagi';

  @override
  String get systemSettingsRequired => 'Pengaturan Sistem Diperlukan';

  @override
  String get notificationsDisabledSystemLevel =>
      'Notifikasi dinonaktifkan di tingkat sistem. Untuk mengaktifkan:';

  @override
  String get step1OpenSystemSettings =>
      '1. Buka Pengaturan Sistem (Preferensi Sistem)';

  @override
  String get step2GoToNotifications => '2. Buka Notifikasi';

  @override
  String get step3FindApp => '3. Cari dan pilih Scolect';

  @override
  String get step4EnableNotifications => '4. Aktifkan \"Izinkan notifikasi\"';

  @override
  String get returnToAppMessage =>
      'Kemudian kembali ke aplikasi ini dan notifikasi akan berfungsi.';

  @override
  String get gotIt => 'Mengerti';

  @override
  String get noSessionsYet => 'Belum ada sesi';

  @override
  String applicationsTracked(int count) {
    return '$count aplikasi dilacak';
  }

  @override
  String get applicationHeader => 'Aplikasi';

  @override
  String get currentUsageHeader => 'Penggunaan Saat Ini';

  @override
  String get dailyLimitHeader => 'Batas Harian';

  @override
  String get edit => 'Edit';

  @override
  String get showPopupNotifications => 'Tampilkan notifikasi pop-up';

  @override
  String get moreFrequentReminders => 'Pengingat lebih sering';

  @override
  String get playSoundWithAlerts => 'Putar suara dengan peringatan';

  @override
  String get systemTrayNotifications => 'Notifikasi system tray';

  @override
  String screenTimeUsed(String current, String limit) {
    return '$current / $limit digunakan';
  }

  @override
  String get todaysScreenTime => 'Waktu Layar Hari Ini';

  @override
  String get activeLimits => 'Batas Aktif';

  @override
  String get nearLimit => 'Mendekati Batas';

  @override
  String get colorPickerSpectrum => 'Spektrum';

  @override
  String get colorPickerPresets => 'Preset';

  @override
  String get colorPickerSliders => 'Penggeser';

  @override
  String get colorPickerBasicColors => 'Warna Dasar';

  @override
  String get colorPickerExtendedPalette => 'Palet yang Diperluas';

  @override
  String get colorPickerRed => 'Merah';

  @override
  String get colorPickerGreen => 'Hijau';

  @override
  String get colorPickerBlue => 'Biru';

  @override
  String get colorPickerHue => 'Rona';

  @override
  String get colorPickerSaturation => 'Saturasi';

  @override
  String get colorPickerBrightness => 'Kecerahan';

  @override
  String get colorPickerHexColor => 'Warna Heksadesimal';

  @override
  String get colorPickerHexPlaceholder => 'RRGGBB';

  @override
  String get colorPickerRGB => 'RGB';

  @override
  String get select => 'Pilih';

  @override
  String get themeCustomization => 'Kustomisasi Tema';

  @override
  String get chooseThemePreset => 'Pilih Preset Tema';

  @override
  String get yourCustomThemes => 'Tema Kustom Anda';

  @override
  String get createCustomTheme => 'Buat Tema Kustom';

  @override
  String get designOwnColorScheme => 'Rancang skema warna Anda sendiri';

  @override
  String get newTheme => 'Tema Baru';

  @override
  String get editCurrentTheme => 'Edit Tema Saat Ini';

  @override
  String customizeColorsFor(String themeName) {
    return 'Sesuaikan warna untuk $themeName';
  }

  @override
  String customThemeNumber(int number) {
    return 'Tema Kustom $number';
  }

  @override
  String get deleteCustomTheme => 'Hapus Tema Kustom';

  @override
  String confirmDeleteTheme(String themeName) {
    return 'Apakah Anda yakin ingin menghapus \"$themeName\"?';
  }

  @override
  String get delete => 'Hapus';

  @override
  String get customizeTheme => 'Sesuaikan Tema';

  @override
  String get preview => 'Pratinjau';

  @override
  String get themeName => 'Nama Tema';

  @override
  String get brandColors => 'Warna Merek';

  @override
  String get lightTheme => 'Tema Terang';

  @override
  String get darkTheme => 'Tema Gelap';

  @override
  String get reset => 'Atur Ulang';

  @override
  String get saveTheme => 'Simpan Tema';

  @override
  String get customTheme => 'Tema Kustom';

  @override
  String get primaryColors => 'Warna Utama';

  @override
  String get primaryColorsDesc =>
      'Warna aksen utama yang digunakan di seluruh aplikasi';

  @override
  String get primaryAccent => 'Aksen Utama';

  @override
  String get primaryAccentDesc => 'Warna merek utama, tombol, tautan';

  @override
  String get secondaryAccent => 'Aksen Sekunder';

  @override
  String get secondaryAccentDesc => 'Aksen pelengkap untuk gradien';

  @override
  String get semanticColors => 'Warna Semantik';

  @override
  String get semanticColorsDesc => 'Warna yang menyampaikan makna dan status';

  @override
  String get successColor => 'Warna Sukses';

  @override
  String get successColorDesc => 'Tindakan positif, konfirmasi';

  @override
  String get warningColor => 'Warna Peringatan';

  @override
  String get warningColorDesc => 'Kehati-hatian, status tertunda';

  @override
  String get errorColor => 'Warna Error';

  @override
  String get errorColorDesc => 'Kesalahan, tindakan destruktif';

  @override
  String get backgroundColors => 'Warna Latar Belakang';

  @override
  String get backgroundColorsLightDesc =>
      'Permukaan latar belakang utama untuk mode terang';

  @override
  String get backgroundColorsDarkDesc =>
      'Permukaan latar belakang utama untuk mode gelap';

  @override
  String get background => 'Latar Belakang';

  @override
  String get backgroundDesc => 'Latar belakang aplikasi utama';

  @override
  String get surface => 'Permukaan';

  @override
  String get surfaceDesc => 'Kartu, dialog, permukaan yang ditinggikan';

  @override
  String get surfaceSecondary => 'Permukaan Sekunder';

  @override
  String get surfaceSecondaryDesc => 'Kartu sekunder, sidebar';

  @override
  String get border => 'Batas';

  @override
  String get borderDesc => 'Pembagi, batas kartu';

  @override
  String get textColors => 'Warna Teks';

  @override
  String get textColorsLightDesc => 'Warna tipografi untuk mode terang';

  @override
  String get textColorsDarkDesc => 'Warna tipografi untuk mode gelap';

  @override
  String get textPrimary => 'Teks Utama';

  @override
  String get textPrimaryDesc => 'Judul, teks penting';

  @override
  String get textSecondary => 'Teks Sekunder';

  @override
  String get textSecondaryDesc => 'Deskripsi, keterangan';

  @override
  String previewMode(String mode) {
    return 'Pratinjau: Mode $mode';
  }

  @override
  String get dark => 'Gelap';

  @override
  String get light => 'Terang';

  @override
  String get sampleCardTitle => 'Judul Kartu Contoh';

  @override
  String get sampleSecondaryText =>
      'Ini adalah teks sekunder yang muncul di bawah.';

  @override
  String get primary => 'Utama';

  @override
  String get secondary => 'Sekunder';

  @override
  String get warning => 'Peringatan';

  @override
  String get launchAtStartupTitle => 'Jalankan saat startup';

  @override
  String get launchAtStartupDescription =>
      'Mulai Scolect secara otomatis saat Anda masuk ke komputer Anda';

  @override
  String get inputMonitoringPermissionTitle =>
      'Pemantauan keyboard tidak tersedia';

  @override
  String get inputMonitoringPermissionDescription =>
      'Aktifkan izin pemantauan input untuk melacak aktivitas keyboard. Saat ini hanya input mouse yang dipantau.';

  @override
  String get openSettings => 'Buka Pengaturan';

  @override
  String get permissionGrantedTitle => 'Izin diberikan';

  @override
  String get permissionGrantedDescription =>
      'Aplikasi perlu dimulai ulang agar pemantauan input berlaku.';

  @override
  String get continueButton => 'Lanjutkan';

  @override
  String get restartRequiredTitle => 'Perlu dimulai ulang';

  @override
  String get restartRequiredDescription =>
      'Untuk mengaktifkan pemantauan keyboard, aplikasi perlu dimulai ulang. Ini diwajibkan oleh macOS.';

  @override
  String get restartNote =>
      'Aplikasi akan terbuka kembali secara otomatis setelah dimulai ulang.';

  @override
  String get restartNow => 'Mulai ulang sekarang';

  @override
  String get restartLater => 'Mulai ulang nanti';

  @override
  String get restartFailedTitle => 'Gagal memulai ulang';

  @override
  String get restartFailedMessage =>
      'Aplikasi tidak dapat dimulai ulang secara otomatis. Silakan keluar (Cmd+Q) dan buka kembali secara manual.';

  @override
  String get exportAnalyticsReport => 'Ekspor Laporan Analitik';

  @override
  String get chooseExportFormat => 'Pilih format ekspor:';

  @override
  String get beautifulExcelReport => 'Laporan Excel yang Indah';

  @override
  String get beautifulExcelReportDescription =>
      'Spreadsheet yang indah dan berwarna dengan grafik, emoji, dan wawasan ✨';

  @override
  String get excelReportIncludes => 'Laporan Excel meliputi:';

  @override
  String get summarySheetDescription =>
      '📊 Lembar Ringkasan - Metrik utama dengan tren';

  @override
  String get dailyBreakdownDescription =>
      '📅 Rincian Harian - Pola penggunaan visual';

  @override
  String get appsSheetDescription =>
      '📱 Lembar Aplikasi - Peringkat aplikasi terperinci';

  @override
  String get insightsDescription => '💡 Wawasan - Rekomendasi cerdas';

  @override
  String get beautifulExcelExportSuccess =>
      'Laporan Excel yang indah berhasil diekspor! 🎉';

  @override
  String failedToExportReport(String error) {
    return 'Gagal mengekspor laporan: $error';
  }

  @override
  String get exporting => 'Mengekspor...';

  @override
  String get exportExcel => 'Ekspor Excel';

  @override
  String get saveAnalyticsReport => 'Simpan Laporan Analitik';

  @override
  String analyticsReportFileName(String timestamp) {
    return 'laporan_analitik_$timestamp.xlsx';
  }

  @override
  String get usageAnalyticsReportTitle => 'LAPORAN ANALISIS PENGGUNAAN';

  @override
  String get generated => 'Dibuat:';

  @override
  String get period => 'Periode:';

  @override
  String dateRangeValue(String startDate, String endDate) {
    return '$startDate sampai $endDate';
  }

  @override
  String get keyMetrics => 'METRIK UTAMA';

  @override
  String get metric => 'Metrik';

  @override
  String get value => 'Nilai';

  @override
  String get change => 'Perubahan';

  @override
  String get trend => 'Tren';

  @override
  String get productivityRate => 'Tingkat Produktivitas';

  @override
  String get trendUp => 'Naik';

  @override
  String get trendDown => 'Turun';

  @override
  String get trendExcellent => 'Sangat Baik';

  @override
  String get trendGood => 'Baik';

  @override
  String get trendNeedsImprovement => 'Perlu Perbaikan';

  @override
  String get trendActive => 'Aktif';

  @override
  String get trendNone => 'Tidak Ada';

  @override
  String get trendTop => 'Teratas';

  @override
  String get category => 'Kategori';

  @override
  String get percentage => 'Persentase';

  @override
  String get visual => 'Visual';

  @override
  String get statistics => 'STATISTIK';

  @override
  String get averageDaily => 'Rata-rata Harian';

  @override
  String get highestDay => 'Hari Tertinggi';

  @override
  String get lowestDay => 'Hari Terendah';

  @override
  String get day => 'Hari';

  @override
  String get applicationUsageDetails => 'DETAIL PENGGUNAAN APLIKASI';

  @override
  String get totalApps => 'Total Aplikasi:';

  @override
  String get productiveApps => 'Aplikasi Produktif:';

  @override
  String get rank => 'Peringkat';

  @override
  String get application => 'Aplikasi';

  @override
  String get time => 'Waktu';

  @override
  String get percentOfTotal => '% dari Total';

  @override
  String get type => 'Tipe';

  @override
  String get usageLevel => 'Tingkat Penggunaan';

  @override
  String get leisure => 'Hiburan';

  @override
  String get usageLevelVeryHigh => 'Sangat Tinggi ||||||||';

  @override
  String get usageLevelHigh => 'Tinggi ||||||';

  @override
  String get usageLevelMedium => 'Sedang ||||';

  @override
  String get usageLevelLow => 'Rendah ||';

  @override
  String get keyInsightsTitle => 'WAWASAN DAN REKOMENDASI UTAMA';

  @override
  String get personalizedRecommendations => 'REKOMENDASI PERSONAL';

  @override
  String insightHighDailyUsage(String hours) {
    return 'Penggunaan Harian Tinggi: Anda rata-rata menggunakan $hours jam waktu layar per hari';
  }

  @override
  String insightLowDailyUsage(String hours) {
    return 'Penggunaan Harian Rendah: Anda rata-rata $hours jam per hari - keseimbangan yang bagus!';
  }

  @override
  String insightModerateUsage(String hours) {
    return 'Penggunaan Sedang: Rata-rata $hours jam waktu layar per hari';
  }

  @override
  String insightExcellentProductivity(String percentage) {
    return 'Produktivitas Sangat Baik: $percentage% waktu layar Anda adalah kerja produktif!';
  }

  @override
  String insightGoodProductivity(String percentage) {
    return 'Produktivitas Baik: $percentage% waktu layar Anda produktif';
  }

  @override
  String insightLowProductivity(String percentage) {
    return 'Peringatan Produktivitas Rendah: Hanya $percentage% waktu layar yang produktif';
  }

  @override
  String insightFocusSessions(int count, String avgPerDay) {
    return 'Sesi Fokus: Menyelesaikan $count sesi (rata-rata $avgPerDay per hari)';
  }

  @override
  String insightGreatFocusHabit(int count) {
    return 'Kebiasaan Fokus Hebat: Anda telah membangun rutinitas fokus yang luar biasa dengan $count sesi selesai!';
  }

  @override
  String get insightNoFocusSessions =>
      'Tidak Ada Sesi Fokus: Pertimbangkan menggunakan mode fokus untuk meningkatkan produktivitas Anda';

  @override
  String insightScreenTimeTrend(String direction, String percentage) {
    return 'Tren Waktu Layar: Penggunaan Anda $direction $percentage% dibandingkan periode sebelumnya';
  }

  @override
  String insightProductiveTimeTrend(String direction, String percentage) {
    return 'Tren Waktu Produktif: Waktu produktif Anda $direction $percentage% dibandingkan periode sebelumnya';
  }

  @override
  String get directionIncreased => 'meningkat';

  @override
  String get directionDecreased => 'menurun';

  @override
  String insightTopCategory(String category, String percentage) {
    return 'Kategori Teratas: $category mendominasi dengan $percentage% dari total waktu Anda';
  }

  @override
  String insightMostUsedApp(
      String appName, String percentage, String duration) {
    return 'Aplikasi Paling Sering Digunakan: $appName menyumbang $percentage% dari waktu Anda ($duration)';
  }

  @override
  String insightUsageVaries(String highDay, String multiplier, String lowDay) {
    return 'Penggunaan Bervariasi Signifikan: $highDay memiliki penggunaan ${multiplier}x lebih banyak dari $lowDay';
  }

  @override
  String get insightNoInsights => 'Tidak ada wawasan signifikan tersedia';

  @override
  String get recScheduleFocusSessions =>
      'Coba jadwalkan lebih banyak sesi fokus sepanjang hari untuk meningkatkan produktivitas';

  @override
  String get recSetAppLimits =>
      'Pertimbangkan untuk menetapkan batas pada aplikasi hiburan';

  @override
  String get recAimForFocusSessions =>
      'Targetkan setidaknya 1-2 sesi fokus per hari untuk membangun kebiasaan konsisten';

  @override
  String get recTakeBreaks =>
      'Waktu layar harian Anda cukup tinggi. Coba ambil istirahat teratur menggunakan aturan 20-20-20';

  @override
  String get recSetDailyGoals =>
      'Pertimbangkan untuk menetapkan target waktu layar harian untuk mengurangi penggunaan secara bertahap';

  @override
  String get recBalanceEntertainment =>
      'Aplikasi hiburan menyumbang sebagian besar waktu Anda. Pertimbangkan untuk menyeimbangkan dengan aktivitas lebih produktif';

  @override
  String get recReviewUsagePatterns =>
      'Waktu layar Anda meningkat secara signifikan. Tinjau pola penggunaan Anda dan tetapkan batasan';

  @override
  String get recScheduleFocusedWork =>
      'Waktu produktif Anda menurun. Coba jadwalkan blok kerja fokus di kalender Anda';

  @override
  String get recKeepUpGreatWork =>
      'Terus pertahankan! Kebiasaan waktu layar Anda terlihat sehat';

  @override
  String get recContinueFocusSessions =>
      'Terus gunakan sesi fokus untuk mempertahankan produktivitas';

  @override
  String get sheetSummary => 'Ringkasan';

  @override
  String get sheetDailyBreakdown => 'Rincian Harian';

  @override
  String get sheetApps => 'Aplikasi';

  @override
  String get sheetInsights => 'Wawasan';

  @override
  String get statusHeader => 'Status';

  @override
  String workSessions(int count) {
    return '$count sesi kerja';
  }

  @override
  String get complete => 'Selesai';

  @override
  String get inProgress => 'Sedang Berlangsung';

  @override
  String get workTime => 'Waktu Kerja';

  @override
  String get breakTime => 'Waktu Istirahat';

  @override
  String get phasesCompleted => 'Fase Selesai';

  @override
  String hourMinuteFormat(String hours, String minutes) {
    return '$hours jam $minutes menit';
  }

  @override
  String hourOnlyFormat(String hours) {
    return '$hours jam';
  }

  @override
  String minuteFormat(String minutes) {
    return '$minutes menit';
  }

  @override
  String sessionsCount(int count) {
    return '$count sesi';
  }

  @override
  String get workPhases => 'Fase Kerja';

  @override
  String get averageLength => 'Rata-rata Durasi';

  @override
  String get mostProductive => 'Paling Produktif';

  @override
  String get work => 'Kerja';

  @override
  String get breaks => 'Istirahat';

  @override
  String get none => 'Tidak ada';

  @override
  String minuteShortFormat(String minutes) {
    return '${minutes}m';
  }

  @override
  String get importTheme => 'Impor Tema';

  @override
  String get exportTheme => 'Ekspor Tema';

  @override
  String get import => 'Impor';

  @override
  String get export => 'Ekspor';

  @override
  String get chooseExportMethod => 'Pilih cara mengekspor tema Anda:';

  @override
  String get saveAsFile => 'Simpan sebagai File';

  @override
  String get saveThemeAsJSONFile =>
      'Simpan tema sebagai file JSON ke perangkat Anda';

  @override
  String get copyToClipboard => 'Salin ke Papan Klip';

  @override
  String get copyThemeJSONToClipboard => 'Salin data tema ke papan klip';

  @override
  String get share => 'Bagikan';

  @override
  String get shareThemeViaSystemSheet =>
      'Bagikan tema menggunakan lembar berbagi sistem';

  @override
  String get chooseImportMethod => 'Pilih cara mengimpor tema:';

  @override
  String get loadFromFile => 'Muat dari File';

  @override
  String get selectJSONFileFromDevice =>
      'Pilih file JSON tema dari perangkat Anda';

  @override
  String get pasteFromClipboard => 'Tempel dari Papan Klip';

  @override
  String get importFromClipboardJSON => 'Impor tema dari data JSON papan klip';

  @override
  String get importFromFile => 'Impor tema dari file';

  @override
  String get clipboardImportTitle => 'Impor dari Papan Klip';

  @override
  String get clipboardImportDescription =>
      'Tempel atau edit data JSON tema di bawah ini:';

  @override
  String get clipboardImportPlaceholder => 'Tempel JSON tema di sini...';

  @override
  String clipboardImportErrorLoadFailed(String error) {
    return 'Gagal memuat papan klip: $error';
  }

  @override
  String get clipboardImportErrorNotJsonObject => 'Diharapkan objek JSON';

  @override
  String clipboardImportErrorMissingField(String field) {
    return 'Kolom wajib tidak ada: $field';
  }

  @override
  String get clipboardImportErrorInvalidJson => 'Format JSON tidak valid';

  @override
  String get clipboardImportValidData => 'Data tema valid';

  @override
  String get themeCreatedSuccessfully => 'Tema berhasil dibuat!';

  @override
  String get themeUpdatedSuccessfully => 'Tema berhasil diperbarui!';

  @override
  String get themeDeletedSuccessfully => 'Tema berhasil dihapus!';

  @override
  String get themeExportedSuccessfully => 'Tema berhasil diekspor!';

  @override
  String get themeCopiedToClipboard => 'Tema disalin ke papan klip!';

  @override
  String themeImportedSuccessfully(String themeName) {
    return 'Tema \"$themeName\" berhasil diimpor!';
  }

  @override
  String get noThemeDataFound => 'Tidak ada data tema ditemukan';

  @override
  String get invalidThemeFormat =>
      'Format tema tidak valid. Silakan periksa data JSON.';

  @override
  String get trackingModeTitle => 'Mode Pelacakan';

  @override
  String get trackingModeDescription =>
      'Pilih cara penggunaan aplikasi dilacak';

  @override
  String get trackingModePolling => 'Standar (Sumber Daya Rendah)';

  @override
  String get trackingModePrecise => 'Presisi (Akurasi Tinggi)';

  @override
  String get trackingModePollingHint =>
      'Memeriksa setiap menit - penggunaan sumber daya lebih rendah';

  @override
  String get trackingModePreciseHint =>
      'Pelacakan real-time - akurasi lebih tinggi, lebih banyak sumber daya';

  @override
  String get trackingModeChangeError =>
      'Gagal mengubah mode pelacakan. Silakan coba lagi.';

  @override
  String get errorTitle => 'Kesalahan';

  @override
  String get monitorKeyboardTitle => 'Pantau Keyboard';

  @override
  String get monitorKeyboardDescription =>
      'Lacak aktivitas keyboard untuk mendeteksi kehadiran pengguna';

  @override
  String get changelogWhatsNew => 'Yang Baru';

  @override
  String changelogReleasedOn(String date) {
    return 'Dirilis pada $date';
  }

  @override
  String get changelogNoContent =>
      'Tidak ada catatan perubahan untuk versi ini.';

  @override
  String get changelogUnableToLoad => 'Tidak Dapat Memuat Catatan Perubahan';

  @override
  String get changelogErrorDescription =>
      'Tidak dapat mengambil catatan perubahan untuk versi ini. Silakan periksa koneksi internet Anda atau kunjungi halaman rilis GitHub.';

  @override
  String get allTracking => 'Semua Aplikasi';

  @override
  String get notTracking => 'Tidak Dilacak';

  @override
  String get allVisibility => 'Semua';

  @override
  String get visible => 'Terlihat';

  @override
  String get hidden => 'Tersembunyi';

  @override
  String get todaysLimitUsage => 'Penggunaan Batas Hari Ini';

  @override
  String get thisWeekAtAGlance => 'Sekilas Minggu Ini';

  @override
  String get hourlyActivityHeatmap => 'Peta Panas Aktivitas Per Jam';

  @override
  String get productivityScore => 'Skor Produktivitas';

  @override
  String get streaks => 'Hari Berturut-turut';

  @override
  String get weekOverWeek => 'Minggu ke Minggu';

  @override
  String get sameAsLastWeek => 'Sama seperti minggu lalu';

  @override
  String moreUsageThanLastWeek(String percent) {
    return '$percent% lebih banyak dari minggu lalu';
  }

  @override
  String lessUsageThanLastWeek(String percent) {
    return '$percent% lebih sedikit dari minggu lalu';
  }

  @override
  String limitExceededBy(String duration) {
    return 'Batas terlampaui sebesar $duration';
  }

  @override
  String timeRemaining(String duration) {
    return '$duration tersisa';
  }

  @override
  String get totalSessions => 'Total sesi';

  @override
  String get avgSession => 'Rata-rata sesi';

  @override
  String get mostActive => 'Paling aktif';

  @override
  String get peakUsage => 'Penggunaan tertinggi';

  @override
  String get dailyAverage => 'Rata-rata harian';

  @override
  String get daysUsedInARow => 'Hari penggunaan berturut-turut';

  @override
  String get daysSingular => 'hari';

  @override
  String get daysPlural => 'hari';

  @override
  String get daysOverLimitInARow => 'Hari berturut-turut melebihi batas';

  @override
  String get withinLimitAllWeek => 'Dalam batas sepanjang minggu';

  @override
  String get productivityScoreGreat => 'Hebat';

  @override
  String get productivityScoreModerate => 'Sedang';

  @override
  String get productivityScoreNeedsAttention => 'Perlu Perhatian';

  @override
  String get productiveAppMotivation => 'Aplikasi produktif — pertahankan';

  @override
  String get nonProductiveAppSuggestion =>
      'Tidak produktif — pertimbangkan untuk mengurangi';

  @override
  String get legendUsage => 'Penggunaan';

  @override
  String get legendAverage => 'Rata-rata';

  @override
  String get legendLimit => 'Batas';

  @override
  String get chartPeak => 'Puncak';

  @override
  String overLimitBy(String duration) {
    return '+$duration melebihi batas';
  }

  @override
  String get noData => 'Tidak ada data';

  @override
  String get yesterday => 'Kemarin';

  @override
  String get changelog => 'Catatan perubahan';

  @override
  String get exportingLabel => 'Sedang mengekspor...';

  @override
  String get exportExcelLabel => 'Ekspor Excel';

  @override
  String get dailyResetTimeTitle => 'Waktu Reset Harian';

  @override
  String get dailyResetTimeDescription =>
      'Atur waktu ketika penghitung waktu layar Anda disetel ulang untuk hari baru.';

  @override
  String narrativeTodaySpent(String timeStr) {
    return 'Hari ini Anda menghabiskan $timeStr di depan komputer.';
  }

  @override
  String narrativeMostFocused(String start, String end) {
    return 'Waktu paling fokus Anda adalah $start – $end.';
  }

  @override
  String narrativeFocusSessions(
      int focusSessions, int focusSessionsCount, int fsMinutes) {
    String _temp0 = intl.Intl.pluralLogic(
      focusSessionsCount,
      locale: localeName,
      other: 'sesi',
      one: 'sesi',
    );
    return 'Anda menyelesaikan $focusSessions $_temp0 fokus dengan total $fsMinutes menit.';
  }

  @override
  String narrativeCheckedAppShort(String topAppName, int topAppOpenCount) {
    return 'Anda memeriksa $topAppName $topAppOpenCount kali tetapi kunjungannya singkat.';
  }

  @override
  String narrativeCheckedAppLong(
      String topAppName, int topAppOpenCount, int topAppOpenCountPlural) {
    String _temp0 = intl.Intl.pluralLogic(
      topAppOpenCountPlural,
      locale: localeName,
      other: 'sesi',
      one: 'sesi',
    );
    return 'Sebagian besar waktu Anda habis untuk $topAppName hanya dalam $topAppOpenCount $_temp0.';
  }

  @override
  String get narrativeToneSolid => 'Hari yang solid.';

  @override
  String get narrativeToneDecent => 'Kemajuan yang lumayan.';

  @override
  String get narrativeToneLight => 'Hari yang ringan — tidak ada salahnya.';

  @override
  String get narrativeToneImprove => 'Ada ruang untuk perbaikan besok.';

  @override
  String get habitDnaTitle => 'DNA Kebiasaan Anda';

  @override
  String habitDnaAnalyzed(int daysAnalyzed) {
    return '${daysAnalyzed}h dianalisis';
  }

  @override
  String get habitDnaChronotype => 'Kronotipe';

  @override
  String get habitDnaWorkStyle => 'Gaya Kerja';

  @override
  String get habitDnaPeakFocus => 'Fokus Puncak';

  @override
  String get habitDnaAvgSession => 'Rata-rata Sesi';

  @override
  String get habitDnaBestDay => 'Hari Terbaik';

  @override
  String get habitDnaRoughDay => 'Hari yang Berat';

  @override
  String habitDnaKryptonite(String appName) {
    return 'Gangguan utama: $appName';
  }

  @override
  String get chronotypeMorning => 'Orang Pagi';

  @override
  String get chronotypeAfternoon => 'Puncak Siang';

  @override
  String get chronotypeNight => 'Burung Hantu Malam';

  @override
  String get chronotypeMixed => 'Campuran';

  @override
  String get workStyleDeep => 'Fokus Mendalam';

  @override
  String get workStyleSwitcher => 'Pindah Tugas';

  @override
  String get workStyleBalanced => 'Seimbang';

  @override
  String timeFormatAm(int hour) {
    return '$hour AM';
  }

  @override
  String timeFormatPm(int hour) {
    return '$hour PM';
  }

  @override
  String get timeFormatMidnight => 'Tengah Malam';

  @override
  String get timeFormatNoon => 'Siang';

  @override
  String get weeklyStoryTitle => 'Minggu Ini';

  @override
  String weeklyStoryWeekNumber(int weekNumber) {
    return 'Minggu $weekNumber';
  }

  @override
  String weeklyStoryHeadline(int weekNumber, String timeStr) {
    return 'Minggu $weekNumber — $timeStr di layar sejauh ini.';
  }

  @override
  String weeklyStoryReclaimed(String diff) {
    return 'Anda telah menghemat $diff dibandingkan dengan Minggu 1.';
  }

  @override
  String weeklyStoryUp(String diff) {
    return 'Waktu layar naik $diff dari Minggu 1.';
  }

  @override
  String weeklyStoryImprovementArea(String timeLabel, String worstCat) {
    return 'Masih perlu ditingkatkan: $timeLabel di $worstCat.';
  }

  @override
  String get weekdayNameMonday => 'Senin';

  @override
  String get weekdayNameTuesday => 'Selasa';

  @override
  String get weekdayNameWednesday => 'Rabu';

  @override
  String get weekdayNameThursday => 'Kamis';

  @override
  String get weekdayNameFriday => 'Jumat';

  @override
  String get weekdayNameSaturday => 'Sabtu';

  @override
  String get weekdayNameSunday => 'Minggu';

  @override
  String get weekdayNameUnknown => 'hari itu';

  @override
  String get browserTitle => 'Peramban';

  @override
  String get browserWebsiteTracking => 'Pelacakan situs web';

  @override
  String get browserSubtitle => 'Lacak dan kelola penggunaan situs web Anda';

  @override
  String get browserToday => 'Hari ini';

  @override
  String get browserSites => 'Situs';

  @override
  String get browserSevenDayActivity => 'Aktivitas 7 Hari';

  @override
  String get browserExtensionSettings => 'Pengaturan Ekstensi';

  @override
  String get browserSyncing => 'Menyinkronkan';

  @override
  String get browserTabOverview => 'Ikhtisar';

  @override
  String get browserTabWebsites => 'Situs Web';

  @override
  String get browserTabCategories => 'Kategori';

  @override
  String get browserTabLimits => 'Batas';

  @override
  String get browserTabHistory => 'Riwayat';

  @override
  String get browserHistoryTitle => 'Ikhtisar Mingguan';

  @override
  String get browserHistorySubtitle =>
      'Waktu browsing Anda selama 7 hari terakhir';

  @override
  String get browserHistoryNoData => 'Belum ada data browsing';

  @override
  String get browserHistoryAvgPerDay => 'Rata-rata / hari';

  @override
  String get browserHistoryPeakDay => 'Hari puncak';

  @override
  String get browserHistoryTotalWeek => 'Total minggu ini';

  @override
  String get browserHistoryTopSites => 'Situs teratas minggu ini';

  @override
  String get browserTodayWebTime => 'Waktu Web Hari Ini';

  @override
  String get browserSitesVisited => 'Situs Dikunjungi';

  @override
  String get browserPageVisits => 'Kunjungan Halaman';

  @override
  String get browserTopSitesToday => 'Situs Teratas Hari Ini';

  @override
  String get browserViewAll => 'Lihat semua →';

  @override
  String get browserNoWebActivityTitle => 'Belum ada aktivitas web hari ini';

  @override
  String get browserNoActivityWebSubtitle =>
      'Jelajahi web untuk mulai melacak waktu Anda';

  @override
  String get browserNoActivityDesktopSubtitle =>
      'Instal ekstensi peramban untuk mulai melacak';

  @override
  String get browserNoCategoriesTitle => 'Belum ada kategori';

  @override
  String get browserNoCategoriesSubtitle =>
      'Kategori muncul setelah situs web dilacak';

  @override
  String get browserByCategory => 'Berdasarkan Kategori';

  @override
  String browserVisitCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kunjungan',
      one: '1 kunjungan',
    );
    return '$_temp0';
  }

  @override
  String get browserSearchPlaceholder => 'Cari situs web atau domain…';

  @override
  String get browserFilterAllTracking => 'Semua Pelacakan';

  @override
  String get browserFilterTracked => 'Dilacak';

  @override
  String get browserFilterUntracked => 'Tidak Dilacak';

  @override
  String get browserFilterAllTypes => 'Semua Jenis';

  @override
  String get browserFilterUnproductive => 'Tidak Produktif';

  @override
  String browserWebsiteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count situs web',
      one: '1 situs web',
    );
    return '$_temp0';
  }

  @override
  String get browserColumnDomain => 'Domain';

  @override
  String get browserColumnTimeToday => 'Waktu Hari Ini';

  @override
  String get browserColumnVisits => 'Kunjungan';

  @override
  String get browserColumnTracking => 'Pelacakan';

  @override
  String get browserNoWebsitesTitle => 'Tidak ada situs web ditemukan';

  @override
  String get browserNoWebsitesWebSubtitle =>
      'Jelajahi web — situs Anda akan muncul di sini.';

  @override
  String get browserNoWebsitesDesktopSubtitle =>
      'Coba sesuaikan filter Anda atau tunggu\nexstensi menyinkronkan beberapa data.';

  @override
  String get browserTimeDistribution => 'Distribusi Waktu';

  @override
  String browserSiteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count situs',
      one: '1 situs',
    );
    return '$_temp0';
  }

  @override
  String get browserActiveLimits => 'Batas Aktif';

  @override
  String browserActiveLimitsSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count situs web dengan batas harian',
      one: '1 situs web dengan batas harian',
    );
    return '$_temp0';
  }

  @override
  String get browserNoLimitsTitle => 'Tidak ada batas yang ditetapkan';

  @override
  String get browserNoLimitsSubtitle => 'Tetapkan batas waktu harian di bawah';

  @override
  String get browserAllWebsites => 'Semua Situs Web';

  @override
  String get browserAllWebsitesSubtitle =>
      'Ketuk situs untuk menetapkan atau mengubah batas hariannya';

  @override
  String get browserAllSitesHaveLimits => 'Semua situs memiliki batas';

  @override
  String browserShowMoreSites(int count, int remaining) {
    return 'Tampilkan $count lagi (sisa $remaining)';
  }

  @override
  String get browserNoWebsitesTrackedTitle =>
      'Belum ada situs web yang dilacak';

  @override
  String get browserNoWebsitesTrackedWebSubtitle =>
      'Jelajahi web untuk melihat situs Anda di sini';

  @override
  String get browserNoWebsitesTrackedDesktopSubtitle =>
      'Instal ekstensi dan jelajahi untuk memulai';

  @override
  String browserDailyLimitDialog(String domain) {
    return 'Batas Harian – $domain';
  }

  @override
  String get browserDailyLimitDialogDesc =>
      'Tetapkan berapa lama Anda dapat mengunjungi situs ini per hari.';

  @override
  String get browserHours => 'Jam';

  @override
  String get browserRemoveLimit => 'Hapus Batas';

  @override
  String browserTimeUsed(String time) {
    return '$time digunakan';
  }

  @override
  String get browserSetLimit => 'Tetapkan batas';

  @override
  String get browserExtensionMode => 'Mode Ekstensi';

  @override
  String get browserDesktopAppUrl => 'URL Aplikasi Desktop';

  @override
  String get browserDesktopAppUrlDesc =>
      'URL tempat aplikasi desktop Scolect menjalankan server lokalnya.';

  @override
  String get browserAbout => 'Tentang';

  @override
  String get browserAboutExtension => 'Ekstensi';

  @override
  String get browserAboutExtensionValue => 'Scolect – Web Time Tracker';

  @override
  String get browserAboutVersion => 'Versi';

  @override
  String get browserAboutStorage => 'Penyimpanan';

  @override
  String get browserAboutStorageValue => 'chrome.storage.local';

  @override
  String get browserAboutHistory => 'Riwayat';

  @override
  String get browserAboutHistoryValue => '30 hari terakhir disimpan';

  @override
  String get browserConnectedBrowsers => 'Browser Terhubung';

  @override
  String get browserConnectedBrowsersDesc =>
      'Browser yang telah menyinkronkan data situs web ke aplikasi desktop ini. Ganti nama untuk referensi, atau hapus yang sudah tidak digunakan.';

  @override
  String get browserConnectedBrowsersEmpty =>
      'Belum ada browser yang terhubung.';

  @override
  String get browserSourceAllBrowsers => 'Semua Browser';

  @override
  String browserSourceDefaultName(int index) {
    return 'Browser $index';
  }

  @override
  String get browserSourceLastSeen => 'Terakhir terlihat';

  @override
  String browserSourceLastSeenDaysAgo(int days) {
    return '$days hari lalu';
  }

  @override
  String get browserRenameDialogTitle => 'Ganti Nama Browser';

  @override
  String get browserSourcePingTooltip => 'Cari / Ping Browser';

  @override
  String browserSourcePingSent(String name) {
    return 'Ping terkirim ke $name';
  }

  @override
  String get browserSourceRemoveTitle => 'Hapus Browser?';

  @override
  String browserSourceRemoveConfirm(String name) {
    return 'Hapus \"$name\" dari browser yang terhubung? Riwayat penggunaannya akan tetap disimpan, tetapi browser tersebut perlu terhubung kembali untuk sinkronisasi ulang.';
  }

  @override
  String get browserLimitsScopeTitle => 'Cakupan Batas Situs Web';

  @override
  String get browserLimitsScopeSubtitle =>
      'Pilih apakah batas situs web dan pelacakan berlaku per profil browser atau secara global di semua browser.';

  @override
  String get browserLimitsScopeScoped => 'Per Profil Browser (Khusus)';

  @override
  String get browserLimitsScopeScopedDesc =>
      'Batas hanya berlaku untuk profil browser tertentu tempat batas tersebut dikonfigurasi.';

  @override
  String get browserLimitsScopeGlobal => 'Global (Lintas Browser)';

  @override
  String get browserLimitsScopeGlobalDesc =>
      'Batas berlaku di semua browser yang terhubung secara gabungan.';

  @override
  String get browserSourceRemoveAction => 'Hapus';

  @override
  String get browserDangerZone => 'Zona Berbahaya';

  @override
  String get browserClearDataTitle => 'Hapus Semua Data Situs Web';

  @override
  String get browserClearDataDesc =>
      'Menghapus secara permanen semua riwayat situs web yang dilacak. Tindakan ini tidak dapat dibatalkan.';

  @override
  String get browserClearDataButton => 'Hapus Data';

  @override
  String get browserAreYouSure => 'Apakah Anda yakin?';

  @override
  String get browserYesDelete => 'Ya, Hapus';

  @override
  String get browserDesktopUrlSaved => 'URL desktop disimpan';

  @override
  String get browserDataCleared => 'Semua data situs web dihapus';

  @override
  String get browserTrackingActive => 'Pelacakan Aktif';

  @override
  String get browserTrackingActiveDesc =>
      'Aktivitas peramban Anda sedang dilacak dan\ndisinkronkan ke aplikasi desktop Scolect.';

  @override
  String get browserConnectedToDesktop => 'Terhubung ke Scolect Desktop';

  @override
  String get browserDesktopNotReachable =>
      'Scolect Desktop tidak dapat dijangkau';

  @override
  String get browserRefreshSyncStatus => 'Segarkan status sinkronisasi';

  @override
  String get browserSwitchToStandalone => 'Beralih ke mode Mandiri →';

  @override
  String get browserSetupTitle => 'Hubungkan Ekstensi Peramban';

  @override
  String get browserSetupSubtitle =>
      'Aktifkan server lokal agar ekstensi peramban Scolect dapat menyinkronkan aktivitas web Anda ke aplikasi desktop.';

  @override
  String get browserSetupEnableServer => 'Aktifkan Server Ekstensi';

  @override
  String browserSetupServerRunning(int port) {
    return 'Server berjalan · port $port';
  }

  @override
  String get browserSetupServerOff => 'Server dinonaktifkan';

  @override
  String get browserSetupStep1 => 'Aktifkan server menggunakan tombol di atas';

  @override
  String get browserSetupStep2 => 'Instal ekstensi Scolect di peramban Anda';

  @override
  String get browserSetupStep3 =>
      'Buka peramban Anda dan kunjungi situs mana saja';

  @override
  String get browserSetupStep4 =>
      'Aktivitas web akan muncul di sini secara otomatis';

  @override
  String get browserSetupHowTo => 'Cara memulai';

  @override
  String get browserSetupServerActive => 'Server Aktif';

  @override
  String get browserSetupServerActiveDesc =>
      'Ekstensi peramban Anda kini dapat terhubung dan menyinkronkan data.';

  @override
  String get browserSyncedJustNow => 'Baru saja disinkronkan';

  @override
  String browserSyncedMinutesAgo(int minutes) {
    return 'Disinkronkan $minutes mnt lalu';
  }

  @override
  String browserSyncedHoursAgo(int hours) {
    return 'Disinkronkan $hours jam lalu';
  }

  @override
  String get browserNeverSynced => 'Belum disinkronkan';

  @override
  String get browserSyncStalled => 'Sinkronisasi terhenti — periksa ekstensi';

  @override
  String get browserServerPort => 'Port Server';

  @override
  String get browserServerPortDesc =>
      'Port yang didengarkan server lokal. Ubah ini jika port 46000 sudah digunakan.';

  @override
  String get browserServerPortSaved =>
      'Port diperbarui — ekstensi menyambung kembali';

  @override
  String get browserServerPortInvalid => 'Masukkan port antara 1024 dan 65535';

  @override
  String get browserServerBindFailed =>
      'Gagal memulai server — port ini mungkin sudah digunakan';

  @override
  String get browserDisableServer => 'Nonaktifkan Server Ekstensi';

  @override
  String get browserDesktopClearDataTitle => 'Hapus Data Browser';

  @override
  String get browserDesktopClearDataDescription =>
      'Hapus semua riwayat penggunaan situs web dan pengaturan yang disinkronkan dari ekstensi browser. Data pelacakan aplikasi native Anda tidak akan terpengaruh.';

  @override
  String get browserDesktopClearDataButtonLabel => 'Hapus Data Browser';

  @override
  String get browserDesktopClearDataDialogTitle => 'Hapus Data Browser?';

  @override
  String get browserDesktopClearDataDialogContent =>
      'Ini akan menghapus secara permanen semua riwayat penggunaan situs web dan pengaturan situs yang disinkronkan dari ekstensi browser. Data pelacakan aplikasi native Anda tidak akan terpengaruh. Anda tidak akan dapat memulihkan data ini. Apakah Anda ingin melanjutkan?';

  @override
  String get browserEditSiteName => 'Edit nama tampilan';

  @override
  String get browserSiteNameHint => 'Nama tampilan (mis. YouTube)';

  @override
  String get browserNoDataYet => 'Belum ada data';

  @override
  String get browserNoProductiveSites => 'Belum ada situs produktif tercatat';

  @override
  String get browserDays => 'hari';

  @override
  String browserProductivePercent(int percent) {
    return '$percent% Produktif';
  }

  @override
  String browserLimitsBadge(int count) {
    return '$count Batasan';
  }

  @override
  String get browserTopFocus => 'Fokus Utama';

  @override
  String get browserLimitsHealth => 'Kesehatan Batasan';

  @override
  String get browserAllRespected => 'Semua Terpenuhi';

  @override
  String browserLimitsExceeded(int count) {
    return '$count Melebihi Batas';
  }

  @override
  String browserLimitsActiveCount(int count) {
    return '$count batasan aktif';
  }

  @override
  String get browserCategoryShare => 'Pangsa Kategori';

  @override
  String get browserProductiveTime => 'Waktu Produktif';

  @override
  String get browserColumnDailyLimit => 'Batas Harian';

  @override
  String get browserDistracting => 'Mengalihkan Perhatian';

  @override
  String get browserClassification => 'Klasifikasi';

  @override
  String get browserPageSessions => 'Sesi halaman';

  @override
  String get browserTotalTimeToday => 'Total waktu hari ini';

  @override
  String get browserOpenInBrowser => 'Buka di Browser';

  @override
  String get browserEditDailyLimit => 'Edit Batasan';

  @override
  String get browserSetDailyLimit => 'Atur Batas Harian';

  @override
  String get browserRecommendedLimits => 'Batasan yang Disarankan';

  @override
  String get browserRecommendedLimitsDesc =>
      'Penggunaan tinggi terdeteksi hari ini di situs-situs tanpa batas ini';

  @override
  String get browserSetOneHourLimit => 'Batas 1 Jam';

  @override
  String get browserCustom => 'Kustom';

  @override
  String get browserPeriodTotal => 'Total Periode';

  @override
  String get browserActiveDays => 'Hari Aktif';

  @override
  String get browserDayInspector => 'Inspektur Hari';

  @override
  String get browserDayInspectorPrompt =>
      'Klik bilah pada grafik untuk memeriksa situs yang paling banyak dikunjungi pada hari itu.';

  @override
  String browserVsAverage(String percent) {
    return '$percent% vs rata-rata';
  }

  @override
  String browserTopSitesOnDate(String date) {
    return 'Situs teratas pada $date';
  }

  @override
  String get browserLast7Days => '7 Hari';

  @override
  String get browserLast14Days => '14 Hari';

  @override
  String get browserLast30Days => '30 Hari';

  @override
  String get browserLimitsExtensionInfo =>
      'Batasan browser ditegakkan oleh Ekstensi Chrome';

  @override
  String get browserLimitsExtensionInfoDesc =>
      'Saat batas harian tercapai, ekstensi secara otomatis memblokir akses ke domain tersebut di browser.';

  @override
  String browserSevenDayTotalSummary(String time, int visits) {
    return 'Total 7h: $time · $visits kunjungan';
  }

  @override
  String get browserAllSitesHaveLimitsSubtitle =>
      'Semua situs web yang dilacak saat ini memiliki batasan aktif.';

  @override
  String get browserActiveLimitsHealthSafe =>
      'Semua batasan saat ini berada dalam batas harian yang aman.';

  @override
  String browserActiveLimitsHealthWarning(int count) {
    return '$count situs web telah melebihi batas hariannya!';
  }

  @override
  String browserShareOfWeb(int percent) {
    return '$percent% dari penjelajahan';
  }

  @override
  String get browserLimitEnforced => 'Batasan diterapkan';

  @override
  String get browserClickToSetLimitPrompt => 'Klik untuk mengatur batasan';

  @override
  String get webExportDataDescription =>
      'Unduh semua data ekstensi sebagai berkas cadangan JSON';

  @override
  String get webImportDataDescription =>
      'Pulihkan data ekstensi dari berkas JSON yang diekspor sebelumnya';

  @override
  String get webExportSuccessTitle => 'Ekspor Berhasil';

  @override
  String get webExportSuccessMessage =>
      'Data Anda telah diunduh sebagai berkas JSON.';

  @override
  String get webImportSuccessTitle => 'Impor Berhasil';

  @override
  String webImportSuccessMessage(int count) {
    return '$count kunci penyimpanan berhasil dipulihkan.';
  }

  @override
  String get webImportConfirmTitle => 'Pulihkan dari Cadangan?';

  @override
  String get webImportConfirmMessage =>
      'Tindakan ini akan menimpa data ekstensi Anda saat ini dengan konten dari berkas cadangan. Data yang ada untuk kunci yang dipulihkan akan digantikan.';

  @override
  String get webImportConfirmButton => 'Pulihkan';

  @override
  String get blockOverlayBadge => 'Scolect Waktu Layar';

  @override
  String get blockOverlayTitle => 'Batas Harian Tercapai';

  @override
  String get blockOverlayTimeSpent => 'Waktu digunakan';

  @override
  String get blockOverlayDailyLimit => 'Batas harian';

  @override
  String get blockOverlayVisitsToday => 'Kunjungan hari ini';

  @override
  String get blockOverlayResetsIn => 'Direset dalam';

  @override
  String get blockOverlayGoBack => 'Kembali';

  @override
  String get blockOverlayOpenDashboard => 'Buka Dasbor';

  @override
  String get blockOverlayUnblockToday => 'Buka blokir untuk hari ini';

  @override
  String blockOverlayUnblockConfirmLabel(String siteName) {
    return 'Ketik $siteName untuk membuka blokir untuk sisa hari ini:';
  }

  @override
  String get blockOverlayUnblockButton => 'Buka Blokir';

  @override
  String get blockOverlayFooter => 'Scolect · pelacak waktu layar';

  @override
  String get markAsPrivate => 'Pribadi';

  @override
  String get privateModeUnlockTitle => 'Buka Kunci Mode Pribadi';

  @override
  String get privateModePasswordPlaceholder => 'Kata sandi';

  @override
  String get privateModeConfirmPasswordPlaceholder => 'Konfirmasi kata sandi';

  @override
  String get privateModeIncorrectPassword => 'Kata sandi salah';

  @override
  String get privateModeUnlockAction => 'Buka Kunci';

  @override
  String get privateModeShowAction => 'Tampilkan item pribadi';

  @override
  String get privateModeHideAction => 'Sembunyikan item pribadi';

  @override
  String get privateModeLockHint => 'Klik kanan untuk mengunci sekarang';

  @override
  String get privateModeShowOnlyDescription =>
      'Hanya tampilkan aplikasi dan situs web yang ditandai pribadi, menggantikan tampilan harian Anda. Juga tersedia dari bilah judul.';

  @override
  String get privateModeSectionTitle => 'Mode Pribadi';

  @override
  String get privateModeSetPasswordTitle => 'Atur Kata Sandi';

  @override
  String get privateModeChangePasswordTitle => 'Ubah Kata Sandi';

  @override
  String get privateModePasswordDescription =>
      'Atur kata sandi untuk menyembunyikan aplikasi dan situs web yang ditandai pribadi hingga dibuka kuncinya.';

  @override
  String get privateModeSetPasswordAction => 'Atur Kata Sandi';

  @override
  String get privateModeChangePasswordAction => 'Ubah Kata Sandi';

  @override
  String get privateModePasswordEmpty => 'Kata sandi tidak boleh kosong';

  @override
  String get privateModePasswordMismatch => 'Kata sandi tidak cocok';

  @override
  String get privateModeIncludeInTotalsTitle =>
      'Sertakan Item Pribadi dalam Total';

  @override
  String get privateModeIncludeInTotalsDescription =>
      'Saat aktif, aplikasi dan situs web pribadi tetap dihitung dalam total harian Anda meskipun sedang disembunyikan.';

  @override
  String get privateModeSessionTimeoutTitle => 'Kunci Otomatis Setelah';

  @override
  String get privateModeSessionTimeoutDescription =>
      'Mode Pribadi otomatis mengunci kembali setelah sekian menit.';

  @override
  String get privateModeResetPasswordTitle => 'Reset Kata Sandi';

  @override
  String get privateModeResetPasswordDescription =>
      'Menghapus kata sandi Mode Pribadi Anda. Item yang sudah ditandai pribadi tetap berstatus pribadi sampai Anda mengatur kata sandi baru — tidak ada pemulihan kata sandi.';

  @override
  String get privateModeResetPasswordAction => 'Reset Kata Sandi';

  @override
  String get privateModeForgotPassword => 'Lupa kata sandi?';

  @override
  String get privateModeRecoveryTitle => 'Pulihkan Mode Pribadi';

  @override
  String get privateModeRecoveryTabBackupCode => 'Kode cadangan';

  @override
  String get privateModeRecoveryTabSecurityQuestion => 'Pertanyaan keamanan';

  @override
  String get privateModeBackupCodePlaceholder => 'XXXX-XXXX-XXXX-XXXX';

  @override
  String get privateModeSecurityAnswerPlaceholder => 'Jawaban Anda';

  @override
  String get privateModeRecoveryIncorrect => 'Tidak cocok. Silakan coba lagi.';

  @override
  String get privateModeRecoverySuccessTitle => 'Identitas terverifikasi';

  @override
  String get privateModeRecoverySuccessDescription =>
      'Kata sandi lama Anda telah dihapus. Buat kata sandi baru untuk melanjutkan — Anda juga akan mendapatkan kode cadangan dan pertanyaan keamanan baru.';

  @override
  String get privateModeSetupRecoveryTitle => 'Atur Pemulihan';

  @override
  String get privateModeBackupCodeGeneratedTitle => 'Kode cadangan Anda';

  @override
  String get privateModeBackupCodeWarning =>
      'Simpan kode ini di tempat yang aman. Kode ini hanya ditampilkan sekali, dan Anda akan membutuhkannya jika lupa kata sandi.';

  @override
  String get privateModeCopyBackupCode => 'Salin';

  @override
  String get privateModeBackupCodeCopied => 'Kode cadangan disalin';

  @override
  String get privateModeDownloadBackupCode => 'Unduh';

  @override
  String get privateModeSecurityQuestionLabel => 'Pertanyaan keamanan';

  @override
  String get privateModeSecurityAnswerLabel => 'Jawaban Anda';

  @override
  String get privateModeSecurityQuestionCustomOption =>
      'Tulis pertanyaan saya sendiri…';

  @override
  String get privateModeChooseSecurityQuestion => 'Pilih pertanyaan keamanan';

  @override
  String get privateModeSecurityAnswerEmpty => 'Jawaban tidak boleh kosong';

  @override
  String get privateModeIveSavedThis =>
      'Saya sudah menyimpan kode cadangan ini';

  @override
  String get privateModeRecoveryOptionsTitle => 'Opsi Pemulihan';

  @override
  String get privateModeRecoveryOptionsDescription =>
      'Buat ulang kode cadangan dan pertanyaan keamanan Anda tanpa mengubah kata sandi.';

  @override
  String get privateModeRegenerateRecoveryAction => 'Buat Ulang';

  @override
  String get privateModeQuestionPetName =>
      'Siapa nama hewan peliharaan pertama Anda?';

  @override
  String get privateModeQuestionBirthCity => 'Di kota mana Anda dilahirkan?';

  @override
  String get privateModeQuestionFirstSchool => 'Apa nama sekolah pertama Anda?';

  @override
  String get privateModeQuestionMotherMaidenName =>
      'Siapa nama gadis ibu Anda?';

  @override
  String get privateModeQuestionFavoriteBook => 'Apa buku favorit Anda?';

  @override
  String get privateModeNotSetUpDescription =>
      'Atur Mode Pribadi di Pengaturan untuk menjaga aplikasi dan situs web sensitif dari pandangan sehari-hari Anda.';

  @override
  String get privateModeGoToSettingsAction => 'Buka Pengaturan';

  @override
  String get privateModeLockedDescription =>
      'Buka kunci untuk melihat aplikasi dan situs web pribadi Anda.';

  @override
  String get privateModeUnlockedDescription =>
      'Aplikasi dan situs web yang Anda tandai pribadi.';

  @override
  String get privateModeNoItemsDescription =>
      'Belum ada aplikasi atau situs web pribadi yang dilacak. Tandai item sebagai pribadi dari detailnya untuk melihatnya di sini.';

  @override
  String get privateModeItemsCount => 'Item Pribadi';

  @override
  String get permissionBannerNotificationsDisabled =>
      'Notifikasi dinonaktifkan';

  @override
  String get permissionBannerSystemDesc =>
      'Aktifkan notifikasi di Pengaturan Sistem untuk menerima peringatan sesi fokus.';

  @override
  String get permissionBannerOpenSystemSettings => 'Buka Pengaturan Sistem';

  @override
  String get permissionBannerAppDesc =>
      'Aktifkan notifikasi di pengaturan aplikasi untuk menerima peringatan sesi fokus.';

  @override
  String get permissionBannerFocusDisabled => 'Notifikasi fokus dinonaktifkan';

  @override
  String get permissionBannerFocusDesc =>
      'Aktifkan notifikasi mode fokus di pengaturan untuk menerima peringatan sesi.';

  @override
  String get topWebsites => 'Situs Web Teratas';

  @override
  String get noWebsitesTrackedYet => 'Belum ada situs web yang dilacak';

  @override
  String get browserDetailBlockedTooltip =>
      'Batas harian tercapai – situs diblokir';

  @override
  String get browserDetailTimeToday => 'Waktu hari ini';

  @override
  String get browserDetailVisitsToday => 'Kunjungan hari ini';

  @override
  String get browserDetailDailyLimit => 'Batas harian';

  @override
  String get browserChartLegendTime => 'Waktu';

  @override
  String get browserChartLegendVisits => 'Kunjungan';

  @override
  String get blockingBehaviorTitle => 'Perilaku Pemblokiran';

  @override
  String get blockingBehaviorNotificationOnlyTitle => 'Hanya notifikasi';

  @override
  String get blockingBehaviorNotificationOnlySubtitle =>
      'Beri tahu Anda saat batas tercapai, tanpa tindakan lain.';

  @override
  String get blockingBehaviorSoftBlockTitle => 'Blokir lunak';

  @override
  String get blockingBehaviorSoftBlockSubtitle =>
      'Bawa Scolect ke depan dengan opsi untuk meminimalkan, keluar, tunda, atau buka blokir aplikasi.';

  @override
  String get blockingBehaviorHardBlockTitle => 'Blokir keras';

  @override
  String get blockingBehaviorHardBlockSubtitle =>
      'Sama seperti blokir lunak, dan juga langsung menyembunyikan aplikasi dari layar Anda.';

  @override
  String get blockingBehaviorNudgeNote =>
      'Catatan: Pemblokiran adalah dorongan, bukan penguncian permanen. Anda masih dapat membuka kembali aplikasi dari Dock atau taskbar.';

  @override
  String get aboutUpdateChecking => 'Memeriksa...';

  @override
  String get aboutUpdateCheckButton => 'Periksa Pembaruan';

  @override
  String get aboutUpdateCheckingProgress => 'Memeriksa pembaruan...';

  @override
  String get aboutUpdateUpToDate => 'Aplikasi Anda sudah versi terbaru';

  @override
  String get aboutUpdateFailed => 'Tidak dapat memeriksa pembaruan';

  @override
  String get aboutUpdateRetryPrompt =>
      'Ketuk \"Periksa Pembaruan\" untuk mencoba lagi';

  @override
  String get aboutUpdateScheduled => 'Pemeriksaan pembaruan dijadwalkan';

  @override
  String get updatePromptTitle => 'Pembaruan tersedia';

  @override
  String updatePromptVersion(String version) {
    return 'Scolect $version siap dipasang.';
  }

  @override
  String get updatePromptWhatsNew => 'Yang baru';

  @override
  String get updatePromptUpdateNow => 'Perbarui sekarang';

  @override
  String get updatePromptLater => 'Nanti';

  @override
  String get updatePromptDontShowAgain =>
      'Jangan tampilkan lagi sampai pembaruan berikutnya';

  @override
  String get aboutOpenSettingsFailed => 'Gagal membuka Pengaturan Sistem';

  @override
  String get onboardingWelcomeTitle => 'Selamat datang di Scolect';

  @override
  String get onboardingWelcomeDesc =>
      'Kendalikan waktu Anda. Scolect berjalan tanpa suara di latar belakang — melacak setiap aplikasi, setiap sesi, setiap menit.';

  @override
  String get onboardingEveryAppTitle => 'Setiap Aplikasi, Secara Otomatis';

  @override
  String get onboardingEveryAppDesc =>
      'Scolect memantau aplikasi latar depan dan mencatat berapa lama Anda menghabiskan waktu di setiap aplikasi — tanpa perlu menyalakan timer.';

  @override
  String get onboardingSeeTimeTitle => 'Lihat Ke Mana Waktu Anda Dihabiskan';

  @override
  String get onboardingSeeTimeDesc =>
      'Laporan harian dan mingguan yang intuitif menunjukkan aplikasi yang paling sering digunakan, total waktu layar, dan tren penggunaan.';

  @override
  String get onboardingSmartLimitsTitle => 'Batas & Peringatan Cerdas';

  @override
  String get onboardingSmartLimitsDesc =>
      'Atur batas waktu harian per aplikasi atau untuk total waktu layar. Dapatkan notifikasi sebelum Anda mencapai batas.';

  @override
  String get onboardingDeepFocusTitle => 'Mode Fokus Mendalam';

  @override
  String get onboardingDeepFocusDesc =>
      'Blokir aplikasi yang mengganggu selama sesi Pomodoro. Interval kerja dan istirahat dengan suara latar membantu Anda tetap fokus.';

  @override
  String get onboardingTrackBrowserTitle => 'Lacak Waktu Browser Juga';

  @override
  String get onboardingTrackBrowserDesc =>
      'Pasang ekstensi browser gratis untuk merekam waktu di situs web — bukan hanya aplikasi bawaan. Pantau semuanya dalam satu dasbor.';

  @override
  String get onboardingAllSetTitle => 'Semua Sudah Siap';

  @override
  String get onboardingAllSetDesc =>
      'Scolect siap melacak. Data Anda tetap sepenuhnya di perangkat — benar-benar pribadi, tidak pernah diunggah ke mana pun.';

  @override
  String get onboardingGetStarted => 'Mulai';

  @override
  String get onboardingNext => 'Berikutnya';

  @override
  String get onboardingGoToDashboard => 'Buka Dasbor';

  @override
  String get onboardingWorksInBrowserTitle =>
      'Bekerja Langsung di Browser Anda';

  @override
  String get onboardingWorksInBrowserDesc =>
      'Lacak aktivitas web secara otomatis saat Anda menjelajah. Tidak perlu aplikasi desktop untuk memulai.';

  @override
  String get onboardingUsageRightHereTitle => 'Penggunaan Anda, Tepat di Sini';

  @override
  String get onboardingUsageRightHereDesc =>
      'Lihat laporan harian dan mingguan terperinci tentang waktu yang dihabiskan di setiap situs web dalam grafik yang rapi.';

  @override
  String get onboardingSyncWithDesktopTitle =>
      'Sinkronkan dengan Aplikasi Desktop';

  @override
  String get onboardingSyncWithDesktopDesc =>
      'Terhubung secara mulus dengan aplikasi desktop Scolect untuk analitik gabungan aplikasi dan situs web.';

  @override
  String get onboarding100PrivateTitle => '100% Pribadi';

  @override
  String get onboarding100PrivateDesc =>
      'Semua data pelacakan disimpan secara lokal di browser dan di perangkat Anda. Tidak ada yang dikirim ke cloud.';

  @override
  String get onboardingBack => 'Kembali';

  @override
  String get onboardingSkip => 'Lewati';

  @override
  String get extAccessSectionTitle => 'Akses Ekstensi Browser';

  @override
  String get extAccessRequireTitle => 'Wajibkan persetujuan untuk browser';

  @override
  String get extAccessRequireDescription =>
      'Opsional. Saat aktif, setiap ekstensi browser harus disetujui di sini sebelum dapat menyinkronkan, sehingga program lain di komputer ini tidak dapat mengirim data ke Scolect. Versi ekstensi yang lebih lama tidak dapat disetujui dan akan berhenti menyinkronkan hingga diperbarui.';

  @override
  String get extAccessPendingTitle => 'Menunggu persetujuan';

  @override
  String get extAccessPendingDescription =>
      'Browser ini meminta untuk disinkronkan dengan Scolect.';

  @override
  String get extAccessApprovedTitle => 'Browser yang disetujui';

  @override
  String get extAccessNoneApproved =>
      'Belum ada browser yang disetujui. Buka ekstensi dan akan muncul di sini.';

  @override
  String get extAccessApprove => 'Setujui';

  @override
  String get extAccessDeny => 'Tolak';

  @override
  String get extAccessRevoke => 'Cabut';

  @override
  String get extAccessUnknownBrowser => 'Browser tidak dikenal';

  @override
  String get extAccessAllowDeniedAgain =>
      'Izinkan browser yang ditolak bertanya lagi';

  @override
  String extAccessBlockedNotice(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count upaya sinkronisasi tanpa izin diblokir sejak peluncuran',
    );
    return '$_temp0';
  }

  @override
  String get extAccessBannerTitle =>
      'Browser ingin menyinkronkan dengan Scolect';

  @override
  String extAccessBannerBody(String name) {
    return '$name sedang menunggu persetujuan Anda.';
  }

  @override
  String get pfTitle => 'Filter Privasi';

  @override
  String get pfDescription =>
      'Keluarkan aplikasi dan situs web tertentu dari data pelacakan Anda. Aturan berupa ekspresi reguler yang dicocokkan dengan nama aplikasi dan domain situs web. Riwayat yang sudah dicatat tidak diubah.';

  @override
  String get pfAddRule => 'Tambah aturan';

  @override
  String get pfEditRule => 'Edit aturan';

  @override
  String get pfNoRules => 'Belum ada aturan.';

  @override
  String get pfPatternLabel => 'Pola (ekspresi reguler)';

  @override
  String get pfPatternHint => 'cth. bank|vault';

  @override
  String get pfAppliesTo => 'Berlaku untuk';

  @override
  String get pfTargetApps => 'Aplikasi';

  @override
  String get pfTargetWebsites => 'Situs web';

  @override
  String get pfTargetBoth => 'Aplikasi dan situs web';

  @override
  String get pfActionLabel => 'Tindakan';

  @override
  String get pfActionExclude => 'Jangan lacak';

  @override
  String get pfActionRedact => 'Lacak dengan nama lain';

  @override
  String get pfReplacementLabel => 'Nama untuk dicatat sebagai gantinya';

  @override
  String get pfReplacementHint => 'Disunting';

  @override
  String get pfErrorEmpty => 'Masukkan pola.';

  @override
  String get pfErrorInvalid => 'Ini bukan ekspresi reguler yang valid.';

  @override
  String get pfErrorTooLong => 'Pola terlalu panjang (maksimal 200 karakter).';

  @override
  String get pfRuleSummaryExclude => 'Tidak dilacak';

  @override
  String pfRuleSummaryRedact(String name) {
    return 'Dicatat sebagai \"$name\"';
  }

  @override
  String get crTitle => 'Aturan Kategori';

  @override
  String get crDescription =>
      'Urutkan aplikasi ke dalam kategori secara otomatis. Aturan pertama yang cocok menang dan mengesampingkan daftar bawaan. Pola berupa ekspresi reguler yang dicocokkan dengan nama aplikasi.';

  @override
  String get crCategoryLabel => 'Kategori';

  @override
  String get crCategoryHint => 'Pilih satu atau ketik milik Anda sendiri';

  @override
  String get crErrorCategory => 'Pilih kategori.';

  @override
  String get crApplyExisting => 'Terapkan ke aplikasi yang ada';

  @override
  String crApplyResult(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aplikasi dikategorikan ulang',
      zero: 'Tidak ada aplikasi yang perlu diubah',
    );
    return '$_temp0';
  }

  @override
  String get crMoveUp => 'Pindah ke atas';

  @override
  String get crMoveDown => 'Pindah ke bawah';

  @override
  String get crHintTitle => 'Banyak waktu Anda belum dikategorikan';

  @override
  String crHintBody(int percent, String apps) {
    return '$percent% dari 7 hari terakhir berada di aplikasi tanpa kategori, sebagian besar $apps. Aturan kategori dapat mengurutkannya untuk Anda.';
  }

  @override
  String get crHintAction => 'Tambah aturan';

  @override
  String get crHintDismiss => 'Tutup';

  @override
  String get wtSectionTitle => 'Judul Jendela';

  @override
  String get wtToggleTitle => 'Rekam judul jendela';

  @override
  String get wtToggleDescription =>
      'Ingat jendela mana yang Anda gunakan, seperti judul dokumen atau halaman, yang diambil sampelnya sekitar satu menit sekali. Judul tetap ada di perangkat ini, mengikuti filter privasi Anda, dan hanya 15 judul terlama per aplikasi per hari yang disimpan. Nonaktif secara default.';

  @override
  String get wtClearTitle => 'Hapus judul yang disimpan';

  @override
  String get wtClearDescription =>
      'Menghapus setiap judul jendela yang direkam. Total penggunaan Anda tidak terpengaruh.';

  @override
  String get wtClearAction => 'Hapus judul';

  @override
  String wtCleared(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Judul dihapus dari $count catatan',
      zero: 'Tidak ada judul tersimpan yang ditemukan',
    );
    return '$_temp0';
  }

  @override
  String get wtTopWindows => 'Jendela teratas (7 hari terakhir)';

  @override
  String get wtOther => 'Jendela lainnya';

  @override
  String get insTitle => 'Wawasan';

  @override
  String get insTrendsTitle => 'Minggu ini vs minggu lalu';

  @override
  String get insThisWeek => 'Minggu ini';

  @override
  String get insLastWeek => 'Minggu lalu';

  @override
  String get insByCategory => 'Berdasarkan kategori';

  @override
  String get insBiggestChanges => 'Perubahan terbesar';

  @override
  String get insNoData => 'Data belum cukup.';

  @override
  String get insHeatmapTitle => 'Aktivitas harian, 26 minggu terakhir';

  @override
  String insHeatmapTip(String date, String time) {
    return '$date: $time';
  }

  @override
  String get insLess => 'Kurang';

  @override
  String get insMore => 'Lebih';

  @override
  String insLastWeekValue(String time) {
    return 'Lalu: $time';
  }

  @override
  String get insConsistency => 'Konsistensi';

  @override
  String insDaysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hari',
      one: '1 hari',
    );
    return '$_temp0';
  }

  @override
  String insAvgPerActiveDay(String time) {
    return 'Rata-rata $time / hari aktif';
  }

  @override
  String get insSelectedDay => 'Hari terpilih';

  @override
  String insAppsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count aplikasi',
      one: '1 aplikasi',
    );
    return '$_temp0';
  }

  @override
  String get insIdle => 'Diam';

  @override
  String get insLive => 'LANGSUNG';

  @override
  String insTodayValue(String time) {
    return 'Hari ini: $time';
  }

  @override
  String insActiveDaysSummary(int days, String time) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days hari aktif',
      one: '1 hari aktif',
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
      other: '$count jendela cocok',
      one: '1 jendela cocok',
    );
    return '$_temp0';
  }

  @override
  String insShowingFirst(int shown, int total) {
    return 'Menampilkan $shown pertama dari $total';
  }

  @override
  String get insHighlightsTitle => 'Sorotan';

  @override
  String insHlWeekUp(int pct) {
    return 'Waktu layar naik $pct% dibanding minggu lalu';
  }

  @override
  String insHlWeekDown(int pct) {
    return 'Waktu layar turun $pct% dibanding minggu lalu';
  }

  @override
  String insHlDriver(String app, String delta) {
    return '$app menjadi penyebab utama perubahan ($delta)';
  }

  @override
  String insHlStreakGoal(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hari berturut-turut di bawah batas harian',
      one: '1 hari berturut-turut di bawah batas harian',
    );
    return '$_temp0';
  }

  @override
  String insHlStreakActive(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hari berturut-turut dengan aktivitas',
      one: '1 hari berturut-turut dengan aktivitas',
    );
    return '$_temp0';
  }

  @override
  String insHlPeak(String hour) {
    return 'Anda paling aktif sekitar jam $hour';
  }

  @override
  String insHlWeekday(String weekday) {
    return '$weekday adalah hari tersibuk Anda';
  }

  @override
  String insHlFocus(int pct) {
    return '$pct% waktu Anda minggu ini dihabiskan pada aplikasi produktif';
  }

  @override
  String insHlLate(String time) {
    return 'Anda menghabiskan $time larut malam minggu ini';
  }

  @override
  String get insPatternTitle => 'Waktu paling aktif';

  @override
  String get insPeakHour => 'Jam puncak';

  @override
  String get insBusiestWeekday => 'Hari kerja tersibuk';

  @override
  String insAvgPerDay(String time) {
    return 'Rata-rata $time per hari';
  }

  @override
  String get insRecordsTitle => 'Rangkaian dan rekor';

  @override
  String get insCurrentStreak => 'Rangkaian saat ini';

  @override
  String get insLongestStreak => 'Rangkaian terpanjang';

  @override
  String get insBusiestDay => 'Hari tersibuk';

  @override
  String get insLightestDay => 'Hari paling ringan';

  @override
  String get insBusiestWeek => 'Minggu tersibuk';

  @override
  String insStreakGoalNote(String time) {
    return 'Menghitung hari di bawah batas harian $time Anda.';
  }

  @override
  String get insStreakActiveNote =>
      'Menghitung hari dengan aktivitas apa pun. Aktifkan batas keseluruhan di Peringatan & Batas untuk menghitung hari berdasarkan target.';

  @override
  String insGoalProgress(int hit, int total) {
    return 'Di bawah batas Anda $hit dari $total hari pada minggu terakhir';
  }

  @override
  String get insFocusTitle => 'Fokus vs lainnya';

  @override
  String get insProductive => 'Produktif';

  @override
  String get insOtherApps => 'Semua lainnya';

  @override
  String insFocusShare(int pct) {
    return '$pct% produktif';
  }

  @override
  String get insHabitsTitle => 'Kebiasaan penggunaan';

  @override
  String get insAvgSession => 'Waktu rata-rata per buka';

  @override
  String get insOpensPerHour => 'Buka per jam aktif';

  @override
  String get insLongestBlock => 'Sesi terpanjang';

  @override
  String insLongestBlockValue(String time, String app) {
    return '$time di $app';
  }

  @override
  String get insLateNight => 'Larut malam (23.00 hingga 05.00)';

  @override
  String get insVsLastWeek => 'vs minggu lalu';

  @override
  String get insAppTrendsTitle => 'Aplikasi teratas, 4 minggu terakhir';

  @override
  String insWeeksAgo(int count) {
    return '${count}m lalu';
  }

  @override
  String get insTrackedVsLoggedTitle => 'Dilacak vs dicatat';

  @override
  String get insTracked => 'Waktu aplikasi';

  @override
  String get insLogged => 'Dicatat manual';

  @override
  String get insNothingLogged =>
      'Tidak ada yang dicatat dalam 7 hari terakhir.';

  @override
  String get insDevicesTitle => 'Berdasarkan perangkat';

  @override
  String get insTopWindowsTitle => 'Jendela paling sering digunakan minggu ini';

  @override
  String get insFirstApp => 'Aplikasi pertama hari ini';

  @override
  String get insLastApp => 'Aplikasi terakhir hari ini';

  @override
  String get insNow => 'Sekarang';

  @override
  String get insStreakAtRecord => 'Anda berada di rangkaian terpanjang Anda';

  @override
  String insStreakToRecord(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hari lagi untuk memecahkan rekor Anda',
      one: '1 hari lagi untuk memecahkan rekor Anda',
    );
    return '$_temp0';
  }

  @override
  String get insTimelineTitle => 'Linimasa hari';

  @override
  String get insTimelineOther => 'Aplikasi lainnya';

  @override
  String get insTimelineEmpty =>
      'Tidak ada aktivitas yang tercatat untuk hari ini.';

  @override
  String get insPrevDay => 'Hari sebelumnya';

  @override
  String get insNextDay => 'Hari berikutnya';

  @override
  String get insSearchTitle => 'Cari judul jendela';

  @override
  String get insSearchHint => 'Cari nama dokumen, halaman, atau proyek';

  @override
  String get insSearchDisabled =>
      'Belum ada judul jendela yang direkam. Anda dapat mengaktifkan perekaman di Pengaturan > Judul Jendela.';

  @override
  String get insSearchNoResults =>
      'Tidak ada jendela yang cocok dalam 30 hari terakhir.';

  @override
  String get tlTitle => 'Catatan waktu';

  @override
  String get tlHint => 'Apa yang sedang Anda kerjakan?';

  @override
  String get tlStart => 'Mulai';

  @override
  String get tlStop => 'Hentikan';

  @override
  String get tlDiscard => 'Buang';

  @override
  String get tlAddEntry => 'Tambah entri';

  @override
  String get tlToday => 'Hari ini';

  @override
  String get tlThisWeek => 'Minggu ini';

  @override
  String get tlNothingToday => 'Belum ada yang dicatat hari ini.';

  @override
  String get tlDescription =>
      'Catat waktu yang tidak dilacak secara otomatis, seperti rapat atau membaca. Waktu ini disimpan terpisah dari waktu aplikasi, sehingga tidak ada yang dihitung dua kali.';

  @override
  String get tlDurationLabel => 'Durasi';

  @override
  String get tlHours => 'jam';

  @override
  String get tlMinutes => 'menit';

  @override
  String get tlDateLabel => 'Tanggal';

  @override
  String get tlErrorLabel => 'Masukkan apa yang Anda kerjakan.';

  @override
  String get tlErrorDuration => 'Masukkan durasi lebih dari nol.';

  @override
  String get clTitle => 'Batas Kategori';

  @override
  String get clDescription =>
      'Dapatkan peringatan saat waktu gabungan dalam suatu kategori melampaui batas harian. Ini hanya peringatan; aplikasi tidak diblokir.';

  @override
  String get clAdd => 'Tambah batasan';

  @override
  String get clEdit => 'Edit batasan';

  @override
  String get clLimitLabel => 'Batas harian';

  @override
  String get clErrorLimit => 'Masukkan batasan lebih dari nol.';

  @override
  String get clErrorCategory => 'Pilih kategori.';

  @override
  String get clActionLabel => 'Saat batas tercapai';

  @override
  String get clActionAlert => 'Hanya beri peringatan';

  @override
  String get clActionSoft => 'Blokir lunak (bisa diabaikan)';

  @override
  String get clActionHard => 'Blokir keras';

  @override
  String get clExcludedLabel => 'Aplikasi yang dikecualikan';

  @override
  String get clExcludedAdd => 'Kecualikan aplikasi dari batas ini';

  @override
  String get clExcludedHint =>
      'Aplikasi ini tidak dihitung dalam batas ini dan tidak pernah diblokir olehnya.';

  @override
  String get cvTitle => 'Visibilitas Kategori';

  @override
  String get cvDescription =>
      'Jadikan semua aplikasi dan situs dalam kategori bersifat privat atau tersembunyi. Item privat hanya tampil saat mode privat terbuka. Item tersembunyi tidak ditampilkan dan tidak dilacak. Pengaturan per item tetap tersimpan, jadi mengembalikan ke Normal memulihkan semuanya.';

  @override
  String get cvNormal => 'Normal';

  @override
  String get cvPrivate => 'Privat';

  @override
  String get cvHidden => 'Tersembunyi';

  @override
  String get cvAdd => 'Tambah kategori';

  @override
  String get ddTitle => 'Ringkasan Harian';

  @override
  String get ddToggleTitle => 'Ringkasan harian';

  @override
  String get ddToggleDescription =>
      'Pemberitahuan yang merangkum hari Anda setelah jam yang dipilih berlalu. Aplikasi privat tidak disertakan.';

  @override
  String get ddHourLabel => 'Kirim setelah';

  @override
  String get dsTitle => 'Sinkronisasi Perangkat';

  @override
  String get dsDescription =>
      'Bagikan penggunaan Anda dengan komputer lain melalui folder yang sudah disinkronkan oleh Dropbox, iCloud Drive, atau Syncthing. Setiap perangkat hanya menulis filenya sendiri, dan data perangkat lain ditampilkan di Wawasan tanpa tercampur dengan milik Anda. Aplikasi privat, situs web, dan judul jendela tidak pernah dibagikan. Menonaktifkan sinkronisasi akan menghapus file perangkat ini dari folder.';

  @override
  String get dsToggle => 'Sinkronkan melalui folder';

  @override
  String get dsFolder => 'Folder sinkronisasi';

  @override
  String get dsNoFolder => 'Belum ada folder yang dipilih';

  @override
  String get dsChooseFolder => 'Pilih folder';

  @override
  String get dsDeviceName => 'Nama perangkat ini';

  @override
  String get dsSyncNow => 'Sinkronkan sekarang';

  @override
  String get dsNeverSynced => 'Belum disinkronkan';

  @override
  String dsLastSynced(String time) {
    return 'Terakhir disinkronkan $time';
  }

  @override
  String get dsOtherDevices => 'Perangkat lainnya';

  @override
  String get dsNoOthers =>
      'Belum ada perangkat lain yang ditemukan. Aktifkan sinkronisasi di komputer Anda yang lain dan pilih folder yang sama.';

  @override
  String dsPeerUpdated(String name, String time) {
    return '$name · diperbarui $time';
  }

  @override
  String dsError(String error) {
    return 'Masalah sinkronisasi: $error';
  }

  @override
  String get insThisDevice => 'Perangkat ini';

  @override
  String get insAllDevices => 'Semua perangkat';

  @override
  String insTimelineUnplaced(String time) {
    return '$time hari ini tidak ditampilkan di atas karena tidak ada waktu harian yang dicatat untuknya.';
  }

  @override
  String get mcpEnableTitle => 'Izinkan asisten AI terhubung';

  @override
  String mcpStatusError(String error) {
    return 'Tidak dapat memulai: $error';
  }

  @override
  String get mcpPortTitle => 'Port';

  @override
  String get mcpPortDescription =>
      'Asisten terhubung ke port ini. Ubah jika program lain sudah memakainya.';

  @override
  String get mcpPickFreePort => 'Pilih port kosong';

  @override
  String get mcpAutoOffTitle => 'Matikan otomatis';

  @override
  String get mcpAutoOffDescription =>
      'Mematikan server setelah beberapa waktu agar tidak tertinggal menyala.';

  @override
  String get mcpAutoOffNever => 'Tidak pernah';

  @override
  String get mcpAutoOff30m => 'Setelah 30 menit';

  @override
  String get mcpAutoOff1h => 'Setelah 1 jam';

  @override
  String get mcpAutoOff8h => 'Setelah 8 jam';

  @override
  String get mcpClientsTitle => 'Asisten';

  @override
  String get mcpClientsEmpty =>
      'Belum ada asisten. Tambahkan satu untuk mendapatkan token koneksi.';

  @override
  String get mcpAddClient => 'Tambah asisten';

  @override
  String mcpClientLastUsed(String when) {
    return 'Terakhir digunakan $when';
  }

  @override
  String get mcpClientNeverUsed => 'Belum pernah digunakan';

  @override
  String get mcpClientLimitReached =>
      'Anda dapat menambahkan hingga 10 asisten.';

  @override
  String get mcpRevoke => 'Cabut';

  @override
  String get mcpNewToken => 'Token baru';

  @override
  String get mcpCreate => 'Buat';

  @override
  String get mcpCancel => 'Batal';

  @override
  String get mcpDone => 'Selesai';

  @override
  String get mcpCopy => 'Salin';

  @override
  String get mcpCopied => 'Disalin';

  @override
  String get mcpScopeRangeTitle => 'Riwayat';

  @override
  String get mcpScopeRangeDescription =>
      'Seberapa jauh asisten dapat melihat ke belakang.';

  @override
  String get mcpRange7 => '7 hari terakhir';

  @override
  String get mcpRange30 => '30 hari terakhir';

  @override
  String get mcpRange90 => '90 hari terakhir';

  @override
  String get mcpRange365 => 'Setahun terakhir';

  @override
  String get mcpRangeAll => 'Semua riwayat';

  @override
  String get mcpScopeApps => 'Penggunaan aplikasi';

  @override
  String get mcpScopeWebsites => 'Penggunaan situs web';

  @override
  String get mcpScopeFocus => 'Sesi fokus';

  @override
  String get mcpScopeLimits => 'Batas';

  @override
  String get mcpScopeTitles => 'Judul jendela';

  @override
  String get mcpScopeTitlesDescription =>
      'Judul dapat berisi teks pribadi. Memerlukan pelacakan judul jendela diaktifkan.';

  @override
  String get mcpScopeHidden => 'Item tersembunyi';

  @override
  String get mcpScopeHiddenDescription =>
      'Sertakan aplikasi dan situs yang Anda sembunyikan dari daftar.';

  @override
  String get mcpPrivateNote =>
      'Item yang Anda tandai pribadi tidak pernah dibagikan kepada asisten.';

  @override
  String get mcpToolsTitle => 'Alat';

  @override
  String get mcpToolsDescription =>
      'Matikan alat yang tidak ingin digunakan asisten. Alat yang dimatikan disembunyikan dari mereka.';

  @override
  String get mcpActivityTitle => 'Aktivitas terbaru';

  @override
  String get mcpActivityEmpty => 'Belum ada permintaan.';

  @override
  String get mcpActivityClear => 'Hapus';

  @override
  String get mcpActivityKeep => 'Simpan log aktivitas';

  @override
  String get mcpConnectDescription =>
      'Pilih asisten, lalu salin pengaturan untuk alat Anda.';

  @override
  String get mcpConnectCodex => 'Codex (config.toml)';

  @override
  String get mcpConnectClaudeCode => 'Claude Code (terminal)';

  @override
  String get mcpConnectGeneric => 'Klien lain (JSON)';

  @override
  String get mcpConnectDesktopNote =>
      'Claude Desktop tidak dapat menjangkau server lokal lewat URL, jadi memakai ekstensi kecil. Simpan, buka file untuk memasangnya, dan tempel token saat diminta.';

  @override
  String get mcpToolStateOff => 'Mati';

  @override
  String get mcpToolStateAsk => 'Tanya saya';

  @override
  String get mcpToolStateOn => 'Izinkan';

  @override
  String get mcpToolsWriteTitle => 'Alat yang membuat perubahan';

  @override
  String get mcpChangesTitle => 'Perubahan oleh asisten';

  @override
  String get mcpChangesEmpty => 'Belum ada perubahan.';

  @override
  String get mcpUndo => 'Urungkan';

  @override
  String get mcpUndone => 'Diurungkan';

  @override
  String get mcpApprovalTitle => 'Asisten ingin membuat perubahan';

  @override
  String mcpApprovalFrom(String client) {
    return 'Dari $client';
  }

  @override
  String get mcpApprovalAllowOnce => 'Izinkan sekali';

  @override
  String get mcpApprovalAllowSession => 'Izinkan 30 menit';

  @override
  String get mcpApprovalDeny => 'Tolak';

  @override
  String get mcpOriginsTitle => 'Origin web yang diizinkan';

  @override
  String get mcpOriginsDescription =>
      'Lanjutan. Halaman web diblokir secara default. Tambahkan origin seperti https://example.com hanya jika alat berbasis browser perlu terhubung.';

  @override
  String get mcpOriginsInvalid =>
      'Gunakan origin seperti https://example.com, dipisahkan koma.';

  @override
  String get mcpBundleSave => 'Simpan ekstensi Claude Desktop';

  @override
  String mcpBundleSaved(String path) {
    return 'Disimpan di $path';
  }

  @override
  String mcpBundleFailed(String error) {
    return 'Tidak dapat menyimpan ekstensi: $error';
  }

  @override
  String mcpChangeLimit(String name, String limit, String previous) {
    return 'Atur batas harian “$name” menjadi $limit (sekarang: $previous)';
  }

  @override
  String mcpChangeOverall(String limit, String previous) {
    return 'Atur batas harian keseluruhan menjadi $limit (sekarang: $previous)';
  }

  @override
  String mcpChangeCategory(String name, String from, String to) {
    return 'Pindahkan “$name” dari “$from” ke “$to”';
  }

  @override
  String mcpChangeRule(String text, String category) {
    return 'Tambah aturan: aplikasi yang mengandung “$text” masuk ke “$category”';
  }

  @override
  String get mcpChangeFocusStart => 'Mulai sesi fokus';

  @override
  String get mcpChangeFocusPause => 'Jeda timer fokus';

  @override
  String get mcpChangeFocusResume => 'Lanjutkan timer fokus';

  @override
  String get mcpChangeFocusStop => 'Hentikan sesi fokus (progres akan direset)';

  @override
  String get mcpUndoStaleLimit =>
      'Batas telah diubah lagi sejak itu, jadi dibiarkan apa adanya.';

  @override
  String get mcpUndoStaleCategory =>
      'Kategori telah diubah lagi sejak itu, jadi dibiarkan apa adanya.';

  @override
  String get mcpUndoRuleGone => 'Aturan sudah dihapus.';

  @override
  String get mcpUndoFailed => 'Tidak dapat mengurungkan perubahan ini.';

  @override
  String get mcpToolGetServerInfo => 'Info akses';

  @override
  String get mcpToolGetScreenTimeSummary => 'Ringkasan waktu layar';

  @override
  String get mcpToolGetDailyTotals => 'Total harian';

  @override
  String get mcpToolGetTopApps => 'Aplikasi teratas';

  @override
  String get mcpToolGetAppDetails => 'Detail aplikasi';

  @override
  String get mcpToolGetTopWebsites => 'Situs teratas';

  @override
  String get mcpToolGetWebsiteDetails => 'Detail situs';

  @override
  String get mcpToolGetCategoryBreakdown => 'Rincian kategori';

  @override
  String get mcpToolComparePeriods => 'Bandingkan dengan periode sebelumnya';

  @override
  String get mcpToolGetLimitsStatus => 'Status batas';

  @override
  String get mcpToolGetFocusStats => 'Statistik fokus';

  @override
  String get mcpToolListCategories => 'Kategori';

  @override
  String get mcpToolGetWindowTitles => 'Judul jendela';

  @override
  String get mcpToolSetAppLimit => 'Atur batas aplikasi';

  @override
  String get mcpToolSetSiteLimit => 'Atur batas situs web';

  @override
  String get mcpToolSetOverallLimit => 'Atur batas harian keseluruhan';

  @override
  String get mcpToolSetCategory => 'Ubah kategori';

  @override
  String get mcpToolAddCategoryRule => 'Tambah aturan kategori';

  @override
  String get mcpToolControlFocus => 'Kontrol timer fokus';

  @override
  String get mcpToolListBrowsers => 'Browser';

  @override
  String get mcpToolGetUsagePatterns => 'Pola penggunaan';

  @override
  String get mcpToolGetFocusStatus => 'Status timer fokus';

  @override
  String get mcpToolListCategoryRules => 'Aturan kategori';

  @override
  String mcpChangeHide(String name) {
    return 'Sembunyikan “$name” dari daftar Anda';
  }

  @override
  String get mcpUndoStaleVisibility =>
      'Sudah tidak disembunyikan, jadi tidak ada yang diubah.';

  @override
  String get mcpToolGetStreaks => 'Rentetan hari';

  @override
  String get mcpToolHideItem => 'Sembunyikan aplikasi atau situs';

  @override
  String get mcpToolSearchItems => 'Cari aplikasi dan situs web';

  @override
  String get mcpToolGetAlertSettings => 'Pengaturan peringatan';

  @override
  String get mcpToolExportUsageCsv => 'Ekspor penggunaan sebagai CSV';

  @override
  String get mcpToolListCategoryLimits => 'Batas kategori';

  @override
  String get mcpToolGetCategoryVisibility => 'Visibilitas kategori';

  @override
  String get mcpToolListPrivacyFilters => 'Filter privasi';

  @override
  String get mcpToolGetTrackingSettings => 'Pengaturan pelacakan';

  @override
  String get mcpToolGetFocusSettings => 'Pengaturan fokus';

  @override
  String get mcpToolGetDailyDigest => 'Ringkasan harian';

  @override
  String get mcpToolGetInsights => 'Wawasan';

  @override
  String get mcpToolGetHabitProfile => 'Profil kebiasaan';

  @override
  String get mcpToolGetWeeklyStory => 'Cerita mingguan';

  @override
  String get mcpToolGetManualLog => 'Catatan waktu manual';

  @override
  String get mcpToolListDevices => 'Perangkat lain';

  @override
  String get mcpToolGetDeviceUsage => 'Penggunaan di perangkat lain';

  @override
  String get mcpToolGetExtensionStatus => 'Status ekstensi browser';

  @override
  String get mcpToolListBlockedSites => 'Situs yang diblokir';

  @override
  String get mcpToolSetCategoryLimit => 'Atur batas kategori';

  @override
  String get mcpToolDeleteCategoryLimit => 'Hapus batas kategori';

  @override
  String get mcpToolExcludeFromCategoryLimit =>
      'Kecualikan aplikasi dari batas kategori';

  @override
  String get mcpToolAddManualEntry => 'Catat waktu manual';

  @override
  String get mcpToolDeleteManualEntry => 'Hapus catatan waktu manual';

  @override
  String get mcpToolStartStopwatch => 'Mulai stopwatch';

  @override
  String get mcpToolStopStopwatch => 'Hentikan stopwatch';

  @override
  String get mcpToolSetFocusSettings => 'Ubah pengaturan fokus';

  @override
  String get mcpToolSetAlertSettings => 'Ubah pengaturan peringatan';

  @override
  String get mcpToolSetNotificationTypes => 'Ubah jenis notifikasi';

  @override
  String get mcpToolSetDailyDigest => 'Ubah ringkasan harian';

  @override
  String get mcpToolUpdateCategoryRule => 'Edit aturan kategori';

  @override
  String get mcpToolDeleteCategoryRule => 'Hapus aturan kategori';

  @override
  String get mcpToolMoveCategoryRule => 'Urutkan ulang aturan kategori';

  @override
  String get mcpToolCreateCategory => 'Buat kategori';

  @override
  String get mcpToolRenameItem => 'Ubah nama aplikasi atau situs web';

  @override
  String get mcpToolSetCategoryVisibility =>
      'Jadikan kategori pribadi atau tersembunyi';

  @override
  String get mcpToolMarkPrivate =>
      'Tandai aplikasi atau situs web sebagai pribadi';

  @override
  String get mcpToolRenameBrowser => 'Ubah nama browser';

  @override
  String get mcpToolDismissInsight => 'Tutup wawasan';

  @override
  String get mcpToolSetBlockingBehavior =>
      'Atur apa yang terjadi saat batas tercapai';

  @override
  String get mcpToolSetIdleTimeout => 'Atur batas waktu tidak aktif';

  @override
  String mcpChangeCatLimit(String category, String limit, String previous) {
    return 'Atur batas $limit per hari untuk kategori “$category” (saat ini: $previous)';
  }

  @override
  String mcpChangeCatLimitSoft(String category, String limit, String previous) {
    return 'Atur batas lunak $limit per hari untuk kategori “$category” (overlay yang bisa ditutup; saat ini: $previous)';
  }

  @override
  String mcpChangeCatLimitDelete(String category) {
    return 'Hapus batas harian untuk kategori “$category”';
  }

  @override
  String mcpChangeCatLimitExclude(String name, String category) {
    return 'Kecualikan “$name” dari batas kategori “$category”';
  }

  @override
  String mcpChangeCatLimitInclude(String name, String category) {
    return 'Sertakan kembali “$name” dalam batas kategori “$category”';
  }

  @override
  String mcpChangeManualAdd(String minutes, String label) {
    return 'Catat $minutes sebagai “$label” di catatan waktu manual';
  }

  @override
  String mcpChangeManualDelete(String label) {
    return 'Hapus catatan waktu manual “$label”';
  }

  @override
  String mcpChangeStopwatchStart(String label) {
    return 'Mulai stopwatch untuk “$label”';
  }

  @override
  String mcpChangeStopwatchStop(String label) {
    return 'Hentikan stopwatch “$label” dan catat waktunya';
  }

  @override
  String mcpChangeFocusSettings(String details) {
    return 'Ubah pengaturan fokus: $details';
  }

  @override
  String mcpChangeAlertSettings(String details) {
    return 'Ubah pengaturan peringatan: $details';
  }

  @override
  String mcpChangeNotificationTypes(String details) {
    return 'Ubah notifikasi: $details';
  }

  @override
  String mcpChangeDigestSet(String hour) {
    return 'Aktifkan ringkasan harian pada $hour';
  }

  @override
  String get mcpChangeDigestOff => 'Matikan ringkasan harian';

  @override
  String mcpChangeIdle(String seconds) {
    return 'Anggap saya tidak aktif setelah $seconds tanpa input';
  }

  @override
  String get mcpChangeBlockingSoft =>
      'Saat batas tercapai, tampilkan overlay yang bisa ditutup';

  @override
  String get mcpChangeBlockingNone =>
      'Saat batas tercapai, hanya ingatkan saya';

  @override
  String mcpChangeRuleUpdate(String text, String category) {
    return 'Ubah aturan kategori untuk “$text”: sekarang masuk ke “$category”';
  }

  @override
  String mcpChangeRuleEnable(String text) {
    return 'Aktifkan aturan kategori untuk “$text”';
  }

  @override
  String mcpChangeRuleDisable(String text) {
    return 'Matikan aturan kategori untuk “$text”';
  }

  @override
  String mcpChangeRuleDelete(String text) {
    return 'Hapus aturan kategori untuk “$text”';
  }

  @override
  String mcpChangeRuleMove(String text, String position) {
    return 'Pindahkan aturan kategori untuk “$text” ke posisi $position';
  }

  @override
  String mcpChangeCategoryCreate(String name) {
    return 'Buat kategori “$name”';
  }

  @override
  String mcpChangeItemRename(String name, String newName) {
    return 'Ubah nama “$name” menjadi “$newName”';
  }

  @override
  String mcpChangeVisibilityPrivate(String category) {
    return 'Jadikan kategori “$category” pribadi';
  }

  @override
  String mcpChangeVisibilityHidden(String category) {
    return 'Sembunyikan kategori “$category”';
  }

  @override
  String mcpChangeMarkPrivate(String name) {
    return 'Tandai “$name” sebagai pribadi';
  }

  @override
  String mcpChangeBrowserRename(String oldName, String newName) {
    return 'Ubah nama browser “$oldName” menjadi “$newName”';
  }

  @override
  String mcpChangeInsightDismiss(String title) {
    return 'Tutup wawasan “$title”';
  }

  @override
  String get mcpChangeFocusShortBreak => 'Mulai istirahat singkat';

  @override
  String get mcpChangeFocusLongBreak => 'Mulai istirahat panjang';

  @override
  String get mcpUndoStaleValue =>
      'Sudah diubah sejak itu, jadi tidak ada yang dikembalikan.';

  @override
  String get mcpScopeManual => 'Catatan waktu manual';

  @override
  String get mcpScopeManualDescription =>
      'Label yang Anda ketik untuk waktu yang dicatat sendiri. Mati secara bawaan.';

  @override
  String get mcpScopeDevices => 'Perangkat lain';

  @override
  String get mcpScopeDevicesDescription =>
      'Penggunaan yang dibagikan komputer Anda yang lain lewat sinkronisasi perangkat. Mati secara bawaan.';

  @override
  String get mcpCompactToolsTitle => 'Daftar alat ringkas';

  @override
  String get mcpCompactToolsDescription =>
      'Menampilkan daftar singkat grup alat kepada asisten, bukan semua alat, sehingga menghemat banyak konteks. Mereka mencari alat yang dibutuhkan. Matikan jika asisten Anda kesulitan menemukan alat.';

  @override
  String mcpRevokeConfirmTitle(String client) {
    return 'Hapus $client?';
  }

  @override
  String mcpRevokeConfirmBody(String client) {
    return '$client langsung kehilangan akses dan tokennya berhenti berfungsi.';
  }

  @override
  String mcpNewTokenConfirmTitle(String client) {
    return 'Buat token baru untuk $client?';
  }

  @override
  String mcpNewTokenConfirmBody(String client) {
    return 'Token saat ini langsung berhenti berfungsi. Anda perlu memberikan yang baru kepada $client.';
  }

  @override
  String mcpApprovalCountdown(int seconds) {
    return 'Kedaluwarsa dalam $seconds dtk';
  }

  @override
  String mcpApprovalQueue(int current, int total) {
    return 'Permintaan $current dari $total';
  }

  @override
  String get mcpApprovalSessionNote =>
      '\"Izinkan selama 30 menit\" hanya mencakup jenis perubahan ini dari asisten ini.';

  @override
  String get mcpApprovalCareful =>
      'Ini mengubah cara kerja batas, pemblokiran, pelacakan, atau privasi. Periksa dengan saksama.';

  @override
  String get mcpToolOffByDefault =>
      'Awalnya nonaktif karena mengubah cara kerja batas, pelacakan, atau privasi.';

  @override
  String get mcpToolNeedsScope =>
      'Tidak tersedia selama akses datanya di atas dimatikan.';

  @override
  String get mcpToolsSearch => 'Cari alat';

  @override
  String get mcpToolsNoMatch => 'Tidak ada alat yang cocok.';

  @override
  String get mcpPortInvalid => 'Masukkan port antara 1024 dan 65535.';

  @override
  String get mcpPortChangeNote =>
      'Mengubah port akan memutus asisten. Perbarui pengaturan koneksi mereka setelahnya.';

  @override
  String get mcpShowMore => 'Tampilkan lebih banyak';

  @override
  String get mcpShowFewer => 'Tampilkan lebih sedikit';

  @override
  String get mcpChangesDescription =>
      'Perubahan dapat dibatalkan di sini selama 7 hari.';

  @override
  String get mcpCatOverview => 'Ringkasan dan laporan';

  @override
  String get mcpCatApps => 'Aplikasi';

  @override
  String get mcpCatWebsites => 'Situs web dan peramban';

  @override
  String get mcpCatLimits => 'Batas dan peringatan';

  @override
  String get mcpCatFocus => 'Timer fokus';

  @override
  String get mcpCatOrganize => 'Kategori dan nama';

  @override
  String get mcpCatPrivacy => 'Privasi';

  @override
  String get mcpCatInsights => 'Wawasan';

  @override
  String get mcpCatTimeLog => 'Log waktu manual';

  @override
  String get mcpCatDevices => 'Perangkat lain';

  @override
  String get mcpCatTracking => 'Pelacakan';

  @override
  String get mcpConnectTokenHint =>
      'Pilih asisten dan tokennya terisi di bawah, siap disalin. Asisten yang dibuat sebelum pembaruan ini perlu token baru terlebih dahulu.';

  @override
  String get mcpShowToken => 'Tampilkan token';

  @override
  String get mcpConnectChoose => 'Asisten yang diisi';

  @override
  String get mcpConnectPlaceholder => 'Placeholder (tanpa token)';

  @override
  String get aiButtonLabel => 'Asisten';

  @override
  String get aiButtonTooltip => 'Buka asisten AI';

  @override
  String get aiPageTitle => 'Asisten';

  @override
  String get aiNewChat => 'Obrolan baru';

  @override
  String get aiHistory => 'Obrolan';

  @override
  String get aiSettingsButton => 'Pengaturan AI';

  @override
  String get aiChangeModel => 'Ganti model';

  @override
  String get aiGreeting => 'Apa yang ingin Anda lihat?';

  @override
  String get aiGreetingSub =>
      'Tanyakan tentang waktu layar Anda. Asisten membaca penggunaan Anda dan hanya mengubah batas dan pengaturan dengan persetujuan Anda.';

  @override
  String get aiStarterWeekTitle => 'Bagaimana minggu saya?';

  @override
  String get aiStarterWeekArea => 'Ringkasan';

  @override
  String get aiStarterWeekPrompt =>
      'Berikan ringkasan singkat waktu layar saya minggu ini: total, aplikasi dan situs teratas, serta perbandingannya dengan minggu lalu.';

  @override
  String get aiStarterDistractTitle => 'Apa yang paling mengganggu?';

  @override
  String get aiStarterDistractArea => 'Aplikasi dan situs web';

  @override
  String get aiStarterDistractPrompt =>
      'Aplikasi dan situs apa yang menyita waktu saya tanpa produktif? Tunjukkan angkanya dan sebutkan pola, seperti waktu dalam sehari.';

  @override
  String get aiStarterLimitsTitle => 'Sarankan batas yang sehat';

  @override
  String get aiStarterLimitsArea => 'Batas';

  @override
  String get aiStarterLimitsPrompt =>
      'Lihat penggunaan terbaru saya dan sarankan batas harian yang wajar untuk aplikasi dan situs yang paling banyak menyita waktu. Jelaskan masing-masing dan tanyakan dulu sebelum menetapkan apa pun.';

  @override
  String get aiStarterFocusTitle => 'Rencanakan waktu fokus saya';

  @override
  String get aiStarterFocusArea => 'Fokus';

  @override
  String get aiStarterFocusPrompt =>
      'Berdasarkan kapan saya biasanya paling aktif dan apa yang mengganggu, sarankan jadwal fokus untuk besok.';

  @override
  String get aiComposerHint => 'Tanyakan tentang waktu layar Anda…';

  @override
  String get aiSend => 'Kirim';

  @override
  String get aiStop => 'Berhenti';

  @override
  String aiPrivacyRemote(String provider) {
    return 'Jawaban berasal dari $provider. Data waktu layar yang dibaca asisten dikirim ke sana.';
  }

  @override
  String get aiPrivacyLocal =>
      'Berjalan di komputer ini. Tidak ada yang dikirim lewat internet.';

  @override
  String get aiSetupTitle => 'Hubungkan model';

  @override
  String get aiSetupBody =>
      'Tambahkan kunci API Anda sendiri, atau gunakan model yang berjalan di komputer ini. Tidak ada yang dikirim sebelum Anda melakukannya.';

  @override
  String get aiSetupAdd => 'Tambah penyedia';

  @override
  String get aiSetupLocal => 'Gunakan model lokal';

  @override
  String get aiSetupLocalMissing =>
      'Server model lokal tidak ditemukan di localhost:11434. Jalankan Ollama atau tambahkan penyedia secara manual.';

  @override
  String aiSetupLocalFound(int count) {
    return 'Ollama ditemukan dengan $count model.';
  }

  @override
  String get aiNoModelTitle => 'Pilih model';

  @override
  String get aiNoModelBody =>
      'Penyedia ini belum punya model terpilih. Buka pengaturan AI lalu ambil atau tambahkan model.';

  @override
  String aiConsentTitle(String provider) {
    return 'Kirim data Anda ke $provider?';
  }

  @override
  String aiConsentBody(String provider) {
    return 'Untuk menjawab, asisten mengirim apa yang dibacanya (seperti nama aplikasi dan situs serta waktu yang dihabiskan) ke $provider. Item pribadi dan tersembunyi tidak pernah disertakan. Anda menentukan apa yang boleh dibacanya di pengaturan AI.';
  }

  @override
  String get aiConsentAllow => 'Izinkan';

  @override
  String get aiConsentReview => 'Tinjau apa yang bisa dibacanya';

  @override
  String aiSteps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count langkah',
    );
    return '$_temp0';
  }

  @override
  String get aiStepDenied => 'Ditolak';

  @override
  String get aiStepFailed => 'Gagal';

  @override
  String aiStepRunning(String tool) {
    return 'Menjalankan $tool…';
  }

  @override
  String get aiThinking => 'Berpikir…';

  @override
  String get aiCopy => 'Salin';

  @override
  String get aiCopied => 'Disalin';

  @override
  String get aiRegenerate => 'Coba lagi';

  @override
  String get aiEditMessage => 'Edit';

  @override
  String get aiEditSend => 'Kirim ulang';

  @override
  String get aiCancel => 'Batal';

  @override
  String get aiCutOff => 'Jawaban ini terpotong.';

  @override
  String get aiStoppedNote => 'Dihentikan.';

  @override
  String get aiChangesNotUndone =>
      'Perubahan yang sudah dibuat asisten tidak dibatalkan. Anda dapat mengurungkannya di pengaturan AI.';

  @override
  String get aiRetry => 'Coba lagi';

  @override
  String aiRetrying(int seconds) {
    return 'Mencoba lagi dalam $seconds dtk…';
  }

  @override
  String get aiToolsUnsupported =>
      'Model ini tidak bisa memakai alat, jadi hanya bisa mengobrol dan tidak bisa membaca data Anda. Pilih model lain untuk itu.';

  @override
  String get aiErrAuth => 'Kunci ditolak. Periksa kunci API di pengaturan AI.';

  @override
  String get aiErrRate =>
      'Terlalu banyak permintaan atau kredit habis. Coba lagi nanti.';

  @override
  String get aiErrNotFound =>
      'Alamat atau model tidak ditemukan. Periksa di pengaturan AI.';

  @override
  String get aiErrContext =>
      'Percakapan ini terlalu panjang untuk model. Mulai obrolan baru.';

  @override
  String aiErrBad(String detail) {
    return 'Penyedia menolak permintaan: $detail';
  }

  @override
  String get aiErrServer =>
      'Penyedia mengalami masalah. Coba lagi sebentar lagi.';

  @override
  String get aiErrNetwork =>
      'Tidak dapat menjangkau penyedia. Periksa koneksi dan alamat.';

  @override
  String get aiErrMalformed =>
      'Penyedia mengirim respons yang tidak dapat dibaca.';

  @override
  String get aiErrFiltered => 'Model menolak menjawab.';

  @override
  String get aiApprovalTitle => 'Asisten ingin membuat perubahan';

  @override
  String get aiHistoryEmpty => 'Belum ada obrolan tersimpan.';

  @override
  String get aiHistoryOff =>
      'Obrolan tidak disimpan. Anda dapat mengaktifkannya di pengaturan AI.';

  @override
  String get aiHistorySearch => 'Cari obrolan';

  @override
  String get aiHistoryRename => 'Ganti nama';

  @override
  String get aiHistoryDelete => 'Hapus';

  @override
  String get aiDeleteChatTitle => 'Hapus obrolan ini?';

  @override
  String get aiDeleteChatBody =>
      'Obrolan dihapus dari perangkat ini dan tidak dapat dipulihkan.';

  @override
  String get aiUntitledChat => 'Obrolan baru';

  @override
  String get aiSettingsTitle => 'Pengaturan AI';

  @override
  String get aiSettingsBack => 'Kembali ke obrolan';

  @override
  String get aiTabProviders => 'Penyedia';

  @override
  String get aiTabAssistant => 'Asisten';

  @override
  String get aiTabAccess => 'Akses data';

  @override
  String get aiTabTools => 'Alat';

  @override
  String get aiTabMcp => 'Server MCP';

  @override
  String get aiProvidersIntro =>
      'Gunakan akun Anda sendiri dengan penyedia apa pun. Kunci tetap di perangkat ini.';

  @override
  String get aiProvidersEmpty => 'Belum ada penyedia.';

  @override
  String get aiAddProvider => 'Tambah penyedia';

  @override
  String get aiEditProvider => 'Edit';

  @override
  String get aiProviderPreset => 'Penyedia';

  @override
  String get aiProviderName => 'Nama';

  @override
  String get aiProviderType => 'Jenis API';

  @override
  String get aiTypeOpenai => 'Kompatibel dengan OpenAI';

  @override
  String get aiTypeAnthropic => 'Anthropic';

  @override
  String get aiTypeGoogle => 'Google Gemini';

  @override
  String get aiProviderUrl => 'Alamat';

  @override
  String get aiProviderUrlInvalid =>
      'Masukkan alamat lengkap, seperti https://api.example.com/v1';

  @override
  String aiProviderFinalUrl(String url) {
    return 'Permintaan dikirim ke: $url';
  }

  @override
  String get aiProviderPlainHttp =>
      'Alamat ini tidak dienkripsi. Gunakan hanya untuk program di komputer ini atau jaringan tepercaya.';

  @override
  String get aiProviderKey => 'Kunci API';

  @override
  String get aiProviderKeySaved =>
      'Sebuah kunci tersimpan. Ketik kunci baru untuk menggantinya.';

  @override
  String get aiProviderKeyNone => 'Penyedia ini tidak memerlukan kunci.';

  @override
  String get aiProviderGetKey => 'Dapatkan kunci';

  @override
  String get aiProviderKeyChangedNote =>
      'Mengubah alamat menghapus kunci tersimpan, agar tidak pernah dikirim ke host lain.';

  @override
  String get aiProviderKeyFailed =>
      'Komputer ini tidak dapat menyimpan kunci dengan aman, jadi tidak ada yang disimpan.';

  @override
  String get aiProviderTest => 'Uji koneksi';

  @override
  String get aiProviderTestOk => 'Terhubung.';

  @override
  String get aiProviderFetchModels => 'Ambil model';

  @override
  String aiProviderFetched(int count) {
    return 'Ditemukan $count model.';
  }

  @override
  String get aiProviderModels => 'Model di obrolan';

  @override
  String get aiProviderModelsHint =>
      'Centang model yang ingin Anda pilih di obrolan.';

  @override
  String get aiProviderNoModelList =>
      'Layanan ini tidak mencantumkan modelnya. Tambahkan satu berdasarkan nama di bawah.';

  @override
  String get aiProviderAddModel => 'Tambah model berdasarkan nama';

  @override
  String get aiProviderAddModelHint => 'Nama model';

  @override
  String get aiProviderDefault => 'Default';

  @override
  String get aiProviderLocalBadge => 'Di komputer ini';

  @override
  String get aiProviderSave => 'Simpan';

  @override
  String get aiProviderRemove => 'Hapus penyedia';

  @override
  String aiProviderRemoveConfirm(String name) {
    return 'Hapus $name? Kunci tersimpannya ikut dihapus.';
  }

  @override
  String get aiProviderNameRequired => 'Beri nama penyedia.';

  @override
  String get aiAllowWritesTitle => 'Izinkan perubahan';

  @override
  String get aiAllowWritesDesc =>
      'Biarkan asisten mengubah batas dan pengaturan. Setiap perubahan tetap memerlukan persetujuan Anda.';

  @override
  String get aiSaveHistoryTitle => 'Simpan obrolan di perangkat ini';

  @override
  String get aiSaveHistoryDesc =>
      'Menyimpan percakapan agar dapat dibuka lagi. Matikan agar tidak ada yang tersimpan.';

  @override
  String get aiMaxStepsTitle => 'Langkah per jawaban';

  @override
  String get aiMaxStepsDesc =>
      'Berapa kali asisten boleh memanggil alat untuk satu pertanyaan.';

  @override
  String get aiInstructionsTitle => 'Instruksi Anda';

  @override
  String get aiInstructionsDesc =>
      'Ditambahkan ke setiap obrolan, misalnya cara Anda ingin jawaban ditulis.';

  @override
  String get aiInstructionsHint =>
      'Contoh: jawaban singkat, dalam menit bukan detik.';

  @override
  String get aiCompactTitle => 'Daftar alat ringkas';

  @override
  String get aiCompactDesc =>
      'Mengirim daftar alat yang pendek dan membiarkan asisten mencari sisanya. Memakai jauh lebih sedikit token.';

  @override
  String get aiClearChats => 'Hapus semua obrolan';

  @override
  String get aiClearChatsConfirm =>
      'Hapus semua obrolan tersimpan? Tindakan ini tidak dapat dibatalkan.';

  @override
  String get aiClearChatsDone => 'Semua obrolan dihapus.';

  @override
  String get aiAccessIntro =>
      'Apa yang dapat dibaca asisten. Ini terpisah dari apa yang dapat dibaca aplikasi lain lewat server MCP.';

  @override
  String get aiConsentedTitle => 'Penyedia yang Anda izinkan menerima data';

  @override
  String get aiConsentedNone => 'Belum ada.';

  @override
  String get aiConsentRevoke => 'Tanya lagi';

  @override
  String get aiToolsIntro =>
      'Matikan alat tertentu, atau buat perubahan selalu meminta persetujuan. Alat sensitif dimulai dalam keadaan mati.';

  @override
  String get aiToolsNone => 'Tidak ada alat yang tersedia di sini.';

  @override
  String get aiWebReadOnly =>
      'Di ekstensi browser, asisten dapat membaca waktu situs web tetapi tidak dapat mengubah apa pun.';

  @override
  String get aiCardTitle => 'Asisten AI';

  @override
  String get aiCardDescription =>
      'Mengobrol dengan model tentang waktu layar Anda memakai kunci API sendiri, dan izinkan aplikasi lain terhubung lewat MCP.';

  @override
  String get aiCardOpen => 'Buka pengaturan AI';

  @override
  String aiCardStatusProvider(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count penyedia diatur',
    );
    return '$_temp0';
  }

  @override
  String get aiCardStatusNone => 'Belum ada penyedia yang diatur';

  @override
  String get aiEffortLabel => 'Penalaran';

  @override
  String get aiEffortAuto => 'Otomatis';

  @override
  String get aiEffortOff => 'Mati';

  @override
  String get aiEffortLow => 'Rendah';

  @override
  String get aiEffortMedium => 'Sedang';

  @override
  String get aiEffortHigh => 'Tinggi';

  @override
  String get aiEffortHint =>
      'Seberapa lama model berpikir sebelum menjawab. Makin tinggi makin lambat dan memakai lebih banyak token. Tidak semua model mendukungnya.';

  @override
  String get aiProfileTitle => 'Tentang Anda';

  @override
  String get aiProfileDesc =>
      'Dibagikan ke asisten di setiap obrolan agar ia menyapa Anda dan menjawab sesuai gaya Anda.';

  @override
  String get aiProfileNameHint => 'Apa panggilan untuk Anda?';

  @override
  String get aiProfileAboutHint =>
      'Hal yang perlu diketahui: tujuan, jadwal, apa yang ingin Anda kurangi.';

  @override
  String get aiMemoryTitle => 'Memori';

  @override
  String get aiMemoryDesc =>
      'Catatan singkat yang diingat asisten di setiap obrolan. Tetap di perangkat ini dan dikirim ke penyedia Anda bersama setiap pesan.';

  @override
  String get aiMemoryEnableTitle => 'Gunakan memori';

  @override
  String get aiMemoryAdd => 'Tambah catatan';

  @override
  String get aiMemoryHint =>
      'Contoh: saya belajar jam 9 sampai 12, jangan sarankan batas pada waktu itu.';

  @override
  String get aiMemoryEmpty => 'Belum ada catatan.';

  @override
  String get aiMemoryRemove => 'Hapus';

  @override
  String get aiMemoryFull =>
      'Memori penuh. Hapus satu catatan untuk menambah yang lain.';

  @override
  String get aiAutoCompactTitle => 'Ringkas obrolan panjang';

  @override
  String get aiAutoCompactDesc =>
      'Saat obrolan panjang, pesan lama diganti ringkasan singkat agar percakapan berlanjut. Obrolan lengkap tetap tampil di layar.';

  @override
  String get aiCompacting => 'Meringkas percakapan sebelumnya…';

  @override
  String get aiRemember => 'Ingat ini';

  @override
  String get aiRemembered => 'Disimpan ke memori';

  @override
  String get aiConnectLink => 'Pakai Claude, ChatGPT, atau aplikasi lain';

  @override
  String get aiConnectTitle =>
      'Gunakan aplikasi AI Anda sendiri dengan Scolect';

  @override
  String get aiConnectIntro =>
      'Sudah memakai aplikasi AI seperti Claude, ChatGPT, atau Cursor? Anda bisa mengizinkannya melihat waktu layar Anda, sehingga bertanya di sana, bukan di sini. Hanya sekitar satu menit.';

  @override
  String get aiConnectStep1Title => 'Izinkan aplikasi lain di komputer ini';

  @override
  String get aiConnectStep1Body =>
      'Ini membuka koneksi khusus lokal di komputer ini, sehingga hanya aplikasi yang Anda siapkan yang dapat meminta penggunaan Anda dari Scolect. Scolect tidak mengirim apa pun ke internet dengan sendirinya; aplikasi yang Anda hubungkan dapat membagikan apa yang dibacanya ke penyedia AI-nya sendiri. Anda dapat mematikannya kapan saja.';

  @override
  String get aiConnectStep2Title => 'Pilih aplikasi dan salin pengaturannya';

  @override
  String get aiConnectStep2Body =>
      'Pilih aplikasi Anda dari daftar. Scolect menunjukkan persis apa yang disalin dan ke mana menempelkannya.';

  @override
  String get aiConnectStep3Title => 'Tempel lalu mulai ulang aplikasi';

  @override
  String get aiConnectStep3Body =>
      'Lalu tanyakan sesuatu seperti \"Berapa lama saya di YouTube minggu ini?\"';

  @override
  String get aiConnectStep4Title => 'Anda tetap memegang kendali';

  @override
  String get aiConnectStep4Body =>
      'Aplikasi hanya membaca apa yang Anda izinkan, dan Scolect bertanya dulu sebelum mengubah apa pun.';

  @override
  String get aiConnectOn => 'Aplikasi lain dapat terhubung';

  @override
  String get aiConnectOff => 'Aplikasi lain tidak dapat terhubung';

  @override
  String get aiConnectOpenSetup =>
      'Pilih aplikasi saya dan salin pengaturannya';

  @override
  String get aiConnectClose => 'Tutup';

  @override
  String get aiSetupConnectChip => 'Hubungkan model';

  @override
  String get aiToolHelp => 'Melihat panduan bantuan';

  @override
  String get aiToolRemember => 'Menyimpan catatan ke memori';

  @override
  String get aiToolForget => 'Menghapus catatan dari memori';

  @override
  String get aiCodeCopy => 'Salin kode';

  @override
  String get aiPrivateChat => 'Obrolan pribadi (tidak disimpan)';

  @override
  String get aiPrivateBanner =>
      'Obrolan pribadi: percakapan ini tidak akan disimpan.';

  @override
  String get aiMoreMenu => 'Lainnya';

  @override
  String get aiCopyChat => 'Salin obrolan sebagai Markdown';

  @override
  String get aiChatCopied => 'Obrolan disalin';

  @override
  String get aiWhatIsSent => 'Apa yang dikirim';

  @override
  String get aiSentTitle => 'Apa yang diterima model';

  @override
  String get aiSentBody =>
      'Setiap pesan, penyedia yang Anda pilih menerima instruksi di bawah, percakapan sejauh ini, dan hasil alat yang digunakan. Tidak ada yang lain yang keluar dari komputer Anda.';

  @override
  String get aiSentNothing =>
      'Kirim pesan dulu untuk melihat apa yang dikirim.';

  @override
  String aiSentTools(int count) {
    return 'Alat yang ditawarkan ($count)';
  }

  @override
  String get aiSentSystem => 'Instruksi';

  @override
  String aiTokensUsed(String amount) {
    return '$amount token digunakan dalam obrolan ini';
  }

  @override
  String get aiAutoDeleteTitle => 'Hapus obrolan lama';

  @override
  String get aiAutoDeleteDesc =>
      'Obrolan tersimpan yang lebih lama dari ini dihapus otomatis. Yang disematkan tetap ada.';

  @override
  String get aiAutoDeleteNever => 'Tidak pernah';

  @override
  String aiAutoDeleteDays(int count) {
    return 'Setelah $count hari';
  }

  @override
  String get aiWizardStart => 'Siapkan dengan panduan';

  @override
  String aiWizardStep(int step, int total) {
    return 'Langkah $step dari $total';
  }

  @override
  String get aiWizardPickTitle => 'Model mana yang ingin Anda pakai?';

  @override
  String get aiWizardPickBody =>
      'Asisten butuh model untuk berpikir. Pilih satu; bisa diganti kapan saja.';

  @override
  String get aiWizardLocalName => 'Di komputer ini';

  @override
  String get aiWizardLocalDesc =>
      'Berjalan di komputer Anda dengan Ollama. Privat, tanpa akun atau kunci.';

  @override
  String get aiWizardCloudDesc =>
      'Dari cloud perusahaan. Perlu akun dan kunci; mungkin berbayar.';

  @override
  String get aiWizardOther => 'Lainnya…';

  @override
  String aiWizardKeyTitle(String name) {
    return 'Tambahkan kunci $name';
  }

  @override
  String aiWizardKeyBody(String name) {
    return 'Kunci seperti kata sandi yang memungkinkan Scolect berbicara dengan $name untuk Anda. Buat di situs mereka, lalu tempel di sini.';
  }

  @override
  String aiWizardGetKey(String name) {
    return 'Buka halaman kunci $name';
  }

  @override
  String get aiWizardKeyHint => 'Tempel kunci Anda di sini';

  @override
  String get aiWizardKeyStays =>
      'Kunci Anda disimpan dengan aman di komputer ini dan hanya dikirim ke perusahaan ini.';

  @override
  String get aiWizardLocalBody =>
      'Instal dan jalankan Ollama dulu, lalu tekan Berikutnya. Scolect akan mencarinya di komputer ini.';

  @override
  String get aiWizardNext => 'Berikutnya';

  @override
  String get aiWizardBack => 'Kembali';

  @override
  String get aiWizardModelsTitle => 'Pilih model Anda';

  @override
  String get aiWizardModelsBody =>
      'Centang satu atau lebih. Anda bisa berpindah di antaranya dalam obrolan.';

  @override
  String aiWizardPrivacy(String name) {
    return 'Saat Anda bertanya, data yang dibutuhkan (seperti nama aplikasi dan waktu) dikirim ke $name. Anda dapat membatasi yang boleh dibaca di pengaturan asisten.';
  }

  @override
  String get aiWizardFinish => 'Mulai mengobrol';

  @override
  String get aiWizardNoModels =>
      'Terhubung, tetapi tidak ada model yang terdaftar. Tutup dan tambahkan satu secara manual di pengaturan.';

  @override
  String get aiWizardKeyMissing => 'Tempel kunci Anda dulu.';

  @override
  String get aiHistoryPin => 'Sematkan';

  @override
  String get aiHistoryUnpin => 'Lepas sematan';

  @override
  String get aiDisclaimerTitle => 'Gunakan model AI Anda sendiri';

  @override
  String get aiDisclaimerBody =>
      'Scolect adalah perangkat lunak sumber terbuka dan tidak menyediakan model atau inferensi AI. Untuk menggunakan asisten, hubungkan penyedia dan kunci API Anda sendiri. Semua yang Anda gunakan dikirim ke penyedia pilihan Anda, termasuk pesan, profil, memori, dan hasil alat. Kami tidak mengumpulkan data Anda dan data tetap di perangkat Anda, tetapi penyedia menerima apa yang diperlukan untuk menjawab.';

  @override
  String get aiDisclaimerDismiss => 'Mengerti';

  @override
  String get aiAgentTitle => 'Persona asisten';

  @override
  String get aiAgentDesc =>
      'Beri nama untuk asisten dan pilih cara ia berbicara dan berperilaku.';

  @override
  String get aiAgentNameHint => 'Apa namanya?';

  @override
  String get aiPersonaLabel => 'Kepribadian';

  @override
  String get aiPersonaBalanced => 'Seimbang';

  @override
  String get aiPersonaFriendly => 'Ramah';

  @override
  String get aiPersonaConcise => 'Ringkas';

  @override
  String get aiPersonaCoach => 'Pelatih';

  @override
  String get aiPersonaDirect => 'Langsung';

  @override
  String get aiPersonaCustomHint =>
      'Jelaskan cara ia berbicara dan berperilaku. Contoh: sabar, memakai kata sederhana, bertanya satu per satu.';

  @override
  String get aiDisplayTitle => 'Tampilan chat';

  @override
  String get aiShowToolsTitle => 'Tampilkan panggilan alat';

  @override
  String get aiShowToolsDesc =>
      'Tampilkan langkah yang dijalankan asisten, termasuk alat yang dipakainya.';

  @override
  String get aiShowThinkingTitle => 'Tampilkan progres';

  @override
  String get aiShowThinkingDesc =>
      'Tampilkan status berpikir, mencoba ulang, dan menjalankan alat saat asisten menjawab.';

  @override
  String get aiShowTokensTitle => 'Tampilkan jumlah token';

  @override
  String get aiShowTokensDesc =>
      'Tampilkan berapa token yang sudah dipakai chat ini.';

  @override
  String get aiShowStartersTitle => 'Tampilkan saran di chat baru';

  @override
  String get aiShowStartersDesc =>
      'Tampilkan contoh pertanyaan saat chat kosong.';

  @override
  String get aiShowFollowUpsTitle => 'Tampilkan pertanyaan lanjutan';

  @override
  String get aiShowFollowUpsDesc =>
      'Tampilkan saran pertanyaan berikutnya di bawah jawaban.';

  @override
  String get aiContextTitle => 'Batas konteks';

  @override
  String get aiContextDesc =>
      'Seberapa banyak percakapan yang bisa ditampung model sekaligus. Otomatis memakai batas model yang diketahui.';

  @override
  String get aiContextAuto => 'Otomatis';

  @override
  String get countBackgroundAudioTitle =>
      'Hitung situs yang memutar suara di tab lain';

  @override
  String get countBackgroundAudioDescription =>
      'Hitung juga waktu situs yang memutar audio atau video di tab yang tidak sedang Anda lihat, misalnya musik atau video yang didengarkan sambil bekerja. Nonaktif secara default.';

  @override
  String get guardianSectionTitle => 'Kontrol orang tua';

  @override
  String get guardianStatusOff => 'Nonaktif';

  @override
  String get guardianStatusLocked => 'Aktif, terkunci';

  @override
  String get guardianStatusUnlocked => 'Aktif, terbuka';

  @override
  String get guardianIntro =>
      'Kunci batas, pemblokiran, dan pelacakan dengan PIN wali. Tanpa PIN, tidak seorang pun dapat menaikkan atau menghapus batas, menyembunyikan penggunaan, memulihkan cadangan, atau membiarkan asisten mengubah pengaturan.';

  @override
  String get guardianAdminNote =>
      'Ini hanya berlaku pada akun standar (bukan admin). Orang dengan hak administrator masih dapat menutup atau menghapus Scolect; upaya tersebut dicatat di log di bawah.';

  @override
  String get guardianEnableTitle => 'Aktifkan kontrol orang tua';

  @override
  String get guardianEnableDescription =>
      'Pilih PIN dan simpan kode pemulihan di tempat yang tidak bisa dilihat anak.';

  @override
  String get guardianEnableAction => 'Siapkan';

  @override
  String get guardianDisableTitle => 'Nonaktifkan kontrol orang tua';

  @override
  String get guardianDisableDescription =>
      'Menghapus PIN dan membuka semua pengaturan.';

  @override
  String get guardianDisableAction => 'Nonaktifkan';

  @override
  String get guardianUnlockTitle => 'Buka kunci pengaturan';

  @override
  String get guardianUnlockDescription =>
      'Diperlukan untuk mengubah batas, pemblokiran, pelacakan, dan asisten.';

  @override
  String get guardianUnlockAction => 'Buka kunci';

  @override
  String get guardianLockNow => 'Kunci sekarang';

  @override
  String get guardianLockedTitle => 'PIN wali diperlukan';

  @override
  String get guardianLockedDescription =>
      'Kontrol orang tua aktif. Masukkan PIN wali untuk melanjutkan.';

  @override
  String get guardianPinPlaceholder => 'PIN wali';

  @override
  String get guardianPinWrong => 'PIN salah.';

  @override
  String guardianPinLockedOut(int minutes) {
    return 'Terlalu banyak percobaan. Coba lagi dalam $minutes menit.';
  }

  @override
  String get guardianForgotPin => 'Lupa PIN?';

  @override
  String get guardianNewPinPlaceholder => 'PIN baru (minimal 4 karakter)';

  @override
  String get guardianConfirmPinPlaceholder => 'Ulangi PIN';

  @override
  String get guardianPinTooShort => 'Gunakan minimal 4 karakter.';

  @override
  String get guardianPinMismatch => 'Kedua PIN tidak cocok.';

  @override
  String get guardianChangePinTitle => 'Ubah PIN';

  @override
  String get guardianChangePinDescription => 'Memerlukan PIN saat ini.';

  @override
  String get guardianCurrentPinPlaceholder => 'PIN saat ini';

  @override
  String get guardianRecoveryTitle => 'Simpan kode pemulihan Anda';

  @override
  String get guardianRecoveryDescription =>
      'Kode ini mengatur ulang PIN jika lupa. Kode hanya ditampilkan sekali. Jika PIN dan kode hilang, satu-satunya cara adalah mengatur ulang data Scolect.';

  @override
  String get guardianRecoverySaved => 'Saya sudah menyimpan kodenya';

  @override
  String get guardianRecoveryEnterCode => 'Kode pemulihan';

  @override
  String get guardianRecoveryAction => 'Atur ulang PIN';

  @override
  String get guardianRecoveryWrong => 'Kode tersebut tidak benar.';

  @override
  String get guardianDoneAction => 'Selesai';

  @override
  String get guardianBlockingNote =>
      'Pemblokiran diatur ke ketat agar batas benar-benar diterapkan, bukan hanya dilaporkan.';

  @override
  String get guardianDowntimeTitle => 'Waktu istirahat';

  @override
  String get guardianDowntimeDescription =>
      'Blokir semua aplikasi kecuali yang diizinkan selama rentang waktu di bawah, misalnya pada malam hari atau jam sekolah.';

  @override
  String get guardianDowntimeAddWindow => 'Tambah rentang waktu';

  @override
  String get guardianDowntimeEditWindow => 'Edit rentang waktu';

  @override
  String get guardianDowntimeName => 'Nama';

  @override
  String get guardianDowntimeDays => 'Hari';

  @override
  String get guardianDowntimeFrom => 'Dari';

  @override
  String get guardianDowntimeTo => 'Sampai';

  @override
  String get guardianDowntimeNoWindows => 'Belum ada rentang waktu istirahat.';

  @override
  String get guardianDowntimeNameDefault => 'Waktu istirahat';

  @override
  String get guardianAllowedAppsTitle => 'Aplikasi yang selalu diizinkan';

  @override
  String get guardianAllowedAppsDescription =>
      'Nama atau ID aplikasi yang tetap dapat digunakan selama waktu istirahat, dipisahkan koma. Finder, Explorer, dan Scolect selalu diizinkan.';

  @override
  String get guardianSave => 'Simpan';

  @override
  String get guardianDelete => 'Hapus';

  @override
  String get guardianDayMon => 'Sen';

  @override
  String get guardianDayTue => 'Sel';

  @override
  String get guardianDayWed => 'Rab';

  @override
  String get guardianDayThu => 'Kam';

  @override
  String get guardianDayFri => 'Jum';

  @override
  String get guardianDaySat => 'Sab';

  @override
  String get guardianDaySun => 'Min';

  @override
  String get guardianRequestsTitle => 'Permintaan waktu tambahan';

  @override
  String get guardianRequestsEmpty => 'Tidak ada permintaan yang menunggu.';

  @override
  String guardianRequestWants(String app) {
    return '$app meminta waktu tambahan.';
  }

  @override
  String get guardianGrant15 => '15 mnt';

  @override
  String get guardianGrant60 => '1 jam';

  @override
  String get guardianGrantToday => 'Sisa hari ini';

  @override
  String get guardianDeny => 'Tolak';

  @override
  String get guardianRequestSent => 'Waktu tambahan telah diminta kepada wali.';

  @override
  String get guardianLogTitle => 'Log aktivitas';

  @override
  String get guardianLogDescription =>
      'Upaya mengubah pengaturan terkunci dan peristiwa lain, terbaru lebih dulu.';

  @override
  String get guardianLogEmpty => 'Belum ada apa pun.';

  @override
  String get guardianLogClear => 'Hapus log';

  @override
  String get guardianLogWrongPin => 'PIN yang salah dimasukkan';

  @override
  String guardianLogBlocked(String what) {
    return 'Perubahan diblokir: $what';
  }

  @override
  String guardianLogClockBack(String amount) {
    return 'Jam dimundurkan sebanyak $amount';
  }

  @override
  String get guardianLogPolicyEdited =>
      'Pengaturan terkunci diubah di luar aplikasi dan telah dipulihkan';

  @override
  String guardianLogGap(String amount) {
    return 'Scolect tidak berjalan selama $amount';
  }

  @override
  String get guardianLogPinChanged => 'PIN diubah';

  @override
  String get guardianLogEnabled => 'Kontrol orang tua diaktifkan';

  @override
  String get guardianLogDisabled => 'Kontrol orang tua dinonaktifkan';

  @override
  String get guardianLogRecovered => 'PIN diatur ulang dengan kode pemulihan';

  @override
  String guardianLogOverride(String what) {
    return 'Waktu tambahan diberikan: $what';
  }

  @override
  String get guardianClockTitle => 'Koreksi jam';

  @override
  String get guardianClockDescription =>
      'Scolect mendeteksi jam sistem dimundurkan dan tetap menghitung dari posisi sebelumnya. Atur ulang setelah memperbaiki jam yang memang salah.';

  @override
  String get guardianClockReset => 'Atur ulang';

  @override
  String get guardianSessionTitle => 'Tetap terbuka selama';

  @override
  String get guardianSessionDescription =>
      'Berapa lama pengaturan tetap terbuka setelah PIN dimasukkan.';

  @override
  String get guardianExitTitle => 'Keluar dari Scolect?';

  @override
  String get guardianExitDescription =>
      'Kontrol orang tua aktif. Keluar akan menghentikan batas dan pemblokiran; masukkan PIN wali untuk melanjutkan.';

  @override
  String get guardianAssistantLocked =>
      'Kontrol orang tua aktif, jadi asisten dapat membaca penggunaan Anda tetapi tidak dapat mengubah apa pun.';

  @override
  String get guardianLogQuit => 'Scolect ditutup dari menu baki sistem';

  @override
  String guardianUnlockedRetry(int minutes) {
    return 'Terbuka selama $minutes menit. Ulangi perubahan Anda.';
  }

  @override
  String get guardianAskMoreTimeTitle => 'Minta waktu tambahan';

  @override
  String get guardianAskMoreTimeDescription =>
      'Mengirim permintaan untuk aplikasi yang baru saja diblokir. Wali dapat memberi waktu tambahan dengan PIN.';

  @override
  String get guardianAskMoreTimeAction => 'Minta';

  @override
  String get guardianAskMoreTimeNone =>
      'Tidak ada yang diblokir baru-baru ini.';

  @override
  String guardianLogClockRestored(String amount) {
    return 'Jam telah dikembalikan dengan benar ($amount)';
  }

  @override
  String guardianLogBlockedSync(String what) {
    return 'Ekstensi browser mencoba melonggarkan batas: $what';
  }

  @override
  String get trayClickTitle => 'Klik';

  @override
  String get trayClickDescription => 'Fungsi klik kiri pada ikon baki.';

  @override
  String get trayClickQuickView => 'Tampilkan tampilan ringkas';

  @override
  String get trayClickOpenApp => 'Buka Scolect';

  @override
  String get traySectionTitle => 'Ikon baki';

  @override
  String get trayPopupTitle => 'Popup tampilan ringkas';

  @override
  String get trayPopupDescription =>
      'Ringkasan singkat hari ini yang dibuka dari ikon baki.';

  @override
  String get trayDoubleClickTitle => 'Klik ganda';

  @override
  String get trayDoubleClickDescription => 'Fungsi dua klik kiri cepat.';

  @override
  String get trayActionMenu => 'Tampilkan menu';

  @override
  String get trayActionNone => 'Tidak melakukan apa pun';

  @override
  String get trayOptions => 'Opsi';

  @override
  String get trayRightClickTitle => 'Klik kanan';

  @override
  String get trayRightClickDescription =>
      'Menu atau tampilan ringkas tetap ada di salah satu klik, agar Anda selalu bisa keluar.';

  @override
  String get mcpToolGetTraySettings => 'Pengaturan ikon baki';

  @override
  String get mcpToolSetTraySettings => 'Ubah pengaturan ikon baki';

  @override
  String mcpChangeTraySettings(String details) {
    return 'Ubah pengaturan ikon baki: $details';
  }

  @override
  String trayUpdateTo(String version) {
    return 'Perbarui ke $version';
  }

  @override
  String get mcpUxTitle => 'Tanyakan waktu layar Anda ke aplikasi AI';

  @override
  String get mcpUxIntro =>
      'Hubungkan aplikasi seperti Claude, Codex, atau Cursor, lalu tanyakan misalnya “Berapa lama saya di YouTube minggu ini?”';

  @override
  String get mcpUxEnableDescription =>
      'Hanya aplikasi yang Anda atur di komputer ini yang bisa terhubung. Scolect tidak mengirim apa pun lewat internet, tetapi aplikasi terhubung dapat membagikan yang dibacanya ke perusahaan AI-nya.';

  @override
  String get mcpUxOn =>
      'Aktif. Biarkan Scolect terbuka saat memakai aplikasi AI.';

  @override
  String get mcpUxOff =>
      'Nonaktif. Tidak ada aplikasi yang bisa membaca apa pun.';

  @override
  String get mcpUxStartFailed =>
      'Scolect tidak bisa memulai koneksi. Mungkin ada program lain yang menghalangi.';

  @override
  String get mcpUxFix => 'Perbaiki';

  @override
  String get mcpUxConnectTitle => '1. Hubungkan aplikasi AI Anda';

  @override
  String get mcpUxConnectHint =>
      'Pilih aplikasi yang Anda pakai. Scolect akan memandu Anda.';

  @override
  String get mcpUxOtherApp => 'Aplikasi lain';

  @override
  String get mcpUxAppNameHint => 'Nama aplikasi, misalnya Cursor';

  @override
  String get mcpUxNotUsedYet => 'Belum terhubung';

  @override
  String get mcpUxSetup => 'Langkah pengaturan';

  @override
  String get mcpUxRemove => 'Hapus';

  @override
  String get mcpUxSeeTitle => '2. Pilih yang boleh dilihatnya';

  @override
  String get mcpUxAppsHint => 'Aplikasi yang Anda pakai dan berapa lama.';

  @override
  String get mcpUxWebsitesHint => 'Situs yang Anda kunjungi dan berapa lama.';

  @override
  String get mcpUxFocusHint => 'Sesi fokus Anda.';

  @override
  String get mcpUxLimitsHint => 'Batas harian yang Anda tetapkan.';

  @override
  String get mcpUxMorePrivate =>
      'Detail yang lebih pribadi. Tetap nonaktif kecuali Anda aktifkan.';

  @override
  String get mcpUxChangeTitle => '3. Bolehkah ia mengubah sesuatu?';

  @override
  String get mcpUxViewOnly => 'Tidak, hanya melihat';

  @override
  String get mcpUxViewOnlyHint =>
      'Bisa menjawab pertanyaan, tetapi tidak mengubah apa pun.';

  @override
  String get mcpUxAskFirst => 'Ya, tetapi tanya saya dulu';

  @override
  String get mcpUxAskFirstHint =>
      'Bisa membuat batas, merapikan kategori, atau menjalankan timer fokus. Anda menyetujui di Scolect dan bisa membatalkan sebagian besar.';

  @override
  String get mcpUxAdvanced => 'Pengaturan lanjutan';

  @override
  String get mcpUxAdvancedHint => 'Tidak diperlukan untuk pemakaian biasa.';

  @override
  String get mcpUxManual => 'Pengaturan manual';

  @override
  String mcpUxDialogTitle(String app) {
    return 'Hubungkan $app';
  }

  @override
  String get mcpUxDesktop1 => 'Simpan add-on Scolect.';

  @override
  String get mcpUxSaveAddon => 'Simpan add-on';

  @override
  String get mcpUxDesktop2 =>
      'Buka file yang disimpan. Claude Desktop akan meminta memasangnya.';

  @override
  String get mcpUxDesktop3 =>
      'Saat diminta token Scolect, tempel kode akses Anda.';

  @override
  String mcpUxDesktopPort(String port) {
    return 'Untuk port, isi $port.';
  }

  @override
  String get mcpUxCopyCode => 'Salin kode akses';

  @override
  String get mcpUxTerm1 => 'Salin perintah pengaturan.';

  @override
  String get mcpUxCopyCommand => 'Salin perintah';

  @override
  String get mcpUxTerm2 => 'Buka terminal, tempel, lalu tekan Enter.';

  @override
  String get mcpUxCopyStep => 'Salin pengaturannya.';

  @override
  String get mcpUxCopySettings => 'Salin pengaturan';

  @override
  String get mcpUxCodex2 =>
      'Tambahkan bagian pertama ke file .codex/config.toml di folder pribadi. Jalankan baris terakhir di terminal.';

  @override
  String get mcpUxOther2 =>
      'Di aplikasi Anda, buka pengaturan server MCP, tambahkan server, lalu tempel.';

  @override
  String mcpUxRestart(String app) {
    return 'Tutup $app lalu buka lagi.';
  }

  @override
  String get mcpUxTry => 'Lalu tanyakan: “Berapa waktu layar saya hari ini?”';

  @override
  String get mcpUxPrivate => 'Kode akses seperti kata sandi. Jangan dibagikan.';

  @override
  String get mcpUxShowDetails => 'Lihat yang disalin';

  @override
  String get mcpUxWaiting => 'Menunggu aplikasi Anda terhubung…';

  @override
  String get mcpUxSuccess =>
      'Terhubung! Scolect sudah menerima sinyal dari aplikasi Anda.';

  @override
  String get mcpUxNewCode => 'Buat kode baru';

  @override
  String get exportIncludePrivateTitle =>
      'Sertakan aplikasi dan situs web pribadi';

  @override
  String get exportIncludePrivateOffDescription =>
      'Item pribadi tidak dimasukkan ke daftar maupun total.';

  @override
  String get exportIncludePrivateWarning =>
      'File ini tidak dilindungi kata sandi. Siapa pun yang membukanya dapat melihat item pribadi Anda.';

  @override
  String get exportIncludePrivateSetupHint =>
      'Atur kata sandi Mode Pribadi di Pengaturan untuk menyertakan item pribadi.';

  @override
  String get exportPrivateOnlyNote =>
      'Anda sedang melihat item pribadi, jadi file ini hanya akan berisi item tersebut.';
}
