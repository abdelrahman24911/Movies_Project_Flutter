import 'package:flutter/material.dart';
import '../../tempelates/app_colors.dart';
import '../browse_tab/browse_list_movies.dart';
import '../watchlist_tab/Api/GetMovieWatchListResponse.dart';
import 'Api/GetSearchResponse.dart';

class SearchedMoviesList extends StatelessWidget {
  final List<Results> searchResults;

  const SearchedMoviesList({Key? key, required this.searchResults}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: searchResults.length,
      itemBuilder: (context, index) {
        final movie = searchResults[index];

        WatchListMovies browseMovie = WatchListMovies(
          title: movie.title,
          posterPath: movie.posterPath,
          releaseDate: (movie.releaseDate != null && movie.releaseDate!.length >= 4)
              ? movie.releaseDate
              : 'Unknown Date',
          backdropPath: movie.backdropPath,
          voteAverage: movie.voteAverage,
          id: movie.id,
          overview: movie.overview,
          genreIds: movie.genreIds ?? [],
        );

        return Padding(
          padding: EdgeInsets.all(8.0),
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
            child: BrowseListMovies(movie: browseMovie, isGridView: false),
          ),
        );
      },
    );
  }
}

class MovieCard extends StatelessWidget {
  final Results movie;

  const MovieCard({Key? key, required this.movie}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    String releaseYear = (movie.releaseDate != null && movie.releaseDate!.length >= 4)
        ? movie.releaseDate!.substring(0, 4)
        : 'Unknown Year';

    return Card(
      color: AppColors.sectionsColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10.0),
            child: Image.network(
              'https://image.tmdb.org/t/p/w500${movie.posterPath ?? ''}',
              width: 100,
              height: 150,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Icon(
                Icons.error,
                color: Colors.red,
                size: 50,
              ),
            ),
          ),
          SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  movie.title ?? 'No Title',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 5),
                Text(
                  releaseYear,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey,
                  ),
                ),
                SizedBox(height: 5),
                Row(
                  children: [
                    Icon(Icons.star, color: AppColors.yellowColor, size: 16),
                    SizedBox(width: 4),
                    Text(
                      '${movie.voteAverage?.toStringAsFixed(1) ?? '0.0'}',
                      style: TextStyle(
                        fontSize: 14,
                        color: AppColors.yellowColor,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
