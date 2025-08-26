part of '../imports/presentaion_imports.dart';

class AddPropertyScreen extends StatelessWidget {
  const AddPropertyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const MainAppBar(),
      body: BlocProvider(
        create: (context) => sl<AddPropertyCubit>(),
        child: const AddPropertyBody(),
      ),
    );
  }
}

class AddPropertyBody extends StatefulWidget {
  const AddPropertyBody({super.key});

  @override
  State<AddPropertyBody> createState() => _AddPropertyBodyState();
}

class _AddPropertyBodyState extends State<AddPropertyBody> {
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
                const Icon(Icons.info, color: AppColors.white),
                Text('General informatin',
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
                    child: DefaultTextField(
                      title: LocaleKeys.propertyName,
                      label: LocaleKeys.propertyName,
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
                                child: DefaultTextField(
                              label:
                                  '${LocaleKeys.area} (${LocaleKeys.squareMeter})',
                              title: LocaleKeys.squareMeter,
                            )),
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
                      ],
                    ),
                  ),
                  const StreetForm(),
                  ContainerWidget(
                    child: Column(
                      spacing: 16.sp,
                      children: [
                        Row(
                          spacing: 8.sp,
                          children: [
                            Expanded(
                              child: DefaultTextField(
                                title: LocaleKeys.annualIncome,
                                label: LocaleKeys.annualIncome,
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
                  PickFilesWidget<AddPropertyCubit, AddPropertyState>(
                    title: LocaleKeys.propertyImages,
                    margin: EdgeInsets.zero,
                    buttonTitle: LocaleKeys.attachImages,
                    allowMultiple: true,
                    multiImageSelector: (state) => state.propertyImages,
                    onTap: () => context
                        .read<AddPropertyCubit>()
                        .pickImages(ImageType.propertyImage),
                    onRemoveImage: (image) => context
                        .read<AddPropertyCubit>()
                        .removeImage(image, ImageType.propertyImage),
                  ),

                  // approvedPlan file
                  PickFilesWidget<AddPropertyCubit, AddPropertyState>(
                    title: LocaleKeys.approvedPlan,
                    margin: EdgeInsets.zero,
                    buttonTitle: LocaleKeys.attachTheFile,
                    allowMultiple: false,
                    singleFileSelector: (state) => state.approvedPlanFile,
                    onTap: () => context
                        .read<AddPropertyCubit>()
                        .pickFile(FileType.approvedPlan),
                    onRemoveFile: (file) => context
                        .read<AddPropertyCubit>()
                        .removeFile(FileType.approvedPlan),
                  ),

                  // propertyMap file
                  PickFilesWidget<AddPropertyCubit, AddPropertyState>(
                    title: LocaleKeys.propertyMap,
                    margin: EdgeInsets.zero,
                    buttonTitle: LocaleKeys.attachTheFile,
                    allowMultiple: false,
                    singleFileSelector: (state) => state.propertyMapFile,
                    onTap: () => context
                        .read<AddPropertyCubit>()
                        .pickFile(FileType.propertyMap),
                    onRemoveFile: (file) => context
                        .read<AddPropertyCubit>()
                        .removeFile(FileType.propertyMap),
                  ),

                  // Aerial Images
                  PickFilesWidget<AddPropertyCubit, AddPropertyState>(
                    title: LocaleKeys.aerialPhoto,
                    margin: EdgeInsets.zero,
                    buttonTitle: LocaleKeys.attachImages,
                    allowMultiple: true,
                    multiImageSelector: (state) => state.aerialImages,
                    onTap: () => context
                        .read<AddPropertyCubit>()
                        .pickImages(ImageType.aerialPhoto),
                    onRemoveImage: (image) => context
                        .read<AddPropertyCubit>()
                        .removeImage(image, ImageType.aerialPhoto),
                  ), // other file
                  PickFilesWidget<AddPropertyCubit, AddPropertyState>(
                    title: LocaleKeys.otherAttachments,
                    margin: EdgeInsets.zero,
                    buttonTitle: LocaleKeys.attach,
                    allowMultiple: false,
                    singleFileSelector: (state) => state.otherFile,
                    onTap: () => context
                        .read<AddPropertyCubit>()
                        .pickFile(FileType.other),
                    onRemoveFile: (file) => context
                        .read<AddPropertyCubit>()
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

class StreetForm extends StatefulWidget {
  const StreetForm({super.key});

  @override
  State<StreetForm> createState() => _StreetFormState();
}

class _StreetFormState extends State<StreetForm> {
  String? _selectedType; // number of streets selected
  final List<TextEditingController> _streetControllers =
      List.generate(4, (_) => TextEditingController());

  Future<List<String>> _loadTypes(String? filter) async {
    return ['1', '2', '3', '4'];
  }

  @override
  void dispose() {
    for (final c in _streetControllers) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final int count = int.tryParse(_selectedType ?? '0') ?? 0;

    return ContainerWidget(
      child: Column(
        spacing: 16.sp,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DefaultDropDownField<String>(
            label: LocaleKeys.numberOfStreets,
            hint: LocaleKeys.numberOfStreets,
            dropDownType: DropDownType.menu,
            selectedItem: _selectedType,
            onChanged: (v) => setState(() => _selectedType = v),
            itemAsString: (v) => v ?? '',
            asyncItems: _loadTypes,
            suffixIcon:
                const Icon(Icons.arrow_drop_down, color: AppColors.primary),
            validator: (v) => Validators.validateDropDown(v),
          ),

          // Streets layout
          if (count > 0)
            Column(
              spacing: 16.sp,
              children: [
                for (int i = 0; i < count; i += 2)
                  Row(
                    spacing: 8.sp,
                    children: [
                      Expanded(
                        child: DefaultTextField(
                          controller: _streetControllers[i],
                          label:
                              '${LocaleKeys.streetWidth} ${i + 1} (${LocaleKeys.squareMeter})',
                          title: LocaleKeys.squareMeter,
                        ),
                      ),
                      if (i + 1 < count) // only add second field if it exists
                        Expanded(
                          child: DefaultTextField(
                            controller: _streetControllers[i + 1],
                            label:
                                '${LocaleKeys.streetWidth} ${i + 2} (${LocaleKeys.squareMeter})',
                            title: LocaleKeys.squareMeter,
                          ),
                        ),
                    ],
                  ),
              ],
            ),
        ],
      ),
    );
  }
}
