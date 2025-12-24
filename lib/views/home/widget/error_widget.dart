import 'package:bloc_clean_coding/bloc/movies_bloc/movies_bloc.dart';
import 'package:bloc_clean_coding/bloc/movies_bloc/movies_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../bloc/movies_bloc/movies_event.dart';
import '../../../config/components/internet_exception_widget.dart';

class MovieErrorWidget extends StatelessWidget {
  const MovieErrorWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MoviesBloc, MoviesState>(
      buildWhen: (previous, current) => current.moviesList != previous.moviesList,
      builder: (context, state) {
        if(state.moviesList.message == "No Internet Connection"){
          return InternetExceptionWidget(onPress: (){
            context.read<MoviesBloc>().add(MoviesFetched());
          });
        }else{
          return InkWell(
            onTap: (){
              context.read<MoviesBloc>().add(MoviesFetched());
            },
              child: Text(state.moviesList.message.toString()));
        }
    },);
  }
}

