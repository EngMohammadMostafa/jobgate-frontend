import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../auth/presentation/widgets/primary_button.dart';

/// ويدجت فلترة الوظائف (Job Filter Widget)
class JobFilterWidget extends StatefulWidget {
  final Function(String? location, String? employmentType) onApplyFilter;

  const JobFilterWidget({
    super.key,
    required this.onApplyFilter,
  });

  @override
  State<JobFilterWidget> createState() => _JobFilterWidgetState();
}

class _JobFilterWidgetState extends State<JobFilterWidget> {
  String? selectedLocation;
  String? selectedEmploymentType;

  final List<String> locations = [
    'الكل',
    'الرياض',
    'جدة',
    'الدمام',
    'مكة',
    'المدينة',
    'عن بُعد',
  ];

  final List<String> employmentTypes = [
    'الكل',
    'دوام كامل',
    'دوام جزئي',
    'عقد',
    'عن بُعد',
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: const BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'تصفية الوظائف',
                style: AppTextStyles.headlineSmall,
              ),
              IconButton(
                icon: const Icon(Icons.close),
                onPressed: () => Navigator.pop(context),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Location Filter
          Text(
            'الموقع',
            style: AppTextStyles.titleSmall,
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: locations.map((location) {
              final isSelected = selectedLocation == location ||
                  (location == 'الكل' && selectedLocation == null);
              return FilterChip(
                label: Text(location),
                selected: isSelected,
                onSelected: (selected) {
                  setState(() {
                    selectedLocation = location == 'الكل' ? null : location;
                  });
                },
                selectedColor: AppColors.primary,
                labelStyle: AppTextStyles.labelSmall.copyWith(
                  color: isSelected ? AppColors.textLight : AppColors.textPrimary,
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 24),

          // Employment Type Filter
          Text(
            'نوع الوظيفة',
            style: AppTextStyles.titleSmall,
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: employmentTypes.map((type) {
              final isSelected = selectedEmploymentType == type ||
                  (type == 'الكل' && selectedEmploymentType == null);
              return FilterChip(
                label: Text(type),
                selected: isSelected,
                onSelected: (selected) {
                  setState(() {
                    selectedEmploymentType = type == 'الكل' ? null : type;
                  });
                },
                selectedColor: AppColors.primary,
                labelStyle: AppTextStyles.labelSmall.copyWith(
                  color: isSelected ? AppColors.textLight : AppColors.textPrimary,
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 24),

          // Apply Button
          PrimaryButton(
            text: 'تطبيق الفلتر',
            onPressed: () {
              widget.onApplyFilter(
                _convertLocationToEnglish(selectedLocation),
                _convertEmploymentTypeToEnglish(selectedEmploymentType),
              );
              Navigator.pop(context);
            },
          ),
          const SizedBox(height: 8),

          // Reset Button
          TextButton(
            onPressed: () {
              setState(() {
                selectedLocation = null;
                selectedEmploymentType = null;
              });
              widget.onApplyFilter(null, null);
              Navigator.pop(context);
            },
            child: Text(
              'إعادة تعيين',
              style: AppTextStyles.labelMedium,
            ),
          ),
        ],
      ),
    );
  }

  String? _convertLocationToEnglish(String? location) {
    if (location == null) return null;
    final Map<String, String> locationMap = {
      'الرياض': 'الرياض، السعودية',
      'جدة': 'جدة، السعودية',
      'الدمام': 'الدمام، السعودية',
      'مكة': 'مكة، السعودية',
      'المدينة': 'المدينة، السعودية',
      'عن بُعد': 'عن بُعد',
    };
    return locationMap[location] ?? location;
  }

  String? _convertEmploymentTypeToEnglish(String? type) {
    if (type == null) return null;
    final Map<String, String> typeMap = {
      'دوام كامل': 'full-time',
      'دوام جزئي': 'part-time',
      'عقد': 'contract',
      'عن بُعد': 'remote',
    };
    return typeMap[type] ?? type;
  }
}
