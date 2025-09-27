part of '../imports/presentaion_imports.dart';



class PropertyAttribute {
  final String label;
  String value;
  bool isSelected;

  PropertyAttribute({
    required this.label,
    required this.value,
    this.isSelected = true,
  });

  PropertyAttribute copyWith({
    String? label,
    String? value,
    bool? isSelected,
  }) {
    return PropertyAttribute(
      label: label ?? this.label,
      value: value ?? this.value,
      isSelected: isSelected ?? this.isSelected,
    );
  }
}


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
  // Track checkbox states for property attributes
  late List<PropertyAttribute> _basicInfoAttributes = [];
  late List<PropertyAttribute> _locationInfoAttributes = [];
  late List<PropertyAttribute> _financialInfoAttributes = [];
  bool _isLoading = false;
  
  // API client
  final Dio _dio = Dio(BaseOptions(
    baseUrl: 'https://estate.dars360.com',
    connectTimeout: const Duration(seconds: 30),
    receiveTimeout: const Duration(seconds: 30),
  ));
  
  // Add Dio interceptor for logging
  void _setupDioInterceptor() {
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          debugPrint('Request: ${options.method} ${options.uri}');
          debugPrint('Headers: ${options.headers}');
          debugPrint('Data: ${options.data}');
          return handler.next(options);
        },
        onError: (e, handler) {
          debugPrint('Error: ${e.message}');
          if (e.response != null) {
            debugPrint('Response status: ${e.response?.statusCode}');
            debugPrint('Response data: ${e.response?.data}');
          }
          return handler.next(e);
        },
      ),
    ); 
  }
  
  @override
  void initState() {
    super.initState();
    _initializeAttributes();
    _setupDioInterceptor();
  }
  
  void _initializeAttributes() {
    final property = widget.property;
    final apartment = widget.apartment;
    
    if (property != null) {
      _basicInfoAttributes = [
        PropertyAttribute(label: LocaleKeys.propertyName, value: property.title ?? 'N/A', isSelected: false),
        PropertyAttribute(label: LocaleKeys.propertyType, value: property.stateTypeLocalName ?? 'N/A', isSelected: false),
        PropertyAttribute(label: LocaleKeys.ownershipType, value: property.deedTypeLocalName ?? 'N/A', isSelected: false),
        PropertyAttribute(label: LocaleKeys.area, value: '${property.area ?? 'N/A'} m²', isSelected: false),
        PropertyAttribute(label: LocaleKeys.propertyFacing, value: property.propertyFacadeId?.toString() ?? 'N/A', isSelected: false),
        PropertyAttribute(label: LocaleKeys.numberOfStreets, value: property.streetCount?.toString() ?? 'N/A', isSelected: false),
      ];
      
      _locationInfoAttributes = [
        PropertyAttribute(label: LocaleKeys.city, value: property.cityLocalName ?? 'N/A', isSelected: false),
        PropertyAttribute(label: LocaleKeys.region, value: property.regionLocalName ?? 'N/A', isSelected: false),
        PropertyAttribute(label: LocaleKeys.district, value: property.districLocalName ?? 'N/A', isSelected: false),
      ];
      
      _financialInfoAttributes = [
        PropertyAttribute(label: LocaleKeys.propertyPrice, value: '${property.price?.toStringAsFixed(2) ?? 'N/A'} SAR', isSelected: false),
        PropertyAttribute(label: LocaleKeys.annualIncome, value: '${property.annualIncome?.toStringAsFixed(2) ?? 'N/A'} SAR', isSelected: false),
      ];
    } else if (apartment != null) {
      _basicInfoAttributes = [
        PropertyAttribute(label: 'Apartment Number', value: apartment.unitNumber?.toString() ?? 'N/A', isSelected: false),
        PropertyAttribute(label: 'Unit Face', value: apartment.unitFace ?? 'N/A', isSelected: false),
        PropertyAttribute(label: 'Area', value: '${apartment.area ?? 'N/A'} m²', isSelected: false),
        PropertyAttribute(label: 'Bedrooms', value: apartment.unitCount?.toString() ?? 'N/A', isSelected: false),
        PropertyAttribute(label: 'Bathrooms', value: apartment.bathroomCount?.toString() ?? 'N/A', isSelected: false),
        PropertyAttribute(label: 'Status', value: _getApartmentStatus(apartment.apartmentState), isSelected: false),
      ];
      
      _financialInfoAttributes = [
        PropertyAttribute(label: 'Price', value: '${apartment.price?.toStringAsFixed(2) ?? 'N/A'} SAR', isSelected: false),
        PropertyAttribute(label: 'Customer Name', value: apartment.customerName ?? 'N/A', isSelected: false),
      ];
      
      if (apartment.customerPhone != null) {
        _financialInfoAttributes.add(
          PropertyAttribute(label: 'Customer Phone', value: apartment.customerPhone!, isSelected: false),
        );
      }
    }
  } // 8 items in the grid

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(12, 12, 12, 90),
        child: _buildDetailsExpansionTiles(),
      ),
      // Bottom share button
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: LoadingButton(
            onTap: () {
              final List<Map<String, dynamic>> selectedAttributes = [];
              
              // Add basic info attributes
              for (final attr in _basicInfoAttributes) {
                if (attr.isSelected) {
                  selectedAttributes.add({
                    'label': attr.label,
                    'value': attr.value,
                  });
                }
              }
              
              // Add location attributes if available
              if (widget.property != null) {
                for (final attr in _locationInfoAttributes) {
                  if (attr.isSelected) {
                    selectedAttributes.add({
                      'label': attr.label,
                      'value': attr.value,
                    });
                  }
                }
              }
              
              // Add financial attributes
              for (final attr in _financialInfoAttributes) {
                if (attr.isSelected) {
                  selectedAttributes.add({
                    'label': attr.label,
                    'value': attr.value,
                  });
                }
              }
              
              print('Selected attributes: $selectedAttributes');
              if (selectedAttributes.isNotEmpty) {
                _shareRealEstate(selectedAttributes);
              } else {
                // Show error if no attributes are selected
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Please select at least one attribute to share')),
                );
              }
            }, 
            title: _isLoading ?  LocaleKeys.processing: LocaleKeys.share,
          ),
        ),
      ),
    );
  } 

  Widget _buildCheckboxList(List<PropertyAttribute> attributes, int sectionIndex) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 3,
        ),
        itemCount: attributes.length,
        itemBuilder: (context, index) {
          final attribute = attributes[index];
          return _buildCheckboxItem(
            context,
            text: attribute.label,
            icon: AppAssets.svg.house.toString(),
            isSelected: attribute.isSelected,
            onTap: () {
              setState(() {
                attribute.isSelected = !attribute.isSelected;
              });
            },
          );
        },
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
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: isSelected 
              ? Theme.of(context).primaryColor.withOpacity(0.1) 
              : Colors.grey[100],
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isSelected 
                ? Theme.of(context).primaryColor 
                : Colors.grey[300]!,
            width: 1,
          ),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Row(
          children: [
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                color: isSelected ? Theme.of(context).primaryColor : Colors.white,
                borderRadius: BorderRadius.circular(4),
                border: Border.all(
                  color: isSelected 
                      ? Theme.of(context).primaryColor 
                      : Colors.grey[400]!,
                  width: 1.5,
                ),
              ),
              child: isSelected
                  ? Icon(
                      Icons.check,
                      size: 16,
                      color: Colors.white,
                    )
                  : null,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                text,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: isSelected 
                          ? Theme.of(context).primaryColor 
                          : Colors.black87,
                      fontWeight: FontWeight.w500,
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

  Widget _buildDetailsExpansionTiles() {
    final property = widget.property;
    final isProperty = property != null;
    
    return Column(
      children: [
        // Basic Information Section
        Card(
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.0),
            side: BorderSide(color: Colors.grey.shade300, width: 1.0),
          ),
          child: Container(
              decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8.0),
              color: Colors.transparent,
              ),
              clipBehavior: Clip.antiAlias,
              child: ExpansionTile(
                backgroundColor: Colors.white,
                collapsedBackgroundColor: Colors.white,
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
                _buildCheckboxList(_basicInfoAttributes, 0),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        // Location Information Section (only for properties)
        if (isProperty && _locationInfoAttributes.isNotEmpty)
          Card(
            elevation: 2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8.0),
              side: BorderSide(color: Colors.grey.shade300, width: 1.0),
            ),
            child: Container(
              decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8.0),
              color: Colors.transparent,
              ),
              clipBehavior: Clip.antiAlias,
              child: ExpansionTile(
                backgroundColor: Colors.white,
                collapsedBackgroundColor: Colors.white,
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
                  _buildCheckboxList(_locationInfoAttributes, 1),
                ],
              ),
            ),
          ),
        if (isProperty && _locationInfoAttributes.isNotEmpty) const SizedBox(height: 12),
        // Financial Information Section
        if (_financialInfoAttributes.isNotEmpty)
          Card(
            elevation: 2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8.0),
              side: BorderSide(color: Colors.grey.shade300, width: 1.0),
            ),
            child: Container( 
              decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8.0),
              color: Colors.transparent,
              ),
              clipBehavior: Clip.antiAlias,
              child: ExpansionTile(
                backgroundColor: Colors.white,
                collapsedBackgroundColor: Colors.white,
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
                  _buildCheckboxList(_financialInfoAttributes, 2),
                ],
              ),
            ),
          ),
      ],
    );
  }



  Future<void> _shareRealEstate(List<Map<String, dynamic>> selectedAttributes) async {
    setState(() {
      _isLoading = true;
    });

    try {
      // Create request body based on selected attributes
      final requestBody = {
        'id': widget.property?.id ?? widget.apartment?.id,
        'customerName': selectedAttributes.any((attr) => attr['label'] == 'Customer Name'),
        'customerPhone': selectedAttributes.any((attr) => attr['label'] == 'Customer Phone'),
        'logo': true, // Always include logo
        'title': selectedAttributes.any((attr) => attr['label'] == LocaleKeys.propertyName),
        'city': selectedAttributes.any((attr) => attr['label'] == LocaleKeys.city),
        'region': selectedAttributes.any((attr) => attr['label'] == LocaleKeys.region),
        'district': selectedAttributes.any((attr) => attr['label'] == LocaleKeys.district),
        'eStatTypeLookup': true, // Set based on your requirements
        'stateType': selectedAttributes.any((attr) => attr['label'] == LocaleKeys.propertyType),
        'deedType': selectedAttributes.any((attr) => attr['label'] == LocaleKeys.ownershipType),
        'area': selectedAttributes.any((attr) => attr['label'] == LocaleKeys.area),
        'propertyFacade': selectedAttributes.any((attr) => attr['label'] == LocaleKeys.propertyFacing),
        'entranceType': true, // Set based on your requirements
        'streetCount': selectedAttributes.any((attr) => attr['label'] == LocaleKeys.numberOfStreets),
        'apartmentCount': true, // Set based on your requirements
        'price': selectedAttributes.any((attr) => 
            [LocaleKeys.propertyPrice, 'Price'].contains(attr['label'])),
        'annualIncome': selectedAttributes.any((attr) => 
            attr['label'] == LocaleKeys.annualIncome),
        'details': true, // Set based on your requirements
        'imgs': true, // Set based on your requirements
        'approvedPlanImg': true, // Set based on your requirements
        'propertySketchImg': true, // Set based on your requirements
        'aerialPhotoImg': true, // Set based on your requirements
        'additionalFilesCollection': true, // Set based on your requirements
        'floorCount': true, // Set based on your requirements
      };

      // Make API call
      debugPrint('Sending request with body: $requestBody');
      
      final response = await _dio.post(
        '/Systeam/Systeam/ShareRealEstate',
        data: requestBody,
        options: Options(
          responseType: ResponseType.bytes,
          headers: {
            'Content-Type': 'application/json',
            // Uncomment and add your authorization token if needed
            // 'Authorization': 'Bearer YOUR_ACCESS_TOKEN',
          },
          validateStatus: (status) => status! < 500, // Accept all status codes below 500
        ),
      ).catchError((e) {
        debugPrint('API Error: $e');
        if (e is DioException) {
          debugPrint('Dio error details:');
          debugPrint('  Status code: ${e.response?.statusCode}');
          debugPrint('  Response data: ${e.response?.data}');
          debugPrint('  Headers: ${e.response?.headers}');
          debugPrint('  Request: ${e.requestOptions.method} ${e.requestOptions.path}');
        }
        // rethrow;
      });

      if (response.data == null) {
        throw Exception('No data received from server');
      }

      try {
        // Save PDF file
        final directory = await getApplicationDocumentsDirectory();
        final fileName = 'real_estate_${DateTime.now().millisecondsSinceEpoch}.pdf';
        final filePath = '${directory.path}/$fileName';
        final file = File(filePath);
        
        // Ensure directory exists
        if (!await directory.exists()) {
          await directory.create(recursive: true);
        }
        
        // Write file
        await file.writeAsBytes(response.data as List<int>);
        
        debugPrint('PDF saved to: $filePath');
        
        // Show success message with option to open
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: const Text('PDF saved successfully'),
              action: SnackBarAction(
                label: 'Open',
                onPressed: () async {
                  try {
                    final result = await open_file.OpenFile.open(filePath);
                    debugPrint('Open result: $result');
                  } catch (e) {
                    debugPrint('Error opening file: $e');
                    if (mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Error opening file: $e')),
                      );
                    }
                  }
                },
              ),
            ),
          );
        }
      } catch (e) {
        debugPrint('Error saving file: $e');
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Error saving file: $e')),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e')),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    } 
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
