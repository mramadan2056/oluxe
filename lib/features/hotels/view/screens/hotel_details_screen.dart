import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:oluxe/core/constants/app_colors.dart';
import 'package:oluxe/core/routes/app_pages.dart';
import 'package:oluxe/core/styles/text_styles.dart';
import 'package:oluxe/core/widgets/app_button.dart';
import 'package:oluxe/core/widgets/app_images.dart';
// Remove this line: import 'package:oluxe/core/widgets/full_screen_image_viewer.dart';
import 'package:flutter_map/flutter_map.dart' hide Marker;
import 'package:latlong2/latlong.dart' hide LatLng;
import 'package:oluxe/core/widgets/full_screen_image.dart';
import 'package:oluxe/features/hotels/controllers/services_controller.dart';
import 'package:oluxe/features/hotels/view/screens/hotel_services_screen.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../../core/networking/models/home_models.dart';
// Add the new import for the advanced full screen viewer
import 'package:photo_view/photo_view.dart';
import 'package:photo_view/photo_view_gallery.dart';
import 'package:flutter/services.dart';
import 'dart:ui';
import 'dart:math';

class HotelDetailsScreen extends StatefulWidget {
    VendorRecord? vendor;

    HotelDetailsScreen({
    super.key,
    this.vendor,
  });

  @override
  State<HotelDetailsScreen> createState() => _HotelDetailsScreenState();
}

