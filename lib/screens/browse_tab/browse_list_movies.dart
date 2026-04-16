import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../tempelates/app_colors.dart';
import '../watchlist_tab/Api/GetMovieWatchListResponse.dart';

class BrowseListMovies extends StatelessWidget {
  final WatchListMovies movie;
  final bool isGridView;

  const BrowseListMovies({
    Key? key,
    required this.movie,
    this.isGridView = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Define the base URL for the images
    final String baseUrl = "https://image.tmdb.org/t/p/w500";  // Adjust as necessary

    // Ensure that we prepend the base URL to the posterPath
    final String posterUrl = movie.posterPath != null
        ? baseUrl + movie.posterPath!
        : '';

    return isGridView
        ? Container(
      decoration: BoxDecoration(
        color: AppColors.sectionsColor,  // Add card background color
        borderRadius: BorderRadius.circular(10.0.w),  // Rounded corners
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),  // Subtle shadow
            blurRadius: 6.0,
            offset: Offset(0, 3),
          ),
        ],
      ),
      padding: EdgeInsets.all(10.w),  // Add padding around the card
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Movie poster at the top
          ClipRRect(
            borderRadius: BorderRadius.circular(10.0.w),
            child: Image.network(
              posterUrl,
              width: 120.w,
              height: 180.h,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Icon(
                Icons.error,
                color: Colors.red,
                size: 50,
              ),
            ),
          ),
          SizedBox(height: 7.5.h),
          // Wrap the column text in Flexible to avoid overflow
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Title and details below the poster
                Text(
                  movie.title ?? '',
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                  maxLines: 1,
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 3.h),
                Text(
                  movie.releaseDate?.substring(0, 4) ?? '',  // Display year only
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: Colors.grey,
                  ),
                  textAlign: TextAlign.center,
                ),
                //SizedBox(height: 0.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.star, color: AppColors.yellowColor, size: 16.sp),
                    SizedBox(width: 1.w),
                    Text(
                      'Rating: ${movie.voteAverage?.toStringAsFixed(1) ?? '0.0'}',
                      style: TextStyle(
                        fontSize: 14.sp,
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
    )
        : Container(
      decoration: BoxDecoration(
        color: AppColors.sectionsColor,  // Add card background color
        borderRadius: BorderRadius.circular(10.0.w),  // Rounded corners
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),  // Subtle shadow
            blurRadius: 6.0,
            offset: Offset(0, 3),
          ),
        ],
      ),
      padding: EdgeInsets.all(10.w),  // Add padding around the card
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Movie poster on the left
          ClipRRect(
            borderRadius: BorderRadius.circular(10.0.w),
            child: Image.network(
              posterUrl,
              width: 100.w,
              height: 150.h,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Icon(
                Icons.error,
                color: Colors.red,
                size: 50,
              ),
            ),
          ),
          SizedBox(width: 10.w),
          // Title and details on the right
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  movie.title ?? '',
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 5.h),
                Text(
                  movie.releaseDate?.substring(0, 4) ?? '',
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: Colors.grey,
                  ),
                ),
                SizedBox(height: 5.h),
                Row(
                  children: [
                    Icon(Icons.star, color: AppColors.yellowColor, size: 16.sp),
                    SizedBox(width: 4.w),
                    Text(
                      'Rating: ${movie.voteAverage?.toStringAsFixed(1) ?? '0.0'}',
                      style: TextStyle(
                        fontSize: 14.sp,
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
