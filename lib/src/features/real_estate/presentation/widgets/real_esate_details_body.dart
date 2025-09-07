part of '../imports/presentaion_imports.dart';

class RealEsateDetailsBody extends StatefulWidget {
  const RealEsateDetailsBody({super.key});

  @override
  State<RealEsateDetailsBody> createState() => _RealEsateDetailsBodyState();
}

class _RealEsateDetailsBodyState extends State<RealEsateDetailsBody> {
  final List<String> _types = const ['شقة', 'فيلا', 'بيت', 'أرض', 'استراحة'];
  String? _selectedType;

  Future<List<String>> _loadTypes(String filter) async {
    // simulate small delay; filter the list
    await Future<void>.delayed(const Duration(milliseconds: 150));
    if (filter.isEmpty) return _types;
    return _types.where((e) => e.contains(filter)).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        spacing: 10.sp,
        children: [
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10.r),
              color: AppColors.primary,
            ),
            height: 30.h,
            child: Row(
              spacing: 6.sp,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.home_work_outlined, color: AppColors.white),
                Text(LocaleKeys.propertyInformation,
                    style: const TextStyle(color: AppColors.white).medium.s16)
              ],
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                spacing: 10.sp,
                children: [
                  ContainerWidget(
                    child: DefaultDropDownField<String>(
                      label: LocaleKeys.propertyName,
                      hint: LocaleKeys.propertyName,
                      dropDownType: DropDownType.menu,
                      selectedItem: _selectedType,
                      onChanged: (v) => setState(() => _selectedType = v),
                      itemAsString: (v) => v ?? '',
                      asyncItems: (f) => _loadTypes(f),
                      suffixIcon: const Icon(
                        Icons.arrow_drop_down,
                        color: AppColors.primary,
                      ),
                      validator: (v) => Validators.validateDropDown(v),
                    ),
                  ),
                  ContainerWidget(
                    child: Column(
                      spacing: 16.sp,
                      children: [
                        Row(
                          spacing: 8.sp,
                          children: [
                            Expanded(
                              child: DefaultDropDownField<String>(
                                label: LocaleKeys.region,
                                hint: LocaleKeys.region,
                                dropDownType: DropDownType.menu,
                                selectedItem: _selectedType,
                                onChanged: (v) =>
                                    setState(() => _selectedType = v),
                                itemAsString: (v) => v ?? '',
                                asyncItems: _loadTypes,
                                suffixIcon: const Icon(
                                  Icons.arrow_drop_down,
                                  color: AppColors.secondary,
                                ),
                                validator: (v) =>
                                    Validators.validateDropDown(v),
                              ),
                            ),
                            Expanded(
                              child: DefaultDropDownField<String>(
                                label: LocaleKeys.city,
                                hint: LocaleKeys.city,
                                dropDownType: DropDownType.menu,
                                selectedItem: _selectedType,
                                onChanged: (v) =>
                                    setState(() => _selectedType = v),
                                itemAsString: (v) => v ?? '',
                                asyncItems: _loadTypes,
                                suffixIcon: const Icon(
                                  Icons.arrow_drop_down,
                                  color: AppColors.secondary,
                                ),
                                validator: (v) =>
                                    Validators.validateDropDown(v),
                              ),
                            ),
                          ],
                        ),
                        Row(
                          spacing: 8.sp,
                          children: [
                            Expanded(
                              child: DefaultDropDownField<String>(
                                label: LocaleKeys.district,
                                hint: LocaleKeys.district,
                                dropDownType: DropDownType.menu,
                                selectedItem: _selectedType,
                                onChanged: (v) =>
                                    setState(() => _selectedType = v),
                                itemAsString: (v) => v ?? '',
                                asyncItems: _loadTypes,
                                suffixIcon: const Icon(
                                  Icons.arrow_drop_down,
                                  color: AppColors.secondary,
                                ),
                                validator: (v) =>
                                    Validators.validateDropDown(v),
                              ),
                            ),
                            Expanded(
                              child: DefaultDropDownField<String>(
                                label: LocaleKeys.propertyType,
                                hint: LocaleKeys.propertyType,
                                dropDownType: DropDownType.menu,
                                selectedItem: _selectedType,
                                onChanged: (v) =>
                                    setState(() => _selectedType = v),
                                itemAsString: (v) => v ?? '',
                                asyncItems: _loadTypes,
                                suffixIcon: const Icon(
                                  Icons.arrow_drop_down,
                                  color: AppColors.secondary,
                                ),
                                validator: (v) =>
                                    Validators.validateDropDown(v),
                              ),
                            ),
                          ],
                        ),
                        Row(
                          spacing: 8.sp,
                          children: [
                            Expanded(
                              child: DefaultDropDownField<String>(
                                label: LocaleKeys.ownershipType,
                                hint: LocaleKeys.ownershipType,
                                dropDownType: DropDownType.menu,
                                selectedItem: _selectedType,
                                onChanged: (v) =>
                                    setState(() => _selectedType = v),
                                itemAsString: (v) => v ?? '',
                                asyncItems: _loadTypes,
                                suffixIcon: const Icon(
                                  Icons.arrow_drop_down,
                                  color: AppColors.secondary,
                                ),
                                validator: (v) =>
                                    Validators.validateDropDown(v),
                              ),
                            ),
                            Expanded(
                              child: DefaultDropDownField<String>(
                                label:
                                    '${LocaleKeys.area} (${LocaleKeys.squareMeter})',
                                hint: LocaleKeys.area,
                                dropDownType: DropDownType.menu,
                                selectedItem: _selectedType,
                                onChanged: (v) =>
                                    setState(() => _selectedType = v),
                                itemAsString: (v) => v ?? '',
                                asyncItems: _loadTypes,
                                suffixIcon: const Icon(
                                  Icons.arrow_drop_down,
                                  color: AppColors.secondary,
                                ),
                                validator: (v) =>
                                    Validators.validateDropDown(v),
                              ),
                            ),
                          ],
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          spacing: 8.sp,
                          children: [
                            Expanded(
                              child: DefaultDropDownField<String>(
                                label: LocaleKeys.propertyFacing,
                                hint: LocaleKeys.propertyFacing,
                                dropDownType: DropDownType.menu,
                                selectedItem: _selectedType,
                                onChanged: (v) =>
                                    setState(() => _selectedType = v),
                                itemAsString: (v) => v ?? '',
                                asyncItems: _loadTypes,
                                suffixIcon: const Icon(
                                  Icons.arrow_drop_down,
                                  color: AppColors.secondary,
                                ),
                                validator: (v) =>
                                    Validators.validateDropDown(v),
                              ),
                            ),
                            Expanded(
                              child: DefaultTextField(
                                title: LocaleKeys.entryStatus,
                                label: LocaleKeys.entryStatus,
                              ),
                            ),
                          ],
                        ),
                        DefaultDropDownField<String>(
                          label: LocaleKeys.numberOfStreets,
                          hint: LocaleKeys.numberOfStreets,
                          dropDownType: DropDownType.menu,
                          selectedItem: _selectedType,
                          onChanged: (v) => setState(() => _selectedType = v),
                          itemAsString: (v) => v ?? '',
                          asyncItems: _loadTypes,
                          suffixIcon: const Icon(
                            Icons.arrow_drop_down,
                            color: AppColors.primary,
                          ),
                          validator: (v) => Validators.validateDropDown(v),
                        ),
                      ],
                    ),
                  ),
                  ContainerWidget(
                    child: Column(
                      spacing: 16.sp,
                      children: [
                        Row(
                          spacing: 8.sp,
                          children: [
                            Expanded(
                              child: DefaultDropDownField<String>(
                                label:
                                    '${LocaleKeys.streetWidth} 1 (${LocaleKeys.squareMeter})',
                                hint: LocaleKeys.streetWidth,
                                dropDownType: DropDownType.menu,
                                selectedItem: _selectedType,
                                onChanged: (v) =>
                                    setState(() => _selectedType = v),
                                itemAsString: (v) => v ?? '',
                                asyncItems: _loadTypes,
                                suffixIcon: const Icon(
                                  Icons.arrow_drop_down,
                                  color: AppColors.secondary,
                                ),
                                validator: (v) =>
                                    Validators.validateDropDown(v),
                              ),
                            ),
                            Expanded(
                              child: DefaultDropDownField<String>(
                                label:
                                    '${LocaleKeys.streetWidth} 2 (${LocaleKeys.squareMeter})',
                                hint: LocaleKeys.streetWidth,
                                dropDownType: DropDownType.menu,
                                selectedItem: _selectedType,
                                onChanged: (v) =>
                                    setState(() => _selectedType = v),
                                itemAsString: (v) => v ?? '',
                                asyncItems: _loadTypes,
                                suffixIcon: const Icon(
                                  Icons.arrow_drop_down,
                                  color: AppColors.secondary,
                                ),
                                validator: (v) =>
                                    Validators.validateDropDown(v),
                              ),
                            ),
                          ],
                        ),
                        Row(
                          spacing: 8.sp,
                          children: [
                            Expanded(
                              child: DefaultDropDownField<String>(
                                label: LocaleKeys.annualIncome,
                                hint: LocaleKeys.annualIncome,
                                dropDownType: DropDownType.menu,
                                selectedItem: _selectedType,
                                onChanged: (v) =>
                                    setState(() => _selectedType = v),
                                itemAsString: (v) => v ?? '',
                                asyncItems: _loadTypes,
                                suffixIcon: const Icon(
                                  Icons.arrow_drop_down,
                                  color: AppColors.secondary,
                                ),
                                validator: (v) =>
                                    Validators.validateDropDown(v),
                              ),
                            ),
                            Expanded(
                              child: DefaultTextField(
                                title: LocaleKeys.propertyPrice,
                                label: LocaleKeys.propertyPrice,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  ContainerWidget(
                      child: DefaultTextField(
                    inputType: TextInputType.multiline,
                    title: LocaleKeys.description,
                    label: LocaleKeys.description,
                    maxLines: 3,
                  )),
                  ContainerWidget(
                      child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        spacing: 8.sp,
                        children: [
                          Text(
                            LocaleKeys.attachments,
                            style: const TextStyle(color: AppColors.primary)
                                .medium
                                .s12,
                          ),
                          Expanded(
                            child: Container(
                              height: 1.50.h, // height of the line
                              color: Colors.grey.shade300,
                            ),
                          )
                        ],
                      ),
                    ],
                  )),

                  // propertyImages
                  PickFilesWidget<RealEstateCubit, RealEstateState>(
                    title: LocaleKeys.propertyImages,
                    margin: EdgeInsets.zero,
                    buttonTitle: LocaleKeys.attachImages,
                    allowMultiple: true,
                    multiImageSelector: (state) => state.propertyImages,
                    onTap: () => context
                        .read<RealEstateCubit>()
                        .pickImages(ImageType.propertyImage),
                    onRemoveImage: (image) => context
                        .read<RealEstateCubit>()
                        .removeImage(image, ImageType.propertyImage),
                  ),

                  // approvedPlan file
                  PickFilesWidget<RealEstateCubit, RealEstateState>(
                    title: LocaleKeys.approvedPlan,
                    margin: EdgeInsets.zero,
                    buttonTitle: LocaleKeys.attachTheFile,
                    allowMultiple: false,
                    singleFileSelector: (state) => state.approvedPlanFile,
                    onTap: () => context
                        .read<RealEstateCubit>()
                        .pickFile(FileType.approvedPlan),
                    onRemoveFile: (file) => context
                        .read<RealEstateCubit>()
                        .removeFile(FileType.approvedPlan),
                  ),

                  // propertyMap file
                  PickFilesWidget<RealEstateCubit, RealEstateState>(
                    title: LocaleKeys.propertyMap,
                    margin: EdgeInsets.zero,
                    buttonTitle: LocaleKeys.attachTheFile,
                    allowMultiple: false,
                    singleFileSelector: (state) => state.propertyMapFile,
                    onTap: () => context
                        .read<RealEstateCubit>()
                        .pickFile(FileType.propertyMap),
                    onRemoveFile: (file) => context
                        .read<RealEstateCubit>()
                        .removeFile(FileType.propertyMap),
                  ),

                  // Aerial Images
                  PickFilesWidget<RealEstateCubit, RealEstateState>(
                    title: LocaleKeys.aerialPhoto,
                    margin: EdgeInsets.zero,
                    buttonTitle: LocaleKeys.attachImages,
                    allowMultiple: true,
                    multiImageSelector: (state) => state.aerialImages,
                    onTap: () => context
                        .read<RealEstateCubit>()
                        .pickImages(ImageType.aerialPhoto),
                    onRemoveImage: (image) => context
                        .read<RealEstateCubit>()
                        .removeImage(image, ImageType.aerialPhoto),
                  ), // other file
                  PickFilesWidget<RealEstateCubit, RealEstateState>(
                    title: LocaleKeys.otherAttachments,
                    margin: EdgeInsets.zero,
                    buttonTitle: LocaleKeys.attach,
                    allowMultiple: false,
                    singleFileSelector: (state) => state.otherFile,
                    onTap: () => context
                        .read<RealEstateCubit>()
                        .pickFile(FileType.other),
                    onRemoveFile: (file) => context
                        .read<RealEstateCubit>()
                        .removeFile(FileType.other),
                  ),
                ],
              ),
            ),
          ),
          LoadingButton(
            onTap: () {
              Go.back();
            },
            title: LocaleKeys.save,
          )
        ],
      ),
    );
  }
}

class ContainerWidget extends StatelessWidget {
  final Widget child;
  final Color color;
  final double? height;

  const ContainerWidget(
      {super.key, required this.child, this.color = Colors.white, this.height});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: double.infinity,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: Padding(
        padding: EdgeInsets.all(16.h),
        child: child,
      ),
    );
  }
}
