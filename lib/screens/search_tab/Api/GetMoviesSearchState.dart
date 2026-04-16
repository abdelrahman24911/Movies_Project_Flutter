import '../../../tempelates/failures.dart';
import '../Api/GetSearchResponse.dart';

abstract class searchStates{}
class SearchStatesInitial extends searchStates {}
class SearchStatesLoading extends searchStates {}
class SearchStatesSuccess extends searchStates {
  GetSearchResponse SearchResponse;
  SearchStatesSuccess({required this.SearchResponse});
}
class SearchStatesError extends searchStates   {
  Failure failure;

  SearchStatesError({required this.failure});

}