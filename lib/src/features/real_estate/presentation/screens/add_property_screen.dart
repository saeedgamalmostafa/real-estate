part of '../imports/presentaion_imports.dart';

class AddPropertyScreen extends StatelessWidget {
  const AddPropertyScreen({super.key, this.location});

  final LatLng? location;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const MainAppBar(
        canBack: true,
      ),
      body: BlocProvider(
        create: (context) => sl<AddPropertyCubit>()..initData(location),
        child: const AddPropertyBody(),
      ),
    );
  }
}

class AddPropertyBody extends StatelessWidget {
  const AddPropertyBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AddPropertyCubit, AddPropertyState>(
      builder: (context, state) {
        final cubit = context.read<AddPropertyCubit>();
        return BaseStatusBuilder(
            baseStatus: state.status,
            onSuccess: (_) {
              return Padding(
                padding: EdgeInsets.all(16.sp),
                child: Column(
                  spacing: 10.sp,
                  children: [
                    const GeneralinformatinWidget(),
                    Expanded(
                      child: SingleChildScrollView(
                        child: Form(
                          key: cubit.formKey,
                          child: Column(
                            spacing: 10.sp,
                            children: const [
                              PropertyNameField(),
                              DropDownFieldsWidget(),
                              StreetForm(),
                              PriceFieldsWidget(),
                              DescriptionFieldWidget(),
                              FilesWidget(),
                            ],
                          ),
                        ),
                      ),
                    ),
                    LoadingButton(
                      onTap: () async {
                        await cubit.addProperty();
                      },
                      title: LocaleKeys.save,
                    )
                  ],
                ),
              );
            });
      },
    );
  }
}

class DescriptionFieldWidget extends StatelessWidget {
  const DescriptionFieldWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ContainerWidget(
        child: DefaultTextField(
      inputType: TextInputType.multiline,
      title: LocaleKeys.description,
      label: LocaleKeys.description,
      validator: (v) => Validators.validateEmpty(v),
      controller: context.read<AddPropertyCubit>().descriptionController,
      maxLines: 3,
    ));
  }
}

