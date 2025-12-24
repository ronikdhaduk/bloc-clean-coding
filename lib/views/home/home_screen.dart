import 'package:bloc_clean_coding/bloc/movies_bloc/movies_bloc.dart';
import 'package:bloc_clean_coding/bloc/movies_bloc/movies_event.dart';
import 'package:bloc_clean_coding/bloc/movies_bloc/movies_state.dart';
import 'package:bloc_clean_coding/main.dart';
import 'package:bloc_clean_coding/utils/enums.dart';
import 'package:bloc_clean_coding/views/home/widget/error_widget.dart';
import 'package:bloc_clean_coding/views/home/widget/logout_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
      MoviesBloc(moviesRepository: getIt())..add(MoviesFetched()),
      child: Scaffold(
          appBar: AppBar(
            title: const Text("Home"),
            actions: const [LogoutWidget()],
          ),
          body: BlocBuilder<MoviesBloc, MoviesState>(
            builder: (context, state) {
              switch(state.moviesList.status){
                case Status.loading:
                  return const Center(child: CircularProgressIndicator(),);
                case Status.completed:
                  final movieList = state.moviesList.data!;
                  return state.moviesList.data == null
                      ? const Text("No Data Found")
                      : ListView.builder(
                    itemCount: movieList.tvShow.length,
                    itemBuilder: (context, index) {
                      final tvShow = movieList.tvShow[index];
                      return Card(
                        child: ListTile(
                          leading: Image.network(
                            tvShow.imageThumbnailPath.toString(),
                            fit: BoxFit.cover,
                          ),
                          title: Text(tvShow.name.toString()),
                          subtitle: Text(tvShow.network.toString()),
                          trailing: Text(tvShow.status.toString()),
                        ),
                      );
                    },
                  );
                case Status.error:
                  return const MovieErrorWidget();
                default:
                  return const SizedBox();
              }

            },
          )),
    );
  }
}
