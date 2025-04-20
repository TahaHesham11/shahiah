part of 'login_imports.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>
    with TickerProviderStateMixin {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.kScaffoldBg,
      extendBody: true,
      resizeToAvoidBottomInset: false,
      body: BlocProvider(
        create: (context) =>
        di<LoginCubit>()..init(TabController(length: 2, vsync: this)),
        child: BlocConsumer<LoginCubit, LoginState>(
          listener: (context, state) {
            if (state is SuccessLoginState)
              NamedNavigatorImpl.push(const LayoutScreen(), clean: true);
            if (state is ErrorLoginState) showErrorToastNormal(state.message);
          },
          builder: (context, state) {
            final cubit = LoginCubit.of(context);
            return Container(
              margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 64.h),
              decoration: BoxDecoration(
                color: AppColors.kWhite,
                borderRadius: BorderRadius.all(Radius.circular(24.r)),
              ),
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: EdgeInsets.all(16.r),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Center(
                        child: Image.asset(AppImages.logo,
                            height: 115.w, width: 115.w, fit: BoxFit.contain)),
                    18.sbH,
                    const LoginTabBarWidget(),
                    12.sbH,
                    Form(
                      key: cubit.formKey,
                      child: Column(
                        children: [
                          const WelcomeWidget(),
                          SizedBox(
                            height: context.height * 0.6.h,
                            child: TabBarView(
                              controller: cubit.controller,
                              physics: const NeverScrollableScrollPhysics(),
                              children: const [
                                UserTab(),
                                FamilyTab(),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );


  }
}


// Scaffold(
// body: Container(
// margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 64.h),
// decoration: BoxDecoration(
// color: AppColors.kWhite,
// borderRadius: BorderRadius.all(Radius.circular(24.r)),
// ),
// child: Column(
// mainAxisAlignment: MainAxisAlignment.center,
// children: [
// Image.asset(AppImages.logVisitor),
// 15.sbH,
// const TitleText(
// title: 'يرجي تسجيل الدخول للمتابعة',
// color: AppColors.kBlack,
// ),
// 15.sbH,
// CustomBtn(
// text: 'تسجيل الدخول'.tr,
// onPressed: () {},
// ),
// 15.sbH,
// CustomBtn(
// text: 'انشاء جساب جديد'.tr,
// onPressed: () {},
// borderColor: AppColors.kPrimary,
// textColor: AppColors.kPrimary,
// color: AppColors.kScaffoldBg,
// ),
// ],
// ),
// ));