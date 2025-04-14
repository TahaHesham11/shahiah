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
            if (state is SuccessLoginState) {
              NamedNavigatorImpl.push(const LayoutScreen(), clean: true);
            }
            if (state is ErrorLoginState) {
              showErrorToast(NamedNavigatorImpl.context, msg: state.message);
            }
          },
          builder: (context, state) {
            final cubit = LoginCubit.of(context);
            return Container(
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 64),
              decoration: const BoxDecoration(
                color: AppColors.kWhite,
                borderRadius: BorderRadius.all(Radius.circular(24)),
              ),
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.all(16),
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
                            height: context.height * 0.5,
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
