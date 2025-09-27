part of '../imports/presentaion_imports.dart';

class CheckboxGrid extends StatelessWidget {
  final List<bool> values;
  final Function(int index, bool value) onChanged;

  const CheckboxGrid({
    super.key,
    required this.values,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final items = [
      {'text': LocaleKeys.propertyName, 'icon': AppAssets.svg.house.toString()},
      {'text': LocaleKeys.city, 'icon': AppAssets.svg.house.toString()},
      {'text': LocaleKeys.ownershipType, 'icon': AppAssets.svg.house.toString()},
      {'text': LocaleKeys.propertyFacing, 'icon': AppAssets.svg.house.toString()},
      {'text': LocaleKeys.district, 'icon': AppAssets.svg.house.toString()},
      {'text': LocaleKeys.propertyType, 'icon': AppAssets.svg.house.toString()},
      {'text': LocaleKeys.area, 'icon': AppAssets.svg.house.toString()},
      {'text': LocaleKeys.entryStatus, 'icon': AppAssets.svg.house.toString()},
    ];
 
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            LocaleKeys.chooseTheElementsYouWantToShare,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
            // textDirection: TextDirection.rtl,
          ),
          const SizedBox(height: 16),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 3,
            ),
            itemCount: items.length,
            itemBuilder: (context, index) {
              return _buildCheckboxItem(
                context,
                text: items[index]['text'] as String,
                icon: items[index]['icon'] as String,
                isSelected: values[index],
                onTap: () => onChanged(index, !values[index]),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildCheckboxItem(
    BuildContext context, {
    required String text,
    required String icon,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: AppColors.primary.withOpacity(0.1),
          // color:
          //     isSelected ? AppColors.primary.withOpacity(0.1) : AppColors.grey,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isSelected ? AppColors.primary : Colors.transparent,
            width: 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                color: isSelected ? AppColors.primary : Colors.white,
                borderRadius: BorderRadius.circular(4),
                border: Border.all(
                  color: isSelected ? AppColors.primary : AppColors.grey,
                  width: 1.5,
                ),
              ),
              child: isSelected
                  ? const Icon(Icons.check, size: 14, color: Colors.white)
                  : null,
            ),
            const SizedBox(width: 8),
            SvgPicture.asset(
              icon,
              width: 20,
              height: 20,
              color: isSelected ? AppColors.primary : AppColors.grey,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                text,
                style: TextStyle(
                  color: isSelected ? AppColors.primary : Colors.black87,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  fontSize: 12,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ShareImagesScreen extends StatefulWidget {
  const ShareImagesScreen({
    super.key,
    this.property,
    this.apartment,
  });

  final PropertyDetailsModel? property;
  final ApartmentListItem? apartment;

  @override
  State<ShareImagesScreen> createState() => _ShareImagesScreenState();
}

class _ShareImagesScreenState extends State<ShareImagesScreen> {
  final Set<int> _selected = {};
  final List<bool> _checkboxValues =
      List.filled(8, false); // 8 items in the grid

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(12, 12, 12, 90),
        child: Column(
          children: [
            const SizedBox(height: 20),
            CheckboxGrid(
              values: _checkboxValues,
              onChanged: (index, value) {
                setState(() {
                  _checkboxValues[index] = value;
                });
              },
            ),
            const SizedBox(height: 20),
            // Property/Apartment Details Expansion Tiles
            _buildDetailsExpansionTiles(),
          ],
        ),
      ),
      // Bottom share button
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: LoadingButton(
            onTap: () {
              // Convert checkbox values to 0s and 1s for API
              final List<int> apiValues =
                  _checkboxValues.map((value) => value ? 1 : 0).toList();
              print('Sending to API: $apiValues');
              // TODO: Call your API with the values
            },
            title: LocaleKeys.share,
          ),
        ),
      ),
    );
  }

