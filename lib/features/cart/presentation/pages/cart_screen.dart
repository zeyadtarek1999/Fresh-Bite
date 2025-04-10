import 'package:freshBakes/features/home/presentation/manager/home_cubit.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freshBakes/core/utils/app_colors.dart';
import 'package:freshBakes/features/addresses/presentation/manager/addresses_cubit.dart';
import 'package:freshBakes/features/addresses/presentation/widgets/add_new_address_bottom_sheet.dart';
import 'package:freshBakes/features/cart/presentation/manager/cart_cubit.dart';
import 'package:freshBakes/features/cart/presentation/widgets/cart_address_widget.dart';
import 'package:freshBakes/features/cart/presentation/widgets/cart_item_widget.dart';
import 'package:freshBakes/features/cart/presentation/widgets/cart_summary_widget.dart';
import 'package:freshBakes/features/cart/presentation/widgets/empty_cart_wdiget.dart';
import 'package:freshBakes/features/home_layout/presentation/manager/home_layout_cubit.dart';
import 'package:freshBakes/features/profile/presentation/manager/profile_cubit.dart';
import 'package:freshBakes/generated/locale_keys.g.dart';
import 'package:freshBakes/injection_container.dart';
import 'package:freshBakes/shared_widgets/buttons/elevated_btn_widget.dart';
import 'package:freshBakes/shared_widgets/custom_app_bar/custom_app_bar.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CartScreen extends StatefulWidget {
  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  @override
  void initState() {
    getIt<ProfileCubit>().loadProfile();
    getIt<CartCubit>().loadCartItemsFromDatabase();
    getIt<AddressesCubit>().loadAddresses();
    getIt<HomeCubit>().checkRoleAndNavigate(context);

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final cartCubit = getIt<CartCubit>();
    final addressesCubit = getIt<AddressesCubit>();
    final profileCubit = getIt<ProfileCubit>();
    final addresses = addressesCubit.addressesVariable;
    final homeCubit = getIt<HomeCubit>(); // Get HomeCubit instance here

    return WillPopScope(
      onWillPop: () async {
        context.read<HomeLayoutCubit>().goToHome();
        return false;
      },
      child: Scaffold(
        appBar: CustomAppBar(
          title: LocaleKeys.cartTitle.tr(),
          onBackPressed: () {
            context.read<HomeLayoutCubit>().goToHome();
          },
        ),
        body: BlocBuilder<CartCubit, CartState>(
          builder: (context, state) {
            final cartItems = cartCubit.cartItems;

            if (state is CartItemsLoading) {
              return Center(child: CircularProgressIndicator(color: AppColors.mainColor));
            }

            if (cartItems.isEmpty) {
              return Center(
                child: EmptyStateWidget(
                  onButtonPressed: () {
                    context.read<HomeLayoutCubit>().goToHome();
                  },
                ),
              );
            }

            return BlocBuilder<AddressesCubit, AddressesState>(
              builder: (context, addressesState) {
                final addresses = addressesCubit.addressesVariable;

                if (addressesState is AddressesLoading) {
                  return Center(child: CircularProgressIndicator(color: AppColors.mainColor));
                }

                // Safe handling of the default address
                final defaultAddress = addresses.isEmpty
                    ? null
                    : addresses.firstWhere(
                      (address) => address.isDefault == 1,
                  orElse: () =>   addresses.first,
           // Return null if no default address is found
                );



                return BlocBuilder<ProfileCubit, ProfileState>(
                  builder: (context, profileState) {
                    final profile = profileCubit.profileData;

                    if (profile == null) {
                      return Center(child: CircularProgressIndicator(color: AppColors.mainColor));
                    }

                    double productCost = cartItems.fold(
                        0.0, (sum, item) => sum + (item.price * item.quantity));
                    double? deliveryCost = addresses.isEmpty ? 0.0 : defaultAddress!.street?.rate;

                    return ListView(
                      padding: EdgeInsets.all(16.w),
                      children: <Widget>[
                        ...cartItems.map((item) => CartItemWidget(
                          item: item,
                          onRemove: () {
                            cartCubit.removeItem(item.id);
                            homeCubit.removeFromCartById(int.parse(item.id));
                          },
                          onIncrease: () => cartCubit.increaseQuantity(item.id),
                          onDecrease: () => cartCubit.decreaseQuantity(item.id),
                        )),
                        SizedBox(height: 12.h),

                        addresses.isEmpty
                            ? SizedBox.shrink()
                            : AddressWidget(
                          name: profile.name,
                          phone: profile.phone,
                          address: "${defaultAddress?.fullAddress}, ${defaultAddress?.street?.name}, ${LocaleKeys.apartmentLabel.tr()} ${defaultAddress?.apartmentNumber}",
                        ),

                        SizedBox(height: 20.h),

                        addresses.isEmpty
                            ? SizedBox.shrink()
                            : CartSummaryWidget(
                          productCost: productCost,
                          deliveryCost: deliveryCost ?? 0,
                          onCheckout: () {
                            cartCubit.makeOrder(defaultAddress!.id??0, context);
                          },
                        ),

                        SizedBox(height: 20.h),

                        state is CartLoading
                            ? Center(child: CircularProgressIndicator(color: AppColors.mainColor))
                            : CustomElevatedButtonWidget(
                          btnWidth: double.infinity,
                          btnHeight: 55.h,
                          text: LocaleKeys.orderNow.tr(),
                          textStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AppColors.white,
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w600,
                          ),
                          onPressed: () {
                            if (addresses.isEmpty) {
                              showModalBottomSheet(
                                backgroundColor: AppColors.white,
                                context: context,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
                                ),
                                builder: (BuildContext context) {
                                  return AddNewAddressBottomSheet(userAddresses: addresses);
                                },
                              );
                            } else {
                              cartCubit.makeOrder(defaultAddress!.id??0, context);
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.mainColor,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30.r),
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                );
              },
            );
          },
        ),
      ),
    );
  }
}
