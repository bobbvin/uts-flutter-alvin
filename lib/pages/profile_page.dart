import 'dart:typed_data';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'user_model.dart';
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class ProfileImageService {
  static const String _key = "profile_image";

  static Future<void> saveImage(Uint8List bytes) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, base64Encode(bytes));
  }

  static Future<Uint8List?> loadImage() async {
    final prefs = await SharedPreferences.getInstance();
    final img = prefs.getString(_key);
    if (img == null) return null;
    return base64Decode(img);
  }
}

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  Uint8List? image;

  @override
  void initState() {
    super.initState();
    loadAll();
  }

  Future<void> loadAll() async {
    await UserModel.load(); // 🔥 penting biar data paling update

    final img = await ProfileImageService.loadImage();

    if (!mounted) return;
    setState(() {
      image = img;
    });

    // DEBUG
    print("NAME (PROFILE PAGE): ${UserModel.name}");
  }

  Future<void> pickImage() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);

    if (picked != null) {
      final bytes = await picked.readAsBytes();
      await ProfileImageService.saveImage(bytes);

      if (!mounted) return;
      setState(() {
        image = bytes;
      });
    }
  }

  Widget avatar() {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        GestureDetector(
          onTap: pickImage,
          child: CircleAvatar(
            radius: 55,
            backgroundImage:
                image != null ? MemoryImage(image!) : null,
            child: image == null
                ? const Icon(CupertinoIcons.person_solid, size: 50)
                : null,
          ),
        ),

        if (image == null)
          Positioned(
            bottom: -2,
            right: -2,
            child: GestureDetector(
              onTap: pickImage,
              child: Container(
                padding: const EdgeInsets.all(6),
                decoration: const BoxDecoration(
                  color: CupertinoColors.activeBlue,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  CupertinoIcons.add,
                  size: 18,
                  color: CupertinoColors.white,
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget infoRow(String title, String value, IconData icon) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Color(0xFFE5E5EA)),
        ),
      ),
      child: Row(
        children: [
          Icon(icon, size: 18, color: CupertinoColors.systemGrey),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Text(
            value.isEmpty ? "-" : value,
            style: const TextStyle(
              fontSize: 14,
              color: CupertinoColors.systemGrey,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(
        middle: Text(
          "Profile",
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
      ),
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const SizedBox(height: 20),

            Center(child: avatar()),

            const SizedBox(height: 15),

            Center(
              child: Text(
                UserModel.name.isEmpty ? "-" : UserModel.name,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),

            const SizedBox(height: 25),

            Container(
              decoration: BoxDecoration(
                color: CupertinoColors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFFE5E5EA)),
              ),
              child: Column(
                children: [
                  infoRow("NIM", UserModel.nim, CupertinoIcons.number),
                  infoRow("Kelas", UserModel.kelas, CupertinoIcons.group_solid),
                  infoRow("Address", UserModel.address, CupertinoIcons.location),
                  infoRow("Gender", UserModel.gender, CupertinoIcons.person),
                  infoRow("Birth Date", UserModel.dateOfBirth, CupertinoIcons.calendar),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}