import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../injection_container.dart';
import '../../../auth/presentation/widgets/primary_button.dart';
import '../blocs/job_details_bloc.dart';
import 'apply_job_page.dart';

/// صفحة تفاصيل الوظيفة (Job Details Page)
class JobDetailsPage extends StatelessWidget {
  final String jobId;

  const JobDetailsPage({
    super.key,
    required this.jobId,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<JobDetailsBloc>()
        ..add(LoadJobDetailsRequested(jobId)),
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            'تفاصيل الوظيفة',
            style: AppTextStyles.headlineMedium,
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.share),
              onPressed: () {
                // TODO: Implement share
              },
            ),
            IconButton(
              icon: const Icon(Icons.bookmark_border),
              onPressed: () {
                // TODO: Implement save job
              },
            ),
          ],
        ),
        body: BlocBuilder<JobDetailsBloc, JobDetailsState>(
          builder: (context, state) {
            if (state is JobDetailsLoading) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            } else if (state is JobDetailsError) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.error_outline,
                      size: 64,
                      color: AppColors.error,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      state.message,
                      style: AppTextStyles.bodyLarge,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton.icon(
                      onPressed: () {
                        context.read<JobDetailsBloc>().add(
                              LoadJobDetailsRequested(jobId),
                            );
                      },
                      icon: const Icon(Icons.refresh),
                      label: const Text('إعادة المحاولة'),
                    ),
                  ],
                ),
              );
            } else if (state is JobDetailsLoaded) {
              final job = state.job;

              return Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Company Logo and Title
                          Center(
                            child: Column(
                              children: [
                                Container(
                                  width: 80,
                                  height: 80,
                                  decoration: BoxDecoration(
                                    color: AppColors.backgroundLight,
                                    borderRadius: BorderRadius.circular(16),
                                    border: Border.all(color: AppColors.border),
                                  ),
                                  child: job.companyLogo != null
                                      ? ClipRRect(
                                          borderRadius: BorderRadius.circular(16),
                                          child: Image.network(
                                            job.companyLogo!,
                                            fit: BoxFit.cover,
                                            errorBuilder: (context, error, stackTrace) =>
                                                const Icon(
                                              Icons.business,
                                              size: 40,
                                              color: AppColors.textSecondary,
                                            ),
                                          ),
                                        )
                                      : const Icon(
                                          Icons.business,
                                          size: 40,
                                          color: AppColors.textSecondary,
                                        ),
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  job.title,
                                  style: AppTextStyles.headlineMedium,
                                  textAlign: TextAlign.center,
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  job.companyName,
                                  style: AppTextStyles.bodyLarge.copyWith(
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 24),

                          // Info Cards
                          Row(
                            children: [
                              Expanded(
                                child: _buildInfoCard(
                                  icon: Icons.location_on_outlined,
                                  label: job.location,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: _buildInfoCard(
                                  icon: Icons.access_time,
                                  label: _formatEmploymentType(job.employmentType ?? ''),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Row(
                            children: [
                              Expanded(
                                child: _buildInfoCard(
                                  icon: Icons.attach_money,
                                  label: job.salary ?? 'غير محدد',
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: _buildInfoCard(
                                  icon: Icons.trending_up,
                                  label: _formatExperienceLevel(job.experienceLevel ?? ''),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 24),

                          // Description
                          _buildSection(
                            title: 'الوصف الوظيفي',
                            child: Text(
                              job.description,
                              style: AppTextStyles.bodyMedium,
                            ),
                          ),
                          const SizedBox(height: 24),

                          // Requirements
                          _buildSection(
                            title: 'المتطلبات',
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: job.requirements.map((req) {
                                return Padding(
                                  padding: const EdgeInsets.only(bottom: 8),
                                  child: Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      const Icon(
                                        Icons.check_circle,
                                        size: 20,
                                        color: AppColors.success,
                                      ),
                                      const SizedBox(width: 8),
                                      Expanded(
                                        child: Text(
                                          req,
                                          style: AppTextStyles.bodyMedium,
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              }).toList(),
                            ),
                          ),
                          const SizedBox(height: 24),

                          // Skills
                          if (job.skills != null && job.skills!.isNotEmpty)
                            _buildSection(
                              title: 'المهارات المطلوبة',
                              child: Wrap(
                                spacing: 8,
                                runSpacing: 8,
                                children: job.skills!.map((skill) {
                                  return Chip(
                                    label: Text(skill),
                                    backgroundColor: AppColors.backgroundLight,
                                    labelStyle: AppTextStyles.labelSmall,
                                  );
                                }).toList(),
                              ),
                            ),
                          const SizedBox(height: 24),

                          // Additional Info
                          _buildSection(
                            title: 'معلومات إضافية',
                            child: Column(
                              children: [
                                _buildInfoRow(
                                  'تاريخ النشر',
                                  DateFormat('dd/MM/yyyy').format(job.postedAt),
                                ),
                                if (job.applicantsCount != null)
                                  _buildInfoRow(
                                    'عدد المتقدمين',
                                    '${job.applicantsCount} متقدم',
                                  ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 100), // Space for button
                        ],
                      ),
                    ),
                  ),

                  // Apply Button
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.textPrimary.withOpacity(0.1),
                          blurRadius: 10,
                          offset: const Offset(0, -5),
                        ),
                      ],
                    ),
                    child: SafeArea(
                      child: PrimaryButton(
                        text: 'قدّم الآن',
                        icon: Icons.send,
                        onPressed: () {
                          Navigator.pushNamed(
                            context,
                            '/apply-job',
                            arguments: {
                              'jobId': job.id,
                              'jobTitle': job.title,
                            },
                          );
                        },
                      ),
                    ),
                  ),
                ],
              );
            }

            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }

  Widget _buildInfoCard({required IconData icon, required String label}) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.backgroundLight,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Icon(icon, size: 20, color: AppColors.primary),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              label,
              style: AppTextStyles.labelSmall,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSection({required String title, required Widget child}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: AppTextStyles.titleLarge,
        ),
        const SizedBox(height: 12),
        child,
      ],
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: AppTextStyles.bodyMedium.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
          Text(
            value,
            style: AppTextStyles.bodyMedium,
          ),
        ],
      ),
    );
  }

  String _formatEmploymentType(String type) {
    switch (type.toLowerCase()) {
      case 'full-time':
        return 'دوام كامل';
      case 'part-time':
        return 'دوام جزئي';
      case 'contract':
        return 'عقد';
      case 'remote':
        return 'عن بُعد';
      default:
        return type;
    }
  }

  String _formatExperienceLevel(String level) {
    switch (level.toLowerCase()) {
      case 'entry':
        return 'مبتدئ';
      case 'mid':
        return 'متوسط';
      case 'senior':
        return 'متقدم';
      default:
        return level;
    }
  }
}
