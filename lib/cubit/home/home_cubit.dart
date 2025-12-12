
import 'dart:convert';

import 'package:bloc/bloc.dart';
import 'package:flutter/services.dart';

import '../../gen/assets.gen.dart';
import '../../model/restaurant_model.dart';
import 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeInitialState());

  Future<void> getRestaurants() async {
    emit(HomeLoadingState());
    await Future.delayed(Duration(seconds: 2));
    try {
      final result = await rootBundle.loadString(Assets.mock.mockData);
      final Map<String, dynamic> data = json.decode(result);
      final RestaurantModel restaurantModel = RestaurantModel.fromJson(data);


      emit(HomeSuccessState( restaurants: restaurantModel.restaurants));
    } catch (e) {
      emit(HomeErrorState());
    }


  }
}