import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../home_screen/cubit/home_screen_cubit.dart';
import '../../home_screen/home_screen.dart';
import '../../tempelates/app_colors.dart';
import '../watchlist_tab/Api/GetMovieWatchListResponse.dart';
import 'browse_cubit.dart';
import 'browse_list_movies.dart'; // Updated widget

class MoviesByGenreScreen extends StatefulWidget {
  final int genreId;
  final String genreName;

  const MoviesByGenreScreen({
    Key? key,
    required this.genreId,
    required this.genreName,
  }) : super(key: key);

  @override
  _MoviesByGenreScreenState createState() => _MoviesByGenreScreenState();
}

class _MoviesByGenreScreenState extends State<MoviesByGenreScreen> {
  bool isGrid = true; // Toggle between grid and row view

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: InkWell(
          splashColor: Colors.transparent,
          highlightColor: Colors.transparent,
          onTap: () {
            Navigator.pop(context);
          },
          child: const Icon(
            Icons.arrow_back_ios_new_outlined,
            color: AppColors.yellowColor,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.all(5.0),
            child: InkWell(
              splashColor: Colors.transparent,
              highlightColor: Colors.transparent,
              onTap: () {
                HomeScreenCubit.get(context).selectedIndex = 0;
                Navigator.pushNamed(context, HomeScreen.routeName);
              },
              child: const Icon(
                Icons.home,
                color: AppColors.yellowColor,
                size: 30,
              ),
            ),
          ),
          // Toggle Button between Grid and Row views
          IconButton(
            icon: Icon(
              isGrid ? Icons.view_list : Icons.grid_view,
              color: AppColors.yellowColor,
            ),
            onPressed: () {
              setState(() {
                isGrid = !isGrid; // Toggle the view
              });
            },
          ),
        ],
        backgroundColor: AppColors.appBarColor,
        title: Text(
          widget.genreName,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        toolbarHeight: 58.h,
      ),
      backgroundColor: AppColors.backGroundColor,
      body: BlocProvider(
        create: (context) => BrowseCubit()..loadMoviesByGenre(widget.genreId),
        child: BlocBuilder<BrowseCubit, BrowseState>(
          builder: (context, state) {
            if (state is BrowseLoading) {
              return Center(
                child: CircularProgressIndicator(
                  color: AppColors.yellowColor,
                ),
              );
            } else if (state is BrowseMoviesLoaded) {
              var moviesList = state.movies;

              if (isGrid) {
                // Grid view with 2 columns and different layout
                return GridView.builder(
                  itemCount: moviesList.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2, // Two items per row
                    crossAxisSpacing: 10.w,
                    mainAxisSpacing: 10.h,
                    childAspectRatio: 0.67.h, // Adjust height-to-width ratio
                  ),
                  itemBuilder: (context, index) {
                    WatchListMovies browseMovie = WatchListMovies(
                      title: moviesList[index]['title'],
                      posterPath: moviesList[index]['poster_path'],
                      releaseDate: moviesList[index]['release_date'],
                      backdropPath: moviesList[index]['backdrop_path'],
                      voteAverage: moviesList[index]['vote_average'],
                      id: moviesList[index]['id'],
                      overview: moviesList[index]['overview'],
                      genreIds: (moviesList[index]['genre_ids'] as List<dynamic>)
                          .map((id) => id as int)
                          .toList(),
                    );

                    return Padding(
                      padding: EdgeInsets.all(8.h),
                      child: InkWell(
                        splashColor: Colors.transparent,
                        highlightColor: Colors.transparent,
                        onTap: () {
                          print("a");
                          Navigator.pushNamed(
                            context,
                            'similarMovies_screen',
                            arguments: browseMovie,
                          );
                        },
                        // Pass isGridView = true for grid layout
                        child: BrowseListMovies(movie: browseMovie, isGridView: true),
                      ),
                    );
                  },
                );
              } else {
                // List view with single items in a row
                return ListView.builder(
                  itemCount: moviesList.length,
                  itemBuilder: (context, index) {
                    WatchListMovies browseMovie = WatchListMovies(
                      title: moviesList[index]['title'],
                      posterPath: moviesList[index]['poster_path'],
                      releaseDate: moviesList[index]['release_date'],
                      backdropPath: moviesList[index]['backdrop_path'],
                      voteAverage: moviesList[index]['vote_average'],
                      id: moviesList[index]['id'],
                      overview: moviesList[index]['overview'],
                      genreIds: (moviesList[index]['genre_ids'] as List<dynamic>)
                          .map((id) => id as int)
                          .toList(),
                    );

                    return Padding(
                      padding: EdgeInsets.all(8.h),
                      child: InkWell(
                        splashColor: Colors.transparent,
                        highlightColor: Colors.transparent,
                        onTap: () {
                          Navigator.pushNamed(
                            context,
                            'similarMovies_screen',
                            arguments: browseMovie,

                          );
                        },
                        // Pass isGridView = false for list layout
                        child: BrowseListMovies(movie: browseMovie, isGridView: false),
                      ),
                    );
                  },
                );
              }
            } else if (state is BrowseError) {
              return Center(child: Text(state.message));
            } else {
              return const Center(child: Text("No data available"));
            }
          },
        ),
      ),
    );
  }
}
