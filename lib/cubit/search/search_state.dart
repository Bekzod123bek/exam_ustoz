import 'package:exam/model/restaurant_model.dart';

abstract class SearchState {}

class SearchInitialState extends SearchState {
  List<Restaurant> recommands;
  SearchInitialState({required this.recommands});
}

class SearchSuccessState extends SearchState {
  Set<Restaurant> searchItems;
  SearchSuccessState({required this.searchItems});
}

class SearchLoadingState extends SearchState {}

class SearchErrroState extends SearchState {}