part of '../imports/presentaion_imports.dart';

class RealEstateScreen extends StatelessWidget {
  const RealEstateScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      appBar: MapAppBar(),
      body: RealEstateBody(),
    );
  }
}
