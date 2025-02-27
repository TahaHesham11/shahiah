// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';
// import 'package:google_place/google_place.dart';
//
// import '../../../../core/models/address_model.dart';
// import '../../network/repository/repository_imports.dart';
//
// part 'location_state.dart';
//
// class LocationCubit extends Cubit<LocationState> {
//   final Repository repository;
//
//   LocationCubit(this.repository) : super(InitialLocationSearchState());
//
//   static LocationCubit of(context) => BlocProvider.of(context);
//
//   List<AutocompletePrediction> searchResults = [];
//   late AddressModel selectedAddress;
//   GooglePlace googlePlace = GooglePlace('');
//
//   LatLngBounds egyptBounds = LatLngBounds(
//     southwest: const LatLng(22.0, 25.0), // Southwest corner
//     northeast: const LatLng(31.0, 35.0), // Northeast corner
//   );
//
//   Future<void> getPlaces(String value) async {
//     if (value.isEmpty) {
//       emit(EmptyLocationSearchState());
//       return;
//     }
//
//     emit(LoadingLocationSearchState());
//
//     final LatLon location = boundsToLatLon(egyptBounds);
//
//     final response = await googlePlace.autocomplete.get(
//       value,
//       radius: 5000, // Adjust the radius as needed
//       location: location,
//       components: [Component('country', 'eg')], // Restrict to Egypt
//     );
//
//     if (response != null && response.predictions != null && response.predictions!.isNotEmpty) {
//       searchResults = response.predictions!;
//       emit(SuccessLocationSearchState());
//     } else {
//       emit(EmptyLocationSearchState());
//     }
//   }
//
//   LatLon boundsToLatLon(LatLngBounds bounds) {
//     final northeast = bounds.northeast;
//     final southwest = bounds.southwest;
//     final latitude = (northeast.latitude + southwest.latitude) / 2;
//     final longitude = (northeast.longitude + southwest.longitude) / 2;
//     return LatLon(latitude, longitude);
//   }
//
//   Future<void> onSelectAddress({required String placeId}) async {
//     final placeDetails = await googlePlace.details.get(placeId);
//
//     if (placeDetails != null && placeDetails.result != null) {
//       final location = placeDetails.result!.geometry!.location!;
//       selectedAddress = AddressModel(
//         name: placeDetails.result!.formattedAddress!,
//         lat: location.lat!,
//         lng: location.lng!,
//       );
//       emit(SuccessLocationSelect(selectedAddress));
//     } else {
//       emit(ErrorLocationSearchState());
//     }
//   }
// }
