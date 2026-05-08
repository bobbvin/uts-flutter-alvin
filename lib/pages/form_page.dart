import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'profile_page.dart';
import 'user_model.dart';

class FormPage extends StatefulWidget {
  @override
  State<FormPage> createState() => _FormPageState();
}

class _FormPageState extends State<FormPage> {
  final nama = TextEditingController();
  final alamat = TextEditingController();
  final nim = TextEditingController();
  final kelas = TextEditingController();

  String? jenisKelamin;
  String tanggalLahir = "";

  DateTime selectedDate = DateTime(2005);

  @override
  void initState() {
    super.initState();

    // 🔥 FIX: kasih delay kecil biar data kebaca stabil
    WidgetsBinding.instance.addPostFrameCallback((_) {
      setState(() {
        nama.text = UserModel.name;
        alamat.text = UserModel.address;
        nim.text = UserModel.nim;
        kelas.text = UserModel.kelas;

        if (UserModel.gender == "L" || UserModel.gender == "P") {
          jenisKelamin = UserModel.gender;
        } else {
          jenisKelamin = null;
        }

        tanggalLahir =
            UserModel.dateOfBirth == "-" ? "" : UserModel.dateOfBirth;
      });
    });
  }

@override
void didChangeDependencies() {
  super.didChangeDependencies();

  setState(() {
    nama.text = UserModel.name;
    nim.text = UserModel.nim;
    kelas.text = UserModel.kelas;
    alamat.text = UserModel.address;
    jenisKelamin = UserModel.gender == "-" ? null : UserModel.gender;
    tanggalLahir = UserModel.dateOfBirth;
  });
}

  void showIOSPopup(String text) {
    showCupertinoDialog(
      context: context,
      builder: (context) => CupertinoAlertDialog(
        title: const Text("Warning"),
        content: Text(text),
        actions: [
          CupertinoDialogAction(
            child: const Text("OK"),
            onPressed: () => Navigator.pop(context),
          ),
        ],
      ),
    );
  }

  void showSuccessPopup() {
    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: "Success",
      transitionDuration: const Duration(milliseconds: 350),
      pageBuilder: (context, animation1, animation2) {
        return Center(
          child: Material(
            color: Colors.transparent,
            child: CupertinoAlertDialog(
              title: Column(
                children: const [
                  Icon(
                    CupertinoIcons.check_mark_circled_solid,
                    color: CupertinoColors.activeGreen,
                    size: 50,
                  ),
                  SizedBox(height: 10),
                  Text(
                    "Saved Successfully",
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 18,
                    ),
                  ),
                ],
              ),
              content: const Padding(
                padding: EdgeInsets.only(top: 8),
                child: Text(
                  "Your profile has been saved successfully.",
                  textAlign: TextAlign.center,
                ),
              ),
              actions: [
                CupertinoDialogAction(
                  child: const Text("Later"),
                  onPressed: () => Navigator.pop(context),
                ),
                CupertinoDialogAction(
                  isDefaultAction: true,
                  child: const Text("View Profile"),
                  onPressed: () {
                    Navigator.pop(context);
                    Navigator.push(
                      context,
                      CupertinoPageRoute(
                        builder: (context) => ProfilePage(),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  bool validateForm() {
    if (nama.text.isEmpty) return showError("Name must be filled");
    if (nim.text.isEmpty) return showError("NIM must be filled");
    if (kelas.text.isEmpty) return showError("Class must be filled");
    if (tanggalLahir.isEmpty) return showError("Birth date must be selected");
    if (alamat.text.isEmpty) return showError("Address must be filled");
    if (jenisKelamin == null) return showError("Gender must be selected");
    return true;
  }

  bool showError(String msg) {
    showIOSPopup(msg);
    return false;
  }

  void pilihTanggal() {
    showCupertinoModalPopup(
      context: context,
      builder: (popupContext) => Container(
        height: 320,
        color: CupertinoColors.systemBackground,
        child: Column(
          children: [
            Container(
              height: 50,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CupertinoButton(
                    padding: EdgeInsets.zero,
                    child: const Text("Cancel"),
                    onPressed: () => Navigator.pop(popupContext),
                  ),
                  const Text("Birth Date"),
                  CupertinoButton(
                    padding: EdgeInsets.zero,
                    child: const Text("Done"),
                    onPressed: () {
                      setState(() {
                        tanggalLahir = DateFormat(
                          'dd MMMM yyyy',
                          'id_ID',
                        ).format(selectedDate);
                      });
                      Navigator.pop(popupContext);
                    },
                  ),
                ],
              ),
            ),
            Expanded(
              child: CupertinoDatePicker(
                mode: CupertinoDatePickerMode.date,
                initialDateTime: selectedDate,
                minimumDate: DateTime(1990),
                maximumDate: DateTime.now(),
                onDateTimeChanged: (val) => selectedDate = val,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget iosInput(TextEditingController c, String hint, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: CupertinoTextField(
        controller: c,
        placeholder: hint,
        prefix: Padding(
          padding: const EdgeInsets.only(left: 10),
          child: Icon(icon, size: 18, color: CupertinoColors.systemGrey),
        ),
        padding: const EdgeInsets.all(12),
        style: const TextStyle(fontSize: 15),
        decoration: BoxDecoration(
          border: Border.all(color: CupertinoColors.systemGrey4),
          borderRadius: BorderRadius.circular(10),
          color: CupertinoColors.white,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: const Color(0xFFF2F2F7),
      navigationBar: const CupertinoNavigationBar(
        middle: Text("Form"),
      ),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              const Text(
                "Complete Your Profile",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              iosInput(nama, "Full Name", CupertinoIcons.person),
              iosInput(nim, "NIM", CupertinoIcons.creditcard),
              iosInput(kelas, "Class", CupertinoIcons.square_grid_2x2),
              iosInput(alamat, "Address", CupertinoIcons.house),

              GestureDetector(
                onTap: pilihTanggal,
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  margin: const EdgeInsets.only(bottom: 10),
                  decoration: BoxDecoration(
                    border: Border.all(color: CupertinoColors.systemGrey4),
                    borderRadius: BorderRadius.circular(10),
                    color: CupertinoColors.white,
                  ),
                  child: Text(
                    tanggalLahir == ""
                        ? "Select Birth Date"
                        : tanggalLahir,
                    style: const TextStyle(fontSize: 15),
                  ),
                ),
              ),

              CupertinoSegmentedControl<String>(
                groupValue: jenisKelamin,
                children: const {
                  "L": Padding(
                    padding: EdgeInsets.all(8),
                    child: Text("Male"),
                  ),
                  "P": Padding(
                    padding: EdgeInsets.all(8),
                    child: Text("Female"),
                  ),
                },
                onValueChanged: (val) {
                  setState(() => jenisKelamin = val);
                },
              ),

              const SizedBox(height: 20),

              SizedBox(
                width: double.infinity,
                child: CupertinoButton.filled(
                  child: const Text("Save"),
                  onPressed: () async {
                    if (!validateForm()) return;

                    UserModel.name = nama.text;
                    UserModel.nim = nim.text;
                    UserModel.kelas = kelas.text;
                    UserModel.dateOfBirth = tanggalLahir;
                    UserModel.address = alamat.text;
                    UserModel.gender = jenisKelamin ?? "-";

                    await UserModel.save();
await UserModel.load(); // 🔥 penting

setState(() {});

                    print("AFTER SAVE NAME: ${UserModel.name}");

                    setState(() {});

                    showSuccessPopup();
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}