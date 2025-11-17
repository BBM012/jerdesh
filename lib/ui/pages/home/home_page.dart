import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:jerdesh_moscow/bloc/bloc/category_bloc.dart';
import 'package:jerdesh_moscow/ui/pages/widget/cate_card.dart';
import 'package:jerdesh_moscow/ui/pages/widget/pop_card.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController namecontroller = TextEditingController();

    context.read<CategoryBloc>().add(CategoryGet());
    context.read<CategoryBloc>().add(PopularGet());
    context.read<CategoryBloc>().add(AnnouncementsGet());
    return Scaffold(
      body: SafeArea(
        child: ListView(
          children: [
            Padding(
              padding: EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: namecontroller,
                          decoration: InputDecoration(
                            hintText: 'По всей Москве',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide(color: Colors.blue),
                            ),
                            suffixIcon: Container(
                              margin: EdgeInsets.all(6),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: Colors.blue,
                                  width: 2,
                                ),
                              ),
                              child: Icon(Icons.train, color: Colors.blue),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 10),
                      Container(
                        padding: EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.blue, width: 2),
                        ),
                        child: Icon(Icons.tune, color: Colors.blue),
                      ),
                    ],
                  ),
                  SizedBox(height: 20),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Категории',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'Показать все',
                        style: TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  SizedBox(
                    height: 130,
                    child: BlocBuilder<CategoryBloc, CategoryState>(
                      builder: (context, state) {
                        // state.categoriesModel.length.
                        if (state.categoriesModel == null) {
                          return CircularProgressIndicator();
                        } else {
                          return GridView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: state.categoriesModel?.length ?? 0,
                            gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 1,
                                ),
                            itemBuilder: (context, index) {
                              var cate = state.categoriesModel![index];
                              return CateCard(cate: cate);
                            },
                          );
                        }
                      },
                    ),
                  ),

                  SizedBox(height: 20),
                  Text(
                    'Популярные',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(
                    height: 100,
                    child: BlocBuilder<CategoryBloc, CategoryState>(
                      builder: (context, state) {
                        if (state.populariesModel == null) {
                          return CircularProgressIndicator();
                        } else {
                          return GridView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: state.populariesModel?.length ?? 0,
                            gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 1,
                                ),
                            itemBuilder: (context, index) {
                              var pop = state.populariesModel![index];
                              return PopCard(pop: pop);
                            },
                          );
                        }
                      },
                    ),
                  ),
                ],
              ),
            ),
            Column(
              children: [
                Text(
                  'Последние обьявления',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                ),
              ],
            ),
            SizedBox(
              height: 300,
              child: BlocBuilder<CategoryBloc, CategoryState>(
                builder: (context, state) {
                  if (state.announcementsmodel == null) {
                    return CircularProgressIndicator();
                  } else {
                    return GridView.builder(
                      scrollDirection: Axis.vertical,
                      itemCount: state.announcementsmodel?.results?.length ?? 0,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 1,
                      ),
                      itemBuilder: (context, index) {
                        var data = state.announcementsmodel!.results![index];
                        // return DataCard(data: data);
                        return Expanded(
                          child: Container(
                            width: 90,
                            height: 90,
                            margin: EdgeInsets.fromLTRB(12, 12, 12, 12),
                            decoration: BoxDecoration(
                              color: Color.fromRGBO(255, 255, 255, 1),
                              border: Border.all(
                                width: 1,
                                color: Color.fromRGBO(255, 13, 13, 1),
                              ),
                              borderRadius: BorderRadius.circular(22),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(12),
                              child: Row(
                                children: [
                                  Image.network(
                                    width: 105,
                                    height: 120,
                                    '${data.image}',
                                    errorBuilder: (context, error, stackTrace) {
                                      return Icon(Icons.image);
                                    },
                                  ),
                                  Expanded(
                                    child: Column(
                                      children: [
                                        Text(
                                          '${data.title}',
                                          style: TextStyle(
                                            color: Color.fromRGBO(25, 95, 224, 1),
                                            fontSize: 16,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        Text('${data.description}'),
                                        Text('${data.price}'),
                                        Text('${data.phoneNumber}'),
                          
                                        // Text('${data.addedDate}'),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    );
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}