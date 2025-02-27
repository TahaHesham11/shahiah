// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';
//
// import '../../../../common/error_widget.dart.dart';
// import '../../../../common/loader/app_loader.dart';
// import '../../../../common/state_conditional_builder.dart';
// import '../../../../core/helpers/di/di.dart';
// import 'map/map_picker_cubit.dart';
//
// class HomeScreen extends StatelessWidget {
//   const HomeScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return BlocProvider(
//       create: (context) => di<MapPickerCubit>()..getLocation(),
//       child: BlocBuilder<MapPickerCubit, MapPickerState>(
//         builder: (context, state) {
//           final cubit = MapPickerCubit.of(context);
//           return StateConditionalBuilder(
//             loadingCondition: state is GetLocationLoadingState || cubit.center == null,
//             loadingBuilder: (_) => const AppLoader(),
//             errorCondition: state is GetLocationErrorState,
//             errorBuilder: (_) => const ErrorStateWidget(),
//             fallback: (_) {
//               return GoogleMap(
//                 onMapCreated: cubit.onMapCreated,
//                 initialCameraPosition: CameraPosition(target: cubit.currentPosition, zoom: 16),
//                 myLocationButtonEnabled: false,
//                 mapType: MapType.normal,
//                 onCameraMove: cubit.onCameraMove,
//                 myLocationEnabled: true,
//                 zoomControlsEnabled: false,
//               );
//             },
//           );
//         },
//       ),
//     );
//   }
// }
