part of '../imports/presentaion_imports.dart';

class RealEsateDetailsBody extends StatefulWidget {
  const RealEsateDetailsBody({super.key, required this.property});

  final PropertyDetailsModel property;

  @override
  State<RealEsateDetailsBody> createState() => _RealEsateDetailsBodyState();
}

class _RealEsateDetailsBodyState extends State<RealEsateDetailsBody> {
  late TextEditingController _propertyNameController;
  late TextEditingController _areaController;
  late TextEditingController _priceController;
  late TextEditingController _annualIncomeController;
  late TextEditingController _descriptionController;
  late TextEditingController _streetCountController;
  late TextEditingController _streetWidth1Controller;
  late TextEditingController _streetWidth2Controller;
  late TextEditingController _streetWidth3Controller;
  late TextEditingController _streetWidth4Controller;
  late TextEditingController _entryStatusController;

  @override
  void initState() {
    super.initState();
    final property = widget.property;

    _propertyNameController = TextEditingController(text: property.title ?? '');
    _areaController =
        TextEditingController(text: property.area?.toString() ?? '');
    _priceController =
        TextEditingController(text: property.price?.toString() ?? '');
    _annualIncomeController =
        TextEditingController(text: property.annualIncome?.toString() ?? '');
    _descriptionController =
        TextEditingController(text: property.details ?? '');
    _streetCountController =
        TextEditingController(text: property.streetCount?.toString() ?? '');
    _streetWidth1Controller =
        TextEditingController(text: property.streetWidth1?.toString() ?? '');
    _streetWidth2Controller =
        TextEditingController(text: property.streetWidth2?.toString() ?? '');
    _streetWidth3Controller =
        TextEditingController(text: property.streetWidth3?.toString() ?? '');
    _streetWidth4Controller =
        TextEditingController(text: property.streetWidth4?.toString() ?? '');
    _entryStatusController =
        TextEditingController(text: property.entranceTypeLocalName ?? '');
  }

