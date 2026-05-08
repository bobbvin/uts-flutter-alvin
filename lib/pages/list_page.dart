import 'package:flutter/cupertino.dart';

class ListPage extends StatelessWidget {
  const ListPage({super.key});

  final List<Map<String, String>> data = const [
    {
      "title": "Pertemuan 1",
      "subtitle": "Pengenalan Android",
      "description": "Belajar dasar Android dan Flutter",
    },
    {
      "title": "Pertemuan 2",
      "subtitle": "UI & Widget",
      "description": "Belajar widget dan tampilan Flutter",
    },
    {
      "title": "Pertemuan 3",
      "subtitle": "Navigasi",
      "description": "Belajar Navigator dan Route",
    },
    {
      "title": "Pertemuan 4",
      "subtitle": "Toast & Dialog",
      "description": "Belajar feedback aplikasi Flutter",
    },
    {
      "title": "Pertemuan 5",
      "subtitle": "ListView",
      "description": "Belajar ListView dan Builder",
    },
    {
      "title": "Pertemuan 6",
      "subtitle": "Checkbox",
      "description": "Belajar Checkbox Flutter",
    },
    {
      "title": "Pertemuan 7",
      "subtitle": "Radio Button",
      "description": "Belajar RadioButton Flutter",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: CupertinoColors.systemGroupedBackground,
      navigationBar: const CupertinoNavigationBar(
        middle: Text("List Pertemuan"),
        border: null,
      ),
      child: SafeArea(
        child: ListView.builder(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.all(16),
          itemCount: data.length,
          itemBuilder: (context, index) {
            return GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  CupertinoPageRoute(
                    builder: (_) => DetailPage(
                      title: data[index]['title']!,
                      subtitle: data[index]['subtitle']!,
                      description: data[index]['description']!,
                    ),
                  ),
                );
              },
              child: Container(
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 14,
                ),
                decoration: BoxDecoration(
                  color: CupertinoColors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: const Color(0xFFE5E5EA),
                    width: 0.8,
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: CupertinoColors.systemGrey6,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(
                        CupertinoIcons.book,
                        size: 18,
                        color: CupertinoColors.systemGrey,
                      ),
                    ),

                    const SizedBox(width: 12),

                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            data[index]['title']!,
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                            ),
                          ),

                          const SizedBox(height: 4),

                          Text(
                            data[index]['subtitle']!,
                            style: const TextStyle(
                              fontSize: 13,
                              color: CupertinoColors.systemGrey,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const Icon(
                      CupertinoIcons.chevron_right,
                      size: 18,
                      color: CupertinoColors.systemGrey3,
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class DetailPage extends StatelessWidget {
  final String title;
  final String subtitle;
  final String description;

  const DetailPage({
    super.key,
    required this.title,
    required this.subtitle,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: CupertinoColors.systemGroupedBackground,
      navigationBar: CupertinoNavigationBar(
        middle: Text(title),
      ),
      child: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 10),

              Text(
                title,
                style: const TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 8),

              Text(
                subtitle,
                style: const TextStyle(
                  fontSize: 18,
                  color: CupertinoColors.systemGrey,
                ),
              ),

              const SizedBox(height: 24),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: CupertinoColors.white,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Text(
                  description,
                  style: const TextStyle(
                    fontSize: 16,
                    height: 1.5,
                  ),
                ),
              ),

              // PERTEMUAN 1
              if (title == "Pertemuan 1") ...[
                const SizedBox(height: 30),

                _buildTitle("Materi"),

                _buildSectionTitle("1. Pengenalan Android"),

                _buildContent(
                  "Android adalah sistem operasi berbasis Linux yang bersifat open-source.",
                ),

                _buildSectionTitle("2. Sejarah Android"),

                _buildBullet("2003: Android Inc didirikan"),
                _buildBullet("2005: Google mengakuisisi Android"),
                _buildBullet("2007: Open Handset Alliance dibentuk"),
                _buildBullet("2008: HTC Dream dirilis"),

                const SizedBox(height: 20),

                _buildTitle("Output"),

                _buildOutputCard(
                  CupertinoIcons.device_phone_portrait,
                  "Mahasiswa memahami dasar Android dan sejarah perkembangan Android.",
                ),
              ],

// PERTEMUAN 2
if (title == "Pertemuan 2") ...[
  const SizedBox(height: 30),

  _buildTitle("Materi"),

  _buildSectionTitle("1. User Interface (UI)"),

  _buildContent(
    "User Interface adalah tampilan visual dan elemen yang digunakan pengguna untuk berinteraksi dengan aplikasi.",
  ),

  _buildBullet("Input Control"),
  _buildBullet("Navigation"),
  _buildBullet("Informasi"),
  _buildBullet("Kontainer"),

  const SizedBox(height: 20),

  _buildSectionTitle("2. Widget pada Flutter"),

  _buildBullet("Scaffold"),
  _buildBullet("AppBar"),
  _buildBullet("FloatingActionButton"),
  _buildBullet("Drawer"),
  _buildBullet("TextField"),
  _buildBullet("Checkbox"),
  _buildBullet("Card"),
  _buildBullet("Navigator"),

  const SizedBox(height: 20),

  _buildSectionTitle("3. Button Flutter"),

  CupertinoButton.filled(
    child: const Text("Filled Button"),
    onPressed: () {
      showCupertinoModalPopup(
        context: context,
        builder: (_) => Container(
          height: 80,
          padding: const EdgeInsets.all(20),
          color: CupertinoColors.systemGrey6,
          child: const Center(
            child: Text(
              "Filled Button ditekan",
              style: TextStyle(fontSize: 16),
            ),
          ),
        ),
      );

      Future.delayed(const Duration(seconds: 1), () {
        Navigator.pop(context);
      });
    },
  ),

  const SizedBox(height: 10),

  CupertinoButton(
    child: const Text("Text Button"),
    onPressed: () {
      showCupertinoModalPopup(
        context: context,
        builder: (_) => Container(
          height: 80,
          padding: const EdgeInsets.all(20),
          color: CupertinoColors.systemGrey6,
          child: const Center(
            child: Text(
              "Text Button ditekan",
              style: TextStyle(fontSize: 16),
            ),
          ),
        ),
      );

      Future.delayed(const Duration(seconds: 1), () {
        Navigator.pop(context);
      });
    },
  ),

  const SizedBox(height: 10),

  Container(
    decoration: BoxDecoration(
      border: Border.all(
        color: CupertinoColors.activeBlue,
      ),
      borderRadius: BorderRadius.circular(12),
    ),
    child: CupertinoButton(
      child: const Text("Outlined Button"),
      onPressed: () {
        showCupertinoModalPopup(
          context: context,
          builder: (_) => Container(
            height: 80,
            padding: const EdgeInsets.all(20),
            color: CupertinoColors.systemGrey6,
            child: const Center(
              child: Text(
                "Outlined Button ditekan",
                style: TextStyle(fontSize: 16),
              ),
            ),
          ),
        );

        Future.delayed(const Duration(seconds: 1), () {
          Navigator.pop(context);
        });
      },
    ),
  ),

  const SizedBox(height: 10),

  CupertinoButton(
    padding: EdgeInsets.zero,
    child: const Icon(
      CupertinoIcons.heart_fill,
      color: CupertinoColors.systemRed,
      size: 32,
    ),
    onPressed: () {
      showCupertinoModalPopup(
        context: context,
        builder: (_) => Container(
          height: 80,
          padding: const EdgeInsets.all(20),
          color: CupertinoColors.systemGrey6,
          child: const Center(
            child: Text(
              "Icon Button ditekan",
              style: TextStyle(fontSize: 16),
            ),
          ),
        ),
      );

      Future.delayed(const Duration(seconds: 1), () {
        Navigator.pop(context);
      });
    },
  ),

  const SizedBox(height: 20),

  _buildTitle("Output"),

  _buildOutputCard(
    CupertinoIcons.square_grid_2x2,
    "Mahasiswa mampu memahami User Interface dan penggunaan widget Flutter.",
  ),
],

 if (title == "Pertemuan 3") ...[
  const SizedBox(height: 30),

  _buildTitle("Materi"),

  _buildSectionTitle("1. Scaffold"),

  _buildContent(
    "Scaffold adalah widget utama di Flutter yang berfungsi sebagai kerangka dasar untuk membuat tampilan halaman aplikasi.",
  ),

  _buildBullet("AppBar: Header bagian atas aplikasi."),
  _buildBullet("Body: Konten utama halaman."),
  _buildBullet("FloatingActionButton (FAB): Tombol aksi utama."),
  _buildBullet("Drawer: Menu navigasi samping."),
  _buildBullet("BottomNavigationBar: Navigasi bagian bawah aplikasi."),
  _buildBullet("SnackBar & BottomSheet: Pesan singkat dan panel bawah."),

  const SizedBox(height: 20),

  _buildSectionTitle("2. Navigator"),

  _buildContent(
    "Navigator digunakan untuk mengatur perpindahan halaman dalam aplikasi Flutter.",
  ),

  _buildBullet("Navigator.push(): Membuka halaman baru."),
  _buildBullet("Navigator.pop(): Kembali ke halaman sebelumnya."),

  const SizedBox(height: 20),

  _buildSectionTitle("3. Simulasi Navigator"),

  CupertinoButton.filled(
    child: const Text("Buka Halaman Baru"),
    onPressed: () {
      Navigator.push(
        context,
        CupertinoPageRoute(
          builder: (_) => CupertinoPageScaffold(
            navigationBar: const CupertinoNavigationBar(
              middle: Text("Halaman Baru"),
            ),
            child: const Center(
              child: Text(
                "Ini halaman hasil Navigator.push()",
                style: TextStyle(fontSize: 20),
              ),
            ),
          ),
        ),
      );
    },
  ),

  const SizedBox(height: 20),

  _buildSectionTitle("4. Latihan Praktis"),

  _buildContent(
    "Materi mencakup latihan instalasi package melalui terminal dan implementasi Scaffold serta Navigator pada aplikasi Flutter.",
  ),

  const SizedBox(height: 20),

  _buildTitle("Output"),

  _buildOutputCard(
    CupertinoIcons.arrow_right_circle,
    "Mahasiswa mampu memahami Scaffold dan Navigator pada Flutter.",
  ),
],

              // PERTEMUAN 4
if (title == "Pertemuan 4") ...[
  const SizedBox(height: 30),

  _buildTitle("Materi"),

  _buildSectionTitle("1. Toast pada Flutter"),

  _buildContent(
    "Toast adalah pesan notifikasi kecil yang muncul sementara di layar untuk memberikan informasi singkat kepada pengguna.",
  ),

  _buildBullet("Fungsi utama: memberikan feedback cepat."),
  _buildBullet("Menggunakan package fluttertoast."),
  _buildBullet("Parameter: msg, toastLength, gravity, backgroundColor."),

  const SizedBox(height: 20),

  CupertinoButton.filled(
    child: const Text("Tampilkan Toast"),
    onPressed: () {
      showCupertinoModalPopup(
        context: context,
        builder: (_) => Container(
          height: 80,
          padding: const EdgeInsets.all(20),
          color: CupertinoColors.systemGrey6,
          child: const Center(
            child: Text(
              "Ini simulasi Toast Flutter",
              style: TextStyle(fontSize: 16),
            ),
          ),
        ),
      );

      Future.delayed(const Duration(seconds: 1), () {
        Navigator.pop(context);
      });
    },
  ),

  const SizedBox(height: 30),

  _buildSectionTitle("2. Alert Dialog pada Flutter"),

  _buildContent(
    "AlertDialog digunakan untuk menampilkan popup yang memerlukan perhatian pengguna.",
  ),

  _buildBullet("title: Judul dialog"),
  _buildBullet("content: Isi pesan"),
  _buildBullet("actions: Tombol aksi"),
  _buildBullet("shape: Bentuk dialog"),

  const SizedBox(height: 20),

  CupertinoButton(
    color: CupertinoColors.activeBlue,
    child: const Text("Tampilkan Alert"),
    onPressed: () {
      showCupertinoDialog(
        context: context,
        builder: (context) => CupertinoAlertDialog(
          title: const Text("Alert Dialog"),
          content: const Text(
            "Ini contoh Alert Dialog pada Flutter.",
          ),
          actions: [
            CupertinoDialogAction(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("OK"),
            ),
          ],
        ),
      );
    },
  ),

  const SizedBox(height: 30),

  _buildSectionTitle("3. Latihan Praktis & Struktur Proyek"),

  _buildContent(
    "Materi mencakup instalasi package fluttertoast, manajemen folder proyek, serta implementasi navigasi halaman dan penggunaan Toast serta Alert Dialog.",
  ),

  const SizedBox(height: 20),

  _buildTitle("Output"),

  _buildOutputCard(
    CupertinoIcons.chat_bubble_2_fill,
    "Mahasiswa mampu memahami Toast dan Alert Dialog pada Flutter.",
  ),
],

// PERTEMUAN 5
if (title == "Pertemuan 5") ...[
  const SizedBox(height: 30),

  _buildTitle("Materi"),

  _buildSectionTitle("1. Pengenalan ListView"),

  _buildContent(
    "ListView adalah widget di Flutter yang digunakan untuk menampilkan daftar item secara scrollable baik vertikal maupun horizontal.",
  ),

  _buildBullet(
    "Digunakan untuk daftar kontak, katalog produk, dan data dinamis.",
  ),

  const SizedBox(height: 20),

  _buildSectionTitle("2. Jenis-Jenis ListView"),

  _buildBullet("ListView Default"),
  _buildBullet("ListView.builder"),
  _buildBullet("ListView.separated"),
  _buildBullet("ListView.horizontal"),

  const SizedBox(height: 20),

  _buildSectionTitle("3. Implementasi Teknikal"),

  _buildContent(
    "Materi mencakup konfigurasi proyek, manajemen struktur file, dan implementasi widget ListView pada Flutter.",
  ),

  const SizedBox(height: 20),

  _buildSectionTitle("4. Komponen Pendukung"),

  _buildContent(
    "Widget seperti ListTile digunakan untuk menampilkan ikon, judul, dan subjudul dalam satu baris daftar.",
  ),

  const SizedBox(height: 20),

  _buildSectionTitle("5. Contoh ListView Sederhana"),

  Container(
    decoration: BoxDecoration(
      color: CupertinoColors.white,
      borderRadius: BorderRadius.circular(14),
    ),
    child: Column(
      children: const [
        ListTileWidget(
          title: "Alvin Ali Sadikin",
          subtitle: "Founder",
        ),
        ListTileWidget(
          title: "Flutter",
          subtitle: "ListView Widget",
        ),
        ListTileWidget(
          title: "Dart",
          subtitle: "Programming Language",
        ),
      ],
    ),
  ),

  const SizedBox(height: 20),

  _buildTitle("Output"),

  _buildOutputCard(
    CupertinoIcons.list_bullet,
    "Mahasiswa mampu membuat ListView dan ListTile.",
  ),
],

// PERTEMUAN 6
if (title == "Pertemuan 6") ...[
  const SizedBox(height: 30),

  _buildTitle("Materi"),

  _buildSectionTitle("1. Pengenalan CheckBox"),

  _buildContent(
    "CheckBox adalah widget input pada Flutter yang digunakan untuk memilih opsi boolean (true/false).",
  ),

  _buildBullet(
    "Digunakan pada formulir, pengaturan aplikasi, dan daftar tugas.",
  ),

  const SizedBox(height: 20),

  _buildSectionTitle("2. Properti dan Method Utama"),

  _buildBullet("onChanged: Dipanggil saat Checkbox diklik."),
  _buildBullet("setState(): Memperbarui tampilan UI."),
  _buildBullet("fillColor: Mengatur warna Checkbox."),
  _buildBullet("tristate: Mengaktifkan tiga status Checkbox."),

  const SizedBox(height: 20),

  _buildSectionTitle("3. Jenis-Jenis CheckBox"),

  _buildBullet("CheckBox Dasar"),
  _buildBullet("CheckboxListTile"),
  _buildBullet("Tri-State Checkbox"),

  const SizedBox(height: 20),

  _buildSectionTitle("4. Contoh CheckBox"),

  StatefulCheckbox(),

  const SizedBox(height: 20),

  _buildSectionTitle("5. Latihan Praktis dan Struktur Proyek"),

  _buildContent(
    "Mahasiswa mempraktikkan penggunaan CheckBox dengan struktur folder page dan pertemuan serta implementasi pada main.dart.",
  ),

  const SizedBox(height: 20),

  _buildTitle("Output"),

  _buildOutputCard(
    CupertinoIcons.check_mark_circled,
    "Mahasiswa mampu menggunakan CheckBox dan state management pada Flutter.",
  ),
],
            if (title == "Pertemuan 7") ...[
              const SizedBox(height: 30),

              _buildSectionTitle("1. Pengenalan RadioButton"),

              _buildContent(
                "RadioButton adalah komponen UI yang memungkinkan pengguna memilih satu opsi dari beberapa pilihan.",
              ),

              _buildBullet("Digunakan untuk formulir pilihan tunggal."),
              _buildBullet("Digunakan pada pengaturan preferensi pengguna."),
              _buildBullet("Digunakan pada kuis atau filter data."),

              const SizedBox(height: 20),

              _buildSectionTitle("2. Properti Utama RadioButton"),

              _buildBullet("value"),
              _buildBullet("groupValue"),
              _buildBullet("onChanged"),
              _buildBullet("activeColor"),
              _buildBullet("toggleable"),

              const SizedBox(height: 20),

              _buildSectionTitle("3. Jenis-Jenis RadioButton"),

              _buildBullet("RadioListTile"),
              _buildBullet("Radio Horizontal"),
              _buildBullet("Radio Toggleable"),

              const SizedBox(height: 20),

              _buildSectionTitle("4. Contoh Radio Button"),

              const StatefulRadioExample(),

              const SizedBox(height: 20),

              _buildSectionTitle("5. Latihan Praktis & Struktur Proyek"),

              _buildContent(
                "Mahasiswa mempraktikkan penggunaan RadioButton dengan mengelola state pilihan secara dinamis.",
              ),
            ],

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTitle(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10, top: 10),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildContent(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 16,
          height: 1.5,
        ),
      ),
    );
  }

  Widget _buildBullet(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("• "),
          Expanded(
            child: Text(text),
          ),
        ],
      ),
    );
  }

  Widget _buildOutputCard(IconData icon, String text) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: CupertinoColors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Icon(
            icon,
            color: CupertinoColors.activeBlue,
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Text(
              text,
              style: const TextStyle(fontSize: 15),
            ),
          ),
        ],
      ),
    );
  }
}

