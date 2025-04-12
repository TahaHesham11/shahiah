import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../../../../../../../feature/user/modules/more/more_imports.dart';

class MapItemProvider extends StatelessWidget {
  final ProfileCubit? cubit;

  const MapItemProvider({super.key, this.cubit});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          BlocBuilder<ProfileCubit, ProfileState>(
            builder: (context, state) {
              return GoogleMap(
                initialCameraPosition: CameraPosition(
                  target: LatLng(cubit!.getProfileProviderModel!.family!.location!.latitude!,
                      cubit!.getProfileProviderModel!.family!.location!.latitude!),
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
        ],
      ),
    );
  }
}
