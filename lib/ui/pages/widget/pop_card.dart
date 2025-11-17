import 'package:flutter/material.dart';
import 'package:jerdesh_moscow/model/popular_model.dart';

class PopCard extends StatelessWidget {
  const PopCard({super.key, required this.pop});
  final PopularModel pop;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 85,
      height: 65,
      margin: EdgeInsets.fromLTRB(10, 10, 10, 10),
      decoration: BoxDecoration(
        color: Color.fromRGBO(208, 239, 255, 1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('${pop.name}', style: TextStyle(fontSize: 10)),
            Text('${pop.numOfAds}'),
            Expanded(
              child: Align(
                alignment: Alignment.bottomRight,
                child: Image.asset('assets/rol.png', width: 50, height: 40),
              ),
            ),
          ],
        ),
      ),
    );
  }
}