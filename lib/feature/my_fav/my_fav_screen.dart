import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:your_bag_project/core/colors_manger.dart';
import 'package:your_bag_project/core/style_manger.dart';
import 'package:your_bag_project/feature/home/cubit/home_cubit.dart';
import 'package:your_bag_project/feature/home/widgets/product_card.dart';
import 'package:your_bag_project/feature/my_fav/cubit/my_fav_cubit.dart';
import 'package:your_bag_project/feature/my_fav/cubit/states.dart';

class MyFavScreen extends StatelessWidget {
  const MyFavScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: ColorsManger.primary,
        title: Text('المفضلة', style: StyleManger.white30w400),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: BlocBuilder<FavoriteCubit,FavoriteStates>(
          builder: (context, state) {
            if (state is FavoriteSuccess){
              final favoriteIds = state.favorites;
              final allBags = context.read<HomeCubit>().allBags;
              final favoriteBags = allBags.where((bag) =>favoriteIds.contains(bag.id),
        ).toList();
        
        return ListView.builder(
          itemCount:favoriteBags.length,
          itemBuilder:(context, index) {
            return ProductCard(
              bags: favoriteBags[index],
            );
          },
        );
      }
        
      return Center(
        child: CircularProgressIndicator(),
        );
         },
        ),
      ),
    );
  }
}