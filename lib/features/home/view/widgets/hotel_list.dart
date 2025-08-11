// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:oluxe/core/constants/error_widget.dart';
// import 'package:oluxe/core/constants/loading_widget.dart';
// import 'package:oluxe/features/home/view/screens/home_controller.dart';
// import '../../../../core/constants/app_colors.dart';
// import '../../../../core/styles/text_styles.dart';
 

// class ApiHotelList extends StatelessWidget {
//   const ApiHotelList({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final HomeController controller = Get.find<HomeController>();

//     return Obx(() {
//       final vendorsState = controller.vendors.value;
      
//       if (vendorsState.loading) {
//         return const SizedBox(
//           height: 300,
//           child: LoadingWidget(),
//         );
//       }
      
//       if (vendorsState.error) {
//         return SizedBox(
//           height: 200,
//           child: CustomErrorWidget(
//             message: vendorsState.message,
//             onRetry: () => controller.featuredVendors,
//           ),
//         );
//       }

//       final vendors = controller.vendorsData;
      
//       if (vendors.isEmpty) {
//         return Container(
//           height: 200,
//           decoration: BoxDecoration(
//             color: AppColors.greyTextColor.withOpacity(0.1),
//             borderRadius: BorderRadius.circular(12),
//           ),
//           child: Center(
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 Icon(
//                   Icons.hotel_outlined,
//                   size: 48,
//                   color: AppColors.greyTextColor,
//                 ),
//                 const SizedBox(height: 8),
//                 Text(
//                   'no_hotels_available'.tr,
//                   style: AppTextStyle.styleSize14Weight400.copyWith(
//                     color: AppColors.greyTextColor,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         );
//       }

//       return ListView.separated(
//         shrinkWrap: true,
//         physics: const NeverScrollableScrollPhysics(),
//         itemCount: vendors.length,
//         separatorBuilder: (context, index) => const SizedBox(height: 16),
//         itemBuilder: (context, index) {
//           final vendor = vendors[index];
//           return _buildHotelCard(vendor);
//         },
//       );
//     });
//   }

//   Widget _buildHotelCard(vendor) {
//     return GestureDetector(
//       onTap: () {
//         // Get.to(() => VendorDetailsPage(vendorId: vendor.id!));
//       },
//       child: Container(
//         decoration: BoxDecoration(
//           color: AppColors.whiteColor,
//           borderRadius: BorderRadius.circular(12),
//           boxShadow: [
//             BoxShadow(
//               color: AppColors.blackColor.withOpacity(0.08),
//               blurRadius: 8,
//               offset: const Offset(0, 2),
//             ),
//           ],
//         ),
//         child: Row(
//           children: [
//             // Hotel Image
//             ClipRRect(
//               borderRadius: const BorderRadius.horizontal(
//                 left: Radius.circular(12),
//               ),
//               child: Image.network(
//                 vendor.mainImage ?? '',
//                 width: 100,
//                 height: 100,
//                 fit: BoxFit.cover,
//                 errorBuilder: (context, error, stackTrace) {
//                   return Container(
//                     width: 100,
//                     height: 100,
//                     decoration: BoxDecoration(
//                       color: AppColors.greyTextColor.withOpacity(0.2),
//                       borderRadius: const BorderRadius.horizontal(
//                         left: Radius.circular(12),
//                       ),
//                     ),
//                     child: const Icon(
//                       Icons.hotel,
//                       color: AppColors.greyTextColor,
//                       size: 40,
//                     ),

//                   );
//                 },
//                 loadingBuilder: (context, child, loadingProgress) {
//                   if (loadingProgress == null) return child;
//                   return Container(
//                     width: 100,
//                     height: 100,
//                     decoration: BoxDecoration(
//                       color: AppColors.greyTextColor.withOpacity(0.1),
//                       borderRadius: const BorderRadius.horizontal(
//                         left: Radius.circular(12),
//                       ),
//                     ),
//                     child: Center(
//                       child: CircularProgressIndicator(
//                         color: AppColors.goldColor,
//                         strokeWidth: 2,
//                       ),
//                     ),
//                   );
//                 },
//               ),
//             ),
            
//             // Hotel Details
//             Expanded(
//               child: Padding(
//                 padding: const EdgeInsets.all(12),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       vendor.name ?? '',
//                       style: AppTextStyle.styleSize16Weight600.copyWith(
//                         color: AppColors.blackColor,
//                       ),
//                       maxLines: 1,
//                       overflow: TextOverflow.ellipsis,
//                     ),
//                     const SizedBox(height: 4),
//                     if (vendor.address != null)
//                       Row(
//                         children: [
//                           Icon(
//                             Icons.location_on_outlined,
//                             size: 14,
//                             color: AppColors.greyTextColor,
//                           ),
//                           const SizedBox(width: 4),
//                           Expanded(
//                             child: Text(
//                               vendor.address!,
//                               style: AppTextStyle.styleSize12Weight400.copyWith(
//                                 color: AppColors.greyTextColor,
//                               ),
//                               maxLines: 1,
//                               overflow: TextOverflow.ellipsis,
//                             ),
//                           ),
//                         ],
//                       ),
//                     const SizedBox(height: 8),
//                     if (vendor.description != null)
//                       Text(
//                         vendor.description!,
//                         style: AppTextStyle.styleSize12Weight400.copyWith(
//                           color: AppColors.greyTextColor,
//                         ),
//                         maxLines: 2,
//                         overflow: TextOverflow.ellipsis,
//                       ),
//                   ],
//                 ),
//               ),
//             ),
            
//             // Arrow Icon
//             Padding(
//               padding: const EdgeInsets.all(12),
//               child: Icon(
//                 Icons.arrow_forward_ios,
//                 size: 16,
//                 color: AppColors.greyTextColor,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
