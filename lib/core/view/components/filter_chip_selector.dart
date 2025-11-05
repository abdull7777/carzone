import 'package:carzone/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class FilterChipSelector extends StatefulWidget {
  final String title;
  final List<String> options;
  final List<String> selectedOptions; // الخيارات المختارة حالياً
  final Function(String) onOptionSelected; // عند اختيار/إلغاء اختيار خيار

  const FilterChipSelector({
    super.key,
    required this.title,
    required this.options,
    required this.selectedOptions,
    required this.onOptionSelected,
  });

  @override
  State<FilterChipSelector> createState() => _FilterChipSelectorState();
}

class _FilterChipSelectorState extends State<FilterChipSelector> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.title,
          style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold, color: Colors.black87),
        ),
        SizedBox(height: 10.h),
        Wrap(
          spacing: 8.w, // المسافة الأفقية بين الـ chips
          runSpacing: 8.h, // المسافة العمودية بين صفوف الـ chips
          children: widget.options.map((option) {
            final isSelected = widget.selectedOptions.contains(option);
            return GestureDetector(
              onTap: () => widget.onOptionSelected(option),
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 8.h),
                decoration: BoxDecoration(
                  color: isSelected ?AppColors.mainColor : AppColors.primary,
                  borderRadius: BorderRadius.circular(20.r),
                  border: Border.all(
                    color:AppColors.mainColor,
                    // isSelected ? Theme.of(context).primaryColor : Colors.grey[300]!,
                    width: isSelected ? 1.5.w : 1.w,
                  ),
                ),
                child: Text(
                  option,
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: isSelected ? AppColors.primary : Colors.black,
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  ),
                ),
              ),
            );
          }).toList(),
        ),
        SizedBox(height: 20.h),
      ],
    );
  }
}