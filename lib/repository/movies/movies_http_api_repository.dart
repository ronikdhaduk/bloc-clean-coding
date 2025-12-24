
import 'package:bloc_clean_coding/config/app_url.dart';
import 'package:bloc_clean_coding/data/network/network_services_api.dart';
import 'package:bloc_clean_coding/models/movies/movies.dart';
import 'package:bloc_clean_coding/repository/movies/movies_repository.dart';

class MoviesHttpApiRepository implements MoviesRepository{
  final _api = NetworkServicesApi();

  @override
  Future<MoviesModel> fetchMoviesList() async {
    final response =  await _api.getApi(AppUrl.moviesListApi);
    return MoviesModel.fromJson(response) ;
  }


}