// import 'package:shahia/core/helpers/translation/all_translation.dart';

// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';
//
// import '../../../../common/app_text.dart';
// import '../../../../common/services.dart';
// import '../../../../core/consts/app_colors.dart';
// import '../../../../core/helpers/extensions.dart';
//
// class MapWidget extends StatelessWidget {
//   final LatLng latLng;
//
//   const MapWidget({super.key, required this.latLng});
//
//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: () {
//         var lat = latLng.latitude;
//         var long = latLng.longitude;
//         final url = 'https://www.google.com/maps/search/?api=1&query=$lat,$long';
//         launchURL(url: url);
//       },
//       child: Container(
//         width: 350,
//         height: 200,
//         decoration: BoxDecoration(
//           color: AppColors.primaryColorLight,
//           borderRadius: BorderRadius.circular(16),
//         ),
//         child: Column(
//           children: [
//             Expanded(
//               child: ClipRRect(
//                 borderRadius: BorderRadius.circular(16),
//                 child: GoogleMap(
//                   myLocationButtonEnabled: false,
//                   initialCameraPosition: CameraPosition(target: latLng, zoom: 14),
//                 ),
//               ),
//             ),
//             10.sbH,
//             AppText(
//               'Locate on map'.tr(),
//               color: AppColors.kPrimary,
//               weight: FontWeight.w500,
//               size: 16.sp,
//             ),
//             10.sbH,
//           ],
//         ),
//       ),
//     );
//   }
// }
