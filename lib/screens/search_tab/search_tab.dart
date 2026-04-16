import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:http/http.dart' as http;
import 'package:movies/screens/search_tab/Api/GetSearchResponse.dart'; // Your API response model

import '../../tempelates/app_colors.dart';
import 'searched_movies_list.dart'; // Import the SearchedMoviesList widget here

class Search extends StatefulWidget {
  static const String routeName = 'search';

  @override
  _SearchState createState() => _SearchState();
}

class _SearchState extends State<Search> {
  String _searchText = "";
  List<Results> _searchResults = [];
  bool _isLoading = false;

  void _onSearch(String text) {
    setState(() {
      _searchText = text;
    });
    _searchMovies(text);
  }

  Future<void> _searchMovies(String query) async {
    setState(() {
      _isLoading = true;
    });

    final apiKey = "f315cc40832d236ba00ac683976d6a0b";
    final url = Uri.parse(
        "https://api.themoviedb.org/3/search/movie?api_key=$apiKey&query=$query");

    final response = await http.get(url);
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final searchResponse = GetSearchResponse.fromJson(data);

      setState(() {
        _searchResults = searchResponse.results ?? [];
        _isLoading = false;
      });
    } else {
      print("Failed to fetch movies: ${response.statusCode}");
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backGroundColor,
      body: Column(
        children: [
          SizedBox(height: 25.0.h), // Space before the search bar
          Center( // Centering the search bar
            child: Container(
              width: MediaQuery.of(context).size.width * 0.85,
              child: SearchBar(onSearch: _onSearch),
            ),
          ),
          //SizedBox(height: 10.0), // Space after the search bar
          Expanded(
            child: _isLoading
                ? Center(child: CircularProgressIndicator())
                : _searchText.isEmpty
                ? Center(child: NoMoviesFound())
                : _searchResults.isEmpty
                ? Center(child: NoMoviesFound(text: 'No results found'))
                : SearchedMoviesList(searchResults: _searchResults),
          ),
        ],
      ),
    );
  }
}

class SearchBar extends StatelessWidget {
  final Function(String) onSearch;

  const SearchBar({Key? key, required this.onSearch}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextField(
      onChanged: (text) => onSearch(text),
      style: const TextStyle(color: AppColors.mainTextColor),
      decoration: InputDecoration(
        hintText: 'Search',
        hintStyle:
            const TextStyle(color: AppColors.descriptionColor, fontSize: 18),
        prefixIcon: const Icon(Icons.search, color: AppColors.descriptionColor),
        filled: true,
        fillColor: Colors.grey[800],
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30.0),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}

class NoMoviesFound extends StatelessWidget {
  final String text;

  const NoMoviesFound({Key? key, this.text = 'No movies found'}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.local_movies,
            size: 100,
            color: AppColors.bookmarkColor,
          ),
          Text(
            text,
            style: TextStyle(
              color: AppColors.bookmarkColor,
              fontSize: 18,
            ),
          ),
        ],
      ),
    );
  }
}