  Widget _buildDetailsExpansionTiles() {
    final property = widget.property;
    final apartment = widget.apartment;
    final isProperty = property != null;

    return Column(
      children: [
        // Basic Information Section
        Card(
          color: Colors.white,
          // margin: const EdgeInsets.symmetric(vertical: 8.0),
          elevation: 2,
          shape: RoundedRectangleBorder(  
            borderRadius: BorderRadius.circular(8.0),
            side: BorderSide(color: Colors.grey.shade300, width: 1.0),
          ),
          child: ExpansionTile(
            tilePadding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            childrenPadding: EdgeInsets.zero,
            collapsedIconColor: Colors.grey[700],  
            iconColor: Theme.of(context).primaryColor,
            title: Text(
              LocaleKeys.generalInformation,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).primaryColor,
                  ),
            ),
            children: [
              Container(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (isProperty) ..._buildPropertyBasicInfo(property)
                    else if (apartment != null) ..._buildApartmentBasicInfo(apartment),
                  ],
                ),
              ),
            ],
          ),
        ),
        // Location Information Section
        if (isProperty) // Only show location for properties
          Card(
            color: Colors.white,
            elevation: 2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8.0),
              side: BorderSide(color: Colors.grey.shade300, width: 1.0),
            ),
            child: ExpansionTile(
              tilePadding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              childrenPadding: EdgeInsets.zero,
              collapsedIconColor: Colors.grey[700],
              iconColor: Theme.of(context).primaryColor,
              title: Text(
                LocaleKeys.locationInformation,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).primaryColor,
                    ), 
              ),
              children: [
                Container(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: _buildLocationInfo(property),
                  ),
                ),
              ],
            ),
          ),
        // Financial Information Section
        Card(
          color: Colors.white,
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.0),
            side: BorderSide(color: Colors.grey.shade300, width: 1.0),
          ),

          child: ExpansionTile(
            tilePadding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            childrenPadding: EdgeInsets.zero,
            collapsedIconColor: Colors.grey[700],
            iconColor: Theme.of(context).primaryColor,
            title: Text(
              LocaleKeys.financialInformation,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).primaryColor,
                  ),
            ),
            children: [
              Container(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (isProperty) ..._buildPropertyFinancialInfo(property)
                    else if (apartment != null) ..._buildApartmentFinancialInfo(apartment),
                  ],
                ),
              ),
            ],
          ),
        )],
    );
  }

  List<Widget> _buildPropertyBasicInfo(PropertyDetailsModel property) {
    return [
      _buildInfoRow(LocaleKeys.propertyName, property.title ?? 'N/A'),
      _buildInfoRow(LocaleKeys.propertyType, property.stateTypeLocalName ?? 'N/A'),
      _buildInfoRow(LocaleKeys.ownershipType, property.deedTypeLocalName ?? 'N/A'),
      _buildInfoRow(LocaleKeys.area, '${property.area ?? 'N/A'} m²'),
      _buildInfoRow(LocaleKeys.propertyFacing, property.propertyFacadeId?.toString() ?? 'N/A'),
      _buildInfoRow(LocaleKeys.numberOfStreets, property.streetCount?.toString() ?? 'N/A'),
    ];
  }

  List<Widget> _buildApartmentBasicInfo(ApartmentListItem apartment) {
    return [
      _buildInfoRow('Apartment Number', apartment.unitNumber?.toString() ?? 'N/A'),
      _buildInfoRow('Unit Face', apartment.unitFace ?? 'N/A'),
      _buildInfoRow('Area', '${apartment.area ?? 'N/A'} m²'),
      _buildInfoRow('Bedrooms', apartment.unitCount?.toString() ?? 'N/A'),
      _buildInfoRow('Bathrooms', apartment.bathroomCount?.toString() ?? 'N/A'),
      _buildInfoRow('Status', _getApartmentStatus(apartment.apartmentState)),
    ];
  }

  List<Widget> _buildLocationInfo(PropertyDetailsModel property) {
    return [
      _buildInfoRow(LocaleKeys.city, property.cityLocalName ?? 'N/A'),
      _buildInfoRow(LocaleKeys.region, property.regionLocalName ?? 'N/A'),
      _buildInfoRow(LocaleKeys.district, property.districLocalName ?? 'N/A'),
    ];
  }

  List<Widget> _buildPropertyFinancialInfo(PropertyDetailsModel property) {
    return [
      _buildInfoRow(LocaleKeys.propertyPrice, '${property.price?.toStringAsFixed(2) ?? 'N/A'} SAR'),
      _buildInfoRow(LocaleKeys.annualIncome, '${property.annualIncome?.toStringAsFixed(2) ?? 'N/A'} SAR'),
    ];
  }

  List<Widget> _buildApartmentFinancialInfo(ApartmentListItem apartment) {
    return [
      _buildInfoRow('Price', '${apartment.price?.toStringAsFixed(2) ?? 'N/A'} SAR'),
      _buildInfoRow('Customer Name', apartment.customerName ?? 'N/A'),
      if (apartment.customerPhone != null)
        _buildInfoRow('Customer Phone', apartment.customerPhone!),
    ];
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(fontWeight: FontWeight.w500),
          ),
          Text(
            value,
            style: const TextStyle(color: Colors.grey),
          ),
        ],
      ),
    );
  }

  String _getApartmentStatus(num? status) {
    if (status == null) return 'N/A';
    switch (status.toInt()) {
      case 0:
        return 'Available';
      case 1:
        return 'Rented'; 
      case 2:
        return 'Under Maintenance';
      default:
        return 'N/A';
    }
  }
}
