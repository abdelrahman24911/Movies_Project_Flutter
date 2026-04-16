import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:movies/screens/home_tab/cubit/get_movies_cubit.dart';
import 'package:movies/screens/home_tab/cubit/get_movies_states.dart';
import 'package:movies/tempelates/app_colors.dart';
import 'package:readmore/readmore.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

import '../home_screen/cubit/home_screen_cubit.dart';
import '../home_screen/home_screen.dart';
import '../screens/home_tab/Api/get_popular_movies_response.dart';
import '../screens/home_tab/Api/get_similar_movies_response.dart';
import '../screens/home_tab/Api/get_top_rated_movies_response.dart';
import '../screens/home_tab/Api/get_upcoming_movies_response.dart';
import '../screens/watchlist_tab/Api/GetMovieWatchListResponse.dart';

class TrailerScreen extends StatefulWidget {
  static const String routeName = 'trailer_screen';

  @override
  State<TrailerScreen> createState() => _TrailerScreenState();
}

class _TrailerScreenState extends State<TrailerScreen> {
  YoutubePlayerController? _controller;
  int? movieId;
  String? movieTitle;
  String? videoId;
  double? voteAverage;
  String? releaseDate;
  int? runTime;
  String? overview;

  @override
  void initState() {
    super.initState();
    // Initialize YoutubePlayerController with an empty ID => Temporary
    _controller = YoutubePlayerController(
      initialVideoId: '',
      flags: YoutubePlayerFlags(
          autoPlay: false,
          mute: false,
          enableCaption: true,
          hideThumbnail: false),
    );
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Getting the arguments passed (movie data)
    var args = ModalRoute.of(context)?.settings.arguments;

    // Set movie ID and title based on the passed arguments
    if (args is SimilarMoviesData) {
      movieTitle = args.title;
      movieId = args.id as int?;
      voteAverage = args.voteAverage as double?;
      releaseDate = args.releaseDate;
      overview = args.overview;
    } else if (args is TopRatedMoviesData) {
      movieTitle = args.title;
      movieId = args.id as int?;
      voteAverage = args.voteAverage as double?;
      releaseDate = args.releaseDate;
      overview = args.overview;
    } else if (args is PopularMoviesData) {
      movieTitle = args.title;
      movieId = args.id as int?;
      voteAverage = args.voteAverage as double?;
      releaseDate = args.releaseDate;
      overview = args.overview;
    } else if (args is UpcomingMovieData) {
      movieTitle = args.title;
      movieId = args.id as int?;
      voteAverage = args.voteAverage as double?;
      releaseDate = args.releaseDate;
      overview = args.overview;
    } else if (args is WatchListMovies) {
      movieTitle = args.title;
      movieId = args.id as int?;
      voteAverage = args.voteAverage as double?;
      releaseDate = args.releaseDate;
      overview = args.overview;
    }

    return BlocProvider(
        create: (_) => GetMoviesCubit()
          ..getTrailer(movieId.toString())
          ..getTopLevelDetailsOfMovies(movieId.toString()),
        child: BlocBuilder<GetMoviesCubit, GetMoviesStates>(
            builder: (context, state) {
          if (state is TopLevelDetailsOfMoviesSuccessState) {
            runTime = state.response.runtime as int?;
          }
          // Handle state changes
          if (state is TrailerSuccessState &&
              state.response.results!.isNotEmpty) {
            videoId = state.response.results!.first.key!;
            // Check if videoId is valid and load it.
            if (_controller != null && videoId != null && videoId!.isNotEmpty) {
              _controller!.load(videoId!);
            }
          }
          return buildYoutubePlayerScreen(context);
        }));
  }

