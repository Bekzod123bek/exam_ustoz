import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_storage/get_storage.dart';
import 'package:exam/cubit/login/signup_cubit.dart';
import 'package:exam/cubit/search/search_cubit.dart';
import 'package:exam/router/app_router.dart';
import 'package:lottie/lottie.dart';

import 'cubit/home/home_cubit.dart';
import 'firebase_options.dart';
import 'gen/assets.gen.dart';



void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  await GetStorage.init();
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => SignupCubit()),
        BlocProvider(create: (context) => SearchCubit()),
        BlocProvider(create: (context) => HomeCubit()),
      ],
      child: const MainApp(),
    ),
  );
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  final GlobalKey<NavigatorState> _navigatorKey = GlobalKey();
  bool isBottomSheetOpen = false;

  @override
  void initState() {
    super.initState();
    Connectivity().onConnectivityChanged.listen((status) {
      if (status.contains(ConnectivityResult.none)) {
        showModalBottomSheet(
          isDismissible: false,
          enableDrag: false,
          context: _navigatorKey.currentContext!,
          builder: (context) {
            isBottomSheetOpen = true;
            return Container(
              color: Colors.white,
              height: 500,
              width: double.infinity,
              child: Center(child: Lottie.asset(Assets.lotties.inter)),
            );
          },
        );
      } else {
        if (isBottomSheetOpen == true) {
          Navigator.pop(_navigatorKey.currentContext!);
          isBottomSheetOpen = false;
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(

      debugShowCheckedModeBanner: false,
      onGenerateRoute: AppRouter.onGenerateRoute,
      initialRoute: '/splash',
      navigatorKey: _navigatorKey,

    );
  }
}