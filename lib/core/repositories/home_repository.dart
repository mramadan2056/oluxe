import 'package:get/get.dart';
import 'package:oluxe/core/models/base_repository.dart';
import 'package:oluxe/core/networking/base/api_response.dart';
import 'package:oluxe/core/networking/base/dynamic_model.dart';
import 'package:oluxe/core/networking/models/home_models.dart';

import '../networking/loading_state.dart';
 

class HomeRepository extends BaseRepository {
  
  Future<LoadingState<List<HomeData>>> getHomeData() async {
    try {
      print('📡 HomeRepository: Fetching home data...');
      final LoadingState<List<HomeData>> result = await networkHandler.getRequest(
        endpoint: "home",
        create: () => APIListResponse<HomeData>(create: () => HomeData()),
      );
      
      print('📡 HomeRepository: API Response received');
      print('📡 RAW RESPONSE DATA: ${result.data}');
      print('📡 RAW RESPONSE ERROR: ${result.error}');
      print('📡 RAW RESPONSE MESSAGE: ${result.message}');
      
      if (result.data != null) {
        print('📡 HomeRepository: Found ${result.data!.length} sections');
        for (int i = 0; i < result.data!.length; i++) {
          final section = result.data![i];
          print('📡 Section $i: Type=${section.type}, Records=${section.records?.length ?? 0}');
          if (section.type == 'ads' && section.records != null) {
            print('📡 Ads section found with ${section.records!.length} records');
            for (int j = 0; j < section.records!.length; j++) {
              final ad = section.records![j] as AdRecord;
              print('📡 Ad $j: ID=${ad.id}, Image=${ad.image}, Active=${ad.isActive}');
            }
          }
        }
      } else {
        print('📡 HomeRepository: No data received');
      }
      
      return result;
    } catch (e) {
      print('📡 HomeRepository: Error fetching home data - $e');
      return LoadingState.errorWithRetry(message:  'error_loading_home_data'.tr);
    }
  }

  Future<LoadingState<List<AdRecord>>> getAds() async {
    try {
      print('📡 HomeRepository: Fetching ads...');
      final result = await getHomeData();
      
      if (result.data != null) {
        final adsSection = result.data!.firstWhere(
          (section) => section.type == 'ads',
          orElse: () => HomeData(),
        );
        
        if (adsSection.records != null) {
          final ads = adsSection.records!.cast<AdRecord>();
          print('📡 HomeRepository: Found ${ads.length} ads');
          return LoadingState.success(ads);
        }
      }
      
      print('📡 HomeRepository: No ads found');
      return LoadingState.success([]);
    } catch (e) {
      print('📡 HomeRepository: Error fetching ads - $e');
      return LoadingState.errorWithRetry(message:   'error_loading_ads'.tr);
    }
  }
}
