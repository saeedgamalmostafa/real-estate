import 'package:flutter/material.dart';
import 'package:flutter_base/src/features/converted_links/data/models/converted_link_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_base/src/config/language/locale_keys.g.dart';
import 'package:flutter_base/src/features/converted_links/presentation/cubit/converted_links_cubit.dart';
import 'package:flutter_base/src/features/converted_links/presentation/widgets/converted_link_card.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../config/res/constants_manager.dart';
import '../../../../core/extensions/global_scaffold.dart';
import '../cubit/converted_links_state.dart';

class ConvertedLinksScreen extends StatefulWidget {
  const ConvertedLinksScreen({Key? key}) : super(key: key);

  @override
  _ConvertedLinksScreenState createState() => _ConvertedLinksScreenState();
}

class _ConvertedLinksScreenState extends State<ConvertedLinksScreen> {
  get ustomLoading => null;

  @override
  void initState() {
    super.initState();
    // Load converted links when the screen initializes
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<ConvertedLinksCubit>()..loadConvertedLinks(),
      child: Scaffold(
        appBar: const MainAppBar(canBack: true),
        body: BlocBuilder<ConvertedLinksCubit, ConvertedLinksState>(
          builder: (context, state) {
            if (state is ConvertedLinksLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is ConvertedLinksError) {
              return Center(
                child: Text(
                  state.message,
                  style: TextStyle(fontSize: 16.sp, color: Colors.red),
                ),
              );
            } else if (state is ConvertedLinksLoaded) {
              if (state.links.isEmpty) {
                return Center(
                  child: Text(
                    'No converted links found',
                    style: TextStyle(fontSize: 16.sp),
                  ),
                );
              }
              return _buildGrid(state.links);
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }

  Widget _buildGrid(List<ConvertedLinkModel> links) {
    return GridView.builder(
      padding: EdgeInsets.all(16.r),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16.w,
        mainAxisSpacing: 16.h,
        childAspectRatio: 0.8,
      ),
      itemCount: links.length,
      itemBuilder: (context, index) {
        final link = links[index];
        return ConvertedLinkCard(
          link: link,
          onAddPressed: () {
            // Handle add button press
            // You can navigate to add property screen with the location data
            // Navigator.push(
            //   context,
            //   MaterialPageRoute(
            //     builder: (context) => AddPropertyScreen(
            //       initialLocation: LatLng(link.lat ?? 0, link.lng ?? 0),
            //     ),
            //   ),
            // );
          },
        );
      },
    );
  }
}
