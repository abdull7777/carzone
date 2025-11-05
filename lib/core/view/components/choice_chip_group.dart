import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../theme/app_colors.dart';

enum SelectionType { single, multiple }

class ChoiceChipGroup extends StatefulWidget {
  final List<String> options;
  final SelectionType selectionType;
  final String title;
  final Function(List<String>) onSelectionChanged;
  final List<String> initialSelection;
  final bool disabled; // إضافة خاصية التعطيل الجديدة

  const ChoiceChipGroup({
    super.key,
    required this.options,
    this.selectionType = SelectionType.single,
    required this.title,
    required this.onSelectionChanged,
    this.initialSelection = const [],
    this.disabled = false, // قيمة افتراضية: غير معطل
  });

  @override
  State<ChoiceChipGroup> createState() => _ChoiceChipGroupState();
}

class _ChoiceChipGroupState extends State<ChoiceChipGroup> {
  late List<String> _selectedOptions;

  @override
  void initState() {
    super.initState();
    _selectedOptions = List.from(widget.initialSelection);
  }

  // تحديث حالة الاختيار المحلي عند تغيير initialSelection من الشاشة الأم
  @override
  void didUpdateWidget(covariant ChoiceChipGroup oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.initialSelection != oldWidget.initialSelection) {
      _selectedOptions = List.from(widget.initialSelection);
    }
  }

  void _handleTap(String option) {
    // الخروج فوراً إذا كان المكون معطلاً
    if (widget.disabled) return;

    setState(() {
      if (widget.selectionType == SelectionType.single) {
        // في حالة الاختيار المفرد، إذا كان الخيار مختارًا بالفعل، قم بإلغاء تحديده.
        // وإلا، قم بتحديد الخيار الجديد وإلغاء تحديد البقية.
        if (_selectedOptions.contains(option)) {
          _selectedOptions.clear();
        } else {
          _selectedOptions = [option];
        }
      } else {
        // في حالة الاختيار المتعدد
        if (_selectedOptions.contains(option)) {
          _selectedOptions.remove(option);
        } else {
          _selectedOptions.add(option);
        }
      }
      widget.onSelectionChanged(_selectedOptions);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.title.isNotEmpty)
          Text(
            widget.title,
            style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold),
          ),
        if (widget.title.isNotEmpty)
          SizedBox(height: 10.h),
        Wrap(
          spacing: 8.w,
          runSpacing: 8.h,
          children: widget.options.map((option) {
            final isSelected = _selectedOptions.contains(option);

            // تحديد لون الحدود ولون النص والخلفية بناءً على حالة التعطيل والاختيار
            final Color chipBorderColor = widget.disabled ? Colors.grey[400]! : AppColors.mainColor;
            final Color chipBackgroundColor = widget.disabled
                ? Colors.grey[200]!
                : isSelected
                ? AppColors.mainColor
                : AppColors.primary;
            final Color textColor = widget.disabled
                ? Colors.grey[600]!
                : isSelected
                ? AppColors.primary
                : Colors.black;

            return GestureDetector(
              // تعطيل النقر تماماً عند التعطيل
              onTap: widget.disabled ? null : () => _handleTap(option),

              child: Chip(
                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                label: Text(
                  option,
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: textColor,
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  ),
                ),
                backgroundColor: chipBackgroundColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.r),
                  side: BorderSide(
                    color: chipBorderColor,
                    // إظهار الحدود بلون التحديد فقط إذا كان مختاراً وغير معطل
                    width: isSelected && !widget.disabled ? 1.5.w : 0,
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}
