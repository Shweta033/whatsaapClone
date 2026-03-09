import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../home_Tabs/home_Screen.dart';
import '../states/app_state.dart';

class ProfileSetupScreen extends StatefulWidget {
  const ProfileSetupScreen({super.key});

  @override
  State<ProfileSetupScreen> createState() => _ProfileSetupScreenState();
}

class _ProfileSetupScreenState extends State<ProfileSetupScreen> {
  final _nameController = TextEditingController(text: 'Aman');
  final _aboutController = TextEditingController(text: 'Available');
  final ImagePicker _picker = ImagePicker();

  static const Color _waGreen = Color(0xFF128C7E);
  File? _pickedImage;

  @override
  void dispose() {
    _nameController.dispose();
    _aboutController.dispose();
    super.dispose();
  }

  Future<void> _pickImage(ImageSource source) async {
    try {
      final XFile? file = await _picker.pickImage(
        source: source,
        imageQuality: 80,
        maxWidth: 1200,
      );

      if (file == null) return;

      setState(() {
        _pickedImage = File(file.path);
      });
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Image pick failed. Please try again.')),
      );
    }
  }

  Future<void> _showImageSourceSheet() async {
    await showModalBottomSheet<void>(
      context: context,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.photo_camera),
              title: const Text('Camera'),
              onTap: () {
                Navigator.pop(context);
                _pickImage(ImageSource.camera);
              },
            ),
            ListTile(
              leading: const Icon(Icons.photo_library),
              title: const Text('Gallery'),
              onTap: () {
                Navigator.pop(context);
                _pickImage(ImageSource.gallery);
              },
            ),
          ],
        ),
      ),
    );
  }

  void _continue(AppState state) {
    final name = _nameController.text.trim();
    final about = _aboutController.text.trim();

    if (name.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Please enter your name')));
      return;
    }

    state.updateProfile(name: name, about: about.isEmpty ? 'Available' : about);

    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const HomeShellScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);

    ImageProvider avatarProvider;
    if (_pickedImage != null) {
      avatarProvider = FileImage(_pickedImage!);
    } else {
      avatarProvider = NetworkImage(state.currentUser.avatarUrl);
    }

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Profile info',
          style: TextStyle(
            color: _waGreen,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 8),
              Text(
                'Please provide your name and an optional profile photo',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.grey.shade700,
                  fontSize: 14,
                  height: 1.35,
                ),
              ),
              const SizedBox(height: 28),
              Center(
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    CircleAvatar(
                      radius: 52,
                      backgroundColor: const Color(0xFFE9F6F4),
                      backgroundImage: avatarProvider,
                    ),
                    Positioned(
                      right: -2,
                      bottom: -2,
                      child: InkWell(
                        onTap: _showImageSourceSheet,
                        borderRadius: BorderRadius.circular(20),
                        child: Container(
                          height: 34,
                          width: 34,
                          decoration: const BoxDecoration(
                            color: _waGreen,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.camera_alt,
                            color: Colors.white,
                            size: 18,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 34),
              TextField(
                controller: _nameController,
                maxLength: 25,
                textCapitalization: TextCapitalization.words,
                decoration: const InputDecoration(
                  counterText: '',
                  hintText: 'Type your name here',
                  prefixIcon: Icon(Icons.person_outline, color: _waGreen),
                  enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: _waGreen, width: 1.3),
                  ),
                  focusedBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: _waGreen, width: 2),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              TextField(
                controller: _aboutController,
                maxLength: 60,
                decoration: const InputDecoration(
                  counterText: '',
                  hintText: 'Status',
                  prefixIcon: Icon(Icons.info_outline, color: _waGreen),
                  enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: _waGreen, width: 1.3),
                  ),
                  focusedBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: _waGreen, width: 2),
                  ),
                ),
              ),
              const Spacer(),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: _waGreen,
        onPressed: () => _continue(state),
        child: const Icon(Icons.arrow_forward, color: Colors.white),
      ),
    );
  }
}
