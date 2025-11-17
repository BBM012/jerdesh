part of 'category_bloc.dart';

class CategoryState {
  List<CategoryModel>? categoriesModel;
  List<PopularModel>? populariesModel;
  AnnouncementsModel? announcementsmodel;
  ProfileModel? profileModel;
  CategoryState({
    this.categoriesModel,
    this.populariesModel,
    this.announcementsmodel,
    this.profileModel,
  });

  CategoryState copyWith({
    List<CategoryModel>? categoriesModel,
    List<PopularModel>? populariesModel,
    AnnouncementsModel? announcementsmodel,
    ProfileModel? profileModel,
  }) {
    return CategoryState(
      categoriesModel: categoriesModel ?? this.categoriesModel,
      populariesModel: populariesModel ?? this.populariesModel,
      announcementsmodel: announcementsmodel ?? this.announcementsmodel,
      profileModel: profileModel ?? this.profileModel,
    );
  }
}