  // Widget for displaying the YouTube player
  Widget buildYoutubePlayerScreen(BuildContext context) {
    return YoutubePlayerBuilder(
      player: YoutubePlayer(
        controller: _controller!,
        showVideoProgressIndicator: true,
        progressIndicatorColor: AppColors.yellowColor,
        onReady: () {
          // Ensure the controller is ready before loading the video
          setState(() {
            _controller!.load(
                videoId!); // Make sure videoId is fetched before calling this
          });
        },
      ),
      builder: (context, player) {
        return Scaffold(
          backgroundColor: AppColors.backGroundColor,
          appBar: AppBar(
            leading: InkWell(
                splashColor: Colors.transparent,
                highlightColor: Colors.transparent,
                onTap: () {
                  Navigator.pop(context);
                },
                child: const Icon(Icons.arrow_back_ios_new_outlined,
                    color: AppColors.yellowColor)),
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
                    )),
              )
            ],
            backgroundColor: AppColors.appBarColor,
            //leading:Icon(Icons.arrow_back_ios_new_outlined),
            title: Text('${movieTitle} Trailer',
                style: const TextStyle(
                    fontSize: 23,
                    fontWeight: FontWeight.w500,
                    color: Colors.white)),
            centerTitle: true,
            toolbarHeight: 58.h,
          ),
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                decoration: BoxDecoration(
                    color: AppColors.sectionsColor,
                    borderRadius: BorderRadius.circular(10)),
                margin: EdgeInsets.all(10),
                width: 400.w,
                height: 300.h,
                child: ClipRRect(
                    borderRadius: BorderRadius.circular(10), child: player),
              ),
              SizedBox(height: 10.h),
              Container(
                width: 289.w,
                child: Text(
                  '$movieTitle',
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.w400,
                    color: Colors.white,
                    overflow: TextOverflow.visible,
                  ),
                  maxLines: 2,
                  textAlign: TextAlign.center,
                ),
              ),
              SizedBox(height: 22.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Container(
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: AppColors.backGroundColor),
                    width: 100.w,
                    height: 100.h,
                    child: Column(
                      children: [
                        SizedBox(height: 10.h),
                        Icon(Icons.access_time_rounded,
                            color: AppColors.yellowColor, size: 35),
                        SizedBox(height: 10.h),
                        Text('${runTime} min',
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.w500))
                      ],
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: AppColors.backGroundColor),
                    width: 100.w,
                    height: 100.h,
                    child: Column(
                      children: [
                        SizedBox(height: 10.h),
                        Icon(Icons.calendar_today_rounded,
                            color: AppColors.yellowColor, size: 35),
                        SizedBox(height: 10.h),
                        Text(
                            '${releaseDate!.length > 4 ? releaseDate?.substring(0, 4) ?? '' : releaseDate ?? ''}',
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.w500))
                      ],
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: AppColors.backGroundColor),
                    width: 100.w,
                    height: 100.h,
                    child: Column(
                      children: [
                        SizedBox(height: 10.h),
                        Icon(Icons.star_rate_rounded,
                            color: AppColors.yellowColor, size: 35),
                        SizedBox(height: 10.h),
                        Text('${voteAverage?.toStringAsFixed(1)}',
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.w500))
                      ],
                    ),
                  )
                ],
              ),
              SizedBox(height: 15.h),
              SizedBox(
                  width: 259.w,
                  height: 130.h,
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        Container(
                          width: 300.w,
                          child: ReadMoreText(
                            '$overview',
                            style: const TextStyle(
                                color: AppColors.descriptionColor,
                                fontSize: 15,
                                fontWeight: FontWeight.normal),
                            trimMode: TrimMode.Line,
                            trimLines: 5,
                            lessStyle:
                                const TextStyle(color: AppColors.yellowColor),
                            moreStyle:
                                const TextStyle(color: AppColors.yellowColor),
                            trimCollapsedText: ' show more',
                            trimExpandedText: ' show less',
                          ),
                        ),
                      ],
                    ),
                  )),
              Spacer(),
              Padding(
                padding: const EdgeInsets.all(25.0),
                child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.yellowColor,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10)),
                    ),
                    onPressed: () {},
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Text(
                        'Add to watchlist',
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: 20,
                            fontWeight: FontWeight.w700),
                      ),
                    )),
              )
            ],
          ),
        );
      },
    );
  }
}
