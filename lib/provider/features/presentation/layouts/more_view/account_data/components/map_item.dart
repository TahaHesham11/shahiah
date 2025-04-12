import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../../../../../../../feature/user/modules/more/more_imports.dart';

class MapItemProvider extends StatelessWidget {
  const MapItemProvider({super.key});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(10.r),
      child: Container(
        width: 338.w,
        height: 200.h,
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(10.r)),
        child: BlocBuilder<ProfileCubit, ProfileState>(
          builder: (context, state) {
            final cubit = ProfileCubit.of(context);
            return GoogleMap(
              initialCameraPosition: CameraPosition(
                target: LatLng(
                  cubit.providerData!.family!.location!.latitude!,
                  cubit.providerData!.family!.location!.latitude!,
                ),
                zoom: 14,
              ),
              markers: cubit.markers,
              onMapCreated: (GoogleMapController mapController) {
                if (!cubit.controller.isCompleted) {
                  cubit.controller.complete(mapController);
                }
              },
              onTap: cubit.onMapTapped,
            );
          },
        ),
      ),
    );
  }
}
