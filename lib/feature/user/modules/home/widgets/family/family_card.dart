import '../../cubit/home_cubit.dart';
import 'package:flutter/material.dart';
import 'family_details/family_details.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../../core/helpers/extensions.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../../../../core/models/home/families_model.dart';
import '../../../../../../core/helpers/navigator/named_navigator_impl.dart';


class FamilyCard extends StatelessWidget {
  final FamiliesData? model;
  final HomeCubit cubit;

  const FamilyCard({super.key, this.model, required this.cubit});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 16),
      child: InkWell(
        onTap: () {
          NamedNavigatorImpl.push(
            BlocProvider.value(
              value: cubit..getFamilyDetails(model!.id!.toString()),
              child: const FamilyDetailsScreen(),
            ),
          );
        },
        child: Column(
          children: [
            CircleAvatar(radius: 45, backgroundImage: CachedNetworkImageProvider(model?.image ?? '')),
            4.sbH,
            Text(model?.name ?? '', style: const TextStyle(fontSize: 12)),
          ],
        ),
      ),
    );
  }
}
