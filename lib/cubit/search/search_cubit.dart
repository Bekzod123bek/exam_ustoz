import 'dart:convert';
import 'dart:math';
import 'package:bloc/bloc.dart';
import 'package:flutter/services.dart';
import 'package:exam/cubit/search/search_state.dart';
import 'package:exam/gen/assets.gen.dart';
import 'package:exam/model/restaurant_model.dart';

class SearchCubit extends Cubit<SearchState> {
  SearchCubit() : super(SearchInitialState(recommands: [])) {
    getRestaurants();
  }

  Future<void> getRestaurants() async {
    try {
      emit(SearchLoadingState());

      final result = await rootBundle.loadString(Assets.mock.mockData);
      final Map<String, dynamic> data = json.decode(result);
      final RestaurantModel restaurantModel = RestaurantModel.fromJson(data);

      List<Restaurant> randomRestaurants = [];
      int limit = restaurantModel.restaurants.length > 3
          ? 3
          : restaurantModel.restaurants.length;

      for (var i = 0; i < limit; i++) {
        randomRestaurants.add(
          restaurantModel.restaurants[Random().nextInt(restaurantModel.restaurants.length)],
        );
      }

      emit(SearchInitialState(recommands: randomRestaurants));
    } catch (e) {
      emit(SearchErrroState());
    }
  }

  Future<void> searchItems({
    bool byName = false,
    bool byCity = false,
    bool byCuisine = false,
    required String input,
  }) async {
    try {
      emit(SearchLoadingState());

      final result = await rootBundle.loadString(Assets.mock.mockData);
      final Map<String, dynamic> data = json.decode(result);
      final RestaurantModel restaurantModel = RestaurantModel.fromJson(data);

      Set<Restaurant> searchItems = {};
      String lowerInput = input.toLowerCase();

      if (byName) {
        for (var restaurant in restaurantModel.restaurants) {
          if (restaurant.name.toLowerCase().contains(lowerInput)) {
            searchItems.add(restaurant);
          }
        }
      } else if (byCity) {
        for (var restaurant in restaurantModel.restaurants) {
          if (restaurant.city.toLowerCase().contains(lowerInput)) {
            searchItems.add(restaurant);
          }
        }
      } else if (byCuisine) {
        for (var restaurant in restaurantModel.restaurants) {
          if (restaurant.cuisine.toLowerCase().contains(lowerInput)) {
            searchItems.add(restaurant);
          }
        }
      }

      emit(SearchSuccessState(searchItems: searchItems));
    } catch (e) {
      emit(SearchErrroState());
    }
  }
}