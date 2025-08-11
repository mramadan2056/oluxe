    import 'package:flutter/material.dart';
    import 'package:flutter_screenutil/flutter_screenutil.dart';
    import '../../../../core/widgets/app_images.dart';
    import '../../../../core/constants/image_paths.dart';

    class FullScreenImageViewer extends StatefulWidget {
      final List<String> images;
      final int initialIndex;

      const FullScreenImageViewer({
        super.key,
        required this.images,
        required this.initialIndex,
      });

      @override
      State<FullScreenImageViewer> createState() => _FullScreenImageViewerState();
    }

    class _FullScreenImageViewerState extends State<FullScreenImageViewer> {
      late int currentIndex;
      final PageController _verticalPageController = PageController();

      @override
      void initState() {
        currentIndex = widget.initialIndex;
        super.initState();

        WidgetsBinding.instance.addPostFrameCallback((_) {
          _verticalPageController.jumpToPage(currentIndex);
        });
      }

      @override
      void dispose() {
        _verticalPageController.dispose();
        super.dispose();
      }

      @override
      Widget build(BuildContext context) {
        return Scaffold(
          backgroundColor: Colors.black,
          body: Stack(
            children: [
              PageView.builder(
                scrollDirection: Axis.vertical,
                controller: _verticalPageController,
                itemCount: widget.images.length,
                onPageChanged: (index) {
                  setState(() => currentIndex = index);
                },
                itemBuilder: (context, index) {
                  return Center(
                    child: AppImage.network(
                      widget.images[index],
                      fit: BoxFit.cover,
                      width: double.infinity,
                      height: double.infinity,
                    ),
                  );
                },
              ),

              Positioned(
                top: 40.h,
                left: 16.w,
                child: CircleAvatar(
                  backgroundColor: Colors.black.withOpacity(0.4),
                  child: IconButton(
                    icon: const Icon(Icons.close, color: Colors.white),
                    onPressed: () => Navigator.pop(context),
                  ),
                ),
              ),

              Align(
                alignment: Alignment.centerLeft,
                child: Padding(
                  padding: EdgeInsets.only(left: 10.w),
                  child: SizedBox(
                    height: MediaQuery.of(context).size.height * 0.6,
                    width: 70.w,
                    child: ListView.separated(
                      itemCount: widget.images.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 10),
                      itemBuilder: (context, index) {
                        final isSelected = index == currentIndex;
                        return GestureDetector(
                          onTap: () {
                            _verticalPageController.jumpToPage(index);
                            setState(() => currentIndex = index);
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              border: Border.all(
                                color:
                                    isSelected ? Colors.white : Colors.transparent,
                                width: 2,
                              ),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: AppImage.network(
                                widget.images[index],
                              
                                fit: BoxFit.cover,
                                width: 60.w,
                                height: 60.w,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      }
    }
