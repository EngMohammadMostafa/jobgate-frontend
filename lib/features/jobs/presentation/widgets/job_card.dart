import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../domain/entities/job_entity.dart';

/// بطاقة الوظيفة (Job Card Widget)
class JobCard extends StatelessWidget {
  final JobEntity job;
  final VoidCallback onTap;

  const JobCard({
    super.key,
    required this.job,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header: Company Logo + Title
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Company Logo
                  Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      color: AppColors.backgroundLight,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: job.companyLogo != null
                        ? ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.network(
                              job.companyLogo!,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) =>
                                  _buildPlaceholderLogo(),
                            ),
                          )
                        : _buildPlaceholderLogo(),
                  ),
                  const SizedBox(width: 12),
                  // Title and Company
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          job.title,
                          style: AppTextStyles.titleMedium,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          job.companyName,
                          style: AppTextStyles.bodySmall.copyWith(
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Bookmark Icon
                  IconButton(
                    icon: const Icon(Icons.bookmark_border),
                    onPressed: () {
                      // TODO: Implement save job
                    },
                    color: AppColors.textSecondary,
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // Description
              Text(
                job.description,
                style: AppTextStyles.bodyMedium,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 12),

              // Tags: Location, Type, Level
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _buildTag(
                    icon: Icons.location_on_outlined,
                    label: job.location,
                  ),
                  if (job.employmentType != null)
                    _buildTag(
                      icon: Icons.work_outline,
                      label: _formatEmploymentType(job.employmentType!),
                    ),
                  if (job.experienceLevel != null)
                    _buildTag(
                      icon: Icons.trending_up,
                      label: _formatExperienceLevel(job.experienceLevel!),
                    ),
                ],
              ),
              const SizedBox(height: 12),

              // Footer: Salary + Posted Date
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Salary
                  if (job.salary != null)
                    Text(
                      job.salary!,
                      style: AppTextStyles.titleSmall.copyWith(
                        color: AppColors.primary,
                      ),
                    )
                  else
                    Text(
                      'راتب غير محدد',
                      style: AppTextStyles.bodySmall.copyWith(
                        color: AppColors.textTertiary,
                      ),
                    ),
                  // Posted Date
                  Text(
                    _formatPostedDate(job.postedAt),
                    style: AppTextStyles.bodySmall.copyWith(
                      color: AppColors.textTertiary,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPlaceholderLogo() {
    return const Center(
      child: Icon(
        Icons.business,
        color: AppColors.textSecondary,
        size: 28,
      ),
    );
  }

  Widget _buildTag({required IconData icon, required String label}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.backgroundLight,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: AppColors.textSecondary),
          const SizedBox(width: 4),
          Text(
            label,
            style: AppTextStyles.labelSmall.copyWith(
              color: AppColors.textSecondary,
            ),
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

  String _formatPostedDate(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);

    if (difference.inDays == 0) {
      return 'اليوم';
    } else if (difference.inDays == 1) {
      return 'أمس';
    } else if (difference.inDays < 7) {
      return 'منذ ${difference.inDays} أيام';
    } else if (difference.inDays < 30) {
      final weeks = (difference.inDays / 7).floor();
      return 'منذ $weeks ${weeks == 1 ? 'أسبوع' : 'أسابيع'}';
    } else {
      return DateFormat('dd/MM/yyyy').format(date);
    }
  }
}
