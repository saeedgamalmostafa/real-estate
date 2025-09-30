import 'package:easy_localization/easy_localization.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_base/src/config/language/locale_keys.g.dart';
import 'package:flutter_base/src/config/res/app_sizes.dart';
import 'package:flutter_base/src/config/res/assets.gen.dart';
import 'package:flutter_base/src/config/res/color_manager.dart';
import 'package:flutter_base/src/config/res/constants_manager.dart';
import 'package:flutter_base/src/core/extensions/sheet.dart';
import 'package:flutter_base/src/core/extensions/text_style_extensions.dart';
import 'package:flutter_base/src/core/shared/base_state.dart';
import 'package:flutter_base/src/core/shared/cubits/user_cubit/user_cubit.dart';
import 'package:flutter_base/src/core/widgets/default_bottom_sheet.dart';
import 'package:flutter_base/src/features/map/presentation/imports/presentaion_imports.dart';
import 'package:flutter_base/src/features/more/presentation/imports/presentaion_imports.dart';
import 'package:flutter_base/src/features/real_estate/presentation/imports/presentaion_imports.dart';
import 'package:flutter_base/src/features/reports/presentation/imports/presentation_imports.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/widgets/custom_loading.dart';
import '../../domain/imports/domain_imports.dart';

part '../cubit/home_cubit.dart';
part '../cubit/home_state.dart';
part '../screens/home_screen.dart';
part '../widgets/home_body.dart';
part '../widgets/nav_bar_item_widget.dart';