class PriceFieldsWidget extends StatelessWidget {
  const PriceFieldsWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<AddPropertyCubit>();
    return ContainerWidget(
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
                  validator: (v) => Validators.validateEmpty(v),
                  controller: cubit.annualIncomeController,
                ),
              ),
              Expanded(
                child: DefaultTextField(
                  title: LocaleKeys.propertyPrice,
                  label: LocaleKeys.propertyPrice,
                  inputType: TextInputType.number,
                  validator: (v) => Validators.validateEmpty(v),
                  controller: cubit.priceController,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class DropDownFieldsWidget extends StatelessWidget {
  const DropDownFieldsWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<AddPropertyCubit>();
    final state = context.watch<AddPropertyCubit>().state;
    return ContainerWidget(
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
                  selectedItem:
                      (state.initPropertyByLocation?.regionId != null &&
                              state.initPropertyByLocation?.regionId != 0)
                          ? state.regions.firstWhereOrNull(
                              // Use firstWhereOrNull
                              (region) =>
                                  region.id ==
                                  state.initPropertyByLocation!.regionId,
                            )
                          : state.selectedRegion,
                  onChanged: (v) => cubit.onRegionSelected(v),
                  itemAsString: (v) => v?.localName ?? '',
                  asyncItems: (filter) async {
                    return state.regions;
                  },
                  suffixIcon: const Icon(
                    Icons.arrow_drop_down,
                    color: AppColors.secondary,
                  ),
                  // validator: (v) => Validators.validateDropDown(v),
                ),
              ),
              Expanded(
                child: DefaultDropDownField<DataModel>(
                  label: LocaleKeys.city,
                  hint: LocaleKeys.city,
                  dropDownType: DropDownType.menu,
                  selectedItem: (state.initPropertyByLocation?.cityId != null &&
                          state.initPropertyByLocation?.cityId != 0)
                      ? state.cities.firstWhereOrNull(
                          // Use firstWhereOrNull
                          (city) =>
                              city.id == state.initPropertyByLocation!.cityId,
                        )
                      : state.selectedCity,
                  onChanged: (v) => cubit.onCitySelected(v),
                  itemAsString: (v) => v?.localName ?? '',
                  asyncItems: (f) async {
                    return state.cities;
                  },
                  suffixIcon: const Icon(
                    Icons.arrow_drop_down,
                    color: AppColors.secondary,
                  ),
                  // validator: (v) => Validators.validateDropDown(v),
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
                      (state.initPropertyByLocation?.districtId != null &&
                              state.initPropertyByLocation?.districtId != 0)
                          ? state.districts.firstWhereOrNull(
                              // Use firstWhereOrNull
                              (district) =>
                                  district.id ==
                                  state.initPropertyByLocation!.districtId,
                            )
                          : state.selectedCity,
                  onChanged: (v) => cubit.onDistrictSelected(v),
                  itemAsString: (v) => v?.localName ?? '',
                  asyncItems: (f) async {
                    return state.districts;
                  },
                  suffixIcon: const Icon(
                    Icons.arrow_drop_down,
                    color: AppColors.secondary,
                  ),
                  // validator: (v) => Validators.validateDropDown(v),
                ),
              ),
              Expanded(
                child: DefaultDropDownField<DataModel>(
                  label: LocaleKeys.propertyType,
                  hint: LocaleKeys.propertyType,
                  dropDownType: DropDownType.menu,
                  selectedItem: state.selectedEstate,
                  onChanged: (v) => cubit.onEstateSelected(v),
                  itemAsString: (v) => v?.localName ?? '',
                  asyncItems: (f) async {
                    return state.estates;
                  },
                  suffixIcon: const Icon(
                    Icons.arrow_drop_down,
                    color: AppColors.secondary,
                  ),
                  validator: (v) => Validators.validateDropDown(v),
                ),
              ),
            ],
          ),
          if (state.selectedEstate?.id == 1 || state.selectedEstate?.id == 2)
            DefaultDropDownField<DataModel>(
              label: "تفاصيل العقار",
              hint: "تفاصيل العقار",
              dropDownType: DropDownType.menu,
              selectedItem: state.selectedEstateType,
              onChanged: (v) => cubit.onEstateTypeSelected(v),
              itemAsString: (v) => v?.localName ?? '',
              asyncItems: (f) async {
                return state.estateTypes;
              },
              suffixIcon: const Icon(
                Icons.arrow_drop_down,
                color: AppColors.secondary,
              ),
              // validator: (v) => Validators.validateDropDown(v),
            ),
          if (state.selectedEstateType?.id == 4 ||
              state.selectedEstateType?.id == 5)
            DefaultTextField(
              title: "عدد الادوار",
              label: "عدد الادوار",
              inputType: TextInputType.number,
              controller: context
                  .read<AddPropertyCubit>()
                  .propertyFloorsNumberController,
            ),
          if (state.selectedEstateType?.id == 4 ||
              state.selectedEstateType?.id == 5)
            DefaultTextField(
              title: "عدد الشقق فى الدور",
              label: "عدد الشقق فى الدور",
              inputType: TextInputType.number,
              controller: context
                  .read<AddPropertyCubit>()
                  .propertyAppartmentsNumberController,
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
                  onChanged: (v) => cubit.onDeedTypeSelected(v),
                  itemAsString: (v) => v?.localName ?? '',
                  asyncItems: (f) async {
                    return state.deedTypes;
                  },
                  suffixIcon: const Icon(
                    Icons.arrow_drop_down,
                    color: AppColors.secondary,
                  ),
                  validator: (v) => Validators.validateDropDown(v),
                ),
              ),
              Expanded(
                  child: DefaultTextField(
                inputType: TextInputType.number,
                label: '${LocaleKeys.area} (${LocaleKeys.squareMeter})',
                title: LocaleKeys.squareMeter,
                validator: (v) => Validators.validateEmpty(v),
                controller: cubit.areaController,
              )),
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
                  selectedItem: state.selectedEntranceType,
                  onChanged: (v) => cubit.onEntranceTypeSelected(v),
                  itemAsString: (v) => v?.localName ?? '',
                  asyncItems: (f) async {
                    return state.enternceTypes;
                  },
                  suffixIcon: const Icon(
                    Icons.arrow_drop_down,
                    color: AppColors.secondary,
                  ),
                  validator: (v) => Validators.validateDropDown(v),
                ),
              ),
              Expanded(
                child: DefaultTextField(
                  // inputType: TextInputType.number,
                  title: LocaleKeys.entryStatus,
                  label: LocaleKeys.entryStatus,
                  validator: (v) => Validators.validateEmpty(v),
                  controller: cubit.entryStatusController,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class PropertyNameField extends StatelessWidget {
  const PropertyNameField({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ContainerWidget(
      child: DefaultTextField(
        title: LocaleKeys.propertyName,
        label: LocaleKeys.propertyName,
        validator: (v) => Validators.validateEmpty(v),
        controller: context.read<AddPropertyCubit>().nameController,
      ),
    );
  }
}

class GeneralinformatinWidget extends StatelessWidget {
  const GeneralinformatinWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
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
          Text(LocaleKeys.generalInformation,
              style: const TextStyle(color: AppColors.white).medium.s16)
        ],
      ),
    );
  }
}

