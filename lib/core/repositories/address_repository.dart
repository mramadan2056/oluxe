 
import 'package:get/get.dart';
import 'package:oluxe/core/models/base_repository.dart';
import 'package:oluxe/core/networking/base/api_response.dart';
import 'package:oluxe/core/networking/loading_state.dart';
import 'package:oluxe/core/networking/models/address.dart';
import 'package:oluxe/core/networking/models/country_model.dart';

import '../networking/models/city.dart';
 
class AddressRepository extends BaseRepository{


  Future<LoadingState<List<City>>> getAreas() async{
    return networkHandler.getRequest(
        endpoint: "areas/cities/1",
        create: ()=> APIListResponse<City>(create: ()=> City()),
        query: {"type": "city_with_states"}
    );
  }

  Future<LoadingState<List<AddressData>>> getAddresses() async{
    return networkHandler.getRequest(
        endpoint: "address/list",
        create: ()=> APIListResponse<AddressData>(create: ()=> AddressData()),
    );
  }
 Future<LoadingState<List<CountryModel>?>> getSupportedCountries() async {
  try {
    return networkHandler.getRequest(
      endpoint: "countries",
      create: () => APIListResponse<CountryModel>(create: () => CountryModel()),
    );
  } catch (e) {
    print('API countries failed, using mock data: $e');
  return LoadingState<List<CountryModel>?>(
      
    );
  }
}

 

}