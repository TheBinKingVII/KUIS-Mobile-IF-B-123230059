import 'package:flutter/material.dart';
import 'package:kuis_prak_mobile/models/newsmodel.dart';

class DetailPage extends StatefulWidget {
  NewsModel _news;
  DetailPage({super.key, required NewsModel news}) : _news = news;

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Detail Page")),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.network(widget._news.image),
          const SizedBox(height: 8),
          Text(
            widget._news.title,
            style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(widget._news.description),
          const SizedBox(height: 8),
          Row(
            children: [
              InkWell(
                onTap: () {
                  setState(() {
                    widget._news.isMarked = !widget._news.isMarked;
                    if (widget._news.isMarked) {
                      widget._news.likes++;
                    } else {
                      widget._news.likes--;
                    }
                  });
                },
                child: widget._news.isMarked
                    ? Icon(Icons.favorite, color: Colors.pink)
                    : Icon(Icons.favorite_border_outlined),
              ),
              Text(widget._news.likes.toString()),
            ],
          ),
        ],
      ),
    );
  }
}
