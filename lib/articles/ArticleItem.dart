import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:timeago/timeago.dart' as timeago;

class Articleitem extends StatelessWidget {
  const Articleitem({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 320.h,
      width: 361.w,
      //fit:BoxFit.cover,
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(16.0.sp),
        border: Border.all(color: Colors.white),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0).r,
        child: Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8.0.sp),
              child: Image.asset(
                'assets/images/Article1.png',
                height: 220.h,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            SizedBox(height: 10.h),
            Text(
              "40-year-old man falls 200 feet to his death while canyoneering at national park",
              style: TextStyle(
                color: Colors.white,
                fontSize: 16.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 11.h),
            Row(
              children: [
                Text(
                  "By : Jon Haworth",
                  style: TextStyle(
                    color: Color(0xFFA0A0A0),
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Spacer(),
                Text(
                  timeago.format(
                    DateTime.now().subtract(Duration(minutes: 15)),
                  ),
                  style: TextStyle(
                    color: Color(0xFFA0A0A0),
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
