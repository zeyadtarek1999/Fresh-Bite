import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freshBakes/app.dart';
import 'package:freshBakes/core/utils/app_colors.dart';
import 'package:freshBakes/features/profile/presentation/manager/profile_cubit.dart';
import 'package:freshBakes/injection_container.dart';
import 'package:freshBakes/shared_widgets/custom_app_bar/custom_app_bar.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:freshBakes/generated/locale_keys.g.dart';

class TermsAndConditionsScreen extends StatefulWidget {
  const TermsAndConditionsScreen({Key? key}) : super(key: key);

  @override
  State<TermsAndConditionsScreen> createState() => _TermsAndConditionsScreenState();
}

class _TermsAndConditionsScreenState extends State<TermsAndConditionsScreen> {
  @override
  void initState() {
    super.initState();

    final locale = EasyLocalization.of(navigatorKey.currentState!.context)!.locale.languageCode;
    getIt<ProfileCubit>().loadTerms(locale);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: LocaleKeys.termsAndConditions.tr(),
        onBackPressed: () => Navigator.pop(context),
      ),
      body: Padding(
        padding: EdgeInsets.all(16.w),
        child: BlocBuilder<ProfileCubit, ProfileState>(
          builder: (context, state) {
            if (state is TermsLoading) {
              return Center(child: CircularProgressIndicator(color: AppColors.mainColor));
            }

            if (state is TermsLoaded) {
              return SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      state.terms.title,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: AppColors.mainColor,
                        fontWeight: FontWeight.bold,
                        fontSize: 18.sp,
                      ),
                    ),
                    SizedBox(height: 20.h),

                    HtmlWidget(
                      state.terms.content,
                    ),

                    SizedBox(height: 30.h),
                  ],
                ),
              );
            }

            return SizedBox();
          },
        ),
      ),
    );
  }
}
