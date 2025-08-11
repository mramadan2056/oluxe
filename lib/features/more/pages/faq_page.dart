import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class FAQPage extends StatefulWidget {
  const FAQPage({Key? key}) : super(key: key);

  @override
  State<FAQPage> createState() => _FAQPageState();
}

class _FAQPageState extends State<FAQPage> {
  final TextEditingController _searchController = TextEditingController();
  String _selectedCategory = 'all';
  String _searchQuery = '';
  final List<int> _expandedItems = [];

  final List<String> _categories = ['all', 'general', 'booking', 'services', 'payment'];

  final List<Map<String, dynamic>> _faqs = [
    {
      'category': 'general',
      'question_en': 'How do I download the app?',
      'question_ar': 'كيف يمكنني تحميل التطبيق؟',
      'answer_en': 'You can download our app from the App Store or Google Play Store.',
      'answer_ar': 'يمكنك تحميل تطبيقنا من متجر التطبيقات أو متجر جوجل بلاي.',
    },
    {
      'category': 'booking',
      'question_en': 'How can I make a reservation?',
      'question_ar': 'كيف يمكنني إجراء حجز؟',
      'answer_en': 'You can make reservations through our app by selecting your preferred date and time.',
      'answer_ar': 'يمكنك إجراء الحجوزات من خلال تطبيقنا عبر اختيار التاريخ والوقت المفضل.',
    },
    {
      'category': 'services',
      'question_en': 'What services are available?',
      'question_ar': 'ما هي الخدمات المتاحة؟',
      'answer_en': 'We offer room service, restaurant booking, spa services, and concierge assistance.',
      'answer_ar': 'نقدم خدمة الغرف وحجز المطاعم وخدمات السبا ومساعدة الكونسيرج.',
    },
    {
      'category': 'payment',
      'question_en': 'What payment methods do you accept?',
      'question_ar': 'ما هي طرق الدفع المقبولة؟',
      'answer_en': 'We accept credit cards, debit cards, and mobile payment methods.',
      'answer_ar': 'نقبل بطاقات الائتمان والخصم وطرق الدفع المحمولة.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final bool isArabic = Get.locale?.languageCode == 'ar';
    
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      body: Column(
        children: [
          _buildAppBar(isArabic),
          Expanded(
            child: _buildContent(isArabic),
          ),
          _buildHomeIndicator(),
        ],
      ),
    );
  }

