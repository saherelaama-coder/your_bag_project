import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:your_bag_project/core/style_manger.dart';
import 'package:your_bag_project/feature/home/cubit/home_cubit.dart';
import 'package:your_bag_project/feature/home/model/bag_model.dart';
import 'package:your_bag_project/feature/my_fav/cubit/my_fav_cubit.dart';
import 'package:your_bag_project/feature/my_fav/cubit/states.dart';

class ProductCard extends StatelessWidget {
  final BagModel bags;
  const ProductCard({
    super.key, required this.bags,
  });

  @override
  Widget build(BuildContext context) {
    return Container( 
    margin: EdgeInsets.symmetric(vertical: 10),
    height: 220.h,
    decoration: BoxDecoration(
      color: Colors.white70,
      borderRadius: BorderRadius.circular(10),    
      boxShadow: [
        BoxShadow(
        color: Colors.grey,
        blurRadius: 5,
        offset: Offset(0, 2)
      ),
    ],
  ),
  child: Stack(
    alignment: AlignmentGeometry.topRight,
    children:[ 
      Positioned(
        child: BlocBuilder<FavoriteCubit, FavoriteStates>(
  builder: (context, state) {

    final cubit = context.watch<FavoriteCubit>();

    bool isFav = cubit.isFavorite(bags.id);

    return IconButton(
      onPressed: () {
        cubit.toggleFavorite(bags.id);
      },
      icon: Icon(
        isFav
            ? Icons.favorite
            : Icons.favorite_border,
        color: isFav
            ? Colors.red
            : Colors.black,
      ),
    );
  },
),
),
      
  Row(
    children: [
      Column(
        mainAxisAlignment: .start,
        children: [
          Text(bags.title,),
          SizedBox(height: 40.h,),
          ElevatedButton(onPressed: (){
            context.read<HomeCubit>().openUrl(bags.url);
          },
        child: Text('Buy Now', style: StyleManger.secondary30,)),
      ],
    ),
    ClipRRect(
      borderRadius: BorderRadiusGeometry.circular(10),
      child: Image.asset(bags.image, height: 130.h,),
    ),
  ],
    
    ),
    ]
  ),
    );
  }
}