class _HotelDetailsScreenState extends State<HotelDetailsScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
 
  @override
  void initState() {
    super.initState();
    // Handle Get.arguments in initState, not dispose
    if (Get.arguments != null) {
      print('Get.arguments: ${Get.arguments}');
      widget.vendor = Get.arguments as VendorRecord?;
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Add null check for vendor
    if (widget.vendor == null) {
      return Scaffold(
        appBar: AppBar(title: Text('Error')),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('No hotel data available'),
              ElevatedButton(
                onPressed: () => Get.back(),
                child: Text('Go Back'),
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.whiteColorWithOpacity,
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildImagesArea(_getImagesList()),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  _buildTitleSection(widget.vendor!.name ?? 'hotel_name'.tr),
                  _buildAddressSection(widget.vendor!.address ?? 'hotel_address'.tr),
                  if(widget.vendor!.description != null)
                  const SizedBox(height: 14),
                  if(widget.vendor!.description != null)
                  Text('description'.tr, style: AppTextStyle.styleSize18Weight700),
                  if(widget.vendor!.description != null)
                  _buildDescriptionSection(
                    widget.vendor!.description ?? 'hotel_description'.tr,
                  ),
                  const SizedBox(height: 14),
                  const Divider(),
                  Text('location'.tr, style: AppTextStyle.styleSize18Weight700),
                  const SizedBox(height: 14),
                  _buildLocationSection(
                    lat: widget.vendor!.location?.lat,
                    long: widget.vendor!.location?.lng,
                  ),
                ],
              ),
            )
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Container(
          decoration: const BoxDecoration(
            color: AppColors.whiteColor,
            boxShadow: [
              BoxShadow(
                color: AppColors.whiteColorWithOpacity,
                offset: Offset(0, -2),
                blurRadius: 6,
                spreadRadius: 0,
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
            child: AppButton(
              onClick: () => {
                 Get.toNamed(Routes.hotelServicesScreen, arguments: widget.vendor)
              },
              text: 'showServices'.tr,
              isHasGradient: true,
            ),
          ),  
        ),
      ),
    );
  }

  List<String> _getImagesList() {
    List<String> imagesList = [];
    
    // Add main image first
    if (widget.vendor!.mainImage != null && widget.vendor!.mainImage!.isNotEmpty) {
      imagesList.add(widget.vendor!.mainImage!);
    }
    
    // Add additional images if available
    if (widget.vendor!.images != null && widget.vendor!.images!.isNotEmpty) {
      imagesList.addAll(widget.vendor!.images!);
    }
    
    // Fallback images if no images available
    if (imagesList.isEmpty) {
      imagesList.addAll([
        "https://images.pexels.com/photos/258154/pexels-photo-258154.jpeg",
        "https://images.pexels.com/photos/338504/pexels-photo-338504.jpeg",
        "https://images.pexels.com/photos/29000009/pexels-photo-29000009.jpeg",
        "https://images.pexels.com/photos/9119736/pexels-photo-9119736.jpeg",
      ]);
    }
    
    return imagesList;
  }

  Widget _buildImagesArea(List<String> imagesUrl) {
    return Stack(
      children: [
        SizedBox(
          height: 360.h,
          width: double.infinity,
          child: PageView.builder(
            controller: _pageController,
            itemCount: imagesUrl.length,
            onPageChanged: (index) => setState(() => _currentPage = index),
            itemBuilder: (context, index) {
              return FullScreenWidget(
                child: AppImage.network(
                  imagesUrl[index],
                  fit: BoxFit.cover,
                  width: double.infinity,
                  height: 500.h,
                  fallbackNetworkUrl: 'https://images.pexels.com/photos/258154/pexels-photo-258154.jpeg',
                ),
                backgroundColor: Colors.black,
                backgroundIsTransparent: false,
                disposeLevel: DisposeLevel.Medium,
                 imageUrls: imagesUrl,
                initialIndex: index,
                heroTag: 'hotel-image-$index',
              );
            },
          ),
        ),
        PositionedDirectional(
          top: 40.h,
          start: 16.w,
          child: Container(
            decoration: BoxDecoration(
              color: AppColors.blackColor.withOpacity(0.3),
              shape: BoxShape.circle,
            ),
            child: const BackButton(color: AppColors.whiteColor),
          ),
        ),
        _buildImagesIndicator(imagesUrl.length),
      ],
    );
  }

  Widget _buildTitleSection(String title) {
    return Text(
      title,
      style: AppTextStyle.styleSize24Weight700,
    );
  }

  Widget _buildDescriptionSection(String description) {
    return Text(
      description,
      textAlign: TextAlign.start,
      style: AppTextStyle.styleSize16Weight400.copyWith(
        color: AppColors.greyTextColor,
      ),
    );
  }

  Widget _buildAddressSection(String address) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.only(top: 2),
          child: Icon(
            CupertinoIcons.location_solid,
            color: AppColors.tealColor,
            size: 20,
          ),
        ),
        const SizedBox(width: 4),
        Expanded(
          child: Text(
            address,
            style: AppTextStyle.styleSize18Weight400.copyWith(
              color: AppColors.greyTextColor,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildImagesIndicator(int length) {
    return Positioned(
      bottom: 20.h,
      left: 0,
      right: 0,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(
          length,
          (index) => AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            margin: const EdgeInsets.symmetric(horizontal: 4),
            width: _currentPage == index ? 12 : 8,
            height: _currentPage == index ? 12 : 8,
            decoration: BoxDecoration(
              color: _currentPage == index ? AppColors.yellowColor : Colors.white70,
              shape: BoxShape.circle,
            ),
          ),
        ),
      ),
    );
  }

Widget _buildLocationSection({
  double? lat,
  double? long,
}) {
  const double defaultLat = 29.3117; // Kuwait lat
  const double defaultLong = 47.4818; // Kuwait long

  final LatLng position = LatLng(lat ?? defaultLat, long ?? defaultLong);

  return Container(
    height: 180,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: AppColors.greyTextColor.withOpacity(0.2)),
    ),
    child: ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: GoogleMap(
        initialCameraPosition: CameraPosition(
          target: position,
          zoom: 14.0,
        ),
        markers: {
          Marker(
            markerId: const MarkerId('location'),
            position: position,
            icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
          ),
        },
        onTap: (LatLng tappedPosition) {
          _openGoogleMaps(position.latitude, position.longitude);
        },
        mapType: MapType.normal,
        myLocationEnabled: false,
        myLocationButtonEnabled: false,
        zoomControlsEnabled: false,
        mapToolbarEnabled: false,
      ),
    ),
  );
}
void _openGoogleMaps(double lat, double lng) async {
  final String googleMapsUrl = 'https://www.google.com/maps/search/?api=1&query=$lat,$lng';
  
  if (await canLaunch(googleMapsUrl)) {
    await launch(googleMapsUrl);
  } else {
    // في حالة عدم توفر Google Maps
    Get.snackbar(
      'خطأ',
      'لا يمكن فتح الخريطة',
      backgroundColor: AppColors.errorColor,
      colorText: Colors.white,
    );
  }
}
}

// Add the advanced full screen image viewer classes from the attached file
// [Include all the classes from the paste.txt file here: FullScreenWidget, FullScreenPage, FullScreenGalleryPage, FireEdgePainter, etc.]
