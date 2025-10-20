import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../injection_container.dart';
import '../blocs/consultants_list_bloc.dart';
import '../blocs/consultants_list_event.dart';
import '../blocs/consultants_list_state.dart';
import '../widgets/consultant_card.dart';

/// صفحة قائمة الاستشاريين
class ConsultantsListPage extends StatelessWidget {
  const ConsultantsListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<ConsultantsListBloc>()
        ..add(const LoadConsultantsRequested()),
      child: const ConsultantsListView(),
    );
  }
}

class ConsultantsListView extends StatelessWidget {
  const ConsultantsListView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('الاستشاريون'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.bookmark_outline),
            onPressed: () {
              Navigator.pushNamed(context, '/my-bookings');
            },
            tooltip: 'حجوزاتي',
          ),
        ],
      ),
      body: BlocBuilder<ConsultantsListBloc, ConsultantsListState>(
        builder: (context, state) {
          if (state is ConsultantsListLoading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (state is ConsultantsListError) {
            return _buildErrorWidget(context, state.message);
          }

          if (state is ConsultantsListLoaded) {
            if (state.consultants.isEmpty) {
              return _buildEmptyWidget();
            }

            return RefreshIndicator(
              onRefresh: () async {
                context
                    .read<ConsultantsListBloc>()
                    .add(const RefreshConsultantsRequested());
                await Future.delayed(const Duration(seconds: 1));
              },
              child: _buildConsultantsList(context, state),
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }

  /// بناء قائمة الاستشاريين
  Widget _buildConsultantsList(
      BuildContext context, ConsultantsListLoaded state) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // العنوان
          Text(
            'اختر استشاريك المثالي',
            style: AppTextStyles.headlineMedium,
          ),
          const SizedBox(height: 4),
          Text(
            '${state.consultants.length} استشاري متاح',
            style: AppTextStyles.bodyMedium.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 16),

          // شبكة الاستشاريين
          Expanded(
            child: GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.75,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              itemCount: state.consultants.length,
              itemBuilder: (context, index) {
                final consultant = state.consultants[index];
                return ConsultantCard(
                  consultant: consultant,
                  onTap: () {
                    Navigator.pushNamed(
                      context,
                      '/consultant-details',
                      arguments: consultant.id,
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
                    .read<ConsultantsListBloc>()
                    .add(const LoadConsultantsRequested());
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
            Icons.people_outline,
            size: 64,
            color: AppColors.textSecondary,
          ),
          const SizedBox(height: 16),
          Text(
            'لا يوجد استشاريون متاحون',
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
