import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:oluxe/core/helpers/storage/shared_preferences.dart';
import 'package:oluxe/core/helpers/storage/local_storage.dart';
import 'package:oluxe/core/constants/app_constants.dart';

class StorageTest extends StatefulWidget {
  const StorageTest({super.key});

  @override
  State<StorageTest> createState() => _StorageTestState();
}

class _StorageTestState extends State<StorageTest> {
  final SharedPreferencesHelper _sharedPrefs = SharedPreferencesHelper();
  final LocalStorageHelper _localStorage = LocalStorageHelper();
  
  String _sharedPrefsStatus = 'غير محدد';
  String _localStorageStatus = 'غير محدد';
  String _testValue = '';
  String _savedValue = '';

  @override
  void initState() {
    super.initState();
    _checkStorageStatus();
  }

  Future<void> _checkStorageStatus() async {
    try {
      // Check SharedPreferences
      await _sharedPrefs.init();
      setState(() {
        _sharedPrefsStatus = '✅ تم تهيئة SharedPreferences بنجاح';
      });

      // Check LocalStorage
      await _localStorage.init();
      setState(() {
        _localStorageStatus = '✅ تم تهيئة LocalStorage بنجاح';
      });
    } catch (e) {
      setState(() {
        _sharedPrefsStatus = '❌ خطأ في تهيئة SharedPreferences: $e';
        _localStorageStatus = '❌ خطأ في تهيئة LocalStorage: $e';
      });
    }
  }

