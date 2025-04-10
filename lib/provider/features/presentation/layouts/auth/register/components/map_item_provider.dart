import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:shahiah/features/presentation/layouts/auth/register/cubit/register_cubit.dart';
import 'package:shahiah/translation/all_translation.dart';

class RegisterMapItemProvider extends StatelessWidget {
  final RegisterCubit? cubit;

  const RegisterMapItemProvider({super.key, this.cubit});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          BlocBuilder<RegisterCubit, RegisterState>(
            builder: (context, state) {
              return GoogleMap(
                initialCameraPosition: CameraPosition(
                  target: LatLng(
                    cubit!.currentLatitude ?? 24.7136, // قيمة افتراضية إذا كانت null
                    cubit!.currentLongitude ?? 46.6753, // قيمة افتراضية إذا كانت null
                  ),
                  zoom: 14,
                ),
                markers: cubit!.markers,
                onMapCreated: (GoogleMapController mapController) {
                  if (!cubit!.controller.isCompleted) {
                    cubit!.controller.complete(mapController);
                  }
                },
                onTap: cubit!.onMapTapped,
              );
            },
          ),
          Positioned(
            bottom: 20.r,
            left: 0,
            right: 0,
            child: Center(
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  padding: EdgeInsets.symmetric(horizontal: 30.r, vertical: 15.r),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10.r), // تدوير الحواف
                  ),
                ),
                child: Text(
                  "Submit".tr,
                  style: TextStyle(color: Colors.white, fontSize: 18.sp),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
