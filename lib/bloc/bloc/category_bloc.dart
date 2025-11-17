import 'package:bloc/bloc.dart';
import 'package:jerdesh_moscow/model/announcements_model.dart';
import 'package:jerdesh_moscow/model/categories_model.dart';
import 'package:jerdesh_moscow/model/popular_model.dart';
import 'package:jerdesh_moscow/model/profile_model.dart';
import 'package:jerdesh_moscow/repository/categoryies_repozitory.dart';
import 'package:meta/meta.dart';

part 'category_event.dart';
part 'category_state.dart';

class CategoryBloc extends Bloc<CategoryEvent, CategoryState> {
  CategoryBloc() : super(CategoryState()) {
    on<CategoryGet>(_getCategory);
    on<PopularGet>(_getPapular);
    on<AnnouncementsGet>(_getAnnouncements);
    on<GetProfile>(_getProfile);
  }
  CategoryRepository categoryRepository = CategoryRepository();

  _getCategory(CategoryGet event, emit) async {
   var cate = await categoryRepository.getCategory();
  //  state.categoriesModel =  cate;
   emit(state.copyWith(categoriesModel: cate));
  }

_getPapular(PopularGet event, emit) async {
var pop = await categoryRepository.getPapular();
state.populariesModel = pop;
emit(state.copyWith(populariesModel: pop));
}

_getAnnouncements(AnnouncementsGet event, emit) async {
  var data = await categoryRepository.getAnnouncements();
  emit(state.copyWith(announcementsmodel: data));
}

_getProfile(GetProfile event, emit) async {
  var profile = await categoryRepository.getProfile();
  emit(state.copyWith(profileModel: profile));
}

}