  @override
  void dispose() {
    _propertyNameController.dispose();
    _areaController.dispose();
    _priceController.dispose();
    _annualIncomeController.dispose();
    _descriptionController.dispose();
    _streetCountController.dispose();
    _streetWidth1Controller.dispose();
    _streetWidth2Controller.dispose();
    _streetWidth3Controller.dispose();
    _streetWidth4Controller.dispose();
    _entryStatusController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RealEstateCubit, RealEstateState>(
      builder: (context, state) {
        final property = state.property ?? widget.property;
        final cubit = context.read<RealEstateCubit>();

        return Padding(
          padding: EdgeInsets.all(16.sp),
          child: SingleChildScrollView(
            child: Column(
              spacing: 10.sp,
              children: [
                // Edit Mode Switch
                ContainerWidget(
                  child: Row(
                    children: [
                      Text(
                        LocaleKeys.editMode,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: AppColors.black,
                        ),
                      ),
                      const Spacer(),
                      BlocBuilder<RealEstateCubit, RealEstateState>(
                        builder: (context, state) {
                          return Switch(
                            value: state.isEditMode,
                            onChanged: (value) {
                              context
                                  .read<RealEstateCubit>()
                                  .toggleEditMode(value);
                            },
                            activeColor: AppColors.primary,
                            inactiveThumbColor: Colors.grey,
                            inactiveTrackColor: Colors.grey.shade300,
                          );
                        },
                      ),
                    ],
                  ),
                ),
                // Header with property information
                AbsorbPointer(
                  absorbing: !state.isEditMode,
                  child: Column(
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
                            const Icon(Icons.home_work_outlined,
                                color: AppColors.white),
                            Text(
                              property.title ??
                                  LocaleKeys.propertyInformation,
                              style: const TextStyle(color: AppColors.white)
                                  .medium
                                  .s16,
                            ),
                          ],
                        ),
                      ),
                      Column(
                        spacing: 10.sp,
                        children: [
                          // Property Name Field
                          ContainerWidget(
                            child: DefaultTextField(
                              title: LocaleKeys.propertyName,
                              label: LocaleKeys.propertyName,
                              controller: _propertyNameController,
                              readOnly: !state
                                  .isEditMode, // Editable only in edit mode
                            ),
                          ),

                          // Dropdown Fields
                          ContainerWidget(
                            child: Column(
                              spacing: 16.sp,
                              children: [
                                Row(
                                  spacing: 8.sp,
                                  children: [
                                    Expanded(
                                      child: DefaultDropDownField<DataModel>(
                                        label: LocaleKeys.region,
                                        hint: LocaleKeys.region,
                                        dropDownType: DropDownType.menu,
                                        selectedItem: state.selectedRegion,
                                        onChanged: state.isEditMode
                                            ? (v) => cubit.onRegionSelected(v)
                                            : null,
                                        itemAsString: (v) =>
                                            v?.localName ?? '',
                                        asyncItems: (filter) async {
                                          return state.regions;
                                        },
                                        suffixIcon: const Icon(
                                          Icons.arrow_drop_down,
                                          color: AppColors.secondary,
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: DefaultDropDownField<DataModel>(
                                        label: LocaleKeys.city,
                                        hint: LocaleKeys.city,
                                        dropDownType: DropDownType.menu,
                                        selectedItem: state.selectedCity,
                                        onChanged: state.isEditMode
                                            ? (v) => cubit.onCitySelected(v)
                                            : null,
                                        itemAsString: (v) =>
                                            v?.localName ?? '',
                                        asyncItems: (f) async {
                                          return state.cities;
                                        },
                                        suffixIcon: const Icon(
                                          Icons.arrow_drop_down,
                                          color: AppColors.secondary,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                Row(
                                  spacing: 8.sp,
                                  children: [
                                    Expanded(
                                      child: DefaultDropDownField<DataModel>(
                                        label: LocaleKeys.district,
                                        hint: LocaleKeys.district,
                                        dropDownType: DropDownType.menu,
                                        selectedItem:
                                            state.selectedNeighborhood,
                                        onChanged: state.isEditMode
                                            ? (v) => cubit
                                                .onNeighborhoodSelected(v)
                                            : null,
                                        itemAsString: (v) =>
                                            v?.localName ?? '',
                                        asyncItems: (f) async {
                                          return state.neighborhoods;
                                        },
                                        suffixIcon: const Icon(
                                          Icons.arrow_drop_down,
                                          color: AppColors.secondary,
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: DefaultDropDownField<DataModel>(
                                        label: LocaleKeys.propertyType,
                                        hint: LocaleKeys.propertyType,
                                        dropDownType: DropDownType.menu,
                                        selectedItem:
                                            state.selectedEstateType,
                                        onChanged: state.isEditMode
                                            ? (v) =>
                                                cubit.onEstateTypeSelected(v)
                                            : null,
                                        itemAsString: (v) =>
                                            v?.localName ?? '',
                                        asyncItems: (f) async {
                                          return state.estateTypes;
                                        },
                                        suffixIcon: const Icon(
                                          Icons.arrow_drop_down,
                                          color: AppColors.secondary,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                Row(
                                  spacing: 8.sp,
                                  children: [
                                    Expanded(
                                      child: DefaultDropDownField<DataModel>(
                                        label: LocaleKeys.ownershipType,
                                        hint: LocaleKeys.ownershipType,
                                        dropDownType: DropDownType.menu,
                                        selectedItem: state.selectedDeedType,
                                        onChanged: state.isEditMode
                                            ? (v) =>
                                                cubit.onDeedTypeSelected(v)
                                            : null,
                                        itemAsString: (v) =>
                                            v?.localName ?? '',
                                        asyncItems: (f) async {
                                          return state.deedTypes;
                                        },
                                        suffixIcon: const Icon(
                                          Icons.arrow_drop_down,
                                          color: AppColors.secondary,
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: DefaultTextField(
                                        inputType: TextInputType.number,
                                        label:
                                            '${LocaleKeys.area} (${LocaleKeys.squareMeter})',
                                        title: LocaleKeys.squareMeter,
                                        controller: _areaController,
                                        readOnly:
                                            true, // Read-only for details view
                                      ),
                                    ),
                                  ],
                                ),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  spacing: 8.sp,
                                  children: [
                                    Expanded(
                                      child: DefaultDropDownField<DataModel>(
                                        label: LocaleKeys.propertyFacing,
                                        hint: LocaleKeys.propertyFacing,
                                        dropDownType: DropDownType.menu,
                                        selectedItem:
                                            state.selectedEntranceType,
                                        onChanged: state.isEditMode
                                            ? (v) => cubit
                                                .onEntranceTypeSelected(v)
                                            : null,
                                        itemAsString: (v) =>
                                            v?.localName ?? '',
                                        asyncItems: (f) async {
                                          return state.entranceTypes;
                                        },
                                        suffixIcon: const Icon(
                                          Icons.arrow_drop_down,
                                          color: AppColors.secondary,
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: DefaultTextField(
                                        title: LocaleKeys.entryStatus,
                                        label: LocaleKeys.entryStatus,
                                        controller: _entryStatusController,
                                        readOnly:
                                            true, // Read-only for details view
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),

                          // Street Information
                          ContainerWidget(
                            child: Column(
                              spacing: 16.sp,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                DefaultTextField(
                                  label: LocaleKeys.numberOfStreets,
                                  title: LocaleKeys.numberOfStreets,
                                  controller: _streetCountController,
                                  readOnly: !state
                                      .isEditMode, // Editable only in edit mode
                                ),
                                if (property.streetWidth1 != null ||
                                    property.streetWidth2 != null)
                                  Column(
                                    spacing: 16.sp,
                                    children: [
                                      Row(
                                        spacing: 8.sp,
                                        children: [
                                          Expanded(
                                            child: DefaultTextField(
                                              inputType: TextInputType.number,
                                              label:
                                                  '${LocaleKeys.streetWidth} 1 (${LocaleKeys.squareMeter})',
                                              title: LocaleKeys.squareMeter,
                                              controller:
                                                  _streetWidth1Controller,
                                              readOnly:
                                                  true, // Read-only for details view
                                            ),
                                          ),
                                          Expanded(
                                            child: DefaultTextField(
                                              inputType: TextInputType.number,
                                              label:
                                                  '${LocaleKeys.streetWidth} 2 (${LocaleKeys.squareMeter})',
                                              title: LocaleKeys.squareMeter,
                                              controller:
                                                  _streetWidth2Controller,
                                              readOnly:
                                                  true, // Read-only for details view
                                            ),
                                          ),
                                        ],
                                      ),
                                      if (property.streetWidth3 != null ||
                                          property.streetWidth4 != null)
                                        Row(
                                          spacing: 8.sp,
                                          children: [
                                            Expanded(
                                              child: DefaultTextField(
                                                inputType:
                                                    TextInputType.number,
                                                label:
                                                    '${LocaleKeys.streetWidth} 3 (${LocaleKeys.squareMeter})',
                                                title: LocaleKeys.squareMeter,
                                                controller:
                                                    _streetWidth3Controller,
                                                readOnly:
                                                    true, // Read-only for details view
                                              ),
                                            ),
                                            Expanded(
                                              child: DefaultTextField(
                                                inputType:
                                                    TextInputType.number,
                                                label:
                                                    '${LocaleKeys.streetWidth} 4 (${LocaleKeys.squareMeter})',
                                                title: LocaleKeys.squareMeter,
                                                controller:
                                                    _streetWidth4Controller,
                                                readOnly:
                                                    true, // Read-only for details view
                                              ),
                                            ),
                                          ],
                                        ),
                                    ],
                                  ),
                              ],
                            ),
                          ),

                          // Price Fields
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
                                        inputType: TextInputType.number,
                                        controller: _annualIncomeController,
                                        readOnly:
                                            true, // Read-only for details view
                                      ),
                                    ),
                                    Expanded(
                                      child: DefaultTextField(
                                        title: LocaleKeys.propertyPrice,
                                        label: LocaleKeys.propertyPrice,
                                        inputType: TextInputType.number,
                                        controller: _priceController,
                                        readOnly:
                                            true, // Read-only for details view
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),

                          // Description Field
                          ContainerWidget(
                            child: DefaultTextField(
                              inputType: TextInputType.multiline,
                              title: LocaleKeys.description,
                              label: LocaleKeys.description,
                              controller: _descriptionController,
                              maxLines: 3,
                              readOnly: !state
                                  .isEditMode, // Editable only in edit mode
                            ),
                          ),

                          // Attachments Section
                          ContainerWidget(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  spacing: 8.sp,
                                  children: [
                                    Text(
                                      LocaleKeys.attachments,
                                      style: const TextStyle(
                                              color: AppColors.primary)
                                          .medium
                                          .s12,
                                    ),
                                    Expanded(
                                      child: Container(
                                        height: 1.50.h,
                                        color: Colors.grey.shade300,
                                      ),
                                    )
                                  ],
                                ),
                              ],
                            ),
                          ),

                          // Property Images
                          PickFilesWidget<RealEstateCubit, RealEstateState>(
                            title: LocaleKeys.propertyImages,
                            margin: EdgeInsets.zero,
                            buttonTitle: LocaleKeys.attachImages,
                            allowMultiple: true,
                            multiImageSelector: (state) =>
                                state.propertyImages,
                            onTap: () =>
                                cubit.pickImages(ImageType.propertyImage),
                            onRemoveImage: (image) => cubit.removeImage(
                                image, ImageType.propertyImage),
                          ),

                          // Approved Plan file
                          PickFilesWidget<RealEstateCubit, RealEstateState>(
                            title: LocaleKeys.approvedPlan,
                            margin: EdgeInsets.zero,
                            buttonTitle: LocaleKeys.attachTheFile,
                            allowMultiple: false,
                            singleFileSelector: (state) =>
                                state.approvedPlanFile,
                            onTap: () =>
                                cubit.pickFile(FileType.approvedPlan),
                            onRemoveFile: (file) =>
                                cubit.removeFile(FileType.approvedPlan),
                          ),

                          // Property Map file
                          PickFilesWidget<RealEstateCubit, RealEstateState>(
                            title: LocaleKeys.propertyMap,
                            margin: EdgeInsets.zero,
                            buttonTitle: LocaleKeys.attachTheFile,
                            allowMultiple: false,
                            singleFileSelector: (state) =>
                                state.propertyMapFile,
                            onTap: () => cubit.pickFile(FileType.propertyMap),
                            onRemoveFile: (file) =>
                                cubit.removeFile(FileType.propertyMap),
                          ),

                          // Aerial Images
                          PickFilesWidget<RealEstateCubit, RealEstateState>(
                            title: LocaleKeys.aerialPhoto,
                            margin: EdgeInsets.zero,
                            buttonTitle: LocaleKeys.attachImages,
                            allowMultiple: true,
                            multiImageSelector: (state) => state.aerialImages,
                            onTap: () =>
                                cubit.pickImages(ImageType.aerialPhoto),
                            onRemoveImage: (image) => cubit.removeImage(
                                image, ImageType.aerialPhoto),
                          ),

                          // Other file
                          PickFilesWidget<RealEstateCubit, RealEstateState>(
                            title: LocaleKeys.otherAttachments,
                            margin: EdgeInsets.zero,
                            buttonTitle: LocaleKeys.attach,
                            allowMultiple: false,
                            singleFileSelector: (state) => state.otherFile,
                            onTap: () => cubit.pickFile(FileType.other),
                            onRemoveFile: (file) =>
                                cubit.removeFile(FileType.other),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                // Property Details Table
                Container(
                  margin: EdgeInsets.symmetric(vertical: 16.h),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey.shade300),
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Table(
                    border: TableBorder.all(color: Colors.grey.shade200),
                    children: [
                      // Table Header
                      TableRow(
                        decoration: BoxDecoration(
                          color: Theme.of(context).primaryColor.withOpacity(0.1),
                        ),
                        children: [
                          _buildTableHeaderCell('Property Detail',context),
                          _buildTableHeaderCell('Value',context),
                        ],
                      ),
                      // Property Name
                      _buildTableRow('Property Name', _propertyNameController.text,context),
                      // Area
                      _buildTableRow('Area (m²)', _areaController.text,context),
                      // Price
                      _buildTableRow('Price', _priceController.text.isNotEmpty ? '${_priceController.text} SAR' : '',context),
                      // Annual Income
                      _buildTableRow('Annual Income', _annualIncomeController.text.isNotEmpty ? '${_annualIncomeController.text} SAR' : '',context),
                      // Street Count
                      if (_streetCountController.text.isNotEmpty)
                        _buildTableRow('Street Count', _streetCountController.text,context),
                      // Entry Status
                      if (_entryStatusController.text.isNotEmpty)
                        _buildTableRow('Entry Status', _entryStatusController.text,context),
                    ],
                  ),
                ),
                BlocBuilder<RealEstateCubit, RealEstateState>(
                  builder: (context, state) {
                    return LoadingButton(
                      onTap: () async {
                        if (state.isEditMode) {
                          await cubit.updateProperty(
                            title: _propertyNameController.text,
                            area: _areaController.text,
                            price: _priceController.text,
                            annualIncome: _annualIncomeController.text,
                            description: _descriptionController.text,
                            streetCount: _streetCountController.text,
                            streetWidth1: _streetWidth1Controller.text,
                            streetWidth2: _streetWidth2Controller.text,
                            streetWidth3: _streetWidth3Controller.text,
                            streetWidth4: _streetWidth4Controller.text,
                          );
                        } else {
                          Go.back();
                        }
                      },
                      title: state.isEditMode
                          ? LocaleKeys.save
                          : LocaleKeys.back,
                    );
                  },
                ),

              ],
            ),
          ),
        );
      },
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
// Table row widget
TableRow _buildTableRow(String label, String value,BuildContext context) {
  return TableRow(
    children: [
      Padding(
        padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 12.w),
        child: Text(
          label,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w500,
            color: Colors.grey.shade700,
          ),
        ),
      ),
      Padding(
        padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 12.w),
        child: Text(
          value.isNotEmpty ? value : 'N/A',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      ),
    ],
  );
}

// Table header cell widget
Widget _buildTableHeaderCell(String text,BuildContext context) {
  return Padding(
    padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 12.w),
    child: Text(
      text,
      style: Theme.of(context).textTheme.titleSmall?.copyWith(
        fontWeight: FontWeight.bold,
        color: Theme.of(context).primaryColor,
      ),
    ),
  );
}