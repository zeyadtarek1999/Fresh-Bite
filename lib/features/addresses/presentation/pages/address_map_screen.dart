import 'dart:developer';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freshBakes/core/utils/app_colors.dart';
import 'package:freshBakes/gen/assets.gen.dart';
import 'package:freshBakes/generated/locale_keys.g.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:freshBakes/features/addresses/presentation/manager/addresses_cubit.dart';
import 'package:freshBakes/injection_container.dart';
import 'package:freshBakes/shared_widgets/custom_app_bar/custom_app_bar.dart';
import 'package:freshBakes/shared_widgets/buttons/elevated_btn_widget.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AddressMapScreen extends StatefulWidget {
  @override
  _AddressMapScreenState createState() => _AddressMapScreenState();
}

class _AddressMapScreenState extends State<AddressMapScreen> {
  late LatLng _centerPosition;

  @override
  void initState() {
    super.initState();
    context.read<AddressesCubit>().getCurrentLocation();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        surfaceTintColor: Colors.transparent,
        automaticallyImplyLeading: false,
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: Container(
          padding: EdgeInsets.symmetric(horizontal: 32.w),
          child: Text(
            LocaleKeys.selectDeliveryLocation.tr(),
            style: Theme.of(context).textTheme.headlineLarge?.copyWith(
              fontWeight: FontWeight.w700,
              fontSize: 17.sp,
            ),
            overflow: TextOverflow.ellipsis,
            maxLines: 1,
            textAlign: TextAlign.center,
          ),
        ),
        leading: Padding(
          padding: EdgeInsets.all(10.0.w),
          child: GestureDetector(
            onTap:   () => Navigator.pop(context),
            child: CircleAvatar(
              radius: 18.w,
              backgroundColor: Colors.transparent,
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.stroke, width: 0.5),
                ),
                child: Center(
                  child: EasyLocalization.of(context)!.locale.languageCode == 'ar' ?     Assets.icons.backIcon.svg(
                    width: 13.w,
                    height: 13.w,
                  ) :        Assets.icons.arrowFront.svg(
                    width: 13.w,
                    height: 13.w,
                  )   ,
                ),
              ),
            ),
          ),
        ),
      ),
      body: BlocConsumer<AddressesCubit, AddressesState>(
        listener: (context, state) {
          if (state is MapPositionUpdated) {
            // Update the center position when the camera moves
            _centerPosition = state.position;
          }
        },
        builder: (context, state) {
          if (state is AddressesLoading) {
            return const Center(child: CircularProgressIndicator(color: Colors.yellow));
          }

          if (state is MapPositionUpdated) {
            // Default initial camera position
            LatLng selectedPosition = state.position;
            Marker currentMarker = Marker(
              markerId: MarkerId("current_location"),
              position: selectedPosition,
              infoWindow: InfoWindow(title: LocaleKeys.yourLocation.tr()),
            );

            return Stack(
              children: [
                GoogleMap(
                  initialCameraPosition: state.cameraPosition,
                  onMapCreated: (GoogleMapController controller) {
                    context.read<AddressesCubit>().initializeMapController(controller);
                  },
                   myLocationEnabled: true,
                  myLocationButtonEnabled: false,
                  zoomControlsEnabled: false,
                  onCameraMove: (CameraPosition cameraPosition) {
                    context.read<AddressesCubit>().onCameraMove(cameraPosition);
                  },
                  onCameraIdle: () {
                    context.read<AddressesCubit>().onCameraIdle(selectedPosition);
                  },
                ),
                // Icon in the center of the map
                Positioned(
                  top: MediaQuery.of(context).size.height / 2 - 100.h,
                  left: MediaQuery.of(context).size.width / 2 - 25.w,
                  child: Column(
                    children: [
                      Icon(
                        Icons.location_on,
                        color: AppColors.mainColor,
                        size: 50.sp,
                      ),
                      SizedBox(height: 4.h),
                      Container(
                        height: 8.h,
                        width: 8.w,
                        decoration: BoxDecoration(
                          color: AppColors.mainTextColor,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ],
                  ),
                ),
                // Confirm Location Button
                Positioned(
                  bottom: 0.h,
                  left: 0.w,
                  right: 0.w,
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 16.0.w, vertical: 10.0.h),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.3),
                          spreadRadius: 2,
                          blurRadius: 5,
                          offset: Offset(0, 3),
                        ),
                      ],
                    ),
                    child: CustomElevatedButtonWidget(
                      btnWidth: double.infinity,
                      btnHeight: 50.h,
                      text: LocaleKeys.confirmLocation.tr(),
                      onPressed: () {
                        log('Confirmed Location: Latitude: ${selectedPosition.latitude}, Longitude: ${selectedPosition.longitude}');
                        context.read<AddressesCubit>().confirmLocation(context);
                      },
                      textStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.white,
                        fontWeight: FontWeight.w600,
                        fontSize: 16.sp,
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Theme.of(context).primaryColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                    ),
                  ),
                )
              ],
            );
          }

          return const Center(child: Text(''));
        },
      ),
    );
  }
}
