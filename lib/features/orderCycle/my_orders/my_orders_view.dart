  import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:oluxe/features/orderCycle/my_orders/widgets/empty_order.dart';
 
import 'my_orders_logic.dart';
import 'my_orders_state.dart';
import 'widgets/order_card.dart';

class MyOrdersPage extends StatelessWidget {
  MyOrdersPage({Key? key}) : super(key: key);

  MyOrdersLogic get logic => Get.find<MyOrdersLogic>();
  MyOrdersState get state => Get.find<MyOrdersLogic>().state;

  @override
  Widget build(BuildContext context) {
     return Scaffold(
        backgroundColor: const Color(0xFFF7F8F9),
 
        body: Column(
          children: [
 
            /// MAIN CONTENT
            Expanded(
              child: GetBuilder<MyOrdersLogic>(
                builder: (_) => AnimatedBuilder(
                  animation: state.fadeAnimation,
                  builder: (_, __) => FadeTransition(
                    opacity: state.fadeAnimation,
                    child: SlideTransition(
                      position: state.slideAnimation,
                      child: _buildBody(),
                    ),
                  ),
                ),
              ),
            ),
          ],
     
      ),
    );
  }

  //────────────────────────  BODY  ────────────────────────//

  Widget _buildBody() {
    return Obx(() {
      switch (state.viewState.value) {
        case OrdersViewState.loading:
          return _loading();
        case OrdersViewState.empty:
          return EmptyOrdersView(onRetry: logic.refreshOrders);
        case OrdersViewState.error:
          return _error();
        case OrdersViewState.loaded:
          return _ordersList();
      }
    });
  }

  //────────────────────────  VIEWS  ────────────────────────//

  /// Loading
  Widget _loading() => Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 120.w,
              height: 120.h,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [
                    const Color(0xFFF3C31F).withOpacity(.3),
                    const Color(0xFFAE1E25).withOpacity(.3),
                  ],
                ),
              ),
              child: Center(
                child: SizedBox(
                  width: 60.w,
                  height: 60.h,
                  child: CircularProgressIndicator(
                    strokeWidth: 3.w,
                    valueColor:
                        const AlwaysStoppedAnimation<Color>(Color(0xFFAE1E25)),
                  ),
                ),
              ),
            ),
            SizedBox(height: 24.h),
            Text('loading_orders'.tr,
                style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF393939))),
            SizedBox(height: 8.h),
            Text('please_wait'.tr,
                style: TextStyle(fontSize: 14.sp, color: Colors.grey[600])),
          ],
        ),
      );

  /// Error
  Widget _error() => Center(
        child: Padding(
          padding: EdgeInsets.all(24.w),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 120.w,
                height: 120.h,
                decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.red.withOpacity(.1)),
                child: Icon(Icons.error_outline_rounded,
                    size: 60.sp, color: Colors.red[400]),
              ),
              SizedBox(height: 24.h),
              Text('error_loading_orders'.tr,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFF393939))),
              SizedBox(height: 12.h),
              Text(
                state.errorMessage.value.isNotEmpty
                    ? state.errorMessage.value
                    : 'please_try_again'.tr,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14.sp, color: Colors.grey[600]),
              ),
              SizedBox(height: 32.h),
              ElevatedButton.icon(
                onPressed: logic.refreshOrders,
                icon: Icon(Icons.refresh_rounded, size: 20.sp),
                label: Text('retry'.tr,
                    style:
                        TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w600)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFAE1E25),
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.r)),
                  padding: EdgeInsets.symmetric(
                      horizontal: 32.w, vertical: 16.h),
                ),
              ),
            ],
          ),
        ),
      );

  /// Orders list
  Widget _ordersList() {
    return Column(
      children: [
        /// (Optional) filter bar
        // OrdersFilterBar(
        //   selectedStatus: state.selectedStatus.value,
        //   onStatusSelected: logic.filterByStatus,
        //   onClearFilters: logic.clearAllFilters,
        //   onSearch:       logic.searchOrders,
        //   searchController: state.searchController,
        // ),

        Expanded(
          child: Obx(() {
            final orders = state.filteredOrders.isNotEmpty
                ? state.filteredOrders
                : state.orders;

            return RefreshIndicator(
              onRefresh: logic.refreshOrders,
              color: const Color(0xFFAE1E25),
              child: ListView.builder(
                padding:
                    EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                itemCount:
                    orders.length + (state.hasMoreData.value ? 1 : 0),
                itemBuilder: (_, index) {
                  if (index >= orders.length) {
                    return _loadMoreIndicator();
                  }
                  final order = orders[index];

                  return AnimatedBuilder(
                    animation: state.staggerAnimation,
                    builder: (_, child) {
                      final anim = Curves.easeOut.transform(
                          (state.staggerAnimation.value - index * .1)
                              .clamp(0.0, 1.0));
                      return Transform.translate(
                        offset: Offset(0, 30.h * (1 - anim)),
                        child: Opacity(opacity: anim, child: child),
                      );
                    },
                    child: OrderCard(
                      order: order,
                      onTap: () => logic.navigateToOrderDetails(order),
 
                    ),
                  );
                },
              ),
            );
          }),
        ),
      ],
    );
  }

  /// Load-more indicator / button
  Widget _loadMoreIndicator() => Obx(() {
        if (state.isLoadingMore.value) {
          return Padding(
            padding: EdgeInsets.all(16.h),
            child: Center(
              child: CircularProgressIndicator(
                strokeWidth: 2.w,
                valueColor:
                    const AlwaysStoppedAnimation<Color>(Color(0xFFAE1E25)),
              ),
            ),
          );
        }
        return Padding(
          padding: EdgeInsets.all(16.h),
          child: ElevatedButton(
            onPressed: logic.loadMoreOrders,
            child: Text('load_more_orders'.tr,
                style:
                    TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w600)),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: const Color(0xFFAE1E25),
              elevation: 0,
              side:
                  BorderSide(color: const Color(0xFFAE1E25), width: 1.w),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.r)),
            ),
          ),
        );
      });
}
