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
    selectedMessageType = DropContactModel(
      id: 0,
      value: 0,
      nameAr: '',
      nameEn: '',
    );
  }

  DropContactModel selectedMessageType = DropContactModel(
    id: 0,
    nameAr: 'نوع الرسالة',
    nameEn: '',
    value: 0,
  );
  final List<DropContactModel> messageType = [
    DropContactModel(id: 1, nameAr: 'شكوى', nameEn: 'complaint', value: 1),
    DropContactModel(id: 2, nameAr: 'استفسار', nameEn: 'inquiry', value: 2),
    DropContactModel(id: 3, nameAr: 'أخرى', nameEn: 'other', value: 3),
  ];

  void selectMessageType(DropContactModel value) {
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

class DropContactModel {
  final int id;
  final String nameAr;
  final String nameEn;
  final int value;

  DropContactModel({
    required this.id,
    required this.nameAr,
    required this.nameEn,
    required this.value,
  });
}
