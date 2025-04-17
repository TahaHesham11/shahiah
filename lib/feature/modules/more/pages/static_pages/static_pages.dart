part of '../../more_imports.dart';

class StaticPagesScreen extends StatelessWidget {
  final SettingsStatus page;

  const StaticPagesScreen({super.key, required this.page});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocProvider(
        create: (context) => di<StaticPagesCubit>()..getSetting(page),
        child: BlocBuilder<StaticPagesCubit, StaticPagesState>(
          builder: (context, state) {
            final cubit = StaticPagesCubit.of(context);
            return Scaffold(
              appBar: AppBar(
                backgroundColor: AppColors.kPrimary,
                leading: IconButton(
                  icon: const Icon(Icons.arrow_back_ios, color: AppColors.kWhite),
                  onPressed: () => Navigator.pop(context),
                ),
                title: AppText(
                  (() {
                    switch (page) {
                      case SettingsStatus.about_us:
                        return 'who_we_are'.tr;
                      case SettingsStatus.terms:
                        return 'Terms & Conditions'.tr;
                      case SettingsStatus.privacy:
                        return 'Privacy Policy'.tr;
                      default:
                        return '';
                    }
                  }()),
                  size: 16,
                  color: AppColors.kWhite,
                  weight: FontWeight.w700,
                ),
              ),
              body: StateConditionalBuilder(
                loadingCondition: state is LoadingAboutUsState,
                errorCondition: state is ErrorAboutUsState,
                errorBuilder: (context) {
                  if (state is ErrorAboutUsState) {
                    return ErrorStateWidget(errorMessage: state.message, onRefresh: () => cubit.getSetting(page));
                  }
                  return ErrorStateWidget(onRefresh: () => cubit.getSetting(page));
                },
                loadingBuilder: (context) => const AppLoader(),
                fallback: (context) => SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      if (page.name == SettingsStatus.about_us.name) ...[
                        SvgPicture.asset(AppImages.whoWeAreSvg, width: 265, height: 257),
                        46.sbH,
                      ],
                      if (cubit.model?.data?.isEmpty ?? true)
                        const Center(child: AppText('No data available', size: 16, color: AppColors.kBlack))
                      else
                        Html(data: cubit.model?.data?.first.value ?? ''),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
