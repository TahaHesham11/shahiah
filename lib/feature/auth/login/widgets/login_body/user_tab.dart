part of '../../login_imports.dart';

class UserTab extends StatelessWidget {
  const UserTab({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LoginCubit, LoginState>(
      builder: (context, state) {
        final cubit = LoginCubit.of(context);
        return SingleChildScrollView(
          physics: const NeverScrollableScrollPhysics(),
          child: Column(
            children: [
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
                    onTap: () =>
                        NamedNavigatorImpl.push(const ForgetPasswordView()),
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
                onPressed: () {
                  cubit.login();
                },
              ),

              15.sbH,
              GestureDetector(
                onTap: () => NamedNavigatorImpl.push(const SignUpView()),
                child: AppText('create new account'.tr,
                    color: AppColors.textColor,
                    weight: FontWeight.w400,
                    size: 14.sp),
              ),
              18.sbH,
              GestureDetector(
                onTap: () => NamedNavigatorImpl.push(const LayoutScreen()),
                child: AppText('الدخول كزائر',
                    color: AppColors.kPrimary,
                    weight: FontWeight.w400,
                    size: 14.sp),
              ),
              22.sbH,
              // GestureDetector(
              //   onTap: () => NamedNavigatorImpl.push(const LayoutScreen()),
              //   child: AppText('guest view'.tr, color: AppColors.kRed, weight: FontWeight.w400, size: 22),
              // ),
              // 18.sbH,
            ],
          ),
        );
      },
    );
  }
}