  Widget _buildAppBar(bool isArabic) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment(0.00, 0.01),
          end: Alignment(1.00, 0.97),
          colors: [Color(0xFF0B1213), Colors.black],
        ),
      ),
      child: SafeArea(
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
          child: Row(
            children: [
              IconButton(
                onPressed: () => Get.back(),
                icon: Icon(
                  Icons.arrow_back_ios_rounded,
                  color: const Color(0xFFF7F8F9),
                  size: 20.sp,
                ),
              ),
              Expanded(
                child: Text(
                  isArabic ? 'الأسئلة الشائعة' : 'Frequently Asked Questions',
                  style: TextStyle(
                    color: const Color(0xFFF7F8F9),
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w700,
                    height: 1.20,
                  ),
                ),
              ),
              SizedBox(width: 48.w),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildContent(bool isArabic) {
    return Column(
      children: [
        // Search Bar
        _buildSearchBar(isArabic),
        
        // Categories
        _buildCategories(isArabic),
        
        // FAQ List
        Expanded(
          child: _buildFAQList(isArabic),
        ),
      ],
    );
  }

  Widget _buildSearchBar(bool isArabic) {
    return Container(
      margin: EdgeInsets.all(16.w),
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: const Color(0xFFF7F8F9), width: 1.w),
      ),
      child: TextField(
        controller: _searchController,
        onChanged: (value) {
          setState(() {
            _searchQuery = value;
          });
        },
        decoration: InputDecoration(
          hintText: isArabic ? 'البحث في الأسئلة الشائعة...' : 'Search FAQ...',
          hintStyle: TextStyle(
            color: const Color(0xFF9CA3AF),
            fontSize: 16.sp,
          ),
          prefixIcon: Icon(
            Icons.search_rounded,
            color: const Color(0xFF9CA3AF),
            size: 20.sp,
          ),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(vertical: 16.h),
        ),
        style: TextStyle(
          fontSize: 16.sp,
        ),
      ),
    );
  }

  Widget _buildCategories(bool isArabic) {
    final Map<String, String> categoryNames = {
      'all': isArabic ? 'الكل' : 'All',
      'general': isArabic ? 'عام' : 'General',
      'booking': isArabic ? 'الحجز' : 'Booking',
      'services': isArabic ? 'الخدمات' : 'Services',
      'payment': isArabic ? 'الدفع' : 'Payment',
    };

    return Container(
      height: 50.h,
      margin: EdgeInsets.symmetric(horizontal: 16.w),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: _categories.length,
        itemBuilder: (context, index) {
          final category = _categories[index];
          final isSelected = _selectedCategory == category;
          
          return GestureDetector(
            onTap: () {
              setState(() {
                _selectedCategory = category;
              });
            },
            child: Container(
              margin: EdgeInsets.only(right: 8.w),
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
              decoration: BoxDecoration(
                color: isSelected ? const Color(0xFFAE1E25) : Colors.white,
                borderRadius: BorderRadius.circular(25.r),
                border: Border.all(
                  color: isSelected ? const Color(0xFFAE1E25) : const Color(0xFFF7F8F9),
                  width: 1.w,
                ),
              ),
              child: Center(
                child: Text(
                  categoryNames[category] ?? category,
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                    color: isSelected ? Colors.white : const Color(0xFF6B7280),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildFAQList(bool isArabic) {
    final filteredFAQs = _faqs.where((faq) {
      final matchesCategory = _selectedCategory == 'all' || faq['category'] == _selectedCategory;
      final question = isArabic ? faq['question_ar'] : faq['question_en'];
      final matchesSearch = _searchQuery.isEmpty || 
          question.toLowerCase().contains(_searchQuery.toLowerCase());
      return matchesCategory && matchesSearch;
    }).toList();

    if (filteredFAQs.isEmpty) {
      return _buildEmptyState(isArabic);
    }

    return ListView.builder(
      padding: EdgeInsets.all(16.w),
      itemCount: filteredFAQs.length,
      itemBuilder: (context, index) {
        final faq = filteredFAQs[index];
        return _buildFAQItem(faq, index, isArabic);
      },
    );
  }

  Widget _buildFAQItem(Map<String, dynamic> faq, int index, bool isArabic) {
    final isExpanded = _expandedItems.contains(index);
    final question = isArabic ? faq['question_ar'] : faq['question_en'];
    final answer = isArabic ? faq['answer_ar'] : faq['answer_en'];

    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: const Color(0xFFF7F8F9), width: 1.w),
      ),
      child: Column(
        children: [
          InkWell(
            onTap: () {
              setState(() {
                if (isExpanded) {
                  _expandedItems.remove(index);
                } else {
                  _expandedItems.add(index);
                }
              });
            },
            borderRadius: BorderRadius.circular(12.r),
            child: Container(
              padding: EdgeInsets.all(16.w),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      question,
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF191D23),
                      ),
                    ),
                  ),
                  SizedBox(width: 8.w),
                  AnimatedRotation(
                    turns: isExpanded ? 0.5 : 0,
                    duration: const Duration(milliseconds: 200),
                    child: Icon(
                      Icons.keyboard_arrow_down_rounded,
                      color: const Color(0xFFAE1E25),
                      size: 24.sp,
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (isExpanded)
            Container(
              padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 16.h),
              child: Text(
                answer,
                style: TextStyle(
                  fontSize: 14.sp,
                  color: const Color(0xFF6B7280),
                  height: 1.5,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildEmptyState(bool isArabic) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.search_off_rounded,
            size: 64.sp,
            color: const Color(0xFF9CA3AF),
          ),
          SizedBox(height: 16.h),
          Text(
            isArabic ? 'لم يتم العثور على أسئلة' : 'No FAQ Found',
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF6B7280),
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            isArabic ? 'جرب البحث بكلمات مختلفة' : 'Try searching with different keywords',
            style: TextStyle(
              fontSize: 14.sp,
              color: const Color(0xFF9CA3AF),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHomeIndicator() {
    return Container(
      width: double.infinity,
      height: 34.h,
      color: Colors.white,
      child: Center(
        child: Container(
          width: 134.w,
          height: 5.h,
          decoration: BoxDecoration(
            color: const Color(0xFF171717),
            borderRadius: BorderRadius.circular(83.33.r),
          ),
        ),
      ),
    );
  }
}
