

import '../../model/restaurant_model.dart';

abstract class HomeState{}
class HomeInitialState extends HomeState{}
class HomeLoadingState extends HomeState{}
class HomeSuccessState extends HomeState{
  List<Restaurant> restaurants;
  HomeSuccessState({required this.restaurants});
}
class HomeErrorState extends HomeState{}