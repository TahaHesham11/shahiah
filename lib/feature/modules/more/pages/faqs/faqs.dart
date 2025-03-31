part of '../../more_imports.dart';

class Faqs extends StatelessWidget {
  const Faqs({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.kPrimary,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: AppColors.kWhite),
          onPressed: () => Navigator.pop(context),
        ),
        title: AppText('FAQs'.tr, size: 16, color: AppColors.kWhite, weight: FontWeight.w700),
      ),
      body: BlocProvider(
        create: (context) => di<FaqsCubit>()..getFaqs(),
        child: BlocBuilder<FaqsCubit, FaqsState>(
          builder: (context, state) {
            final cubit = FaqsCubit.of(context);
            return Container(
              margin: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.kPrimaryWithOpacity,
                borderRadius: BorderRadius.all(Radius.circular(20.r)),
              ),
              child: StateConditionalBuilder(
                loadingCondition: state is LoadingFaqsState,
                errorCondition: state is ErrorFaqsState,
                errorBuilder: (context) => const ErrorStateWidget(),
                loadingBuilder: (context) => const AppLoader(),
                fallback: (context) => ListView.separated(
                  separatorBuilder: (_, i) => const Divider(color: AppColors.textColor),
                  padding: const EdgeInsets.all(16),
                  itemCount: cubit.faqs!.data!.length,
                  itemBuilder: (context, index) {
                    final model = cubit.faqs!.data![index];
                    return EasyFaq(
                      question: model.question!,
                      answer: model.answer!,
                      anserTextStyle: const TextStyle(
                        fontWeight: FontWeight.w400,
                        fontSize: 14,
                        color: AppColors.textColor4,
                        fontFamily: AppStrings.font,
                      ),
                      questionTextStyle: const TextStyle(
                        fontWeight: FontWeight.w400,
                        fontSize: 16,
                        color: AppColors.kPrimary,
                        fontFamily: AppStrings.font,
                      ),
                      collapsedIcon: SvgPicture.asset(AppImages.collapsedIcon),
                      expandedIcon: SvgPicture.asset(AppImages.expandedIcon),
                    );
                  },
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
