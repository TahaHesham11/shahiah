part of '../../more_imports.dart';

class ContactUsCubit extends Cubit<ContactUsState> {
  final Repository repo;

  ContactUsCubit(this.repo) : super(InitialContactUsState());

  static ContactUsCubit of(context) => BlocProvider.of(context);
  final formKey = GlobalKey<FormState>();
  final TextEditingController titleController = TextEditingController();
  final TextEditingController messageController = TextEditingController();

  SettingsResponse? model;
  Future<void> getSocialData() async {
    emit(GetSocialDataLoadingState());
    final f = await repo.getSetting(SettingsStatus.social_links);
    f.fold(
      (l) => emit(GetSocialDataErrorState(l.toString())),
      (r) {
        model = r;
        emit(GetSocialDataSuccessState());
      },
    );
  }

  void clear() {
    titleController.clear();
    messageController.clear();
    selectedMessageType =
        DropListModel(id: 0, name: 'message type'.tr, value: 0);
  }

  DropListModel selectedMessageType =
      DropListModel(id: 0, name: 'message type', value: 0);
  final List<DropListModel> messageType = [
    DropListModel(id: 1, name: 'complaint', value: 1),
    DropListModel(id: 2, name: 'inquiry', value: 2),
    DropListModel(id: 3, name: 'other', value: 3),
  ];

  void selectMessageType(DropListModel value) {
    selectedMessageType = value;
    emit(ContactUsUpdatedState());
  }

  void contactUs(
      {required String subject,
      required String type,
      required String message}) async {
    emit(LoadingContactUsState());
    final f =
        await repo.contactUs(subject: subject, type: type, message: message);
    f.fold(
      (l) => emit(ErrorContactUsState(l)),
      (r) => emit(SuccessContactUsState(r.message)),
    );
  }
}
