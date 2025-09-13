part of '../../imports/presentaion_imports.dart';

class RealEstateCubit extends Cubit<RealEstateState> {
  RealEstateCubit(
      {required this.getAllPropertiesUseCase, required this.getEstateUseCase})
      : super(const RealEstateState());

  final GetAllPropertiesUseCase getAllPropertiesUseCase;
  final GetEstateUseCase getEstateUseCase;

  init() {
    getAllProperties();
    loadEstates();
  }

  Future<void> getAllProperties() async {
    emit(state.copyWith(status: BaseStatus.loading));
    final result = await getAllPropertiesUseCase(
        GetAllPropertiesUseCaseWithFilter(typeId: state.typeId));

    result.when(
      (data) {
        emit(state.copyWith(
          properties: data.data ?? [],
          status: BaseStatus.success,
        ));
      },
      (error) {
        emit(state.copyWith(
          status: BaseStatus.error,
        ));
      },
    );
  }

  Future<void> loadEstates() async {
    emit(state.copyWith(estatesStatus: BaseStatus.loading));
    final result = await getEstateUseCase();

    result.when(
      (data) {
        emit(state.copyWith(
          estateTypes: data.data ?? [],
          estatesStatus: BaseStatus.success,
        ));
      },
      (error) {
        emit(state.copyWith(
          estatesStatus: BaseStatus.error,
        ));
      },
    );
  }

  Future<void> pickFile(FileType type) async {
    final picked = await Helpers.getDocument(); // returns File?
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

  // optional helper to deduplicate by path
  List<File> _uniqueByPath(List<File> files) {
    final seen = <String>{};
    final out = <File>[];
    for (final f in files) {
      if (seen.add(f.path)) out.add(f);
    }
    return out;
  }
}

enum ImageType { aerialPhoto, propertyImage }

enum FileType { approvedPlan, propertyMap, other }
