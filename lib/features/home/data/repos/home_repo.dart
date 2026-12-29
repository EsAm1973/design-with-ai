import '../models/home_data_model.dart';

abstract class HomeRepo {
  Future<HomeDataModel> fetchHomeData();
}
