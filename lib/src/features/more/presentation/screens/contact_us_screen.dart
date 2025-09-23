part of '../imports/presentaion_imports.dart';

class ContactUsScreen extends StatelessWidget {
  const ContactUsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<MoreCubit>()..getSocialMedia(),
      child: const _ContactUsScreen(),
    );
  }
}

class _ContactUsScreen extends StatelessWidget {
  const _ContactUsScreen();

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      appBar: MainAppBar(canBack: true),
      body: ContactUsScreenBody(),
    );
  }
}

class ContactUsScreenBody extends StatelessWidget {
  const ContactUsScreenBody({super.key});

  Future<void> _launchURL(String url) async {
    if (await canLaunchUrlString(url)) {
      await launchUrlString(
        url,
        mode: LaunchMode.externalApplication,
      );
    } else {
      // if (context.mounted) {
      //   ScaffoldMessenger.of(context).showSnackBar(
      //     SnackBar(content: Text('Could not launch $url')),
      //   );
      // }
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MoreCubit, MoreState>(
      builder: (context, state) {
        return SingleChildScrollView(
          padding: EdgeInsets.all(16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 16.h,
            children: [
              HeaderContinerWidget(
                  icon: AppAssets.icons.phone.svg(color: Colors.white),
                  titleSize: 16,
                  title: LocaleKeys.contactUs),
              // Contact Form
              const ContactUsForm(),

              // Submit Button
              LoadingButton(
                onTap: () {
                  // Handle form submission
                },
                title: LocaleKeys.send,
              ),

              // Social Media Section
              if (state.baseStatus == BaseStatus.loading)
                const Center(child: CircularProgressIndicator())
              else if (state.baseStatus == BaseStatus.error)
                Center(
                  child: Text(
                    state.errorMessage ?? 'Failed to load social media links',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Theme.of(context).colorScheme.error,
                        ),
                  ),
                )
              else if (state.socialMediaList.isNotEmpty) ...[
                // Text(
                //   'Find us on social media:',
                //   style: Theme.of(context).textTheme.titleMedium,
                // ),
                SizedBox(
                  height: 60,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Builder(
                        builder: (context) {
                          state.socialMediaList.removeWhere((element) => element.isSocial == false);
                          return ListView.builder(
                            shrinkWrap: true,
                            scrollDirection: Axis.horizontal,
                            itemCount: state.socialMediaList.length,
                            itemBuilder: (context, index) {
                              final social = state.socialMediaList[index];
                              return Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                                child: InkWell(
                                  onTap: () => LauncherHelper.launchURL(url: social.url),
                                  child: CircleAvatar(
                                    radius: 25.r,
                                    child: CachedImage(
                                      borderColor: AppColors.primary,
                                      borderWidth: 0,
                                      borderRadius: BorderRadius.circular(30.r),
                                      url: social.img,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                              );
                            },
                          );
                        }
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}

class ContactUsForm extends StatelessWidget {
  const ContactUsForm({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 12.h,
      children: [
        // Text(
        //   LocaleKeys.contactUsMessage,
        //   style: Theme.of(context).textTheme.bodyLarge,
        // ),
        // Gap(16.h),
        DefaultTextField(
          inputType: TextInputType.name,
          title: LocaleKeys.name,
          prefixIcon: AppAssets.icons.perosnGreen.image(scale: 5, height: 20.h,color: AppColors.primary),
        ),
        DefaultTextField(
          inputType: TextInputType.emailAddress,
          title: LocaleKeys.email,
          prefixIcon: AppAssets.icons.email.svg(color: AppColors.primary).paddingAll(8.w),
        ),
        DefaultTextField(
          title: LocaleKeys.message,
          inputType: TextInputType.multiline,
          maxLines: 4,
        ),
      ],
    );
  }
}
