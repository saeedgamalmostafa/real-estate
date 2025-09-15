part of '../imports/presentaion_imports.dart';

class RealEstateScreen extends StatelessWidget {
  const RealEstateScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create:(context) => sl<RealEstateCubit>()..init() ,
      child: const Scaffold(
        appBar: PropertiesAppBarFilter(),
        body: RealEstateBody(),
      ),
    );
  }
}
