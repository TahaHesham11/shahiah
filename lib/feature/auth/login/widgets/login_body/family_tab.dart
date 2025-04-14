part of '../../login_imports.dart';

class FamilyTab extends StatelessWidget {
  const FamilyTab({super.key});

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
              Align(
                alignment: AlignmentDirectional.topStart,
                child: CustomTextButton(
                  'Forgot password ?'.tr,
                  color: AppColors.kPrimary,
                  onPressed: () =>
                      NamedNavigatorImpl.push(const ForgetPasswordView()),
                ),
              ),
              CustomBtn(
                text: 'login'.tr,
                // loading: state is LoadingLoginState,
                onPressed: () {
                  cubit.login();
                },
              ),
              CustomTextButton(
                'Create a new account'.tr,
                onPressed: () => NamedNavigatorImpl.push(FamilyRegisterView()),
              ),
            ],
          ),
        );
      },
    );
  }
}
