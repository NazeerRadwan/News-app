import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_app/core/AppConstants.dart';
import 'ArticleItem.dart';

class Articleslist extends StatelessWidget {
  const Articleslist({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: 10,
      separatorBuilder: (context, index) => SizedBox(height: 16.h),
      itemBuilder: (context, index) => const Articleitem(),
    );
  }
}
