import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:shahiah/features/presentation/layouts/more_view/account_data/cubit/account_data_cubit.dart';

class MapItemProvider extends StatelessWidget {
  final AccountDataCubit? cubit;

  const MapItemProvider({super.key, this.cubit});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          BlocBuilder<AccountDataCubit, AccountDataState>(
            builder: (context, state) {
              return GoogleMap(
                initialCameraPosition: CameraPosition(
                  target: LatLng(cubit!.getProfileProviderModel!.data!.family!.location!.latitude!,
                      cubit!.getProfileProviderModel!.data!.family!.location!.latitude!),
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
