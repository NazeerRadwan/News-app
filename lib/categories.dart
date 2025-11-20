import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_app/models/New.dart';
import 'package:news_app/widgets/CategoryItem.dart';

class categories extends StatelessWidget {
  categories({super.key});
  final List<New> newsList = [
    New(imageUrl: 'assets/images/general.png', title: 'General'),
    New(imageUrl: 'assets/images/business.png', title: 'Business'),
    New(imageUrl: 'assets/images/sport.png', title: 'Sports'),
    New(imageUrl: 'assets/images/technology.png', title: 'Technology'),
    //New(imageUrl: 'assets/images/business_dark.png', title: 'Business'),
    //New(imageUrl: 'assets/images/sport.png', title: 'Sports'),
    //New(imageUrl: 'assets/images/technology.png', title: 'Technology'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        child: Container(
          color: Colors.black,
          child: ListView(
            padding: EdgeInsets.zero,
            children: <Widget>[
              DrawerHeader(
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 255, 255, 255),
                ),
                child: Center(
                  child: Text(
                    'News App',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 24.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              ListTile(
                leading: Icon(Icons.home, color: Colors.white),
                title: Text(
                  'Go To Home',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                onTap: () {
                  // Handle Home tap
                },
              ),
              Divider(height: 0.h, indent: 18, endIndent: 18),
              /*
              ListTile(
                leading: Icon(Icons.settings),
                title: Text('Settings'),
                onTap: () {
                  // Handle Settings tap
                },
              ),
              */
            ],
          ),
        ),
      ),
      backgroundColor: Colors.black,
      appBar: AppBar(
        leading: Builder(
          builder:
              (context) => IconButton(
                icon: Icon(Icons.menu, color: Colors.white),
                onPressed: () {
                  Scaffold.of(context).openDrawer();
                },
              ),
        ),
        backgroundColor: Colors.black,
        title: Row(
          // mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Spacer(),
            const Text('Home', style: TextStyle(color: Colors.white)),
            Spacer(),
            Icon(Icons.search, color: Colors.white),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          children: [
            Text(
              textAlign: TextAlign.start,
              '''Good Morning
Here is Some News For You''',
              style: TextStyle(
                color: Colors.white,
                fontSize: 24.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(height: 15.h),
            Expanded(
              child: ListView.separated(
                itemCount: newsList.length,
                separatorBuilder: (context, index) => SizedBox(height: 15.h),
                itemBuilder: (context, index) {
                  return CategoryItem(
                    index: index,
                    imageUrl: newsList[index].imageUrl,
                    categoryName: newsList[index].title,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
