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
import '../../../../core/components/app_confirm_dialog.dart';
import '../../../../core/components/app_toast.dart';
import '../viewmodels/account_view_model.dart';
import '../viewmodels/edit_profile_view_model.dart';
import '../../data/models/user_model.dart';
import '../widgets/edit_profile_photo_profile.dart';
import '../widgets/edit_profile_photo_options_sheet.dart';
import '../widgets/edit_profile_photo_preview.dart';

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
        .read(editProfileViewModelProvider.notifier)
        .updateProfile(updatedUser);

    if (mounted) {
      final editState = ref.read(editProfileViewModelProvider);
      final l10n = AppLocalizations.of(context)!;
      if (!editState.hasError) {
        AppToast.show(context, l10n.profileUpdated, isSuccess: true);
        context.pop();
      } else {
        AppToast.show(context, l10n.profileUpdateFailed, isError: true);
      }
    }
  }

  Future<void> _pickImage(ImageSource source) async {
    final l10n = AppLocalizations.of(context)!;
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: source);
    if (pickedFile != null) {
      await ref
          .read(editProfileViewModelProvider.notifier)
          .updateProfilePhoto(pickedFile.path);

      if (mounted) {
        final editState = ref.read(editProfileViewModelProvider);
        if (!editState.hasError) {
          final accountState = ref.read(accountViewModelProvider);
          final isLocal =
              accountState.user?.photoUrl != null &&
              !accountState.user!.photoUrl!.startsWith('http');

          if (isLocal) {
            AppToast.show(context, l10n.profilePhotoSavedLocally);
          } else {
            AppToast.show(context, l10n.profilePhotoUpdated, isSuccess: true);
          }
        } else {
          AppToast.show(context, l10n.profilePhotoUpdateFailed, isError: true);
        }
      }
    }
  }

  Future<void> _pickFile() async {
    final l10n = AppLocalizations.of(context)!;
    final result = await FilePicker.platform.pickFiles(type: FileType.image);
    if (result != null && result.files.single.path != null) {
      await ref
          .read(editProfileViewModelProvider.notifier)
          .updateProfilePhoto(result.files.single.path!);

      if (mounted) {
        final editState = ref.read(editProfileViewModelProvider);
        if (!editState.hasError) {
          final accountState = ref.read(accountViewModelProvider);
          final isLocal =
              accountState.user?.photoUrl != null &&
              !accountState.user!.photoUrl!.startsWith('http');

          if (isLocal) {
            AppToast.show(context, l10n.profilePhotoSavedLocally);
          } else {
            AppToast.show(context, l10n.profilePhotoUpdated, isSuccess: true);
          }
        } else {
          AppToast.show(context, l10n.profilePhotoUpdateFailed, isError: true);
        }
      }
    }
  }

  void _showPhotoOptions() {
    final l10n = AppLocalizations.of(context)!;
    final hasPhoto = ref.read(accountViewModelProvider).user?.photoUrl != null;

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => EditProfilePhotoOptionsSheet(
        hasPhoto: hasPhoto,
        onPreview: () {
          Navigator.pop(context);
          _showPhotoPreview();
        },
        onCamera: () {
          Navigator.pop(context);
          _pickImage(ImageSource.camera);
        },
        onGallery: () {
          Navigator.pop(context);
          _pickImage(ImageSource.gallery);
        },
        onFile: () {
          Navigator.pop(context);
          _pickFile();
        },
        onRemove: () {
          Navigator.pop(context);
          AppConfirmDialog.show(
            context,
            title: l10n.confirmRemovePhoto,
            message: l10n.confirmRemovePhotoDesc,
            confirmText: l10n.confirm,
            cancelText: l10n.cancel,
            isDangerous: true,
            onConfirm: () async {
              await ref
                  .read(editProfileViewModelProvider.notifier)
                  .removeProfilePhoto();
              if (context.mounted) {
                AppToast.show(
                  context,
                  l10n.profilePhotoRemoved,
                  isSuccess: true,
                );
              }
            },
          );
        },
      ),
    );
  }

  void _showPhotoPreview() {
    final user = ref.read(accountViewModelProvider).user;
    if (user?.photoUrl == null) return;

    showDialog(
      context: context,
      builder: (context) => EditProfilePhotoPreview(photoUrl: user!.photoUrl!),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final accountState = ref.watch(accountViewModelProvider);
    final editProfileState = ref.watch(editProfileViewModelProvider);
    final isLoading = accountState.isLoading || editProfileState.isLoading;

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
              EditProfilePhotoProfile(
                photoUrl: accountState.user?.photoUrl,
                onTap: _showPhotoOptions,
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
