import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../domain/entities/consultant_entity.dart';

/// ويدجت ملخص الحجز
class BookingSummaryWidget extends StatelessWidget {
  final ConsultantEntity consultant;
  final String selectedSlot;

  const BookingSummaryWidget({
    super.key,
    required this.consultant,
    required this.selectedSlot,
  });

  @override
  Widget build(BuildContext context) {
    final dateTime = _parseDateTime(selectedSlot);
    final formattedDate = DateFormat('EEEE، d MMMM yyyy', 'ar').format(dateTime);
    final formattedTime = DateFormat('HH:mm').format(dateTime);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.backgroundLight,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppColors.textSecondary.withOpacity(0.2),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'ملخص الحجز',
            style: AppTextStyles.titleMedium.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),

          // الاستشاري
          _buildInfoRow(
            icon: Icons.person_outline,
            label: 'الاستشاري',
            value: consultant.name,
          ),
          const SizedBox(height: 12),

          // التخصص
          _buildInfoRow(
            icon: Icons.work_outline,
            label: 'التخصص',
            value: consultant.specialization,
          ),
          const SizedBox(height: 12),

          // التاريخ
          _buildInfoRow(
            icon: Icons.calendar_today,
            label: 'التاريخ',
            value: formattedDate,
          ),
          const SizedBox(height: 12),

          // الوقت
          _buildInfoRow(
            icon: Icons.access_time,
            label: 'الوقت',
            value: formattedTime,
          ),
          const SizedBox(height: 16),

          const Divider(),
          const SizedBox(height: 16),

          // السعر
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'السعر الإجمالي',
                style: AppTextStyles.titleMedium.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                '\$${consultant.pricePerHour.toStringAsFixed(2)}',
                style: AppTextStyles.headlineSmall.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// بناء صف معلومات
  Widget _buildInfoRow({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          icon,
          size: 20,
          color: AppColors.primary,
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: AppTextStyles.bodySmall.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: AppTextStyles.bodyMedium.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  /// تحليل التاريخ والوقت
  DateTime _parseDateTime(String slot) {
    try {
      return DateTime.parse(slot.replaceAll(' ', 'T'));
    } catch (e) {
      return DateTime.now();
    }
  }
}
