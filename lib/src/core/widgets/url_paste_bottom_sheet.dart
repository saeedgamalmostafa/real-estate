import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_base/src/core/widgets/text_fields/default_text_field.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../../config/language/locale_keys.g.dart';
import '../helpers/validators.dart';
import 'buttons/loading_button.dart';

class UrlPasteBottomSheet extends StatefulWidget {
  final Function(LatLng? location) onLocationSelected;

  const UrlPasteBottomSheet({
    super.key,
    required this.onLocationSelected,
  });

  @override
  State<UrlPasteBottomSheet> createState() => _UrlPasteBottomSheetState();
}

class _UrlPasteBottomSheetState extends State<UrlPasteBottomSheet> {
  final TextEditingController _urlController = TextEditingController();
  String? _errorText;

  @override
  void dispose() {
    _urlController.dispose();
    super.dispose();
  }

  Future<void> _pasteFromClipboard() async {
    final clipboardData = await Clipboard.getData('text/plain');
    if (clipboardData?.text != null) {
      setState(() {
        _urlController.text = clipboardData!.text!;
        _errorText = null;
      });
    }
  }

  LatLng? _extractLatLngFromUrl(String url) {
    try {
      final uri = Uri.parse(url);
      if (uri.host.contains('google.com') ||
          uri.host.contains('maps.app.goo.gl')) {
        if (uri.queryParameters.containsKey('q')) {
          final coords = uri.queryParameters['q']!.split(',');
          if (coords.length == 2) {
            final lat = double.tryParse(coords[0].trim());
            final lng = double.tryParse(coords[1].trim());
            if (lat != null && lng != null) {
              return LatLng(lat, lng);
            }
          }
        } else if (uri.queryParameters.containsKey('ll') ||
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
        } else if (url.contains('@') && url.contains(',')) {
          final coordsPart = url.split('@')[1].split(',');
          if (coordsPart.length >= 2) {
            final lat = double.tryParse(coordsPart[0].trim());
            final lng = double.tryParse(coordsPart[1].trim());
            if (lat != null && lng != null) {
              return LatLng(lat, lng);
            }
          }
        }
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  void _onAddProperty() {
    final url = _urlController.text.trim();
    if (url.isEmpty) {
      setState(() {
        _errorText = 'Please paste a Google Maps URL';
      });
      return;
    }

    final location = _extractLatLngFromUrl(url);
    if (location == null) {
      setState(() {
        _errorText = 'Invalid Google Maps URL. Please check and try again.';
      });
      return;
    }

    Navigator.of(context).pop();
    widget.onLocationSelected(location);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom + 16,
        left: 16,
        right: 16,
        top: 16,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: 16),
          DefaultTextField(
            title: LocaleKeys.pasteLink,
            label: LocaleKeys.pasteLink,
            inputType: TextInputType.number,
            controller: _urlController,
            onChanged: (_) {
              if (_errorText != null) {
                setState(() {
                  _errorText = null;
                });
              }
            },
            suffixIcon: IconButton(
              icon: const Icon(Icons.paste),
              onPressed: _pasteFromClipboard,
            ),
            validator: (v) => Validators.validateEmpty(v),
          ),
          const SizedBox(height: 16),
          LoadingButton(
            onTap: _onAddProperty,
            title: LocaleKeys.addProperty,
          )
        ],
      ),
    );
  }
}

// Extension to show the bottom sheet
extension ShowUrlPasteBottomSheet on BuildContext {
  Future<LatLng?> showUrlPasteBottomSheet() async {
    return await showModalBottomSheet<LatLng?>(
      context: this,
      isScrollControlled: true,
      builder: (context) => UrlPasteBottomSheet(
        onLocationSelected: (location) {
          Navigator.of(context).pop(location);
        },
      ),
    );
  }
}
