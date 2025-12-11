import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nikey/di/injector.dart';
import 'package:nikey/features/banners/presentation/bloc/banner_bloc.dart';
import 'package:nikey/features/products/domain/entities/product_sort.dart';
import 'package:nikey/features/products/presentation/bloc/product_bloc.dart';
import 'package:nikey/presentations/widgets/horizontal_product_list.dart';


class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => sl<BannerBloc>()..add(LoadBanner())),
        BlocProvider(create: (_) => sl<ProductBloc>()..add(LoadProducts(SortType.latest))),
      ],
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: Scaffold(
          body: SafeArea(
            child: ListView(
              physics: const BouncingScrollPhysics(),
              children: [
                // لوگوی بالای صفحه
                // Container(
                //   height: 56,
                //   alignment: Alignment.center,
                //   child: Image.asset(
                //     'assets/img/nike_logo.png',
                //     height: 24,
                //     fit: BoxFit.fitHeight,
                //   ),
                // ),

                // --- Banner Slider ---
              

                const SizedBox(height: 16),

                // --- Product Rows ---
                BlocBuilder<ProductBloc, ProductState>(
                  builder: (context, state) {
                    if (state is ProductLoading) {
                      return const Center(
                          child: Padding(
                        padding: EdgeInsets.all(16),
                        child: CircularProgressIndicator(),
                      ));
                    } else if (state is ProductLoaded) {
                      return Column(
                        children: [
                          ProductHorizontalList(
                            title: "جدیدترین‌ها",
                            products: state.latest,
                          ),
                          ProductHorizontalList(
                            title: "قیمت گران به ارزان",
                            products: state.highToLow,
                          ),
                          ProductHorizontalList(
                            title: "قیمت ارزان به گران",
                            products: state.lowToHigh,
                          ),
                        ],
                      );
                    }

                    return const SizedBox();
                  },
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
