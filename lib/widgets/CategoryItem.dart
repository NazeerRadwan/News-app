import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CategoryItem extends StatelessWidget {
  final String imageUrl;
  final String categoryName;
  final int index;
  const CategoryItem({
    required this.imageUrl,
    required this.categoryName,
    required this.index,
  });
  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: index % 2 == 0 ? TextDirection.ltr : TextDirection.rtl,
      child: Container(
        height: 198.04.h,
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24.r),
        ),
        child: Row(
          // textDirection: index % 2 == 0 ? TextDirection.ltr : TextDirection.rtl,
          // mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(24.r),
                bottomLeft: Radius.circular(24.r),
              ),
              child: Image.asset(
                imageUrl,
                fit: BoxFit.fill,
                //fit: BoxFit.cover,
                width: 170.w,
                // matchTextDirection: true,
              ),
            ),
            Spacer(),
            Column(
              //mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Spacer(),
                Text(
                  categoryName,
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 34.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Spacer(),
                Container(
                  height: 54.h,
                  width: 169.w,
                  decoration: BoxDecoration(
                    color: Color(0x80000000),
                    borderRadius: BorderRadius.circular(84.r),
                  ),
                  child: Padding(
                    padding: REdgeInsetsDirectional.only(start: 16.0),
                    child: Row(
                      // textDirection:index % 2 == 0? TextDirection.ltr: TextDirection.rtl,
                      children: [
                        Text(
                          "View All",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 24.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Padding(
                          padding: REdgeInsetsDirectional.only(start: 9),
                          //padding: const EdgeInsets.only(left: 9).r,
                          child: Container(
                            height: 54.h,
                            width: 54.w,
                            decoration: BoxDecoration(
                              color: Colors.black,
                              borderRadius: BorderRadius.circular(10000.r),
                            ),
                            child: Icon(
                              Icons.arrow_forward_ios,
                              color: const Color.fromARGB(255, 250, 250, 250),
                              size: 24.sp,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Spacer(),
              ],
            ),
            Spacer(),
          ],
        ),
      ),
    );
  }
}
