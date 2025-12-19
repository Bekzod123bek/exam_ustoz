import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:exam/colors/app_colors.dart';

import '../../cubit/home/home_cubit.dart';
import '../../cubit/home/home_state.dart';
import '../../gen/assets.gen.dart';
import '../../service/storage_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}


class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    context.read<HomeCubit>().getRestaurants();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: AppColors.white,
        centerTitle: true,
        leading: IconButton(
          onPressed: () {
            StorageService.deleteInfo(key: 'email');
            StorageService.deleteInfo(key: 'password');
            Navigator.pushReplacementNamed(context, '/signup');
          },
          icon: Icon(Icons.logout),
        ),

        title: Text(
          'Now London Hall',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w500,
            color: AppColors.black,
          ),
        ),
        actions: [
          InkWell(
            onTap: () {
              Navigator.pushNamed(context, '/search');
            },
            child: SvgPicture.asset(
              Assets.icons.st,
              width: 30,
              height: 30,
              fit: BoxFit.cover,
            ),
          ),
          SizedBox(width: 10),
        ],
      ),
      body: BlocBuilder<HomeCubit,HomeState>(builder: (context,state){
        if(state is HomeLoadingState){
          return Center(child: CircularProgressIndicator());
        }else if(state is HomeSuccessState){
          return SingleChildScrollView(
            child: Column(
              children: [
                ListView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: state.restaurants.length,

                  itemBuilder: (context, index) {
                    return InkWell(

                      onTap: () {
                        Navigator.pushNamed(context, '/details',arguments: state.restaurants[index]);
                      },
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 18.0,
                          vertical: 20,
                        ),
                        child: SizedBox(
                          width: double.infinity,
                          height: 200,
                          child: Column(
                            children: [
                              Expanded(
                                flex: 80,

                                child: Image.network(
                                  state.restaurants[index].image,

                              fit: BoxFit.cover,
                                  width: double.infinity,
                                  height: double.infinity,
                                ),
                              ),
                              Expanded(
                                flex: 20,
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.center,

                                  children: [
                                    Text(
                                      state.restaurants[index].name,
                                      style: TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.w500,
                                        color: AppColors.black,
                                      ),
                                    ),
                                    CircleAvatar(
                                      radius: 18,
                                      backgroundColor: AppColors.lightgrey,
                                      child: Text(
                                        state.restaurants[index].rating.toString(),
                                        style: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w500,
                                          color: AppColors.black,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          );
        }else if(state is HomeErrorState){
          return Center(child: Text('Xatolik eror statedan chiqib keldi'));
        }

        else{
          return Center(child: Text('Xatolik'));
        }
      })
    );
  }
}
