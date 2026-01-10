import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:image_picker/image_picker.dart';
import 'package:file_picker/file_picker.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/localization/l10n/app_localizations.dart';
import '../../../../core/components/app_text_field.dart';
import '../../../../core/components/app_button.dart';
import '../../../../core/components/app_custom_bar.dart';
import '../viewmodels/account_view_model.dart';
import '../../data/models/user_model.dart';

class EditProfileView extends ConsumerStatefulWidget {
  const EditProfileView({super.key});

  @override
  ConsumerState<EditProfileView> createState() => _EditProfileViewState();
}

class _EditProfileViewState extends ConsumerState<EditProfileView> {
  late TextEditingController _nameController;
  late TextEditingController _emailController;
  late TextEditingController _phoneController;
  late TextEditingController _bioController;
  late TextEditingController _addressController;
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    final user = ref.read(accountViewModelProvider).user;
    _nameController = TextEditingController(text: user?.name);
    _emailController = TextEditingController(text: user?.email);
    _phoneController = TextEditingController(text: user?.phoneNumber);
    _bioController = TextEditingController(text: user?.bio);
    _addressController = TextEditingController(text: user?.address);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _bioController.dispose();
    _addressController.dispose();
    super.dispose();
  }

  void _saveProfile() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final currentUser = ref.read(accountViewModelProvider).user;
    if (currentUser == null) return;

    final updatedUser = UserModel(
      id: currentUser.id,
      name: _nameController.text,
      email: _emailController.text,
      phoneNumber: _phoneController.text,
      photoUrl: currentUser.photoUrl,
      bio: _bioController.text,
      address: _addressController.text,
      createdAt: currentUser.createdAt,
    );

    await ref
        .read(accountViewModelProvider.notifier)
        .updateProfile(updatedUser);
    if (mounted && ref.read(accountViewModelProvider).error == null) {
      context.pop();
    }
  }

  Future<void> _pickImage(ImageSource source) async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: source);
    if (pickedFile != null) {
      await ref
          .read(accountViewModelProvider.notifier)
          .updateProfilePhoto(pickedFile.path);
    }
  }

  Future<void> _pickFile() async {
    final result = await FilePicker.platform.pickFiles(type: FileType.image);
    if (result != null && result.files.single.path != null) {
      await ref
          .read(accountViewModelProvider.notifier)
          .updateProfilePhoto(result.files.single.path!);
    }
  }

  void _showPhotoOptions() {
    final l10n = AppLocalizations.of(context)!;
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        padding: EdgeInsets.all(24.w),
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              l10n.changePhoto,
              style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 24.h),
            _buildOption(
              icon: Icons.camera_alt,
              title: l10n.takePhoto,
              onTap: () {
                Navigator.pop(context);
                _pickImage(ImageSource.camera);
              },
            ),
            _buildOption(
              icon: Icons.photo_library,
              title: l10n.chooseFromGallery,
              onTap: () {
                Navigator.pop(context);
                _pickImage(ImageSource.gallery);
              },
            ),
            _buildOption(
              icon: Icons.folder,
              title: l10n.chooseFromFile,
              onTap: () {
                Navigator.pop(context);
                _pickFile();
              },
            ),
            _buildOption(
              icon: Icons.delete,
              title: l10n.removePhoto,
              color: Colors.red,
              onTap: () {
                Navigator.pop(context);
                ref
                    .read(accountViewModelProvider.notifier)
                    .removeProfilePhoto();
              },
            ),
            SizedBox(height: 16.h),
          ],
        ),
      ),
    );
  }

  Widget _buildOption({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    Color? color,
  }) {
    return ListTile(
      leading: Icon(icon, color: color ?? AppColors.primary),
      title: Text(title, style: TextStyle(color: color)),
      onTap: onTap,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final accountState = ref.watch(accountViewModelProvider);
    final isLoading = accountState.isLoading;

    return Scaffold(
      backgroundColor: isDark ? AppColors.backgroundDark : AppColors.background,
      appBar: AppCustomBar(
        title: l10n.editProfile,
        isDark: isDark,
        showBackButton: true,
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: EdgeInsets.all(24.w),
          child: Column(
            children: [
              GestureDetector(
                onTap: _showPhotoOptions,
                child: Center(
                  child: Stack(
                    children: [
                      Container(
                        width: 100.w,
                        height: 100.w,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: AppColors.primary,
                            width: 2,
                          ),
                        ),
                        child: ClipOval(
                          child: accountState.user?.photoUrl != null
                              ? (accountState.user!.photoUrl!.startsWith('http')
                                    ? Image.network(
                                        accountState.user!.photoUrl!,
                                        fit: BoxFit.cover,
                                      )
                                    : Image.file(
                                        File(accountState.user!.photoUrl!),
                                        fit: BoxFit.cover,
                                      ))
                              : Icon(
                                  Icons.person,
                                  size: 50.sp,
                                  color: Colors.grey,
                                ),
                        ),
                      ),
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: Container(
                          padding: EdgeInsets.all(8.w),
                          decoration: const BoxDecoration(
                            color: AppColors.primary,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.camera_alt,
                            color: Colors.white,
                            size: 16.sp,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 32.h),
              AppTextField(
                controller: _nameController,
                hintText: l10n.fullNamePlaceholder,
                isDark: isDark,
                title: l10n.fullName,
                isRequired: true,
                validator: (value) {
                  if (value != null && value.length < 3) {
                    return l10n.nameTooShort;
                  }
                  return null;
                },
                icon: HugeIcon(
                  icon: HugeIcons.strokeRoundedUser,
                  color: AppColors.primary,
                  size: 20.sp,
                ),
              ),
              SizedBox(height: 16.h),
              AppTextField(
                controller: _emailController,
                hintText: l10n.emailAddress,
                isDark: isDark,
                title: l10n.emailAddress,
                isRequired: true,
                validator: (value) {
                  if (value != null && value.isNotEmpty) {
                    final emailRegex = RegExp(
                      r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                    );
                    if (!emailRegex.hasMatch(value)) {
                      return l10n.invalidEmail;
                    }
                  }
                  return null;
                },
                icon: HugeIcon(
                  icon: HugeIcons.strokeRoundedMail01,
                  color: AppColors.primary,
                  size: 20.sp,
                ),
                keyboardType: TextInputType.emailAddress,
              ),
              SizedBox(height: 16.h),
              AppTextField(
                controller: _phoneController,
                hintText: l10n.phoneNumber,
                isDark: isDark,
                title: l10n.phoneNumber,
                isRequired: true,
                validator: (value) {
                  if (value != null && value.length < 9) {
                    return l10n.invalidPhone;
                  }
                  return null;
                },
                icon: HugeIcon(
                  icon: HugeIcons.strokeRoundedCall02,
                  color: AppColors.primary,
                  size: 20.sp,
                ),
                keyboardType: TextInputType.phone,
              ),
              SizedBox(height: 16.h),
              AppTextField(
                controller: _bioController,
                hintText: l10n.enterBio,
                isDark: isDark,
                title: l10n.bio,
                icon: HugeIcon(
                  icon: HugeIcons.strokeRoundedEdit02,
                  color: AppColors.primary,
                  size: 20.sp,
                ),
              ),
              SizedBox(height: 40.h),
              AppButton(
                text: l10n.saveChanges,
                onPressed: _saveProfile,
                isLoading: isLoading,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
