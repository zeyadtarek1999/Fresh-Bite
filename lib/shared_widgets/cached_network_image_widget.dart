import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../core/utils/app_colors.dart';

class CachedNetworkImageWidget extends StatelessWidget {
  const CachedNetworkImageWidget({
    super.key,
    required this.url,
    this.height,
    this.width,
    required this.radius,
  });

  final String? url;
  final double? height;
  final double? width;
  final double radius;

  @override
  Widget build(BuildContext context) {
    return url != null
        ? CachedNetworkImage(
      imageUrl: url!,
      height: height,
      width: width,
      alignment: Alignment.center,
      imageBuilder: (context, imageProvider) {
        return Container(
          decoration: BoxDecoration(
            image: DecorationImage(image: imageProvider, fit: BoxFit.cover),
             borderRadius: BorderRadius.all(Radius.circular(radius.r)),
          ),
        );
      },
      placeholder: (context, url) => Center(
        child: CircularProgressIndicator.adaptive(
          backgroundColor: AppColors.mainColor,
        ),
      ),
      errorWidget: (context, url, error) => Container(
        height: height,
        width: width,
        decoration: BoxDecoration(
          color: Colors.grey[300],
           borderRadius: BorderRadius.all(Radius.circular(radius.r)),
        ),
        child: Icon(
          Icons.broken_image,
          size: 40.w,
          color: Colors.grey[600],
        ),
      ),
    )
        : Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
        color: Colors.grey[300],
        border: Border.all(color: AppColors.mainColor),
        borderRadius: BorderRadius.all(Radius.circular(radius.r)),
      ),
      child: Icon(
        Icons.image,
        size: 40.w,
        color: Colors.grey[600],
      ),
    );
  }
}
