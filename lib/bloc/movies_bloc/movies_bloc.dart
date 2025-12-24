
import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:bloc_clean_coding/bloc/movies_bloc/movies_event.dart';
import 'package:bloc_clean_coding/bloc/movies_bloc/movies_state.dart';
import 'package:bloc_clean_coding/data/response/api_response.dart';
import 'package:bloc_clean_coding/repository/movies/movies_repository.dart';

class MoviesBloc extends Bloc<MoviesEvent, MoviesState>{
  MoviesRepository moviesRepository;
  MoviesBloc({required this.moviesRepository}) : super(MoviesState(moviesList: ApiResponse.loading())){
    on<MoviesFetched>(fetchMoviesListApi);
  }



  FutureOr<void> fetchMoviesListApi(MoviesFetched event, Emitter<MoviesState> emit) async {
    await moviesRepository.fetchMoviesList().then((value){
      emit(state.copyWith(moviesList: ApiResponse.completed(value))) ;
    }).onError((error, stackTrace){
      emit(state.copyWith(moviesList: ApiResponse.error(error.toString()))) ;
    });
  }

}