class CupertinoCheckboxExample extends StatefulWidget {
  @override
  State<CupertinoCheckboxExample> createState() =>
      _CupertinoCheckboxExampleState();
}

class _CupertinoCheckboxExampleState
    extends State<CupertinoCheckboxExample> {
  bool checked = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CupertinoSwitch(
          value: checked,
          onChanged: (value) {
            setState(() {
              checked = value;
            });
          },
        ),

        const SizedBox(height: 10),

        Text(
          checked
              ? "Checkbox Aktif"
              : "Checkbox Tidak Aktif",
        ),
      ],
    );
  }
}

class CupertinoRadioExample extends StatefulWidget {
  @override
  State<CupertinoRadioExample> createState() =>
      _CupertinoRadioExampleState();
}

class _CupertinoRadioExampleState
    extends State<CupertinoRadioExample> {
  String selected = "Flutter";

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CupertinoButton(
          color: selected == "Flutter"
              ? CupertinoColors.activeBlue
              : CupertinoColors.systemGrey4,
          child: const Text("Flutter"),
          onPressed: () {
            setState(() {
              selected = "Flutter";
            });
          },
        ),

        const SizedBox(height: 10),

        CupertinoButton(
          color: selected == "Dart"
              ? CupertinoColors.activeBlue
              : CupertinoColors.systemGrey4,
          child: const Text("Dart"),
          onPressed: () {
            setState(() {
              selected = "Dart";
            });
          },
        ),

        const SizedBox(height: 20),

        Text(
          "Pilihan: $selected",
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}

class ListTileWidget extends StatelessWidget {
  final String title;
  final String subtitle;

  const ListTileWidget({
    super.key,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      child: Row(
        children: [
          const Icon(
            CupertinoIcons.square_list,
            color: CupertinoColors.activeBlue,
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                  ),
                ),

                Text(
                  subtitle,
                  style: const TextStyle(
                    color: CupertinoColors.systemGrey,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
class StatefulCheckbox extends StatefulWidget {
  const StatefulCheckbox({super.key});

  @override
  State<StatefulCheckbox> createState() => _StatefulCheckboxState();
}

class _StatefulCheckboxState extends State<StatefulCheckbox> {
  bool isChecked = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: CupertinoColors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        children: [
          Row(
            children: [
              CupertinoSwitch(
                value: isChecked,
                onChanged: (value) {
                  setState(() {
                    isChecked = value;
                  });
                },
              ),

              const SizedBox(width: 12),

              Expanded(
                child: Text(
                  isChecked
                      ? "Checkbox Aktif"
                      : "Checkbox Tidak Aktif",
                  style: const TextStyle(
                    fontSize: 16,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 15),

          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: isChecked
                  ? CupertinoColors.activeGreen
                  : CupertinoColors.systemGrey5,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              isChecked
                  ? "Status: TRUE"
                  : "Status: FALSE",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: isChecked
                    ? CupertinoColors.white
                    : CupertinoColors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
class StatefulRadioExample extends StatefulWidget {
  const StatefulRadioExample({super.key});

  @override
  State<StatefulRadioExample> createState() =>
      _StatefulRadioExampleState();
}

class _StatefulRadioExampleState
    extends State<StatefulRadioExample> {

  String selectedValue = "Flutter";

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: CupertinoColors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        children: [

          // OPTION 1
          GestureDetector(
            onTap: () {
              setState(() {
                selectedValue = "Flutter";
              });
            },
            child: Row(
              children: [
                Icon(
                  selectedValue == "Flutter"
                      ? CupertinoIcons.largecircle_fill_circle
                      : CupertinoIcons.circle,
                  color: CupertinoColors.activeBlue,
                ),

                const SizedBox(width: 12),

                const Text(
                  "Flutter",
                  style: TextStyle(fontSize: 16),
                ),
              ],
            ),
          ),

          const SizedBox(height: 15),

          // OPTION 2
          GestureDetector(
            onTap: () {
              setState(() {
                selectedValue = "Dart";
              });
            },
            child: Row(
              children: [
                Icon(
                  selectedValue == "Dart"
                      ? CupertinoIcons.largecircle_fill_circle
                      : CupertinoIcons.circle,
                  color: CupertinoColors.activeBlue,
                ),

                const SizedBox(width: 12),

                const Text(
                  "Dart",
                  style: TextStyle(fontSize: 16),
                ),
              ],
            ),
          ),

          const SizedBox(height: 15),

          // OPTION 3
          GestureDetector(
            onTap: () {
              setState(() {
                selectedValue = "Android";
              });
            },
            child: Row(
              children: [
                Icon(
                  selectedValue == "Android"
                      ? CupertinoIcons.largecircle_fill_circle
                      : CupertinoIcons.circle,
                  color: CupertinoColors.activeBlue,
                ),

                const SizedBox(width: 12),

                const Text(
                  "Android",
                  style: TextStyle(fontSize: 16),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: CupertinoColors.activeBlue,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              "Pilihan: $selectedValue",
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: CupertinoColors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}