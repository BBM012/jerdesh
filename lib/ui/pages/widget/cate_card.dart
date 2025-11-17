import 'package:flutter/material.dart';
import 'package:jerdesh_moscow/model/categories_model.dart';

class CateCard extends StatelessWidget {
  const CateCard({super.key, required this.cate});
  final CategoryModel cate;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        width: 102,
        height: 80,
        margin: EdgeInsets.fromLTRB(10, 10, 10, 10),
        decoration: BoxDecoration(
          color: Color.fromRGBO(208, 239, 255, 1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Text(
                '${cate.name}',
                style: TextStyle(fontSize: 10, fontWeight: FontWeight.w500),
              ),
              Text('${cate.numOfAds}'),
              Expanded(
                child: Image.network(
                  cate.image ?? '',
                  errorBuilder: (context, error, stackTrace) {
                    return Icon(Icons.image);
                  },
                  width: 60,
                  height: 60,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}