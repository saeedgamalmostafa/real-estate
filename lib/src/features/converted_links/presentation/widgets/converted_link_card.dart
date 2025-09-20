import 'package:flutter/material.dart';
import 'package:flutter_base/src/core/extensions/text_style_extensions.dart';
import 'package:flutter_base/src/features/converted_links/data/models/converted_link_model.dart';
import 'package:flutter_base/src/features/real_estate/presentation/imports/presentaion_imports.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../../../../config/language/locale_keys.g.dart';
import '../../../../config/res/color_manager.dart';
import '../../../../core/navigation/navigator.dart';

class ConvertedLinkCard extends StatelessWidget {
  final ConvertedLinkModel link;
  final VoidCallback onAddPressed;

  const ConvertedLinkCard({
    Key? key,
    required this.link,
    required this.onAddPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Define colors and styles for easier reuse
    const Color primaryTextColor =
        Color(0xFF005D5B); // A dark teal color from the image
    const Color addButtonColor =
        Color(0xFFF3B81A); // The gold/yellow color from the image

    return Card(
      elevation: 4,
      // Use a rounded rectangle border for the card itself
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.r),
      ),
      clipBehavior: Clip.antiAlias,
      // Ensures content respects the card's border radius
      child: Stack(
        children: [
          // 1. Map Image (as the background)
          Positioned.fill(
            child: Image.network(
              "https://media.wired.com/photos/59269cd37034dc5f91bec0f1/191:100/w_1280,c_limit/GoogleMapTA.jpg?mbid=social_retweet",
              // link.imageUrl ?? "",
              fit: BoxFit.cover,
              // Fallback in case of an error loading the image
              errorBuilder: (context, error, stackTrace) => Container(
                color: Colors.grey[200],
                child: const Icon(Icons.map, size: 50, color: Colors.grey),
              ),
            ),
          ),
          // 3. Bottom Information Panel (Overlapping the map)
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 8.h),
              decoration: BoxDecoration(
                color: Colors.white,
                // Apply border radius only to the top corners
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(16.r),
                  topRight: Radius.circular(16.r),
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Title with location icon
                  Row(
                    children: [
                      Icon(
                        Icons.location_on,
                        color: Theme.of(context)
                            .primaryColor, // Or your primary app color
                        size: 20.sp,
                      ),
                      SizedBox(width: 4.w),
                      Text(
                        link.title,
                        style: const TextStyle().medium.s14.setBlackColor,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                  SizedBox(height: 4.h),
                  // Add Button with custom icon and style
                  GestureDetector(
                    onTap: () {
                      // First try to use lat/lng from the model
                      final location = _extractLatLngFromUrl(link.url);
                      if (location != null) {
                        Go.to(AddPropertyScreen(location: location));
                      } else {
                        // Show error if no location can be determined
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                                'Could not determine location from the link'),
                            backgroundColor: Colors.red,
                          ),
                        );
                      }
                    },
                    child: Row(
                      children: [
                        Container(
                          padding: EdgeInsets.all(2.r),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: addButtonColor, width: 2),
                          ),
                          child: Icon(
                            Icons.add,
                            color: addButtonColor,
                            size: 10.sp,
                          ),
                        ),
                        SizedBox(width: 4.w),
                        Text(
                          LocaleKeys.add, // "Add" in Arabic
                          style: const TextStyle().medium.s14.setBlackColor,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  LatLng? _extractLatLngFromUrl(String url) {
    if (url.isEmpty) return null;

    try {
      // Handle direct lat,lng format
      if (url.contains(',')) {
        final parts = url.split(',');
        if (parts.length >= 2) {
          final lat = double.tryParse(parts[0].trim());
          final lng = double.tryParse(parts[1].trim());
          if (lat != null && lng != null) {
            return LatLng(lat, lng);
          }
        }
      }

      // Handle URL format
      final uri = Uri.tryParse(url);
      if (uri != null) {
        // Check for Google Maps URL format
        if (uri.queryParameters.containsKey('q')) {
          final coords = uri.queryParameters['q']!.split(',');
          if (coords.length == 2) {
            final lat = double.tryParse(coords[0].trim());
            final lng = double.tryParse(coords[1].trim());
            if (lat != null && lng != null) {
              return LatLng(lat, lng);
            }
          }
        }
        // Check for ll or center parameters
        else if (uri.queryParameters.containsKey('ll') ||
            uri.queryParameters.containsKey('center')) {
          final coordsParam =
              uri.queryParameters['ll'] ?? uri.queryParameters['center']!;
          final coords = coordsParam.split(',');
          if (coords.length >= 2) {
            final lat = double.tryParse(coords[0].trim());
            final lng = double.tryParse(coords[1].trim());
            if (lat != null && lng != null) {
              return LatLng(lat, lng);
            }
          }
        }
      }

      // Handle @lat,lng format (common in Google Maps URLs)
      if (url.contains('@') && url.contains(',')) {
        final coordsPart = url.split('@')[1].split(',');
        if (coordsPart.length >= 2) {
          final lat = double.tryParse(coordsPart[0].trim());
          final lng = double.tryParse(coordsPart[1].trim());
          if (lat != null && lng != null) {
            return LatLng(lat, lng);
          }
        }
      }

      return null;
    } catch (e) {
      return null;
    }
  }
}
