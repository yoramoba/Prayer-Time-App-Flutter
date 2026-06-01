import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';

import '../../../../core/storage/local_storage_service.dart';
import '../../../../core/widgets/app_form_fields.dart';
import '../../../../core/widgets/app_page.dart';
import '../../../auth/domain/entities/app_user.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _storage = const LocalStorageService();
  final _googleSignIn = GoogleSignIn(scopes: ['email', 'profile']);
  final _nameController = TextEditingController();
  final _genderController = TextEditingController();
  final _birthDateController = TextEditingController();
  final _phoneController = TextEditingController();
  final _countryController = TextEditingController();
  AppUser? _user;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _genderController.dispose();
    _birthDateController.dispose();
    _phoneController.dispose();
    _countryController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppPage(
      title: 'Profile',
      subtitle: 'Google account and editable personal information.',
      icon: Icons.person,
      child: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(18),
                    child: Column(
                      children: [
                        CircleAvatar(
                          radius: 36,
                          backgroundImage: _user?.photoUrl == null
                              ? null
                              : NetworkImage(_user!.photoUrl!),
                          child: _user?.photoUrl == null
                              ? const Icon(Icons.person, size: 36)
                              : null,
                        ),
                        const SizedBox(height: 10),
                        Text(
                          _user?.displayName ?? 'Guest user',
                          style: Theme.of(context).textTheme.titleLarge
                              ?.copyWith(fontWeight: FontWeight.w900),
                        ),
                        Text(_user?.email ?? 'Sign in to sync your profile.'),
                        const SizedBox(height: 14),
                        FilledButton.icon(
                          onPressed: _user == null ? _signIn : _signOut,
                          icon: Icon(
                            _user == null ? Icons.login : Icons.logout,
                          ),
                          label: Text(
                            _user == null ? 'Continue with Google' : 'Sign out',
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                if (_user != null)
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        children: [
                          AppTextField(
                            controller: _nameController,
                            label: 'Name',
                            icon: Icons.badge_outlined,
                            onSubmitted: (_) => _saveProfile(),
                          ),
                          const SizedBox(height: 10),
                          AppTextField(
                            controller: _genderController,
                            label: 'Gender',
                            icon: Icons.people_outline,
                            onSubmitted: (_) => _saveProfile(),
                          ),
                          const SizedBox(height: 10),
                          AppTextField(
                            controller: _birthDateController,
                            label: 'Birth date',
                            icon: Icons.cake_outlined,
                            onSubmitted: (_) => _saveProfile(),
                          ),
                          const SizedBox(height: 10),
                          AppTextField(
                            controller: _phoneController,
                            label: 'Phone',
                            icon: Icons.phone_outlined,
                            onSubmitted: (_) => _saveProfile(),
                          ),
                          const SizedBox(height: 10),
                          AppTextField(
                            controller: _countryController,
                            label: 'Country',
                            icon: Icons.public,
                            onSubmitted: (_) => _saveProfile(),
                          ),
                          const SizedBox(height: 14),
                          FilledButton.icon(
                            onPressed: _saveProfile,
                            icon: const Icon(Icons.save_outlined),
                            label: const Text('Save profile'),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
    );
  }

  Future<void> _loadProfile() async {
    final json = await _storage.getJson('profile');
    if (!mounted) return;
    setState(() {
      _user = json == null ? null : AppUser.fromJson(json);
      _syncControllers();
      _isLoading = false;
    });
  }

  Future<void> _signIn() async {
    try {
      final account = await _googleSignIn.signIn();
      if (account == null) return;
      final user = AppUser(
        id: account.id,
        displayName: account.displayName ?? account.email,
        email: account.email,
        photoUrl: account.photoUrl,
      );
      await _storage.setJson('profile', user.toJson());
      if (!mounted) return;
      setState(() {
        _user = user;
        _syncControllers();
      });
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Google sign-in needs platform OAuth/Firebase configuration.',
          ),
        ),
      );
    }
  }

  Future<void> _signOut() async {
    await _googleSignIn.signOut();
    await _storage.remove('profile');
    if (!mounted) return;
    setState(() {
      _user = null;
      _syncControllers();
    });
  }

  Future<void> _saveProfile() async {
    final current = _user;
    if (current == null) return;
    final updated = current.copyWith(
      displayName: _nameController.text.trim(),
      gender: _genderController.text.trim(),
      birthDate: _birthDateController.text.trim(),
      phone: _phoneController.text.trim(),
      country: _countryController.text.trim(),
    );
    await _storage.setJson('profile', updated.toJson());
    if (!mounted) return;
    setState(() => _user = updated);
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Profile saved.')));
  }

  void _syncControllers() {
    _nameController.text = _user?.displayName ?? '';
    _genderController.text = _user?.gender ?? '';
    _birthDateController.text = _user?.birthDate ?? '';
    _phoneController.text = _user?.phone ?? '';
    _countryController.text = _user?.country ?? '';
  }
}
