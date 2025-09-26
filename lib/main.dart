import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Module 10 Assignment',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: MyHomePage(),
    );
  }
}

class MyHomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'মডিউল ১০ এর অ্যাসাইনমেন্ট',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
      ),
      body: GridView.count(
        crossAxisCount: 2,
        padding: EdgeInsets.all(16.0),
        crossAxisSpacing: 16.0,
        mainAxisSpacing: 16.0,
        children: [
          _buildCourseCard(
            bannerText: 'Full Stack Web Development',
            subtitle: 'JavaScript (MERN)',
            rating: '৫.০',
            raters: '৬০ জন রেট করেছে',
            duration: '৬ মিনিট',
            bannerColor: Colors.green.shade300,
            bannerIcon: Icons.javascript,
          ),
          _buildCourseCard(
            bannerText: 'Full Stack Web Development',
            subtitle: 'Python, Django & React',
            rating: '৫.০',
            raters: '১০০ জন রেট করেছে',
            duration: '১০ মিনিট',
            bannerColor: Colors.blue.shade300,
            bannerIcon: Icons.code,
          ),
          _buildCourseCard(
            bannerText: 'Full Stack Web Development',
            subtitle: 'ASP.Net Core',
            rating: '৪.০',
            raters: '৯০ জন রেট করেছে',
            duration: '১০ মিনিট',
            bannerColor: Colors.teal.shade300,
            bannerIcon: Icons.web,
          ),
          _buildCourseCard(
            bannerText: 'SQA',
            subtitle: 'Manual & Automated Testing',
            rating: '৫.০',
            raters: '৮০ জন রেট করেছে',
            duration: '৮ মিনিট',
            bannerColor: Colors.amber.shade300,
            bannerIcon: Icons.bug_report,
          ),
        ],
      ),
    );
  }

  Widget _buildCourseCard({
    required String bannerText,
    required String subtitle,
    required String rating,
    required String raters,
    required String duration,
    required Color bannerColor,
    required IconData bannerIcon,
  }) {
    return Card(
      elevation: 4.0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.0),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            height: 100.0,
            decoration: BoxDecoration(
              color: bannerColor,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(12.0),
                topRight: Radius.circular(12.0),
              ),
            ),
            child: Stack(
              children: [
                Center(
                  child: Icon(
                    bannerIcon,
                    size: 50.0,
                    color: Colors.white,
                  ),
                ),
                Positioned(
                  bottom: 8.0,
                  left: 8.0,
                  child: Text(
                    bannerText,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16.0,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.all(8.0),
            child: Text(
              'Full Stack Web Development with\n$subtitle',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14.0,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(Icons.star, color: Colors.yellow, size: 16.0),
                    SizedBox(width: 4.0),
                    Text(rating),
                  ],
                ),
                Text(raters),
                Text(duration),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.all(8.0),
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.grey.shade200,
                foregroundColor: Colors.black,
              ),
              child: Text('বিস্তারিত দেখুন →'),
            ),
          ),
        ],
      ),
    );
  }
}