import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../providers/auth_provider.dart';
import '../../boards/providers/boards_provider.dart';
import '../../../data/repositories/storage_repository.dart';
import '../../../data/models/profile_model.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/constants/app_sizes.dart';

final storageRepositoryProvider = Provider((ref) => StorageRepository());

class ProfileSetupScreen extends ConsumerStatefulWidget {
  const ProfileSetupScreen({super.key});

  @override
  ConsumerState<ProfileSetupScreen> createState() => _ProfileSetupScreenState();
}

class _ProfileSetupScreenState extends ConsumerState<ProfileSetupScreen> {
  bool _isLoading = false;
  File? _avatarFile;
  final _displayNameController = TextEditingController();
  final _usernameController = TextEditingController();
  bool _isUsernameAvailable = true;
  bool _isCheckingUsername = false;

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final image = await picker.pickImage(source: ImageSource.gallery, imageQuality: 70);
    if (image != null) {
      setState(() => _avatarFile = File(image.path));
    }
  }

  void _checkUsername(String username) async {
    if (username.length < 3) return;
    setState(() => _isCheckingUsername = true);
    final available = await ref.read(authRepositoryProvider).isUsernameAvailable(username);
    if (mounted) {
      setState(() {
        _isUsernameAvailable = available;
        _isCheckingUsername = false;
      });
    }
  }

  Future<void> _submit() async {
    final name = _displayNameController.text.trim();
    final username = _usernameController.text.trim();
    
    if (name.isEmpty || username.isEmpty || !_isUsernameAvailable) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a valid name and username.')),
      );
      return;
    }

    setState(() => _isLoading = true);
    try {
      final user = ref.read(authNotifierProvider).value;
      if (user == null) return;

      String? avatarUrl;
      if (_avatarFile != null) {
        avatarUrl = await ref.read(storageRepositoryProvider).uploadImage(_avatarFile!, 'avatars');
      }

      final allCampuses = await Supabase.instance.client.from('campuses').select().limit(1);
      final campusId = allCampuses.isNotEmpty ? allCampuses[0]['id'] : null;
      
      final profile = ProfileModel(
        id: user.id,
        campusId: campusId,
        username: username,
        displayName: name,
        avatarUrl: avatarUrl,
        createdAt: DateTime.now(),
      );

      await ref.read(authRepositoryProvider).updateProfile(profile);
      ref.read(profileProvider.notifier).state = profile;

      if (mounted) {
        context.go('/');
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error: $e')));
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Complete Your Profile')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSizes.xxl),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 20),
            Center(
              child: GestureDetector(
                onTap: _pickImage,
                child: CircleAvatar(
                  radius: 60,
                  backgroundColor: AppColors.primary.withOpacity(0.1),
                  backgroundImage: _avatarFile != null ? FileImage(_avatarFile!) : null,
                  child: _avatarFile == null 
                      ? const Icon(Icons.camera_alt, size: 40, color: AppColors.primary)
                      : null,
                ),
              ),
            ),
            const SizedBox(height: 40),
            TextField(
              controller: _displayNameController,
              decoration: const InputDecoration(
                labelText: 'Full Name',
                hintText: 'e.g. John Doe',
              ),
            ),
            const SizedBox(height: 24),
            TextField(
              controller: _usernameController,
              onChanged: (val) => _checkUsername(val.trim()),
              decoration: InputDecoration(
                labelText: 'Username',
                hintText: 'unique_username',
                prefixText: '@',
                suffixIcon: _isCheckingUsername 
                    ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2))
                    : _isUsernameAvailable 
                        ? const Icon(Icons.check_circle, color: AppColors.success)
                        : null,
              ),
            ),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: _isLoading ? null : _submit,
              child: _isLoading 
                  ? const CircularProgressIndicator(color: Colors.white)
                  : const Text('Complete Setup'),
            ),
          ],
        ),
      ),
    );
  }
}
