import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nikey/core/router/app_router.dart';

import 'package:nikey/core/theme/app_theme.dart';
import 'package:nikey/di/injector.dart';
import 'package:nikey/features/banners/presentation/bloc/banner_bloc.dart';
import 'package:nikey/features/products/presentation/bloc/product_bloc.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await init();
  runApp( MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => sl<ProductBloc>()),
        BlocProvider(create: (_)=> sl<BannerBloc>())
      ],
      child: const MyApp(),
    ),);
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    
   
    return MaterialApp.router(
      routerConfig: router,
      
      theme: AppTheme.light,
      debugShowCheckedModeBanner: false,
    );
  }
}
