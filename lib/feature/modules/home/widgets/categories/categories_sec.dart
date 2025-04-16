// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:skeletonizer/skeletonizer.dart';
//
// import '../../../../../core/helpers/extensions.dart';
// import '../../../../../core/helpers/navigator/named_navigator_impl.dart';
// import '../../../../../core/helpers/translation/all_translation.dart';
// import '../../cubit/home_cubit.dart';
// import 'categories_card.dart';
// import 'categories_screen.dart';
//
// class CategorySection extends StatelessWidget {
//   const CategorySection({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return BlocBuilder<HomeCubit, HomeState>(
//       builder: (context, state) {
//         final model = HomeCubit.of(context).categoriesResponse;
//         return Skeletonizer(
//           effect: const PulseEffect(),
//           enabled: state is GetCategoriesLoadingState,
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   const Text(
//                     'قائمة التصنيفات',
//                     style: TextStyle(fontWeight: FontWeight.w400, fontSize: 20),
//                   ),
//                   InkWell(
//                     onTap: () => NamedNavigatorImpl.push(CategoriesScreen(model: model)),
//                     child: Row(
//                       children: [
//                         Text(
//                           'view all'.tr,
//                           style: const TextStyle(color: Colors.red, fontWeight: FontWeight.w400, fontSize: 16),
//                         ),
//                         const Icon(Icons.arrow_forward_ios),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//               8.sbH,
//               SizedBox(
//                 height: 120,
//                 child: ListView.builder(
//                   scrollDirection: Axis.horizontal,
//                   itemCount: (model?.data?.data?.length ?? 0) > 4 ? 4 : model?.data?.data?.length,
//                   itemBuilder: (context, index) => CategoryCard(model: model?.data?.data?[index]),
//                 ),
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }
// }
