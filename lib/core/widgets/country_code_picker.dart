import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:oluxe/core/controller/guest_user_controller.dart';
import 'package:oluxe/core/networking/models/country_model.dart';
import 'package:oluxe/core/constants/app_colors.dart';

class CountryCodePicker extends StatefulWidget {
  final ValueChanged<CountryModel> onChanged;
  final CountryModel? initialCountry;
  final bool isRTL;
  final bool enabled;

  const CountryCodePicker({
    Key? key,
    required this.onChanged,
    this.initialCountry,
    bool? isRTL,
    this.enabled = true,
  }) : isRTL = isRTL ?? false  , super(key: key);

  @override
  State<CountryCodePicker> createState() => _CountryCodePickerState();
}

class _CountryCodePickerState extends State<CountryCodePicker> {
  CountryModel? _selectedCountry;
  late GuestUserController _guestController;

  @override
  void initState() {
    super.initState();
    _guestController = Get.find<GuestUserController>();
    _selectedCountry = widget.initialCountry ?? _guestController.selectedCountry.value;
    
    // Load countries if not loaded
 
      _guestController.loadCountries();
    
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() => _buildCountrySelector());
  }

  Widget _buildCountrySelector() {
    final countries = _guestController.countries;
    final isLoading = _guestController.isCountriesLoading.value;
    final hasError = _guestController.countriesError.value.isNotEmpty;
    
    if (isLoading) {
      return _buildLoadingState();
    }
    
    if (hasError && countries.isEmpty) {
      return _buildErrorState();
    }
    
    if (countries.isEmpty) {
      return _buildEmptyState();
    }
    
    // Set default country if not set
    if (_selectedCountry == null && countries.isNotEmpty) {
      _selectedCountry = countries.firstWhereOrNull(
        (country) => country.key == '965',
      ) ?? countries.first;
    }
    
    return _buildSelector();
  }

  Widget _buildLoadingState() {
    return Container(
      width: 94.w,
      height: 60.h,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(color: const Color(0xFFE5E7EB), width: 0.5),
      ),
      child: Center(
        child: SizedBox(
          width: 20.w,
          height: 20.h,
          child: CircularProgressIndicator(
            strokeWidth: 2,
            valueColor: AlwaysStoppedAnimation<Color>(AppColors.goldColor),
          ),
        ),
      ),
    );
  }

  Widget _buildErrorState() {
    return GestureDetector(
      onTap: widget.enabled ? () => _guestController.retryLoadingCountries() : null,
      child: Container(
        width: 94.w,
        height: 60.h,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8.r),
          border: Border.all(color: AppColors.errorColor.withOpacity(0.5), width: 0.5),
        ),
        child: Center(
          child: Icon(
            Icons.refresh,
            color: AppColors.errorColor,
            size: 20.r,
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Container(
      width: 94.w,
      height: 60.h,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(color: const Color(0xFFE5E7EB), width: 0.5),
      ),
      child: Center(
        child: Text(
          '+0',
          style: TextStyle(
            fontSize: 16.sp,
            color: const Color(0xFF64748B),
          ),
        ),
      ),
    );
  }

  Widget _buildSelector() {
    if (_selectedCountry == null) return Container();
    
    return GestureDetector(
      onTap: widget.enabled ? _showCountryPicker : null,
      child: Container(
        height: 60.h,
        padding: EdgeInsets.symmetric(horizontal: 12.w),
        decoration: BoxDecoration(
          color: widget.enabled ? Colors.white : Colors.grey[50],
          borderRadius: BorderRadius.circular(8.r),
          border: Border.all(
            color: widget.enabled 
                ? AppColors.goldColor
                : Colors.black , 
            width: 0.5
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (widget.isRTL) ...[
              Icon(
                Icons.keyboard_arrow_down,
                size: 20.r,
                color: widget.enabled 
                    ? const Color(0xFF64748B) 
                    : Colors.grey[400],
              ),
              SizedBox(width: 8.w),
            ],
            
            // Flag
            Text(
              _selectedCountry!.flag ?? '🏳️',
              style: TextStyle(fontSize: 18.sp),
            ),
            
            SizedBox(width: 8.w),
            
            // Country Code
            Text(
              '+${_selectedCountry!.key ?? '0'}',
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w400,
                color: widget.enabled 
                    ? const Color(0xFF191D23) 
                    : Colors.grey[500],
              ),
            ),
            
            if (!widget.isRTL) ...[
              SizedBox(width: 8.w),
              Icon(
                Icons.keyboard_arrow_down,
                size: 20.r,
                color: widget.enabled 
                    ? const Color(0xFF64748B) 
                    : Colors.grey[400],
              ),
            ],
          ],
        ),
      ),
    );
  }

  void _showCountryPicker() {
    final countries = _guestController.countries.toList();
    final TextEditingController searchController = TextEditingController();
    RxList<CountryModel> filteredCountries = RxList<CountryModel>(countries);

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          height: MediaQuery.of(context).size.height * 0.8,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
          ),
          child: Column(
            children: [
              // Handle
              Container(
                margin: EdgeInsets.only(top: 8.h),
                width: 40.w,
                height: 4.h,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(2.r),
                ),
              ),
              
              // Header
              Container(
                padding: EdgeInsets.all(16.w),
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(color: const Color(0xFFE5E7EB), width: 0.5),
                  ),
                ),
                child: Row(
                  children: [
                    if (!widget.isRTL)
                      IconButton(
                        icon: Icon(Icons.close, size: 24.r),
                        onPressed: () => Navigator.pop(context),
                      ),
                    
                    Expanded(
                      child: Text(
                        'select_country'.tr,
                        style: TextStyle(
                          fontSize: 18.sp,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFF191D23),
                        ),
                        textAlign: widget.isRTL ? TextAlign.right : TextAlign.left,
                      ),
                    ),
                    
                    if (widget.isRTL)
                      IconButton(
                        icon: Icon(Icons.close, size: 24.r),
                        onPressed: () => Navigator.pop(context),
                      ),
                  ],
                ),
              ),
              
              // Search Bar
              Container(
                margin: EdgeInsets.all(16.w),
                decoration: BoxDecoration(
                  color: const Color(0xFFF8F9FA),
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(color: const Color(0xFFE5E7EB), width: 0.5),
                ),
                child: TextField(
                  controller: searchController,
                  textDirection: widget.isRTL ? TextDirection.rtl : TextDirection.ltr,
                  decoration: InputDecoration(
                    hintText: 'search_country'.tr,
                    hintStyle: TextStyle(
                      fontSize: 14.sp,
                      color: const Color(0xFF64748B),
                    ),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 16.w,
                      vertical: 12.h,
                    ),
                    prefixIcon: widget.isRTL ? null : Icon(
                      Icons.search,
                      color: const Color(0xFF64748B),
                      size: 20.r,
                    ),
                    suffixIcon: widget.isRTL ? Icon(
                      Icons.search,
                      color: const Color(0xFF64748B),
                      size: 20.r,
                    ) : null,
                  ),
                  onChanged: (value) {
                    filteredCountries.value = countries.where((country) {
                      final searchLower = value.toLowerCase();
                      final countryName = (country.name ?? '').toLowerCase();
                      final callingCode = country.key ?? '';
                      
                      return countryName.contains(searchLower) ||
                             callingCode.contains(searchLower);
                    }).toList();
                  },
                ),
              ),
              
              // Countries List
              Expanded(
                child: Obx(() => filteredCountries.isEmpty
                    ? _buildNoResultsFound()
                    : ListView.builder(
                        itemCount: filteredCountries.length,
                        itemBuilder: (context, index) {
                          final country = filteredCountries[index];
                          return _buildCountryItem(country, context);
                        },
                      ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildNoResultsFound() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.search_off,
            size: 48.r,
            color: const Color(0xFF64748B),
          ),
          SizedBox(height: 16.h),
          Text(
            'no_countries_found'.tr,
            style: TextStyle(
              fontSize: 16.sp,
              color: const Color(0xFF64748B),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCountryItem(CountryModel country, BuildContext context) {
    final isSelected = _selectedCountry?.id == country.id;
    
    return InkWell(
      onTap: () {
        setState(() {
          _selectedCountry = country;
        });
        _guestController.setSelectedCountry(country);
        widget.onChanged(country);
        Navigator.pop(context);
      },
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 16.w),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.goldColor.withOpacity(0.1) : Colors.white,
          border: Border(
            bottom: BorderSide(
              color: const Color(0xFFE5E7EB),
              width: 0.5,
            ),
          ),
        ),
        child: Row(
          children: [
            // Flag
            Container(
              width: 32.r,
              height: 24.r,
              child: Center(
                child: Text(
                  country.flag ?? '🏳️',
                  style: TextStyle(fontSize: 20.sp),
                ),
              ),
            ),
            
            SizedBox(width: 12.w),
            
            // Country Info
            Expanded(
              child: Column(
                crossAxisAlignment: widget.isRTL ? 
                    CrossAxisAlignment.end : 
                    CrossAxisAlignment.start,
                children: [
                  Text(
                    country.name ?? '',
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                      color: const Color(0xFF191D23),
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 2.h),
                  Text(
                    '+${country.key ?? '0'}',
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: const Color(0xFF64748B),
                    ),
                  ),
                ],
              ),
            ),
            
            // Selection Indicator
            if (isSelected)
              Container(
                width: 24.r,
                height: 24.r,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: [AppColors.goldColor, AppColors.yellowColor],
                  ),
                ),
                child: Icon(
                  Icons.check,
                  color: Colors.white,
                  size: 16.r,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
