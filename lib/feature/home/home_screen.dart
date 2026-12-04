import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:your_bag_project/core/colors_manger.dart';
import 'package:your_bag_project/core/style_manger.dart';
import 'package:your_bag_project/feature/auth/login/cubit/login_cubit.dart';
import 'package:your_bag_project/feature/auth/login/login_screen.dart';
import 'package:your_bag_project/feature/auth/logout/cubit/log_out_cubit.dart';
import 'package:your_bag_project/feature/auth/logout/cubit/states.dart';
import 'package:your_bag_project/feature/home/cubit/home_cubit.dart';
import 'package:your_bag_project/feature/home/cubit/states.dart';
import 'package:your_bag_project/feature/home/widgets/item_category.dart';
import 'package:your_bag_project/feature/home/widgets/product_card.dart';
import 'package:your_bag_project/feature/my_fav/cubit/my_fav_cubit.dart';
import 'package:your_bag_project/feature/my_fav/my_fav_screen.dart';

class HomeScreen extends StatefulWidget {

  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<String> bags = ['all', 'BackPack', 'Shoulder Bag', 'Others'];
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return BlocListener<LogOutCubit,LogoutStates>(
      listener: (context, state) {
        if(state is Logoutsuccess){
           ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Logout Succeeded'),
                backgroundColor: Colors.blue,
              ),
            );
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => BlocProvider(
                  create: (context) => LoginCubit(),
                  child: LoginScreen(),
                ),
              ),
            );
        }
        else if(state is Logoutfailed){
           ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.error),
                backgroundColor: Color(0xff40707C),
              ),
            );
        }
        else if(state is LogoutLoading){
          showDialog(
            context: context,
            builder: (context) => Center(child: CircularProgressIndicator(),),
          );
        }
      },
      child: Scaffold(
        floatingActionButton: FloatingActionButton.extended(
        backgroundColor: Colors.white,
        onPressed: () {
          context.read<LogOutCubit>().logOut();
        },
        icon: const Icon(Icons.logout, color: ColorsManger.primary,),
        label: const Text("Logout", style: TextStyle(color: Color(0xff1A4C52)))
      ),
      appBar: AppBar(
      backgroundColor: ColorsManger.primary,
      title: Text('Your bag',style: StyleManger.white30bold.copyWith(fontSize: 25.sp, fontWeight: .w500),),
      actions: [
        Icon(Icons.shopping_cart_outlined, color: Colors.white,),
        SizedBox(width: 15.w,),
      ],
    ),
      body:Padding(
      padding: const EdgeInsets.all(10),
      child: BlocBuilder<HomeCubit, HomeStates>(
        builder: (context, state) {
            if (state is HomeSuccess) {
      return CustomScrollView(
        slivers: [
            
          SliverToBoxAdapter(
            child: Row(
              children: [
                Text(
                  'Category',
                  style: StyleManger.secondary30.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Spacer(),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: ColorsManger.secondary
                  ),
                  onPressed: (){
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => MultiBlocProvider(
                          providers: [
                            BlocProvider(
                              create: (context) => FavoriteCubit(),
                          ),
                            BlocProvider.value(
                            value: context.read<FavoriteCubit>(),
                          ),
                            BlocProvider.value(
                            value: context.read<HomeCubit>(),
                          ),
                          ],
                          child: MyFavScreen(),
                         ),
                        ),
                    );
                  },
                  child: Text('المفضلة', style: StyleManger.white17,),
                ),
              ],
            ),
          ),
            
          SliverToBoxAdapter(
            child: SizedBox(height: 10.h),
          ),
            
          SliverToBoxAdapter(
            child: SizedBox(
              height: 60.h,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: bags.length,
                itemBuilder: (context, index) {
                  return ItemCategory(
                    text: bags[index],
                    isSelected: selectedIndex == index,
                    onTap: () {
                      setState(() {
                        context.read<HomeCubit>().filteringBags(bags[index]);
                        selectedIndex = index;
                      });
                    },
                  );
                },
              ),
            ),
          ),
            
          SliverToBoxAdapter(
            child: SizedBox(height: 10.h),
          ),
            
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                return ProductCard(
                  bags: state.bagData[index],
                );
              },
              childCount: state.bagData.length,
            ),
          ),
        ],
      );
            }
            
      if (state is HomeLoading) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }
            
      if (state is HomeFailed) {
      return Center(
        child: Text(state.message),
      );
    }
            
    return const SizedBox();
    },
    ),
    ),
    ),
    );
  }
}
