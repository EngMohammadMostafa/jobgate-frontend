import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../injection_container.dart';
import '../../domain/entities/consultant_entity.dart';
import '../blocs/booking_bloc.dart';
import '../blocs/booking_event.dart';
import '../blocs/booking_state.dart';
import '../widgets/booking_summary_widget.dart';

/// صفحة تأكيد الحجز
class BookingPage extends StatefulWidget {
  final ConsultantEntity consultant;
  final String selectedSlot;

  const BookingPage({
    super.key,
    required this.consultant,
    required this.selectedSlot,
  });

  @override
  State<BookingPage> createState() => _BookingPageState();
}

class _BookingPageState extends State<BookingPage> {
  final _notesController = TextEditingController();

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<BookingBloc>(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('تأكيد الحجز'),
          centerTitle: true,
        ),
        body: BlocConsumer<BookingBloc, BookingState>(
          listener: (context, state) {
            if (state is BookingSuccess) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('تم الحجز بنجاح! 🎉'),
                  backgroundColor: AppColors.success,
                  duration: Duration(seconds: 2),
                ),
              );
              
              // الانتظار قليلاً لعرض الرسالة
              Future.delayed(const Duration(milliseconds: 500), () {
                if (!context.mounted) return;
                
                // العودة خطوتين للخلف
                Navigator.of(context).pop(); // من BookingPage
                Navigator.of(context).pop(); // من ConsultantDetailsPage
                
                // الانتقال لصفحة الحجوزات
                Navigator.pushNamed(context, '/my-bookings');
              });
            }

            if (state is BookingError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message),
                  backgroundColor: AppColors.error,
                ),
              );
            }
          },
          builder: (context, state) {
            final isLoading = state is BookingInProgress;

            return Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // ملخص الحجز
                        BookingSummaryWidget(
                          consultant: widget.consultant,
                          selectedSlot: widget.selectedSlot,
                        ),
                        const SizedBox(height: 24),

                        // ملاحظات
                        Text(
                          'ملاحظات (اختياري)',
                          style: AppTextStyles.titleMedium.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        TextField(
                          controller: _notesController,
                          maxLines: 4,
                          enabled: !isLoading,
                          decoration: InputDecoration(
                            hintText: 'أضف أي ملاحظات أو استفسارات...',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // زر التأكيد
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
                  child: SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: isLoading
                          ? null
                          : () {
                              context.read<BookingBloc>().add(
                                    BookConsultationRequested(
                                      consultantId: widget.consultant.id,
                                      slot: widget.selectedSlot,
                                      notes: _notesController.text.isEmpty
                                          ? null
                                          : _notesController.text,
                                    ),
                                  );
                            },
                      child: isLoading
                          ? const SizedBox(
                              height: 24,
                              width: 24,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                valueColor:
                                    AlwaysStoppedAnimation<Color>(Colors.white),
                              ),
                            )
                          : const Text('تأكيد الحجز'),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
