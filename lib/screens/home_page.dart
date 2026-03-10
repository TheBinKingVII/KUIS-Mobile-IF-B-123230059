import 'package:flutter/material.dart';
import 'package:kuis_prak_mobile/models/newsmodel.dart';
import 'package:kuis_prak_mobile/screens/detail_page.dart';
import 'package:kuis_prak_mobile/screens/login_page.dart';
import 'package:kuis_prak_mobile/screens/profile_page.dart';

class HomePage extends StatelessWidget {
  String _profile;
  HomePage({super.key, required String profile}) : _profile = profile;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        foregroundColor: Colors.white,
        backgroundColor: Colors.blue,
        title: Text("Data"),
        actions: [
          InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ProfilePage(profile: _profile),
                ),
              );
            },
            child: Icon(Icons.person),
          ),
          const SizedBox(width: 8),
          InkWell(
            onTap: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => LoginPage()),
                (Route<dynamic> route) => false,
              );
            },
            child: Icon(Icons.output),
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsetsGeometry.only(right: 20, left: 20, top: 20),
        child: ListView.builder(
          itemCount: dummyNews.length,
          itemBuilder: (context, index) {
            return InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => DetailPage(news: dummyNews[index]),
                  ),
                );
              },
              child: Card(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Image.network(dummyNews[index].image),
                    Text(dummyNews[index].title, textAlign: TextAlign.left),
                    Row(
                      children: [
                        Icon(Icons.favorite),
                        Text(dummyNews[index].likes.toString()),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
