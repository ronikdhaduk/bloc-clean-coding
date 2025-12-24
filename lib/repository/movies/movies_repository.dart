
import 'package:bloc_clean_coding/models/movies/movies.dart';

abstract class MoviesRepository {
  Future<MoviesModel> fetchMoviesList() ;
}
