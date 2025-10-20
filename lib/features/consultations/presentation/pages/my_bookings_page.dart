import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../injection_container.dart';
import '../blocs/my_bookings_bloc.dart';
import '../blocs/my_bookings_event.dart';
import '../blocs/my_bookings_state.dart';
import '../widgets/booking_card.dart';

/// صفحة حجوزاتي
class MyBookingsPage extends StatelessWidget {
  const MyBookingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<MyBookingsBloc>()
        ..add(const LoadMyBookingsRequested()),
      child: const MyBookingsView(),
    );
  }
}

class MyBookingsView extends StatelessWidget {
  const MyBookingsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('حجوزاتي'),
        centerTitle: true,
      ),
      body: BlocBuilder<MyBookingsBloc, MyBookingsState>(
        builder: (context, state) {
          if (state is MyBookingsLoading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (state is MyBookingsError) {
            return _buildErrorWidget(context, state.message);
          }

          if (state is MyBookingsLoaded) {
            if (state.bookings.isEmpty) {
              return _buildEmptyWidget();
            }

            return RefreshIndicator(
              onRefresh: () async {
                context
                    .read<MyBookingsBloc>()
                    .add(const RefreshMyBookingsRequested());
                await Future.delayed(const Duration(seconds: 1));
              },
              child: ListView.separated(
                padding: const EdgeInsets.all(16),
                itemCount: state.bookings.length,
                separatorBuilder: (context, index) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  final booking = state.bookings[index];
                  return BookingCard(booking: booking);
                },
              ),
            );
          }

          return const SizedBox.shrink();
        },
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
                    .read<MyBookingsBloc>()
                    .add(const LoadMyBookingsRequested());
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
            Icons.calendar_today_outlined,
            size: 64,
            color: AppColors.textSecondary,
          ),
          const SizedBox(height: 16),
          Text(
            'لا توجد حجوزات',
            style: AppTextStyles.headlineSmall,
          ),
          const SizedBox(height: 8),
          Text(
            'ابدأ بحجز استشارة مع أحد خبرائنا',
            style: AppTextStyles.bodyMedium.copyWith(
              color: AppColors.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
