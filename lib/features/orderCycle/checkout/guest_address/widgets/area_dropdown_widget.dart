 import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:oluxe/core/networking/models/city.dart';

class AreaDropdownWidget extends StatelessWidget {
  final List<StateData> areas;
  final StateData? selectedArea;
  final Function(StateData?) onChanged;
  final String label;
  final bool isRequired;
  final String? Function(StateData?)? validator;
  final Color? backgroundColor;
  final TextStyle? hintStyle;
  final TextStyle? textStyle;
  final EdgeInsetsGeometry? contentPadding;

  const AreaDropdownWidget({
    Key? key,
    required this.areas,
    required this.selectedArea,
    required this.onChanged,
    required this.label,
    this.isRequired = false,
    this.validator,
    this.backgroundColor,
    this.hintStyle,
    this.textStyle,
    this.contentPadding,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return DropdownSearch<StateData>(
      items: (filter, infiniteScrollProps) => areas,
      selectedItem: selectedArea,
      onChanged: onChanged,
      validator: validator,
      
      // ✅ هذا هو الحل الرئيسي - تحويل StateData إلى String
      itemAsString: (StateData? item) {
        return item?.title ?? 'Unknown Area';
      },
      
      // Required: Comparison function for StateData objects
      compareFn: (item1, item2) => item1.id == item2.id,
      
      // Custom filter function for search
      filterFn: (item, filter) {
        if (filter.isEmpty) return true;
        final searchTerm = filter.toLowerCase();
        return (item.title?.toLowerCase().contains(searchTerm) ?? false) ||
               (item.id?.toString().toLowerCase().contains(searchTerm) ?? false);
      },
      
      // Match MyTextForm decoration style
      decoratorProps: DropDownDecoratorProps(
        decoration: InputDecoration(
          filled: true,
          contentPadding: contentPadding ?? EdgeInsets.symmetric(horizontal: 12.w, vertical: 16.h),
          fillColor: backgroundColor ?? Colors.white54,
          labelText: label.tr,
          labelStyle: hintStyle ?? TextStyle(
            color: Color(0xff747C87), 
            fontSize: 16.sp
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10.r),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10.r),
            borderSide: BorderSide(color: Colors.transparent),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10.r),
            borderSide: BorderSide(color: Colors.grey.shade200),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10.r),
            borderSide: BorderSide(color: Colors.transparent),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10.r),
            borderSide: BorderSide(color: Colors.transparent),
          ),
        ),
        baseStyle: textStyle ?? TextStyle(
          fontSize: 16.sp,
          color: Colors.black,
        ),
      ),
      
      // Custom dropdown button to match MyTextForm style
      suffixProps: DropdownSuffixProps(
        dropdownButtonProps: DropdownButtonProps(
          iconClosed: Icon(
            Icons.keyboard_arrow_down_outlined,
            color: Color(0xff747C87),
          ),
          iconOpened: Icon(
            Icons.keyboard_arrow_up_outlined,
            color: Color(0xff747C87),
          ),
        ),
      ),
      
      // Popup styling to match overall theme
      popupProps: PopupProps.menu(
        showSearchBox: true,
        
        // Search field styling to match MyTextForm
        searchFieldProps: TextFieldProps(
          decoration: InputDecoration(
            filled: true,
            fillColor: backgroundColor ??Colors. white54,
            hintText: "search_area".tr,
            hintStyle: hintStyle ?? TextStyle(
              color: Color(0xff747C87), 
              fontSize: 16.sp
            ),
            prefixIcon: Icon(
              Icons.search, 
              color: Color(0xff747C87),
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10.r),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10.r),
              borderSide: BorderSide(color: Colors.transparent),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10.r),
              borderSide: BorderSide(color: Colors.grey.shade200),
            ),
            contentPadding: EdgeInsets.symmetric(
              horizontal: 12.w, 
              vertical: 16.h
            ),
          ),
          style: textStyle ?? TextStyle(
            fontSize: 16.sp,
            color: Colors.black,
          ),
        ),
        
        // Custom item builder for StateData
        itemBuilder: (context, item, isDisabled, isSelected) {
          return Container(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
            decoration: BoxDecoration(
              color: isSelected 
                ? Colors.grey.shade100
                : Colors.transparent,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    item.title ?? 'Unknown Area',
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                      color: Colors.black,
                    ),
                   ),
                ),
                
                if (isSelected)
                  Icon(
                    Icons.check,
                    color: Colors.grey.shade600,
                    size: 20.w,
                  ),
              ],
            ),
          );
        },
        
        // Menu styling to match overall theme
        menuProps: MenuProps(
          backgroundColor: backgroundColor ?? Colors. white54,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10.r),
          ),
          elevation: 4,
          margin: EdgeInsets.only(top: 4.h),
        ),
        
        // Empty state
        emptyBuilder: (context, searchEntry) {
          return Container(
            padding: EdgeInsets.all(20.w),
            child: Text(
              "no_search_results".tr,
              style: TextStyle(
                fontSize: 16.sp,
                color: Color(0xff747C87),
              ),
              textAlign: TextAlign.center,
            ),
          );
        },
      ),
    );
  }
}
