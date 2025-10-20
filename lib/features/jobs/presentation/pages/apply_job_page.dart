import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../injection_container.dart';
import '../../../auth/presentation/widgets/custom_text_field.dart';
import '../../../auth/presentation/widgets/primary_button.dart';
import '../blocs/apply_job_bloc.dart';

/// صفحة التقديم على الوظيفة (Apply Job Page)
class ApplyJobPage extends StatefulWidget {
  final String jobId;
  final String jobTitle;

  const ApplyJobPage({
    super.key,
    required this.jobId,
    required this.jobTitle,
  });

  @override
  State<ApplyJobPage> createState() => _ApplyJobPageState();
}

class _ApplyJobPageState extends State<ApplyJobPage> {
  final _formKey = GlobalKey<FormState>();
  final _coverLetterController = TextEditingController();
  String? _selectedCvPath;

  @override
  void dispose() {
    _coverLetterController.dispose();
    super.dispose();
  }

  void _pickCv() {
    // TODO: Implement file picker
    // For now, we'll use a mock CV URL
    setState(() {
      _selectedCvPath = 'https://example.com/cv/user_cv.pdf';
    });
    
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('تم اختيار السيرة الذاتية'),
        backgroundColor: AppColors.success,
      ),
    );
  }

  void _submitApplication() {
    if (_formKey.currentState!.validate()) {
      if (_selectedCvPath == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('الرجاء اختيار السيرة الذاتية'),
            backgroundColor: AppColors.error,
          ),
        );
        return;
      }

      context.read<ApplyJobBloc>().add(
            SubmitApplicationRequested(
              jobId: widget.jobId,
              cvUrl: _selectedCvPath!,
              coverLetter: _coverLetterController.text.trim().isEmpty
                  ? null
                  : _coverLetterController.text.trim(),
            ),
          );
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<ApplyJobBloc>(),
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            'التقديم على الوظيفة',
            style: AppTextStyles.headlineMedium,
          ),
        ),
        body: BlocConsumer<ApplyJobBloc, ApplyJobState>(
          listener: (context, state) {
            if (state is ApplyJobSuccess) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('تم التقديم بنجاح!'),
                  backgroundColor: AppColors.success,
                ),
              );
              // Navigate back to jobs list
              Navigator.of(context).popUntil((route) => route.isFirst);
            } else if (state is ApplyJobError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message),
                  backgroundColor: AppColors.error,
                ),
              );
            }
          },
          builder: (context, state) {
            final isLoading = state is ApplyJobLoading;

            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Job Title Card
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'الوظيفة',
                              style: AppTextStyles.labelMedium.copyWith(
                                color: AppColors.textSecondary,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              widget.jobTitle,
                              style: AppTextStyles.titleLarge,
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),

                    // CV Upload Section
                    Text(
                      'السيرة الذاتية *',
                      style: AppTextStyles.titleSmall,
                    ),
                    const SizedBox(height: 12),
                    InkWell(
                      onTap: isLoading ? null : _pickCv,
                      borderRadius: BorderRadius.circular(12),
                      child: Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: _selectedCvPath != null
                                ? AppColors.success
                                : AppColors.border,
                            width: 2,
                          ),
                          borderRadius: BorderRadius.circular(12),
                          color: _selectedCvPath != null
                              ? AppColors.success.withOpacity(0.1)
                              : AppColors.backgroundLight,
                        ),
                        child: Column(
                          children: [
                            Icon(
                              _selectedCvPath != null
                                  ? Icons.check_circle
                                  : Icons.upload_file,
                              size: 48,
                              color: _selectedCvPath != null
                                  ? AppColors.success
                                  : AppColors.textSecondary,
                            ),
                            const SizedBox(height: 12),
                            Text(
                              _selectedCvPath != null
                                  ? 'تم اختيار السيرة الذاتية'
                                  : 'اضغط لرفع السيرة الذاتية',
                              style: AppTextStyles.bodyMedium.copyWith(
                                color: _selectedCvPath != null
                                    ? AppColors.success
                                    : AppColors.textSecondary,
                              ),
                            ),
                            if (_selectedCvPath == null) ...[
                              const SizedBox(height: 4),
                              Text(
                                'PDF, DOC, DOCX (حتى 5MB)',
                                style: AppTextStyles.bodySmall.copyWith(
                                  color: AppColors.textTertiary,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Cover Letter
                    CustomTextField(
                      controller: _coverLetterController,
                      label: 'خطاب التقديم (اختياري)',
                      hint: 'اكتب خطاب تقديم مختصر يوضح سبب اهتمامك بهذه الوظيفة...',
                      maxLines: 8,
                      enabled: !isLoading,
                    ),
                    const SizedBox(height: 24),

                    // Info Card
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.info.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: AppColors.info.withOpacity(0.3),
                        ),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.info_outline,
                            color: AppColors.info,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              'سيتم إرسال طلبك إلى الشركة وسيتم التواصل معك في حال تم قبول طلبك.',
                              style: AppTextStyles.bodySmall.copyWith(
                                color: AppColors.info,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 32),

                    // Submit Button
                    PrimaryButton(
                      text: 'إرسال الطلب',
                      icon: Icons.send,
                      onPressed: isLoading ? null : _submitApplication,
                      isLoading: isLoading,
                    ),
                    const SizedBox(height: 16),

                    // Cancel Button
                    OutlinedButton(
                      onPressed: isLoading
                          ? null
                          : () => Navigator.pop(context),
                      child: const Text('إلغاء'),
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
