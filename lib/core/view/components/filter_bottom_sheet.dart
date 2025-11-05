import 'package:carzone/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'custom_dropdown_field.dart';
import 'custom_elevated_button.dart';
import 'custom_outlined_button.dart';
import 'custom_text_field.dart';
import 'filter_chip_selector.dart'; // لإعادة استخدامها لحقول السعر

class FilterBottomSheet extends StatefulWidget {
  final Function(Map<String, dynamic>) onApplyFilters; // لإرسال الفلاتر المطبقة
  final Map<String, dynamic> initialFilters; // الفلاتر الأولية (إذا كانت موجودة)

  const FilterBottomSheet({
    super.key,
    required this.onApplyFilters,
    required this.initialFilters,
  });

  @override
  State<FilterBottomSheet> createState() => _FilterBottomSheetState();
}

class _FilterBottomSheetState extends State<FilterBottomSheet> {
  // للتحكم في حالة الفلاتر داخل الـ bottom sheet
  List<String> _selectedBrands = [];
  List<String> _selectedModels = [];
  String? _selectedFuelType;
  TextEditingController _minPriceController = TextEditingController();
  TextEditingController _maxPriceController = TextEditingController();
  String? _selectedCity; // للمحافظة

  final List<String> _availableBrands = ['بي ام دبليو', 'مرسيدس', 'تويوتا', 'هوندا', 'فورد'];
  final List<String> _availableModels = ['M3', 'C-Class', 'كامري', 'سيفيك', 'موستانج'];
  final List<String> _fuelTypes = ['بنزين', 'ديزل', 'كهرباء', 'هجين'];
  final List<String> _availableCities = ['القاهرة', 'المنصورة', 'الإسكندرية', 'الجيزة', 'طنطا']; // مثال للمحافظات

  @override
  void initState() {
    super.initState();
    // تهيئة الفلاتر الأولية
    _selectedBrands = List<String>.from(widget.initialFilters['brands'] ?? []);
    _selectedModels = List<String>.from(widget.initialFilters['models'] ?? []);
    _selectedFuelType = widget.initialFilters['fuelType'];
    _minPriceController.text = widget.initialFilters['minPrice']?.toString() ?? '';
    _maxPriceController.text = widget.initialFilters['maxPrice']?.toString() ?? '';
    _selectedCity = widget.initialFilters['city'];
  }

  @override
  void dispose() {
    _minPriceController.dispose();
    _maxPriceController.dispose();
    super.dispose();
  }

  void _toggleBrand(String brand) {
    setState(() {
      if (_selectedBrands.contains(brand)) {
        _selectedBrands.remove(brand);
      } else {
        _selectedBrands.add(brand);
      }
    });
  }

  void _toggleModel(String model) {
    setState(() {
      if (_selectedModels.contains(model)) {
        _selectedModels.remove(model);
      } else {
        _selectedModels.add(model);
      }
    });
  }

  void _selectFuelType(String fuelType) {
    setState(() {
      _selectedFuelType = (_selectedFuelType == fuelType) ? null : fuelType; // لإلغاء الاختيار
    });
  }

  void _applyFilters() {
    final Map<String, dynamic> filters = {
      'brands': _selectedBrands,
      'models': _selectedModels,
      'fuelType': _selectedFuelType,
      'minPrice': double.tryParse(_minPriceController.text),
      'maxPrice': double.tryParse(_maxPriceController.text),
      'city': _selectedCity,
    };
    widget.onApplyFilters(filters);
    Navigator.of(context).pop(); // إغلاق الـ bottom sheet
  }

  void _clearFilters() {
    setState(() {
      _selectedBrands.clear();
      _selectedModels.clear();
      _selectedFuelType = null;
      _minPriceController.clear();
      _maxPriceController.clear();
      _selectedCity = null;
    });
    // يمكنك استدعاء onApplyFilters هنا بفلتر فارغ إذا أردت مسح النتائج فوراً
    // widget.onApplyFilters({});
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(16.w, 20.h, 16.w, MediaQuery.of(context).viewInsets.bottom + 10.h),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(25.r),
          topRight: Radius.circular(25.r),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min, // ليأخذ الحجم الأدنى المطلوب للمحتوى
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Align(
            alignment: Alignment.center,
            child: Container(
              width: 49.w,
              height: 17.h,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2.r),
              ),
            ),
          ),
          SizedBox(height: 20.h),
          Text(
            'الماركة',
            style: TextStyle(fontSize: 26.sp, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 10.h),
          FilterChipSelector(
            title: '', // لا نحتاج لعنوان هنا لأننا وضعناه في الأعلى
            options: _availableBrands,
            selectedOptions: _selectedBrands,
            onOptionSelected: _toggleBrand,
          ),
          SizedBox(height: 10.h),

          Text(
            'موديل',
            style: TextStyle(fontSize: 26.sp, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 10.h),
          FilterChipSelector(
            title: '',
            options: _availableModels,
            selectedOptions: _selectedModels,
            onOptionSelected: _toggleModel,
          ),
          SizedBox(height: 10.h),

          Text(
            'سعر',
            style: TextStyle(fontSize: 26.sp, fontWeight: FontWeight.bold,),
          ),
          SizedBox(height: 10.h),
          Row(
            children: [
              Expanded(
                child: CustomTextField(
                  controller: _minPriceController,
                  hintText: 'من',
                  keyboardType: TextInputType.number,
                ),
              ),
              SizedBox(width: 10.w),
              Expanded(
                child: CustomTextField(
                  controller: _maxPriceController,
                  hintText: 'إلى',
                  keyboardType: TextInputType.number,
                ),
              ),
            ],
          ),
          SizedBox(height: 20.h),

          Text(
            'المحافظة',
            style: TextStyle(fontSize: 26.sp, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 10.h),
          CustomDropdownField(
            title: 'المحافظة',
            hintText: 'اختر المحافظة',
            items: _availableCities,
            selectedValue: _selectedCity,
            onChanged: (newValue) {
              setState(() {
                _selectedCity = newValue;
              });
            },
          ),
          SizedBox(height: 20.h),

          Text(
            'نوع الوقود',
            style: TextStyle(fontSize: 26.sp, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 10.h),
          FilterChipSelector(
            title: '',
            options: _fuelTypes,
            selectedOptions: _selectedFuelType != null ? [_selectedFuelType!] : [],
            onOptionSelected: _selectFuelType,
          ),
          SizedBox(height: 30.h),

          // أزرار التطبيق والإلغاء
          Row(
            children: [
              Expanded(
                child: CustomOutlinedButton(

                  text: 'إلغاء',
                  onPressed: _clearFilters,
                  borderColor:AppColors.primary,
                  textColor: AppColors.mainColor,
                  // borderColor: AppColors.mainColor,
                  padding: EdgeInsets.symmetric(vertical: 14.h),
                ),
              ),
              SizedBox(width: 10.w),
              Expanded(
                child: CustomElevatedButton(
                  text: 'تطبيق',
                  onPressed: _applyFilters,
                  padding: EdgeInsets.symmetric(vertical: 14.h),
                ),
              ),
            ],
          ),
          SizedBox(height: 10.h), // مساحة إضافية للزرار
        ],
      ),
    );
  }
}