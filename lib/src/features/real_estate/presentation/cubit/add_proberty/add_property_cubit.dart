part of '../../imports/presentaion_imports.dart';

class AddPropertyCubit extends Cubit<AddPropertyState> {
  final GetCitiesUseCase getCitiesUseCase;
  final GetRegionsUseCase getRegionsUseCase;
  final GetDeedTypesUseCase getDeedTypesUseCase;
  final GetEntranceTypesUseCase getEntranceTypesUseCase;
  final GetEstatTypeUseCase getEstatTypeUseCase;
  final GetNeberhoodUseCase getNeberhoodUseCase;
  final GetEstateUseCase getEstateUseCase;
  AddPropertyCubit({
    required this.getNeberhoodUseCase,
    required this.getCitiesUseCase,
    required this.getRegionsUseCase,
    required this.getDeedTypesUseCase,
    required this.getEntranceTypesUseCase,
    required this.getEstatTypeUseCase,
    required this.getEstateUseCase,
  }) : super(const AddPropertyState());

  Future<void> pickFile(FileType type) async {
    final picked = await Helpers.getDocument();
    if (picked == null) return;

    switch (type) {
      case FileType.approvedPlan:
        emit(state.copyWith(approvedPlanFile: picked));
        break;
      case FileType.propertyMap:
        emit(state.copyWith(propertyMapFile: picked));
        break;
      case FileType.other:
        emit(state.copyWith(otherFile: picked));
        break;
    }
  }

  void removeFile(FileType type) {
    switch (type) {
      case FileType.approvedPlan:
        emit(state.clearApprovedPlanFile());
        break;
      case FileType.propertyMap:
        emit(state.clearPropertyMapFile());
        break;
      case FileType.other:
        emit(state.clearOtherFile());
        break;
    }
  }

  Future<void> pickImages(ImageType type) async {
    final pickedFiles = await Helpers.getImages(); // returns List<File>
    if (pickedFiles.isEmpty) return;

    switch (type) {
      case ImageType.propertyImage:
        final updated =
            _uniqueByPath([...state.propertyImages, ...pickedFiles]);
        emit(state.copyWith(propertyImages: updated));
        break;
      case ImageType.aerialPhoto:
        final updated = _uniqueByPath([...state.aerialImages, ...pickedFiles]);
        emit(state.copyWith(aerialImages: updated));
        break;
    }
  }

  void removeImage(File image, ImageType type) {
    switch (type) {
      case ImageType.propertyImage:
        final updated = List<File>.from(state.propertyImages)
          ..removeWhere((f) => f.path == image.path);
        emit(state.copyWith(propertyImages: updated));
        break;
      case ImageType.aerialPhoto:
        final updated = List<File>.from(state.aerialImages)
          ..removeWhere((f) => f.path == image.path);
        emit(state.copyWith(aerialImages: updated));
        break;
    }
  }

  List<File> _uniqueByPath(List<File> files) {
    final seen = <String>{};
    final out = <File>[];
    for (final f in files) {
      if (seen.add(f.path)) out.add(f);
    }
    return out;
  }

// apis

  Future<void> getCities() async {
    // emit(state.copyWith(baseStatus: BaseStatus.loading));
    final result = await getCitiesUseCase(1);
    result.when(
      (success) {
        if (!success.isSuccess) {
          AppSnackBar.show(success.responseMessage, kind: SnackKind.error);
          return;
        }
        emit(state.copyWith(cities: success.data));
      },
      (error) {
        AppSnackBar.show(error.responseMessage, kind: SnackKind.error);
      },
    );
  }
}
