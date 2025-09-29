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
      {
        'text': LocaleKeys.ownershipType,
        'icon': AppAssets.svg.house.toString()
      },
      {
        'text': LocaleKeys.propertyFacing,
        'icon': AppAssets.svg.house.toString()
      },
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
        PropertyAttribute(
            label: LocaleKeys.name,
            value: "customerName" ?? 'N/A',
            isSelected: false),
        PropertyAttribute(
            label: LocaleKeys.phoneNumber,
            value: "customerPhone" ?? 'N/A',
            isSelected: false),
        PropertyAttribute(
            label: LocaleKeys.logo, value: "logo" ?? 'N/A', isSelected: false),
      ];

      _locationInfoAttributes = [
        PropertyAttribute(
            label: LocaleKeys.city, value: "city", isSelected: false),
        PropertyAttribute(
            label: LocaleKeys.region, value: "region", isSelected: false),
        PropertyAttribute(
            label: LocaleKeys.district, value: "district", isSelected: false),
      ];

      _financialInfoAttributes = [
        PropertyAttribute(
            label: LocaleKeys.propertyType,
            value: 'stateType',
            isSelected: false),
        PropertyAttribute(
            label: LocaleKeys.ownershipType,
            value: 'deedType',
            isSelected: false),
        PropertyAttribute(
            label: LocaleKeys.propertyFacing,
            value: 'propertyFacade',
            isSelected: false),
        PropertyAttribute(
            label: LocaleKeys.propertyDetails,
            value: 'details',
            isSelected: false),
        PropertyAttribute(
            label: LocaleKeys.numberOfStreets,
            value: 'streetCount',
            isSelected: false),
        PropertyAttribute(
            label: LocaleKeys.entryStatus,
            value: 'entranceType',
            isSelected: false),
        PropertyAttribute(
            label: LocaleKeys.apartmentCount,
            value: 'apartmentCount',
            isSelected: false),
        PropertyAttribute(
            label: LocaleKeys.floorsCount,
            value: 'floorCount',
            isSelected: false),
        PropertyAttribute(
            label: LocaleKeys.area, value: 'area', isSelected: false),
        PropertyAttribute(
            label: LocaleKeys.aerialPhotographer,
            value: 'aerialPhotoImg',
            isSelected: false),
        PropertyAttribute(
            label: LocaleKeys.propertyMap,
            value: 'propertySketchImg',
            isSelected: false),
        PropertyAttribute(
            label: LocaleKeys.otherAttachments,
            value: 'additionalFilesCollection',
            isSelected: false),
        PropertyAttribute(
            label: LocaleKeys.propertyPrice, value: 'price', isSelected: false),
        PropertyAttribute(
            label: LocaleKeys.annualIncome,
            value: 'annualIncome',
            isSelected: false),
      ];
    } else if (apartment != null) {
      _basicInfoAttributes = [
        PropertyAttribute(
            label: LocaleKeys.name, value: "PersonalName", isSelected: false),
        PropertyAttribute(
            label: LocaleKeys.phoneNumber,
            value: "PersonalPhone",
            isSelected: false),
        PropertyAttribute(
          label: LocaleKeys.logo,
          value: "PersonalLogo",
        ),
      ];

      _financialInfoAttributes = [
        PropertyAttribute(
            label: LocaleKeys.tenantName, value: "PersonalName", isSelected: false),
        PropertyAttribute(
            label: LocaleKeys.phoneNumber,
            value: "PersonalPhone",
            isSelected: false),
        PropertyAttribute(
            label: LocaleKeys.title,
            value: "Title",
            isSelected: false),
        PropertyAttribute(
            label: LocaleKeys.images,
            value: "Imgs",
            isSelected: false),
        PropertyAttribute(
            label: LocaleKeys.area,
            value: "area",
            isSelected: false),
        PropertyAttribute(
            label: LocaleKeys.area,
            value: "price",
            isSelected: false),
        PropertyAttribute(
            label: LocaleKeys.numberOfBedrooms,
            value: "Bathroomcount",
            isSelected: false),
        PropertyAttribute(
            label: LocaleKeys.romsCount, value: "RoomCount", isSelected: false),
      ];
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
          child: ElevatedButton(
            onPressed: _isLoading ? null : _onSharePressed,
            style: ElevatedButton.styleFrom(
              backgroundColor: Theme.of(context).primaryColor,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: _isLoading
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      color: Colors.white,
                      strokeWidth: 2,
                    ),
                  )
                : Text(
                    LocaleKeys.share,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
          ),
        ),
      ),
    );
  }

  Future<void> _onSharePressed() async {
    final selectedAttributes = [
      ..._basicInfoAttributes
          .where((attr) => attr.isSelected)
          .map((attr) => {'label': attr.label, 'value': attr.value}),
      ..._locationInfoAttributes
          .where((attr) => attr.isSelected)
          .map((attr) => {'label': attr.label, 'value': attr.value}),
      ..._financialInfoAttributes
          .where((attr) => attr.isSelected)
          .map((attr) => {'label': attr.label, 'value': attr.value}),
    ];

    if (selectedAttributes.isEmpty) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text(LocaleKeys.pleaseSelectAtLeastOneAttributeToShare)),
        );
      }
      return;
    }

    try {
      setState(() => _isLoading = true);

      if (widget.property != null) {
        await _shareRealEstate(selectedAttributes);
      } else if (widget.apartment != null) {
        await _shareApartment(selectedAttributes);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: ${e.toString()}')),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  Widget _buildCheckboxList(
      List<PropertyAttribute> attributes, int sectionIndex) {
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
            color:
                isSelected ? Theme.of(context).primaryColor : Colors.grey[300]!,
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
                color:
                    isSelected ? Theme.of(context).primaryColor : Colors.white,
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
              tilePadding:
                  const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              childrenPadding: EdgeInsets.zero,
              collapsedIconColor: Colors.grey[700],
              iconColor: Theme.of(context).primaryColor,
              title: Text(
                LocaleKeys.personalInformation,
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
                tilePadding:
                    const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                childrenPadding: EdgeInsets.zero,
                collapsedIconColor: Colors.grey[700],
                iconColor: Theme.of(context).primaryColor,
                title: Text(
                  LocaleKeys.basicInformation,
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
        if (isProperty && _locationInfoAttributes.isNotEmpty)
          const SizedBox(height: 12),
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
                tilePadding:
                    const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                childrenPadding: EdgeInsets.zero,
                collapsedIconColor: Colors.grey[700],
                iconColor: Theme.of(context).primaryColor,
                title: Text(
                  property != null
                      ? LocaleKeys.propertyInformation
                      : LocaleKeys.apartmentInfo,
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

  Future<void> _shareApartment(
      List<Map<String, dynamic>> selectedAttributes) async {
    setState(() {
      _isLoading = true;
    });

    try {
      // Create a map to hold the final request body
      final Map<String, dynamic> requestBody = {
        'id': widget.apartment?.id ?? widget.property?.id,
      };

      // Combine all attributes from different sections
      final allAttributes = [
        ..._basicInfoAttributes,
        ..._financialInfoAttributes,
        ..._locationInfoAttributes,
      ];

      // Add selected attributes to request body
      for (final attr in allAttributes) {
        if (attr.isSelected) {
          // Convert the attribute value to the expected key in the request body
          final attrKey = attr.value.toLowerCase();
          
          // Special handling for specific keys that might have different names
          if (attrKey == 'personalname') {
            requestBody['customerName'] = true;
          } else if (attrKey == 'personalphone') {
            requestBody['customerPhone'] = true;
          } else if (attrKey == 'bathroomcount') {
            requestBody['bathroomCount'] = true;
          } else if (attrKey == 'roomcount') {
            requestBody['roomCount'] = true;
          } else if (attrKey == 'imgs') {
            requestBody['imgs'] = true;
          } else {
            // For all other attributes, use the value as the key in camelCase
            final key = attrKey.replaceAllMapped(
              RegExp(r'([a-z])([A-Z])'),
              (match) => '${match.group(1)}${match.group(2)?.toLowerCase()}',
            );
            requestBody[key] = true;
          }
        }
      }

      debugPrint('Sending apartment share request with body: $requestBody');

      final response = await _dio.post(
        '/Systeam/Systeam/ShareApartment',
        data: requestBody,
        options: Options(
          responseType: ResponseType.bytes,
          headers: {
            'Content-Type': 'application/json',
            // 'Authorization': 'Bearer YOUR_ACCESS_TOKEN',
          },
          validateStatus: (status) => status! < 500,
        ),
      );

      if (response.data == null) {
        throw Exception('No data received from server');
      }

      // Save PDF file
      try {
        final directory = await getApplicationDocumentsDirectory();
        final fileName =
            'apartment_${DateTime.now().millisecondsSinceEpoch}.pdf';
        final filePath = '${directory.path}/$fileName';
        final file = File(filePath);

        if (!await directory.exists()) {
          await directory.create(recursive: true);
        }

        await file.writeAsBytes(response.data as List<int>);

        debugPrint('PDF saved to: $filePath');

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(LocaleKeys.pdfSavedSuccessfully),
              action: SnackBarAction(
                label: LocaleKeys.open,
                onPressed: () async {
                  try {
                    final result = await open_file.OpenFile.open(filePath);
                    debugPrint('Open result: $result');
                  } catch (e) {
                    debugPrint('Error opening file: $e');
                    if (mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('${LocaleKeys.someThingWentWrong}: $e')),
                      );
                    }
                  }
                },
              ),
            ),
          );
        }
      } catch (e) {
        debugPrint('${LocaleKeys.someThingWentWrong}: $e');
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('${LocaleKeys.someThingWentWrong}: $e')),
          );
        }
      }
    } catch (e) {
      debugPrint('Error sharing apartment: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: ${e.toString()}')),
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

  Future<void> _shareRealEstate(
      List<Map<String, dynamic>> selectedAttributes) async {
    setState(() {
      _isLoading = true;
    });

    try {
      // Create a map to hold the final request body
      final Map<String, dynamic> requestBody = {
        'id': widget.property?.id ?? widget.apartment?.id,
      };

      // Combine all attributes from different sections
      final allAttributes = [
        ..._basicInfoAttributes,
        ..._financialInfoAttributes,
        ..._locationInfoAttributes,
      ];

      // Add selected attributes to request body
      for (final attr in allAttributes) {
        if (attr.isSelected) {
          // Convert the attribute value to the expected key in the request body
          final attrKey = attr.value.toLowerCase();
          
          // Special handling for specific keys that might have different names
          if (attrKey == 'personalname') {
            requestBody['customerName'] = true;
          } else if (attrKey == 'personalphone') {
            requestBody['customerPhone'] = true;
          } else if (attrKey == 'statetype') {
            requestBody['stateType'] = true;
          } else if (attrKey == 'deedtype') {
            requestBody['deedType'] = true;
          } else if (attrKey == 'propertyfacade') {
            requestBody['propertyFacade'] = true;
          } else if (attrKey == 'entrancetype') {
            requestBody['entranceType'] = true;
          } else if (attrKey == 'streetcount') {
            requestBody['streetCount'] = true;
          } else if (attrKey == 'apartmentcount') {
            requestBody['apartmentCount'] = true;
          } else if (attrKey == 'floorcount') {
            requestBody['floorCount'] = true;
          } else if (attrKey == 'estattypelookup') {
            requestBody['eStatTypeLookup'] = true;
          } else if (attrKey == 'annualincome') {
            requestBody['annualIncome'] = true;
          } else if (attrKey == 'approvedplanimg') {
            requestBody['approvedPlanImg'] = true;
          } else if (attrKey == 'propertysketchimg') {
            requestBody['propertySketchImg'] = true;
          } else if (attrKey == 'aerialphotoimg') {
            requestBody['aerialPhotoImg'] = true;
          } else if (attrKey == 'additionalfilescollection') {
            requestBody['additionalFilesCollection'] = true;
          } else {
            // For all other attributes, use the value as the key in camelCase
            final key = attrKey.replaceAllMapped(
              RegExp(r'([a-z])([A-Z])'),
              (match) => '${match.group(1)}${match.group(2)?.toLowerCase()}',
            );
            requestBody[key] = true;
          }
        }
      }

      // Make API call
      debugPrint('Sending request with body: $requestBody');

      final response = await _dio
          .post(
        '/Systeam/Systeam/ShareRealEstate',
        data: requestBody,
        options: Options(
          responseType: ResponseType.bytes,
          headers: {
            'Content-Type': 'application/json',
            // Uncomment and add your authorization token if needed
            // 'Authorization': 'Bearer YOUR_ACCESS_TOKEN',
          },
          validateStatus: (status) =>
              status! < 500, // Accept all status codes below 500
        ),
      )
          .catchError((e) {
        debugPrint('API Error: $e');
        if (e is DioException) {
          debugPrint('Dio error details:');
          debugPrint('  Status code: ${e.response?.statusCode}');
          debugPrint('  Response data: ${e.response?.data}');
          debugPrint('  Headers: ${e.response?.headers}');
          debugPrint(
              '  Request: ${e.requestOptions.method} ${e.requestOptions.path}');
        }
        // rethrow;
      });

      if (response.data == null) {
        throw Exception('No data received from server');
      }

      try {
        // Save PDF file
        final directory = await getApplicationDocumentsDirectory();
        final fileName =
            'real_estate_${DateTime.now().millisecondsSinceEpoch}.pdf';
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
              content: Text(LocaleKeys.pdfSavedSuccessfully),
              action: SnackBarAction(
                label: LocaleKeys.open,
                onPressed: () async {
                  try {
                    final result = await open_file.OpenFile.open(filePath);
                    debugPrint('Open result: $result');
                  } catch (e) {
                    debugPrint('Error opening file: $e');
                    if (mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('${LocaleKeys.someThingWentWrong}: $e')),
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
            SnackBar(content: Text('${LocaleKeys.someThingWentWrong}: $e')),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('${LocaleKeys.someThingWentWrong}: $e')),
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
