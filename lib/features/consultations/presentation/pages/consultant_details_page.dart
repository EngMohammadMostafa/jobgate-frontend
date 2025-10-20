import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../injection_container.dart';
import '../blocs/consultant_details_bloc.dart';
import '../blocs/consultant_details_event.dart';
import '../blocs/consultant_details_state.dart';
import '../widgets/available_slot_card.dart';

/// صفحة تفاصيل الاستشاري
class ConsultantDetailsPage extends StatefulWidget {
  final String consultantId;

  const ConsultantDetailsPage({
    super.key,
    required this.consultantId,
  });

  @override
  State<ConsultantDetailsPage> createState() => _ConsultantDetailsPageState();
}

class _ConsultantDetailsPageState extends State<ConsultantDetailsPage> {
  String? selectedSlot;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<ConsultantDetailsBloc>()
        ..add(LoadConsultantDetailsRequested(widget.consultantId)),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('تفاصيل الاستشاري'),
          centerTitle: true,
        ),
        body: BlocBuilder<ConsultantDetailsBloc, ConsultantDetailsState>(
          builder: (context, state) {
            if (state is ConsultantDetailsLoading) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }

            if (state is ConsultantDetailsError) {
              return _buildErrorWidget(context, state.message);
            }

            if (state is ConsultantDetailsLoaded) {
              final consultant = state.consultant;

              return Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // صورة الاستشاري
                          _buildConsultantImage(consultant.imageUrl),

                          Padding(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // الاسم والتخصص
                                Text(
                                  consultant.name,
                                  style: AppTextStyles.headlineMedium,
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  consultant.specialization,
                                  style: AppTextStyles.bodyLarge.copyWith(
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                                const SizedBox(height: 16),

                                // المعلومات الأساسية
                                _buildInfoRow(consultant),
                                const SizedBox(height: 16),

                                // السعر
                                _buildPriceSection(consultant.pricePerHour),
                                const SizedBox(height: 24),

                                // السيرة الذاتية
                                if (consultant.bio.isNotEmpty) ...[
                                  Text(
                                    'نبذة عني',
                                    style: AppTextStyles.titleMedium.copyWith(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    consultant.bio,
                                    style: AppTextStyles.bodyMedium.copyWith(
                                      height: 1.6,
                                    ),
                                  ),
                                  const SizedBox(height: 24),
                                ],

                                // المواعيد المتاحة
                                Text(
                                  'اختر موعداً',
                                  style: AppTextStyles.titleMedium.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 12),
                                _buildAvailableSlots(consultant.availableSlots),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // زر الحجز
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
                        onPressed: selectedSlot == null
                            ? null
                            : () {
                                Navigator.pushNamed(
                                  context,
                                  '/book-consultation',
                                  arguments: {
                                    'consultant': consultant,
                                    'slot': selectedSlot,
                                  },
                                );
                              },
                        child: const Text('احجز الآن'),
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

  /// بناء صورة الاستشاري
  Widget _buildConsultantImage(String imageUrl) {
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
          Icons.person_outline,
          size: 80,
          color: AppColors.primary,
        ),
      ),
    );
  }

  /// بناء صف المعلومات
  Widget _buildInfoRow(consultant) {
    return Row(
      children: [
        _buildInfoChip(
          Icons.star,
          '${consultant.rating}',
          AppColors.warning,
        ),
        const SizedBox(width: 12),
        _buildInfoChip(
          Icons.work_outline,
          '${consultant.experienceYears} سنوات',
          AppColors.info,
        ),
        const SizedBox(width: 12),
        _buildInfoChip(
          Icons.people_outline,
          '${consultant.totalConsultations}',
          AppColors.success,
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
            'سعر الساعة',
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

  /// بناء المواعيد المتاحة
  Widget _buildAvailableSlots(List<String> slots) {
    if (slots.isEmpty) {
      return Text(
        'لا توجد مواعيد متاحة حالياً',
        style: AppTextStyles.bodyMedium.copyWith(
          color: AppColors.textSecondary,
        ),
      );
    }

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        childAspectRatio: 1.2,
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
      ),
      itemCount: slots.length,
      itemBuilder: (context, index) {
        final slot = slots[index];
        return AvailableSlotCard(
          slot: slot,
          isSelected: selectedSlot == slot,
          onTap: () {
            setState(() {
              selectedSlot = slot;
            });
          },
        );
      },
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
