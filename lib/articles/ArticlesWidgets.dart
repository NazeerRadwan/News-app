import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_app/articles/ArticlesList.dart';
import 'package:news_app/core/AppConstants.dart';

class Articleswidgets extends StatelessWidget {
  const Articleswidgets({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: REdgeInsets.all(16.0),
      child: DefaultTabController(
        length: dummySources.length,
        child: Column(
          children: [
            TabBar(
              isScrollable: true,
              dividerHeight: 0,
              indicatorColor: Colors.white,
              indicatorSize: TabBarIndicatorSize.tab,
              tabAlignment: TabAlignment.center,
              unselectedLabelStyle: TextStyle(
                fontWeight: FontWeight.w500,
                fontSize: 14.sp,
                color: Colors.grey,
              ),
              labelStyle: TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 16.sp,
                color: Colors.black,
              ),
              tabs: dummySources.map((source) => (Tab(text: source))).toList(),
            ),
            SizedBox(height: 16.h),
            Expanded(
              child: TabBarView(
                children: dummySources.map((source) => Articleslist()).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
