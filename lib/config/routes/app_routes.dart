import 'package:freshBakes/features/addresses/presentation/pages/add_address_screen.dart';
import 'package:freshBakes/features/addresses/presentation/pages/address_map_screen.dart';
import 'package:freshBakes/features/addresses/presentation/pages/addresses_screen.dart';
import 'package:freshBakes/features/addresses/presentation/pages/edit_address_map_screen.dart';
import 'package:freshBakes/features/addresses/presentation/pages/edit_address_screen.dart';
import 'package:freshBakes/features/auth/forget_password/presentation/pages/change_pass_screen.dart';
import 'package:freshBakes/features/auth/forget_password/presentation/pages/forget_pass_screen.dart';
import 'package:freshBakes/features/auth/register/presentation/pages/register_screen.dart';
import 'package:freshBakes/features/auth/sign_in/presentation/pages/sign_in_screen.dart';
import 'package:freshBakes/features/cart/presentation/pages/cart_screen.dart';
import 'package:freshBakes/features/home_layout/presentation/pages/home_layout.dart';
import 'package:freshBakes/features/my_orders/presentation/pages/my_order_screen.dart';
import 'package:freshBakes/features/on_boarding/presentation/pages/on_boarding_screen.dart';

import 'package:freshBakes/features/first_feature/presentation/screens/feature_screen.dart';
import 'package:freshBakes/features/order_details/presentation/pages/order_details_screen.dart';
import 'package:freshBakes/features/profile/presentation/pages/profile_page_screen.dart';
import 'package:freshBakes/features/profile/presentation/pages/terms_and_conditions.dart';

class AppRoutes {
  static String homeScreenRoute = 'homeScreen';
  static String onBoardingScreen = 'onBoardingScreen';
  static String registerScreen = 'registerScreen';
  static String signInScreen = 'signInScreen';
  static String forgetPassScreen = 'forgetPassScreen';
  static String changePassScreen = 'changePassScreen';
  static String homeLayout = 'homeLayout';
  static String cartScreen = 'cartScreen';
  static String orderDetailsScreen = 'orderDetailsScreen';
  static String myOrdersScreen = 'myOrdersScreen';
  static String addressScreen = 'addressScreen';
  static String addAddressScreen = 'addAddressScreen';
  static String addressMapScreen = 'addressMapScreen';
  static String editProfileScreen = 'editProfileScreen';
  static String termsAndConditionsScreen = 'termsAndConditionsScreen';
  static String editAddressScreen = 'editAddressScreen';
  static String editAddressMapScreen = 'editAddressMapScreen';

  static get routes {
    return {
      AppRoutes.homeScreenRoute: (context) => const HomeScreen(),
      AppRoutes.onBoardingScreen: (context) =>   OnBoardingScreen(),
      AppRoutes.registerScreen: (context) =>   RegisterScreen(),
      AppRoutes.signInScreen: (context) =>   SignInScreen(),
      AppRoutes.forgetPassScreen: (context) =>   ForgetPassScreen(),
      AppRoutes.changePassScreen: (context) =>   ChangePassScreen(),
      AppRoutes.homeLayout: (context) =>   HomeLayout(),
      AppRoutes.cartScreen: (context) =>   CartScreen(),
      AppRoutes.orderDetailsScreen: (context) =>   OrderDetailsScreen(),
      AppRoutes.myOrdersScreen: (context) =>   MyOrdersScreen(),
      AppRoutes.addressScreen: (context) =>   AddressScreen(),
      AppRoutes.addAddressScreen: (context) =>   AddAddressScreen(),
      AppRoutes.addressMapScreen: (context) =>   AddressMapScreen(),
      AppRoutes.editProfileScreen: (context) =>   EditProfileScreen(),
      AppRoutes.termsAndConditionsScreen: (context) =>   TermsAndConditionsScreen(),
      AppRoutes.editAddressScreen: (context) =>   EditAddressScreen(),
      // AppRoutes.editAddressMapScreen: (context) =>   EditAddressMapScreen(),
    };
  }
}
