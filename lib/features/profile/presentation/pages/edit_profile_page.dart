import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/utils/extensions.dart';
import '../../../../core/utils/validators.dart';
import '../../../../injection_container.dart';
import '../../../auth/presentation/widgets/custom_text_field.dart';
import '../../../auth/presentation/widgets/primary_button.dart';
import '../../domain/entities/profile_entity.dart';
import '../bloc/profile_bloc.dart';

class EditProfilePage extends StatefulWidget {
  final ProfileEntity profile;

  const EditProfilePage({
    super.key,
    required this.profile,
  });

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _phoneController;
  late final TextEditingController _avatarController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.profile.name);
    _phoneController = TextEditingController(text: widget.profile.phone ?? '');
    _avatarController = TextEditingController(text: widget.profile.avatar ?? '');
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _avatarController.dispose();
    super.dispose();
  }

  void _handleUpdate() {
    if (_formKey.currentState!.validate()) {
      context.read<ProfileBloc>().add(
            UpdateProfileRequested(
              name: _nameController.text.trim(),
              phone: _phoneController.text.trim().isEmpty
                  ? null
                  : _phoneController.text.trim(),
              avatar: _avatarController.text.trim().isEmpty
                  ? null
                  : _avatarController.text.trim(),
            ),
          );
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<ProfileBloc>(),
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            'تعديل الملف الشخصي',
            style: AppTextStyles.headlineMedium,
          ),
        ),
        body: BlocConsumer<ProfileBloc, ProfileState>(
          listener: (context, state) {
            if (state is ProfileUpdated) {
              context.showSnackBar(
                'تم تحديث الملف الشخصي بنجاح',
                backgroundColor: AppColors.success,
              );
              Navigator.of(context).pop();
            } else if (state is ProfileError) {
              context.showSnackBar(
                state.message,
                backgroundColor: AppColors.error,
              );
            }
          },
          builder: (context, state) {
            final isLoading = state is ProfileLoading;

            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: 20),
                    
                    Center(
                      child: Stack(
                        children: [
                          CircleAvatar(
                            radius: 60,
                            backgroundColor: AppColors.primary,
                            backgroundImage: _avatarController.text.isNotEmpty
                                ? NetworkImage(_avatarController.text)
                                : null,
                            child: _avatarController.text.isEmpty
                                ? Text(
                                    widget.profile.name.initials,
                                    style: AppTextStyles.displayMedium.copyWith(
                                      color: AppColors.textLight,
                                    ),
                                  )
                                : null,
                          ),
                          Positioned(
                            bottom: 0,
                            right: 0,
                            child: Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: AppColors.primary,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: AppColors.surface,
                                  width: 2,
                                ),
                              ),
                              child: const Icon(
                                Icons.camera_alt,
                                color: AppColors.textLight,
                                size: 20,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    
                    const SizedBox(height: 32),
                    
                    CustomTextField(
                      controller: _nameController,
                      label: 'الاسم الكامل',
                      hint: 'أدخل اسمك الكامل',
                      prefixIcon: Icons.person_outline,
                      enabled: !isLoading,
                      validator: Validators.validateName,
                    ),
                    
                    const SizedBox(height: 16),
                    
                    CustomTextField(
                      controller: _phoneController,
                      label: 'رقم الهاتف (اختياري)',
                      hint: '05xxxxxxxx',
                      prefixIcon: Icons.phone_outlined,
                      keyboardType: TextInputType.phone,
                      enabled: !isLoading,
                      validator: Validators.validatePhone,
                    ),
                    
                    const SizedBox(height: 16),
                    
                    CustomTextField(
                      controller: _avatarController,
                      label: 'رابط الصورة الشخصية (اختياري)',
                      hint: 'https://example.com/avatar.jpg',
                      prefixIcon: Icons.image_outlined,
                      keyboardType: TextInputType.url,
                      enabled: !isLoading,
                      validator: Validators.validateUrl,
                    ),
                    
                    const SizedBox(height: 16),
                    
                    Card(
                      color: AppColors.backgroundLight,
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                const Icon(
                                  Icons.info_outline,
                                  color: AppColors.info,
                                  size: 20,
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  'معلومات غير قابلة للتعديل',
                                  style: AppTextStyles.titleSmall.copyWith(
                                    color: AppColors.info,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            _buildReadOnlyField('البريد الإلكتروني', widget.profile.email),
                            const SizedBox(height: 8),
                            _buildReadOnlyField('الدور', _getRoleText(widget.profile.role)),
                          ],
                        ),
                      ),
                    ),
                    
                    const SizedBox(height: 32),
                    
                    PrimaryButton(
                      text: 'حفظ التغييرات',
                      onPressed: isLoading ? null : _handleUpdate,
                      isLoading: isLoading,
                    ),
                    
                    const SizedBox(height: 16),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildReadOnlyField(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: AppTextStyles.bodySmall.copyWith(
            color: AppColors.textSecondary,
          ),
        ),
        Text(
          value,
          style: AppTextStyles.bodyMedium,
        ),
      ],
    );
  }

  String _getRoleText(String role) {
    switch (role) {
      case 'job_seeker':
        return 'باحث عن عمل';
      case 'employer':
        return 'صاحب عمل';
      case 'consultant':
        return 'استشاري مهني';
      case 'admin':
        return 'مدير';
      default:
        return role;
    }
  }
}
