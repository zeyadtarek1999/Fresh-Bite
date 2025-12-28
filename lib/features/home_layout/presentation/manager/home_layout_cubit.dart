import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:FreshBite/features/cart/presentation/pages/cart_screen.dart';
import 'package:FreshBite/features/home/presentation/pages/home_screen.dart';
import 'package:FreshBite/features/profile/presentation/pages/profile_screen.dart';
import 'package:meta/meta.dart';

import '../../../my_orders/presentation/pages/my_order_screen.dart';

part 'home_layout_state.dart';

class HomeLayoutCubit extends Cubit<HomeLayoutState> {
  HomeLayoutCubit() : super(HomeLayoutInitial());

  int currentIndex = 0;

  List<Widget> screens = [
    HomeScreen(),
    CartScreen(),
    MyOrdersScreen(),
    ProfileScreen(),

  ];

  void changeTab(int index) {
    currentIndex = index;
    if (!isClosed) emit(HomeLayoutUpdated());
  }
  void goToHome() {
    currentIndex = 0;
    if (!isClosed) emit(HomeLayoutUpdated());
  }
}
