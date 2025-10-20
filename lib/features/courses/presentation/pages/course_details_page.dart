import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../injection_container.dart';
import '../blocs/course_details_bloc.dart';
import '../blocs/course_details_event.dart';
import '../blocs/course_details_state.dart';
import '../widgets/enroll_button.dart';

/// صفحة تفاصيل الكورس
class CourseDetailsPage extends StatelessWidget {
  final String courseId;

  const CourseDetailsPage({
    super.key,
    required this.courseId,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<CourseDetailsBloc>()
        ..add(LoadCourseDetailsRequested(courseId)),
      child: const CourseDetailsView(),
    );
  }
}

class CourseDetailsView extends StatelessWidget {
  const CourseDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('تفاصيل الكورس'),
        centerTitle: true,
      ),
      body: BlocConsumer<CourseDetailsBloc, CourseDetailsState>(
        listener: (context, state) {
          if (state is CourseEnrolled) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('تم التسجيل في الكورس بنجاح! 🎉'),
                backgroundColor: AppColors.success,
              ),
            );
          }

          if (state is CourseDetailsError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: AppColors.error,
              ),
            );
          }
        },
        builder: (context, state) {
          if (state is CourseDetailsLoading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (state is CourseDetailsError) {
            return _buildErrorWidget(context, state.message);
          }

          if (state is CourseDetailsLoaded ||
              state is CourseEnrolling ||
              state is CourseEnrolled) {
            final course = state is CourseDetailsLoaded
                ? state.course
                : state is CourseEnrolling
                    ? state.course
                    : (state as CourseEnrolled).course;

            final isEnrolling = state is CourseEnrolling;

            return Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // صورة الكورس
                        _buildCourseImage(course.imageUrl),

                        Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // العنوان
                              Text(
                                course.title,
                                style: AppTextStyles.headlineMedium,
                              ),
                              const SizedBox(height: 12),

                              // المعلومات الأساسية
                              _buildInfoRow(course),
                              const SizedBox(height: 16),

                              // السعر
                              _buildPriceSection(course.price),
                              const SizedBox(height: 24),

                              // الوصف
                              Text(
                                'الوصف',
                                style: AppTextStyles.titleMedium.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                course.description,
                                style: AppTextStyles.bodyMedium.copyWith(
                                  height: 1.6,
                                ),
                              ),
                              const SizedBox(height: 24),

                              // ما ستتعلمه
                              _buildWhatYouWillLearn(),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // زر التسجيل
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 10,
                        offset: const Offset(0, -5),
                      ),
                    ],
                  ),
                  child: EnrollButton(
                    isEnrolled: course.isEnrolled,
                    isLoading: isEnrolling,
                    onPressed: () {
                      context
                          .read<CourseDetailsBloc>()
                          .add(EnrollInCourseRequested(course.id));
                    },
                  ),
                ),
              ],
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }

  /// بناء صورة الكورس
  Widget _buildCourseImage(String imageUrl) {
    return Container(
      height: 250,
      width: double.infinity,
      color: AppColors.backgroundLight,
      child: imageUrl.startsWith('http')
          ? Image.network(
              imageUrl,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return _buildPlaceholderImage();
              },
            )
          : _buildPlaceholderImage(),
    );
  }

  /// صورة بديلة
  Widget _buildPlaceholderImage() {
    return Container(
      color: AppColors.primary.withOpacity(0.1),
      child: const Center(
        child: Icon(
          Icons.school_outlined,
          size: 80,
          color: AppColors.primary,
        ),
      ),
    );
  }

  /// بناء صف المعلومات
  Widget _buildInfoRow(course) {
    return Row(
      children: [
        _buildInfoChip(
          Icons.signal_cellular_alt,
          course.level,
          AppColors.info,
        ),
        const SizedBox(width: 12),
        _buildInfoChip(
          Icons.access_time,
          course.duration,
          AppColors.warning,
        ),
      ],
    );
  }

  /// بناء شريحة معلومات
  Widget _buildInfoChip(IconData icon, String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 18, color: color),
          const SizedBox(width: 6),
          Text(
            label,
            style: AppTextStyles.bodyMedium.copyWith(
              color: color,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  /// بناء قسم السعر
  Widget _buildPriceSection(double price) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.primary.withOpacity(0.05),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppColors.primary.withOpacity(0.2),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'سعر الكورس',
            style: AppTextStyles.titleMedium,
          ),
          Text(
            '\$${price.toStringAsFixed(2)}',
            style: AppTextStyles.headlineMedium.copyWith(
              color: AppColors.primary,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  /// بناء قسم "ما ستتعلمه"
  Widget _buildWhatYouWillLearn() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'ما ستتعلمه',
          style: AppTextStyles.titleMedium.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        _buildLearningPoint('فهم شامل للمفاهيم الأساسية'),
        _buildLearningPoint('مشاريع عملية وتطبيقية'),
        _buildLearningPoint('شهادة إتمام معتمدة'),
        _buildLearningPoint('دعم فني مستمر'),
      ],
    );
  }

  /// بناء نقطة تعلم
  Widget _buildLearningPoint(String text) {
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
              text,
              style: AppTextStyles.bodyMedium,
            ),
          ),
        ],
      ),
    );
  }

  /// بناء widget الخطأ
  Widget _buildErrorWidget(BuildContext context, String message) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.error_outline,
              size: 64,
              color: AppColors.error,
            ),
            const SizedBox(height: 16),
            Text(
              'حدث خطأ',
              style: AppTextStyles.headlineSmall,
            ),
            const SizedBox(height: 8),
            Text(
              message,
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.textSecondary,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: const Icon(Icons.arrow_back),
              label: const Text('العودة'),
            ),
          ],
        ),
      ),
    );
  }
}
