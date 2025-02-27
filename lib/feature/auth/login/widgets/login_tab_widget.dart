part of '../login_imports.dart';

class LoginTabBarWidget extends StatelessWidget {
  const LoginTabBarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LoginCubit, LoginState>(
      builder: (context, state) {
        final cubit = LoginCubit.of(context);
        return Container(
          height: 56,
          width: context.width,
          margin: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: AppColors.kPrimary),
          ),
          child: TabBar(
            controller: cubit.controller,
            indicator: BoxDecoration(color: AppColors.kPrimary, borderRadius: BorderRadius.circular(8)),
            labelColor: Colors.white,
            unselectedLabelColor: AppColors.kPrimary,
            dividerColor: Colors.transparent,
            padding: EdgeInsets.zero,
            indicatorPadding: EdgeInsets.zero,
            labelPadding: EdgeInsets.zero,
            onTap: (index) {
              cubit.controller.animateTo(index);
            },
            tabs: [
              SizedBox(
                height: 56,
                child: Center(
                  child: AppText(
                    'user'.tr(),
                    color: cubit.controller.index == 0 ? AppColors.kWhite : AppColors.kPrimary,
                  ),
                ),
              ),
              SizedBox(
                height: 56,
                child: Center(
                  child: AppText(
                    'Productive family'.tr(),
                    color: cubit.controller.index == 1 ? AppColors.kWhite : AppColors.kPrimary,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
