import 'package:flutter/material.dart';
import 'package:travel_app/models/travel.dart';
import 'package:travel_app/screens/detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Travel> data = Travel.travelDataset;
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(title: Text("WISHLIST")),
        body: ListView.builder(
          itemBuilder: (contex, index) {
            final item = data[index];
            return TravelItem(travel: item);
          },
          itemCount: data.length,
        ),
      ),
    );
  }
}

class TravelItem extends StatelessWidget {
  // final String imageUrl;
  // final String title;
  // final String description;

  // better way
  final Travel travel;

  const TravelItem({super.key, required this.travel});

  @override
  Widget build(BuildContext context) {
    return Hero(
      tag: travel.title,
      child: Container(
        color: Colors.white,
        padding: EdgeInsets.all(10),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              clipBehavior: Clip.hardEdge,
              decoration: BoxDecoration(borderRadius: BorderRadius.circular(8)),
              width: 255,
              height: 100,
              child: Image.asset(travel.imageUrl),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(travel.title),
                  Text(
                    travel.description,
                    softWrap: true,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 2,
                  ),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) => DetailScreen(travel: travel),
                        ),
                      );
                    },
                    child: Text("Know More"),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
