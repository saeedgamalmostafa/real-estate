part of '../imports/presentaion_imports.dart';

class RealEstateDetailsBody extends StatefulWidget {
  const RealEstateDetailsBody({super.key, required this.property});

  final PropertyDetailsModel property;

  @override
  State<RealEstateDetailsBody> createState() => _RealEstateDetailsBodyState();
}

class _RealEstateDetailsBodyState extends State<RealEstateDetailsBody> {
  // ValueNotifier to track apartment updates and trigger grid refresh
  final ValueNotifier<bool> _apartmentUpdated = ValueNotifier<bool>(false);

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

    // Add listener to update UI when street count changes
    _streetCountController.addListener(_onStreetCountChanged);
  }

  void _onStreetCountChanged() {
    // This will trigger a rebuild when the street count changes
    if (mounted) {
      setState(() {});
    }
  }

  @override
  void dispose() {
    _apartmentUpdated.dispose();
    _streetCountController.removeListener(_onStreetCountChanged);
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
                  AbsorbPointer(
                    absorbing: !state.isEditMode,
                    child: Column(
                      children: [
                        // Container(
                        //   decoration: BoxDecoration(
                        //     borderRadius: BorderRadius.circular(10.r),
                        //     color: AppColors.primary,
                        //   ),
                        //   height: 30.h,
                        //   child: Row(
                        //     spacing: 6.sp,
                        //     mainAxisAlignment: MainAxisAlignment.center,
                        //     children: [
                        //       const Icon(Icons.home_work_outlined,
                        //           color: AppColors.white),
                        //       Text(
                        //         property.title ??
                        //             LocaleKeys.propertyInformation,
                        //         style: const TextStyle(color: AppColors.white)
                        //             .medium
                        //             .s16,
                        //       ),
                        //     ],
                        //   ),
                        // ),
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
                                          suffixIcon: Icon(
                                            Icons.arrow_drop_down,
                                            color: state.isEditMode
                                                ? AppColors.secondary
                                                : AppColors.white,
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
                                          suffixIcon: Icon(
                                            Icons.arrow_drop_down,
                                            color: state.isEditMode
                                                ? AppColors.secondary
                                                : AppColors.white,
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
                                          suffixIcon: Icon(
                                            Icons.arrow_drop_down,
                                            color: state.isEditMode
                                                ? AppColors.secondary
                                                : AppColors.white,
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
                                          suffixIcon: Icon(
                                            Icons.arrow_drop_down,
                                            color: state.isEditMode
                                                ? AppColors.secondary
                                                : AppColors.white,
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
                                          suffixIcon: Icon(
                                            Icons.arrow_drop_down,
                                            color: state.isEditMode
                                                ? AppColors.secondary
                                                : AppColors.white,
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
                                          suffixIcon: Icon(
                                            Icons.arrow_drop_down,
                                            color: state.isEditMode
                                                ? AppColors.secondary
                                                : AppColors.white,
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
                                    onChanged: (p0) {
                                      _onStreetCountChanged();
                                      print(_streetCountController.text);
                                    },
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
                                            if (property.streetWidth1 != 0 ||
                                                (_streetCountController.text ==
                                                        "1" ||
                                                    _streetCountController
                                                            .text ==
                                                        "2" ||
                                                    _streetCountController
                                                            .text ==
                                                        "3" ||
                                                    _streetCountController
                                                            .text ==
                                                        "4"))
                                              Expanded(
                                                child: DefaultTextField(
                                                  inputType:
                                                      TextInputType.number,
                                                  label:
                                                      '${LocaleKeys.streetWidth} 1 (${LocaleKeys.squareMeter})',
                                                  title: LocaleKeys.squareMeter,
                                                  controller:
                                                      _streetWidth1Controller,
                                                  readOnly:
                                                      true, // Read-only for details view
                                                ),
                                              ),
                                            if (property.streetWidth2 != 0 ||
                                                (_streetCountController.text ==
                                                        "2" ||
                                                    _streetCountController
                                                            .text ==
                                                        "3" ||
                                                    _streetCountController
                                                            .text ==
                                                        "4"))
                                              Expanded(
                                                child: DefaultTextField(
                                                  inputType:
                                                      TextInputType.number,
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
                                              if (property.streetWidth3 != 0 ||
                                                  (_streetCountController
                                                              .text ==
                                                          "3" ||
                                                      _streetCountController
                                                              .text ==
                                                          "4"))
                                                Expanded(
                                                  child: DefaultTextField(
                                                    inputType:
                                                        TextInputType.number,
                                                    label:
                                                        '${LocaleKeys.streetWidth} 3 (${LocaleKeys.squareMeter})',
                                                    title:
                                                        LocaleKeys.squareMeter,
                                                    controller:
                                                        _streetWidth3Controller,
                                                    readOnly:
                                                        true, // Read-only for details view
                                                  ),
                                                ),
                                              if (property.streetWidth4 != 0 ||
                                                  (_streetCountController
                                                          .text ==
                                                      "4"))
                                                Expanded(
                                                  child: DefaultTextField(
                                                    inputType:
                                                        TextInputType.number,
                                                    label:
                                                        '${LocaleKeys.streetWidth} 4 (${LocaleKeys.squareMeter})',
                                                    title:
                                                        LocaleKeys.squareMeter,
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
                              buttonTitle: LocaleKeys.downloadTheImages,
                              allowMultiple: true,
                              multiImageSelector: (state) =>
                                  state.propertyImages,
                              onTap: () => cubit.downloadMedia(
                                  state.property?.stateImgsCollection ?? ""),
                              onRemoveImage: (image) => cubit.removeImage(
                                  image, ImageType.propertyImage),
                            ),

                            // Approved Plan file
                            PickFilesWidget<RealEstateCubit, RealEstateState>(
                              title: LocaleKeys.approvedPlan,
                              margin: EdgeInsets.zero,
                              buttonTitle: LocaleKeys.downloadTheFile,
                              allowMultiple: false,
                              singleFileSelector: (state) =>
                                  state.approvedPlanFile,
                              onTap: () => cubit.downloadMedia(
                                  state.property?.approvedPlanImg ?? ""),
                              onRemoveFile: (file) =>
                                  cubit.removeFile(FileType.approvedPlan),
                            ),

                            // Property Map file
                            PickFilesWidget<RealEstateCubit, RealEstateState>(
                              title: LocaleKeys.propertyMap,
                              margin: EdgeInsets.zero,
                              buttonTitle: LocaleKeys.downloadTheFile,
                              allowMultiple: false,
                              singleFileSelector: (state) =>
                                  state.propertyMapFile,
                              onTap: () => cubit.downloadMedia(
                                  state.property?.propertySketchImg ?? ""),
                              onRemoveFile: (file) =>
                                  cubit.removeFile(FileType.propertyMap),
                            ),

                            // Aerial Images
                            PickFilesWidget<RealEstateCubit, RealEstateState>(
                              title: LocaleKeys.aerialPhoto,
                              margin: EdgeInsets.zero,
                              buttonTitle: LocaleKeys.downloadTheImages,
                              allowMultiple: true,
                              multiImageSelector: (state) => state.aerialImages,
                              onTap: () => cubit.downloadMedia(
                                  state.property?.aerialPhotoImg ?? ""),
                              onRemoveImage: (image) => cubit.removeImage(
                                  image, ImageType.aerialPhoto),
                            ),

                            // Other file
                            PickFilesWidget<RealEstateCubit, RealEstateState>(
                              title: LocaleKeys.otherAttachments,
                              margin: EdgeInsets.zero,
                              buttonTitle: LocaleKeys.download,
                              allowMultiple: false,
                              singleFileSelector: (state) => state.otherFile,
                              onTap: () => cubit.downloadMedia(
                                  state.property?.additionalFilesCollection ??
                                      ""),
                              onRemoveFile: (file) =>
                                  cubit.removeFile(FileType.other),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  // Property Details Table
                  ValueListenableBuilder<bool>(
                    valueListenable: _apartmentUpdated,
                    builder: (context, _, __) {
                      return Container(
                          margin: EdgeInsets.symmetric(vertical: 16.h),
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey.shade300),
                            borderRadius: BorderRadius.circular(8.r),
                          ),
                          child: GridTableWidget(
                            apartmentUpdated: _apartmentUpdated,
                            rows: property.floorCount?.toInt() ?? 0,
                            columns: property.apartmentCount?.toInt() ?? 0,
                            cells: List.generate(
                                property.apartmentList?.length ?? 0, (index) {
                              final id = property
                                      .apartmentList?[index].apartmentState
                                      ?.toInt() ??
                                  0;
                              Color getCellColor(int id) {
                                switch (id) {
                                  case 0:
                                    return Colors.green;
                                  case 2:
                                    return Colors.yellow;
                                  case 1:
                                    return Colors.red;
                                  default:
                                    return Colors.green;
                                }
                              }

                              return GridCellData(
                                text: "",
                                color: getCellColor(id),
                                apartment:
                                    state.property?.apartmentList?[index] ??
                                        ApartmentListItem(customerName: "_"),
                              );
                            }),
                          ));
                    },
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
            ));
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

class GridTableWidget extends StatelessWidget {
  final int rows;
  final int columns;
  final List<GridCellData> cells;
  final ValueNotifier<bool> apartmentUpdated;
  const GridTableWidget({
    super.key,
    required this.rows,
    required this.columns,
    required this.cells,
    required this.apartmentUpdated,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: columns,
        crossAxisSpacing: 8.0,
        mainAxisSpacing: 8.0,
        childAspectRatio: 1.5,
      ),
      itemCount: rows * columns,
      itemBuilder: (context, index) {
        final cell = index < cells.length
            ? cells[index]
            : GridCellData(
                text: '',
                color: Colors.grey[200]!,
                apartment: ApartmentListItem(),
              );
        return GestureDetector(
          onTap: () {
            _showApartmentDetailsDialog(context, index + 1, cell);
          },
          child: Container(
            decoration: BoxDecoration(
              color: cell.color,
              borderRadius: BorderRadius.circular(8.0),
              border: Border.all(color: Colors.grey[300]!),
            ),
            child: Center(
              child: Text(
                'شقة ${index + 1}',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: cell.textColor ?? Colors.black,
                      fontWeight: FontWeight.w500,
                    ),
                textAlign: TextAlign.center,
              ),
            ),
          ),
        );
      },
    );
  }

  Future<void> _updateApartmentData({
    required BuildContext context,
    required ApartmentListItem apartment,
    required String title,
    required String unitNumber,
    required String area,
    required String customerName,
    required String customerPhone,
    required String price,
    required String unitCount,
    required String bathroomCount,
    required String? apartmentState,
    required List<File> images,
  }) async {
    try {
      // Create a copy of the original apartment in case we need to revert
      final originalApartment = apartment.copyWith();

      try {
        // Update the apartment object directly for immediate UI feedback
        apartment.title = title.isNotEmpty ? title : null;
        apartment.unitNumber =
            unitNumber.isNotEmpty ? int.tryParse(unitNumber) : null;
        apartment.area = area.isNotEmpty ? double.tryParse(area) : null;
        apartment.customerName = customerName.isNotEmpty ? customerName : null;
        apartment.customerPhone =
            customerPhone.isNotEmpty ? customerPhone : null;
        apartment.price = price.isNotEmpty ? double.tryParse(price) : null;
        apartment.unitCount =
            unitCount.isNotEmpty ? int.tryParse(unitCount) : null;
        apartment.bathroomCount =
            bathroomCount.isNotEmpty ? int.tryParse(bathroomCount) : null;
        apartment.apartmentState = apartmentState == 'تم الحجز' ? 2 : 1;
        apartment.images = images;

        // Call the API to update the apartment
        final cubit = sl<RealEstateCubit>();
        final result = await cubit.updateApartment(apartment);
      } catch (e) {
        // Revert the changes if the API call fails
        apartment.title = originalApartment.title;
        apartment.unitNumber = originalApartment.unitNumber;
        apartment.area = originalApartment.area;
        apartment.customerName = originalApartment.customerName;
        apartment.customerPhone = originalApartment.customerPhone;
        apartment.price = originalApartment.price;
        apartment.unitCount = originalApartment.unitCount;
        apartment.bathroomCount = originalApartment.bathroomCount;
        apartment.apartmentState = originalApartment.apartmentState;
        apartment.images = originalApartment.images;

        rethrow; // Re-throw to show error in the dialog
      }
    } catch (e) {
      debugPrint('Error updating apartment: $e');
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text('Failed to update apartment: ${e.toString()}')),
        );
      }
      rethrow;
    }
  }

  void _showApartmentDetailsDialog(
      BuildContext context, int apartmentNumber, GridCellData cell) {
    // Capture the ValueNotifier reference to use inside the dialog
    final apartmentUpdatedNotifier = apartmentUpdated;

    // Controllers for the form fields
    final titleController =
        TextEditingController(text: cell.apartment.title ?? '');
    final unitNumberController = TextEditingController(
        text: cell.apartment.unitNumber?.toString() ??
            apartmentNumber.toString());
    final areaController =
        TextEditingController(text: cell.apartment.area?.toString() ?? '');
    final customerNameController =
        TextEditingController(text: cell.apartment.customerName ?? '');
    final customerPhoneController =
        TextEditingController(text: cell.apartment.customerPhone ?? '');
    final priceController =
        TextEditingController(text: cell.apartment.price?.toString() ?? '');
    final unitCountController =
        TextEditingController(text: cell.apartment.unitCount?.toString() ?? '');
    final bathroomCountController = TextEditingController(
        text: cell.apartment.bathroomCount?.toString() ?? '');
    final notesController = TextEditingController();

    // Initialize selected apartment state
    String? selectedApartmentState;
    if (cell.apartment.apartmentState != null) {
      selectedApartmentState = cell.apartment.apartmentState == 2
          ? 'تم الحجز'
          : 'تم البيع او الايجار';
    }

    // Get cubit and state
    final cubit = context.read<RealEstateCubit>();
    final state = cubit.state;

    showDialog(
      context: context,
      builder: (BuildContext context) {
        final imagesNotifier = ValueNotifier<List<File>>([]);
        return BlocProvider.value(
            value: sl<RealEstateCubit>(),
            child: Dialog(
              backgroundColor: AppColors.scaffoldBackground,
              insetPadding:
                  EdgeInsets.symmetric(horizontal: 20.w, vertical: 24.h),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16.r),
              ),
              child: SingleChildScrollView(
                child: Container(
                  padding: EdgeInsets.all(16.r),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Share button
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          InkWell(
                            onTap: () {
                              Navigator.pop(context); // Close the dialog
                              Go.to(
                                  ShareImagesScreen(apartment: cell.apartment));
                            },
                            child: const Icon(
                              Icons.share,
                              color: AppColors.primary,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 16.h),

                      // Customer Name
                      DefaultTextField(
                        title: 'اسم العميل',
                        label: 'اسم العميل',
                        controller: customerNameController,
                        prefixIcon: Icon(Icons.person_outline, size: 20.r),
                      ),
                      SizedBox(height: 12.h),

                      // Customer Phone
                      DefaultTextField(
                        title: 'رقم الجوال',
                        label: 'رقم الجوال',
                        controller: customerPhoneController,
                        inputType: TextInputType.phone,
                        prefixIcon:
                            Icon(Icons.phone_android_outlined, size: 20.r),
                      ),
                      SizedBox(height: 12.h),
                      // Price
                      Row(
                        children: [
                          Expanded(
                            flex: 100,
                            child: DefaultTextField(
                              title: 'السعر',
                              label: 'السعر',
                              controller: priceController,
                              inputType: TextInputType.number,
                              prefixIcon:
                                  Icon(Icons.attach_money_outlined, size: 20.r),
                            ),
                          ),

                          const Spacer(flex: 10),
                          // Area
                          Expanded(
                            flex: 100,
                            child: DefaultTextField(
                              title: 'المساحة',
                              label: 'المساحة',
                              controller: areaController,
                              inputType: TextInputType.number,
                              prefixIcon:
                                  Icon(Icons.aspect_ratio_outlined, size: 20.r),
                              suffixText: 'م²',
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 12.h),

                      // Unit Count (Number of Rooms)
                      Row(
                        children: [
                          Expanded(
                            flex: 100,
                            child: DefaultTextField(
                              title: 'عدد الغرف',
                              label: 'عدد الغرف',
                              controller: unitCountController,
                              inputType: TextInputType.number,
                              prefixIcon:
                                  Icon(Icons.meeting_room_outlined, size: 20.r),
                            ),
                          ),
                          const Spacer(flex: 10),
                          // Bathroom Count
                          Expanded(
                            flex: 100,
                            child: DefaultTextField(
                              title: 'عدد الحمامات',
                              label: 'عدد الحمامات',
                              controller: bathroomCountController,
                              inputType: TextInputType.number,
                              prefixIcon:
                                  Icon(Icons.bathtub_outlined, size: 20.r),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 12.h),

                      // Apartment State
                      StatefulBuilder(
                        builder: (context, setState) {
                          // Initialize selectedValue based on apartment state
                          String? selectedValue =
                              cell.apartment.apartmentState == 2
                                  ? 'تم الحجز'
                                  : cell.apartment.apartmentState == 1
                                      ? 'تم البيع او الايجار'
                                      : null;

                          final options = ['تم الحجز', 'تم البيع او الايجار'];

                          return DefaultDropDownField<String>(
                            label: 'حالة الشقة',
                            hint: 'اختر حالة الشقة',
                            dropDownType: DropDownType.menu,
                            selectedItem: selectedValue,
                            onChanged: (value) {
                              setState(() {
                                selectedValue = value;
                                // Update the apartment state immediately when changed
                                cell.apartment.apartmentState =
                                    value == 'تم الحجز' ? 2 : 1;

                                // Trigger grid refresh to update cell color
                                apartmentUpdatedNotifier.value =
                                    !apartmentUpdatedNotifier.value;
                              });
                            },
                            itemAsString: (value) => value ?? '',
                            asyncItems: (_) async => options,
                            prefixIcon: Icon(Icons.home_outlined,
                                size: 20.r, color: AppColors.grey),
                            suffixIcon: Icon(
                              Icons.arrow_drop_down,
                              color: state.isEditMode
                                  ? AppColors.secondary
                                  : AppColors.white,
                              size: 24.r,
                            ),
                          );
                        },
                      ),
                      SizedBox(height: 12.h),
                      ValueListenableBuilder<List<File>>(
                        valueListenable: imagesNotifier,
                        builder: (context, images, _) {
                          Future<void> pickImages() async {
                            final pickedFiles = await Helpers.getImages();
                            if (pickedFiles.isEmpty) return;

                            final updatedImages = List<File>.from(images)
                              ..addAll(pickedFiles);
                            imagesNotifier.value = updatedImages;
                          }

                          void removeFile(File file) {
                            final updatedImages = List<File>.from(images)
                              ..remove(file);
                            imagesNotifier.value = updatedImages;
                          }

                          return Column(
                            children: [
                              BlocProvider.value(
                                value: sl<AddPropertyCubit>(),
                                child: PickFilesWidget<AddPropertyCubit,
                                    AddPropertyState>(
                                  title: 'الصور',
                                  margin: EdgeInsets.zero,
                                  buttonTitle: LocaleKeys.attachImages,
                                  isImagesRequired: false,
                                  allowMultiple: true,
                                  multiImageSelector: (state) => images,
                                  onTap: pickImages,
                                  onRemoveImage: removeFile,
                                ),
                              ),
                            ],
                          );
                        },
                      ),

                      SizedBox(height: 24.h),
                      StatefulBuilder(
                        builder: (context, setState) {
                          bool isLoading = false;

                          return Row(
                            children: [
                              Expanded(
                                child: OutlinedButton(
                                  onPressed: isLoading
                                      ? null
                                      : () => Navigator.of(context).pop(),
                                  style: OutlinedButton.styleFrom(
                                    padding:
                                        EdgeInsets.symmetric(vertical: 12.h),
                                    side: const BorderSide(
                                        color: AppColors.primary),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(8.r),
                                    ),
                                  ),
                                  child: const Text(
                                    'إلغاء',
                                    style: TextStyle(
                                      color: AppColors.primary,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(width: 12.w),
                              Expanded(
                                child: ElevatedButton(
                                  onPressed: isLoading
                                      ? null
                                      : () async {
                                          try {
                                            setState(() => isLoading = true);

                                            await _updateApartmentData(
                                              context: context,
                                              apartment: cell.apartment,
                                              title: titleController.text,
                                              unitNumber:
                                                  unitNumberController.text,
                                              area: areaController.text,
                                              customerName:
                                                  customerNameController.text,
                                              customerPhone:
                                                  customerPhoneController.text,
                                              price: priceController.text,
                                              unitCount:
                                                  unitCountController.text,
                                              bathroomCount:
                                                  bathroomCountController.text,
                                              apartmentState:
                                                  selectedApartmentState,
                                              images: imagesNotifier.value,
                                            );

                                            // The dialog will be closed by _updateApartmentData on success
                                          } catch (e) {
                                            // Error is already handled in _updateApartmentData
                                            debugPrint(
                                                'Error in save button: $e');
                                          } finally {
                                            if (context.mounted) {
                                              setState(() => isLoading = false);
                                            }
                                          }
                                        },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: AppColors.primary,
                                    padding:
                                        EdgeInsets.symmetric(vertical: 12.h),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(8.r),
                                    ),
                                  ),
                                  child: isLoading
                                      ? SizedBox(
                                          width: 20.r,
                                          height: 20.r,
                                          child:
                                              const CircularProgressIndicator(
                                            color: Colors.white,
                                            strokeWidth: 2,
                                          ),
                                        )
                                      : const Text(
                                          'حفظ',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ));
      },
    );
  }
}

class GridCellData {
  final String text;
  final Color color;
  final Color? textColor;
  final ApartmentListItem apartment;

  GridCellData({
    required this.text,
    required this.color,
    required this.apartment,
    this.textColor,
  });
}