  Future<void> _testSharedPreferences() async {
    try {
      // Test saving
      _sharedPrefs.saveString('test_key', 'test_value_${DateTime.now().millisecondsSinceEpoch}');
      
      // Test reading
      final value = _sharedPrefs.getString('test_key');
      
      setState(() {
        _testValue = 'تم حفظ: test_key';
        _savedValue = 'القيمة المقروءة: $value';
      });

      Get.snackbar(
        'نجح الاختبار',
        'تم اختبار SharedPreferences بنجاح',
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
    } catch (e) {
      Get.snackbar(
        'فشل الاختبار',
        'خطأ في اختبار SharedPreferences: $e',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  Future<void> _testLocalStorage() async {
    try {
      // Test saving
      await _localStorage.setItem(
        key: 'local_test_key',
        data: 'local_test_value_${DateTime.now().millisecondsSinceEpoch}',
      );
      
      // Test reading
      final value = _localStorage.getItem(key: 'local_test_key');
      
      setState(() {
        _testValue = 'تم حفظ: local_test_key';
        _savedValue = 'القيمة المقروءة: $value';
      });

      Get.snackbar(
        'نجح الاختبار',
        'تم اختبار LocalStorage بنجاح',
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
    } catch (e) {
      Get.snackbar(
        'فشل الاختبار',
        'خطأ في اختبار LocalStorage: $e',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  Future<void> _testLanguageStorage() async {
    try {
      // Test saving language
      await _sharedPrefs.setLocale('ar');
      final savedLang = _sharedPrefs.getLocale();
      
      setState(() {
        _testValue = 'تم حفظ اللغة: ar';
        _savedValue = 'اللغة المقروءة: $savedLang';
      });

      Get.snackbar(
        'نجح اختبار اللغة',
        'تم اختبار حفظ واسترجاع اللغة بنجاح',
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
    } catch (e) {
      Get.snackbar(
        'فشل اختبار اللغة',
        'خطأ في اختبار اللغة: $e',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  Future<void> _clearAllStorage() async {
    try {
      await _sharedPrefs.clearCache();
      await _localStorage.clear();
      
      setState(() {
        _testValue = 'تم مسح جميع البيانات';
        _savedValue = '';
      });

      Get.snackbar(
        'تم المسح',
        'تم مسح جميع البيانات بنجاح',
        backgroundColor: Colors.orange,
        colorText: Colors.white,
      );
    } catch (e) {
      Get.snackbar(
        'خطأ في المسح',
        'خطأ في مسح البيانات: $e',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('اختبار التخزين'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Status Section
            _buildStatusSection(),
            SizedBox(height: 24.h),
            
            // Test Buttons
            _buildTestButtons(),
            SizedBox(height: 24.h),
            
            // Results Section
            _buildResultsSection(),
            SizedBox(height: 24.h),
            
            // Info Section
            _buildInfoSection(),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusSection() {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'حالة التخزين',
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF191D23),
            ),
          ),
          SizedBox(height: 16.h),
          _buildStatusItem('SharedPreferences', _sharedPrefsStatus),
          SizedBox(height: 8.h),
          _buildStatusItem('LocalStorage', _localStorageStatus),
        ],
      ),
    );
  }

  Widget _buildStatusItem(String title, String status) {
    final isSuccess = status.contains('✅');
    final isError = status.contains('❌');
    
    Color statusColor = Colors.grey;
    if (isSuccess) statusColor = Colors.green;
    if (isError) statusColor = Colors.red;

    return Row(
      children: [
        Icon(
          isSuccess ? Icons.check_circle : (isError ? Icons.error : Icons.info),
          color: statusColor,
          size: 16.sp,
        ),
        SizedBox(width: 8.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF191D23),
                ),
              ),
              Text(
                status,
                style: TextStyle(
                  fontSize: 12.sp,
                  color: statusColor,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTestButtons() {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.blue.shade50,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: Colors.blue.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'اختبارات التخزين',
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.bold,
              color: Colors.blue.shade800,
            ),
          ),
          SizedBox(height: 16.h),
          
          Wrap(
            spacing: 8.w,
            runSpacing: 8.h,
            children: [
              _buildTestButton(
                'اختبار SharedPreferences',
                Icons.storage,
                Colors.blue,
                _testSharedPreferences,
              ),
              _buildTestButton(
                'اختبار LocalStorage',
                Icons.folder,
                Colors.green,
                _testLocalStorage,
              ),
              _buildTestButton(
                'اختبار اللغة',
                Icons.language,
                Colors.orange,
                _testLanguageStorage,
              ),
              _buildTestButton(
                'مسح جميع البيانات',
                Icons.clear_all,
                Colors.red,
                _clearAllStorage,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTestButton(String title, IconData icon, Color color, VoidCallback onPressed) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      icon: Icon(icon, size: 16.sp),
      label: Text(title, style: TextStyle(fontSize: 12.sp)),
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        foregroundColor: Colors.white,
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.r),
        ),
      ),
    );
  }

  Widget _buildResultsSection() {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.green.shade50,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: Colors.green.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'نتائج الاختبار',
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.bold,
              color: Colors.green.shade800,
            ),
          ),
          SizedBox(height: 16.h),
          
          if (_testValue.isNotEmpty) ...[
            _buildResultItem('آخر اختبار', _testValue),
            SizedBox(height: 8.h),
          ],
          
          if (_savedValue.isNotEmpty) ...[
            _buildResultItem('القيمة المحفوظة', _savedValue),
          ],
        ],
      ),
    );
  }

  Widget _buildResultItem(String title, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(Icons.info, color: Colors.green, size: 16.sp),
        SizedBox(width: 8.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF191D23),
                ),
              ),
              Text(
                value,
                style: TextStyle(
                  fontSize: 12.sp,
                  color: Colors.grey.shade600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildInfoSection() {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.purple.shade50,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: Colors.purple.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'معلومات التخزين',
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.bold,
              color: Colors.purple.shade800,
            ),
          ),
          SizedBox(height: 12.h),
          _buildInfoItem('SharedPreferences', 'تخزين محلي للبيانات البسيطة'),
          _buildInfoItem('LocalStorage', 'تخزين محلي للبيانات المعقدة'),
          _buildInfoItem('اللغة', 'تخزين إعدادات اللغة'),
          _buildInfoItem('العنوان', 'تخزين عنوان الضيف'),
        ],
      ),
    );
  }

  Widget _buildInfoItem(String title, String description) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.storage, color: Colors.purple, size: 16.sp),
          SizedBox(width: 8.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF191D23),
                  ),
                ),
                Text(
                  description,
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: Colors.grey.shade600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
} 