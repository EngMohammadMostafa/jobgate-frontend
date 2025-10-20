import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../injection_container.dart';
import '../blocs/courses_list_bloc.dart';
import '../blocs/courses_list_event.dart';
import '../blocs/courses_list_state.dart';
import '../widgets/course_card.dart';

/// صفحة قائمة الكورسات
class CoursesListPage extends StatelessWidget {
  const CoursesListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<CoursesListBloc>()
        ..add(const LoadCoursesRequested()),
      child: const CoursesListView(),
    );
  }
}

class CoursesListView extends StatelessWidget {
  const CoursesListView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('الكورسات التعليمية'),
        centerTitle: true,
      ),
      body: BlocBuilder<CoursesListBloc, CoursesListState>(
        builder: (context, state) {
          if (state is CoursesListLoading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (state is CoursesListError) {
            return _buildErrorWidget(context, state.message);
          }

          if (state is CoursesListLoaded) {
            if (state.courses.isEmpty) {
              return _buildEmptyWidget();
            }

            return RefreshIndicator(
              onRefresh: () async {
                context
                    .read<CoursesListBloc>()
                    .add(const RefreshCoursesRequested());
                // انتظار حتى يتم التحديث
                await Future.delayed(const Duration(seconds: 1));
              },
              child: _buildCoursesList(context, state),
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }

  /// بناء قائمة الكورسات
  Widget _buildCoursesList(BuildContext context, CoursesListLoaded state) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // العنوان والوصف
          Text(
            'طوّر مهاراتك',
            style: AppTextStyles.headlineMedium,
          ),
          const SizedBox(height: 4),
          Text(
            'اختر من بين ${state.courses.length} كورس متاح',
            style: AppTextStyles.bodyMedium.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 16),

          // شبكة الكورسات
          Expanded(
            child: GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.7,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              itemCount: state.courses.length,
              itemBuilder: (context, index) {
                final course = state.courses[index];
                return CourseCard(
                  course: course,
                  onTap: () {
                    Navigator.pushNamed(
                      context,
                      '/course-details',
                      arguments: course.id,
                    );
                  },
                );
              },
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
                context
                    .read<CoursesListBloc>()
                    .add(const LoadCoursesRequested());
              },
              icon: const Icon(Icons.refresh),
              label: const Text('إعادة المحاولة'),
            ),
          ],
        ),
      ),
    );
  }

  /// بناء widget فارغ
  Widget _buildEmptyWidget() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.school_outlined,
            size: 64,
            color: AppColors.textSecondary,
          ),
          const SizedBox(height: 16),
          Text(
            'لا توجد كورسات متاحة',
            style: AppTextStyles.headlineSmall,
          ),
          const SizedBox(height: 8),
          Text(
            'تحقق مرة أخرى لاحقاً',
            style: AppTextStyles.bodyMedium.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
