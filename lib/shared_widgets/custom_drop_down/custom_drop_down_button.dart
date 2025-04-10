import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:freshBakes/core/utils/app_colors.dart';
import 'package:freshBakes/gen/assets.gen.dart';

class CustomDropdownButton extends StatelessWidget {
  final String hint;
  final String? selectedValue;
  final List<String> items;
  final ValueChanged<String?>? onChanged;
  final FormFieldValidator<String>? validator;

  const CustomDropdownButton({
    Key? key,
    required this.hint,
    required this.items,
    this.selectedValue,
    this.onChanged,
    this.validator,
  }) : super(key: key);

  void _openDropdown(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(
            hint,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: AppColors.mainTextColor,
              fontSize: 16.sp,
              fontWeight: FontWeight.w400,
            ),
          ),
          content: Container(
            width: double.maxFinite,
            child: ListView(
              shrinkWrap: true,
              children: items.map((String value) {
                return Padding(
                  padding: EdgeInsets.symmetric(vertical: 8.h),
                  child: GestureDetector(
                    onTap: () {
                      onChanged?.call(value);
                      Navigator.pop(context);
                    },
                    child: Container(
                      padding: EdgeInsets.symmetric(vertical: 18.h, horizontal: 16.w),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(15.r),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            spreadRadius: 0,
                            blurRadius: 4,
                            offset: Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Text(
                        value,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.mainTextColor,
                          fontSize: 16.sp,
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return FormField<String>(
      validator: validator,
      builder: (FormFieldState<String> state) {
        return GestureDetector(
          onTap: () => _openDropdown(context),
          child: Container(
            height: 40.h,
            padding: EdgeInsets.symmetric(horizontal: 12.w),
            decoration: BoxDecoration(
              color: AppColors.stroke.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8.r),
              border: Border.all(
                color: AppColors.stroke,
                width: 0.7.w,
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    selectedValue ?? hint,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: selectedValue == null ? AppColors.mainTextColor : AppColors.mainTextColor.withOpacity(0.7),
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
                Assets.icons.arrowDown.svg(),
              ],
            ),
          ),
        );
      },
    );
  }
}