class FilesWidget extends StatelessWidget {
  const FilesWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<AddPropertyCubit>();
    return Column(
      spacing: 10.sp,
      children: [
        ContainerWidget(
            child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              spacing: 8.sp,
              children: [
                Text(
                  LocaleKeys.attachments,
                  style: const TextStyle(color: AppColors.primary).medium.s12,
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
          isImagesRequired: true,
          multiImageSelector: (state) => state.propertyImages,
          onTap: () => cubit.pickImages(ImageType.propertyImage),
          onRemoveImage: (image) =>
              cubit.removeImage(image, ImageType.propertyImage),
        ),

        // approvedPlan file
        PickFilesWidget<AddPropertyCubit, AddPropertyState>(
          title: LocaleKeys.approvedPlan,
          margin: EdgeInsets.zero,
          buttonTitle: LocaleKeys.attachTheFile,
          isFilesRequired: false,
          allowMultiple: false,
          singleFileSelector: (state) => state.approvedPlanFile,
          onTap: () => cubit.pickFile(FileType.approvedPlan),
          onRemoveFile: (file) => cubit.removeFile(FileType.approvedPlan),
        ),

        // propertyMap file
        PickFilesWidget<AddPropertyCubit, AddPropertyState>(
          title: LocaleKeys.propertyMap,
          margin: EdgeInsets.zero,
          buttonTitle: LocaleKeys.attachTheFile,
          allowMultiple: false,
          isFilesRequired: false,
          singleFileSelector: (state) => state.propertyMapFile,
          onTap: () => cubit.pickFile(FileType.propertyMap),
          onRemoveFile: (file) => cubit.removeFile(FileType.propertyMap),
        ),

        // Aerial Images
        PickFilesWidget<AddPropertyCubit, AddPropertyState>(
          title: LocaleKeys.aerialPhoto,
          margin: EdgeInsets.zero,
          buttonTitle: LocaleKeys.attachImages,
          isImagesRequired: false,
          allowMultiple: true,
          multiImageSelector: (state) => state.aerialImages,
          onTap: () => cubit.pickImages(ImageType.aerialPhoto),
          onRemoveImage: (image) =>
              cubit.removeImage(image, ImageType.aerialPhoto),
        ), // other file
        PickFilesWidget<AddPropertyCubit, AddPropertyState>(
          title: LocaleKeys.otherAttachments,
          margin: EdgeInsets.zero,
          buttonTitle: LocaleKeys.attach,
          isFilesRequired: false,
          allowMultiple: false,
          singleFileSelector: (state) => state.otherFile,
          onTap: () => cubit.pickFile(FileType.other),
          onRemoveFile: (file) => cubit.removeFile(FileType.other),
        ),
      ],
    );
  }
}

class StreetForm extends StatelessWidget {
  const StreetForm({super.key});

  Future<List<String>> _loadTypes(String? filter) async {
    return ['1', '2', '3', '4'];
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<AddPropertyCubit>();
    final state = context.watch<AddPropertyCubit>().state;

    final count = int.tryParse(state.selectedStreetCount ?? '0') ?? 0;

    return ContainerWidget(
      child: Column(
        spacing: 16.sp,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DefaultDropDownField<String>(
            label: LocaleKeys.numberOfStreets,
            hint: LocaleKeys.numberOfStreets,
            dropDownType: DropDownType.menu,
            selectedItem: state.selectedStreetCount,
            onChanged: cubit.onStreetCountSelected,
            itemAsString: (v) => v ?? '',
            asyncItems: _loadTypes,
            suffixIcon:
                const Icon(Icons.arrow_drop_down, color: AppColors.primary),
            validator: (v) => Validators.validateDropDown(v),
          ),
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
                          controller: state.streetControllers[i],
                          inputType: TextInputType.number,
                          label:
                              '${LocaleKeys.streetWidth} ${i + 1} (${LocaleKeys.squareMeter})',
                          title: LocaleKeys.squareMeter,
                        ),
                      ),
                      if (i + 1 < count)
                        Expanded(
                          child: DefaultTextField(
                            inputType: TextInputType.number,
                            controller: state.streetControllers[i + 1],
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
