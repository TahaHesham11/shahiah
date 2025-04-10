part of 'layout_cubit.dart';

abstract class LayoutState {}

class LayoutInitial extends LayoutState {}

class GetLayoutDataLoadingState extends LayoutState {}

class GetLayoutDataSuccessState extends LayoutState {}

class GetLayoutDataErrorState extends LayoutState {}

class UpdatePageIndexState extends LayoutState {}
