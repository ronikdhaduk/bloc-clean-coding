
import 'package:bloc_clean_coding/data/response/api_response.dart';
import 'package:bloc_clean_coding/models/movies/movies.dart';
import 'package:equatable/equatable.dart';

class MoviesState extends Equatable{
  const MoviesState({required this.moviesList});

  final ApiResponse<MoviesModel> moviesList;

  MoviesState copyWith({ApiResponse<MoviesModel>? moviesList}){
    return MoviesState(moviesList: moviesList ?? this.moviesList);
  }

  @override
  List<Object?> get props => [moviesList];

}
