part of '../../more_imports.dart';

class StaticPagesScreen extends StatelessWidget {
  final StaticPages page;

  const StaticPagesScreen({super.key, required this.page});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocProvider(
        create: (context) => di<StaticPagesCubit>()..getStaticPages(page.value),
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
                  cubit.data?.title ?? '',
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
                    return ErrorStateWidget(
                        errorMessage: state.message, onRefresh: () => cubit.getStaticPages(page.value));
                  }
                  return ErrorStateWidget(onRefresh: () => cubit.getStaticPages(page.value));
                },
                loadingBuilder: (context) => const AppLoader(),
                fallback: (context) => SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      if (page.name == StaticPages.about.name) ...[
                        SvgPicture.asset(AppImages.whoWeAreSvg, width: 265, height: 257),
                        46.sbH,
                      ],
                      Html(data: cubit.data?.contentHtml ?? ''),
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
