import 'package:cached_network_image/cached_network_image.dart';
import 'package:fixmate_ai/core/theme/app_colors.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class ProductImageGallery extends StatelessWidget {
  final List<String> images;
  final int currentIndex;
  final ValueChanged<int> onChanged;

  const ProductImageGallery({
    super.key,
    required this.images,
    required this.currentIndex,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 280.h,
          child: PageView.builder(
            itemCount: images.length,
            onPageChanged: onChanged,
            itemBuilder: (context, index) {
              return CachedNetworkImage(
                imageUrl: images[index],
                fit: BoxFit.contain,
                placeholder: (context, url) => Center(
                  child: SizedBox(
                    width: 24.r,
                    height: 24.r,
                    child: const CircularProgressIndicator(
                      strokeWidth: 2,
                      color: AppColors.agua,
                    ),
                  ),
                ),
                errorWidget: (context, url, error) => Icon(
                  Icons.image_not_supported_outlined,
                  size: 40.r,
                  color: AppColors.textSecondary,
                ),
              );
            },
          ),
        ),
        SizedBox(height: 16.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(images.length, (index) {
            final selected = index == currentIndex;

            return GestureDetector(
              onTap: () => onChanged(index),
              child: Container(
                margin: EdgeInsets.symmetric(horizontal: 4.w),
                width: selected ? 12.r : 10.r,
                height: selected ? 12.r : 10.r,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: selected ? AppColors.agua : AppColors.textSecondary,
                ),
              ),
            );
          }),
        ),
      ],
    );
  }
}
