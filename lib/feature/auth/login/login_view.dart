part of 'login_imports.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> with TickerProviderStateMixin {
  late TabController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TabController(length: 2, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.kScaffoldBg,
      extendBody: true,
      resizeToAvoidBottomInset: false,
      body: BlocProvider(
        create: (context) => di<LoginCubit>()..init(_controller),
        child: BlocConsumer<LoginCubit, LoginState>(
          listener: (context, state) {
            if (state is SuccessLoginState) NamedNavigatorImpl.push(const LayoutScreen(), clean: true);
            if (state is ErrorLoginState) showErrorToast(state.message);
          },
          builder: (context, state) {
            // final cubit = LoginCubit.of(context);
            return Container(
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 64),
              decoration: const BoxDecoration(
                color: AppColors.kWhite,
                borderRadius: BorderRadius.all(Radius.circular(24)),
              ),
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Center(child: Image.asset(AppImages.logo, height: 115.w, width: 115.w, fit: BoxFit.contain)),
                    18.sbH,
                    const LoginTabBarWidget(),
                    35.sbH,
                    const WelcomeWidget(),
                    43.sbH,
                    SizedBox(
                      height: context.height * 0.5,
                      child: TabBarView(
                        controller: _controller,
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
            );
          },
        ),
      ),
    );
  }
}
