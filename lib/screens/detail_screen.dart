import 'package:flutter/material.dart';
import 'package:travel_app/models/travel.dart';

class DetailScreen extends StatelessWidget {
  final Travel travel;
  const DetailScreen({super.key, required this.travel});

  @override
  Widget build(BuildContext context) {
    return Hero(
      tag: travel.title,
      child: Scaffold(
        appBar: AppBar(title: Text("INFORMATION")),
        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: double.infinity,
                child: Image.asset(travel.imageUrl, fit: BoxFit.contain),
              ),
              Text(
                travel.title,
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
              ),
              Text(travel.description, style: TextStyle(fontSize: 16)),
            ],
          ),
        ),
      ),
    );
  }
}
