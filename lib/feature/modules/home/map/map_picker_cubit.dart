// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:geocoding/geocoding.dart' as geocoding;
// import 'package:geolocator/geolocator.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';
//
// part 'map_picker_state.dart';
//
// class MapPickerCubit extends Cubit<MapPickerState> {
//   MapPickerCubit() : super(MapPickerInitialState());
//
//   static MapPickerCubit of(context) => BlocProvider.of(context);
//   late GoogleMapController controller;
//   late LatLng currentPosition;
//   LatLng? center;
//
//   void onMapCreated(GoogleMapController ctx) => controller = ctx;
//
//   void onCameraMove(CameraPosition position) {
//     center = position.target;
//     emit(OnCameraMoveState());
//   }
//
//   void getLocation() async {
//     emit(GetLocationLoadingState());
//     try {
//       await Geolocator.requestPermission();
//       Position position = await Geolocator.getCurrentPosition(
//         locationSettings: const LocationSettings(accuracy: LocationAccuracy.high, distanceFilter: 10),
//       );
//       double lat = position.latitude;
//       double long = position.longitude;
//       LatLng location = LatLng(lat, long);
//       center = location;
//       currentPosition = location;
//       emit(GetLocationSuccessState());
//     } catch (e) {
//       emit(GetLocationErrorState(e.toString()));
//     }
//   }
//
//   Future<String> getLocationName(double lat, double lng, {String? locality}) async {
//     final places = await geocoding.placemarkFromCoordinates(lat, lng);
//     if (places.isEmpty) {
//       throw 'no location found';
//     } else {
//       geocoding.Placemark place = places.first;
//
//       String? street = place.name;
//       String? localityTxt = street!.contains(place.locality!) ? '' : place.locality;
//       return ' $street, $localityTxt';
//     }
//   }
// }
