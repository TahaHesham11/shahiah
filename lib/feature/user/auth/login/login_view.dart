part of 'login_imports.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.kScaffoldBg,
      extendBody: true,
      resizeToAvoidBottomInset: false,
      body: BlocProvider(
        create: (context) => di<LoginCubit>(),
        child: BlocConsumer<LoginCubit, LoginState>(
          listener: (context, state) {
            if (state is SuccessLoginState) NamedNavigatorImpl.push(const LayoutScreen(), clean: true);
            if (state is ErrorLoginState) showErrorToastNormal(state.message);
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
                    Center(child: Image.asset(AppImages.logo, height: 115.w, width: 115.w, fit: BoxFit.contain)),
                    Form(
                      key: cubit.formKey,
                      child: Column(
                        children: [
                          const WelcomeWidget(),
                          CustomTextField(
                            hint: 'enter_phone'.tr,
                            label: 'phone'.tr,
                            type: TextInputType.phone,
                            controller: cubit.phone,
                            validation: AppValidators.phone,
                          ),
                          12.sbH,
                          CustomTextField(
                            hint: 'enter_password'.tr,
                            label: 'password'.tr,
                            type: TextInputType.visiblePassword,
                            isPassword: true,
                            controller: cubit.password,
                            validation: AppValidators.password,
                          ),
                          6.sbH,
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              GestureDetector(
                                onTap: () => NamedNavigatorImpl.push(const ForgetPasswordView()),
                                child: AppText(
                                  'forget_password'.tr,
                                  underLintText: true,
                                  color: AppColors.kPrimary,
                                  weight: FontWeight.w400,
                                  size: 12.sp,
                                ),
                              ),
                            ],
                          ),
                          32.sbH,
                          CustomBtn(
                            text: 'login'.tr,
                            loading: state is LoadingLoginState,
                            onPressed: () => cubit.login(),
                          ),
                          18.sbH,
                          GestureDetector(
                            onTap: () => NamedNavigatorImpl.push(const SignUpView()),
                            child: AppText('creat new account'.tr,
                                color: AppColors.textColor, weight: FontWeight.w400, size: 14),
                          ),
                          18.sbH,
                          GestureDetector(
                            onTap: () => NamedNavigatorImpl.push(const LayoutScreen()),
                            child: AppText('guest view'.tr, color: AppColors.kRed, weight: FontWeight.w400, size: 22),
                          ),
                          18.sbH,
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
