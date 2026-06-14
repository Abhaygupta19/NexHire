import 'package:flutter/material.dart';

class BrandingModel {
  final String appName;
  final String logoUrl;
  final String primaryColor;
  final String secondaryColor;
  final String splashImageUrl;

  BrandingModel({
    required this.appName,
    required this.logoUrl,
    required this.primaryColor,
    required this.secondaryColor,
    required this.splashImageUrl,
  });

  factory BrandingModel.fromJson(Map<String, dynamic> json) {
    return BrandingModel(
      appName: json['appName'] ?? 'NexHire',
      logoUrl: json['logoUrl'] ?? '',
      primaryColor: json['primaryColor'] ?? '#2196F3',
      secondaryColor: json['secondaryColor'] ?? '#FFC107',
      splashImageUrl: json['splashImageUrl'] ?? '',
    );
  }

  factory BrandingModel.defaultBranding() {
    return BrandingModel(
      appName: 'NexHire',
      logoUrl: '',
      primaryColor: '#2196F3',
      secondaryColor: '#FFC107',
      splashImageUrl: '',
    );
  }

  Color getPrimaryColor() {
    try {
      String colorStr = primaryColor.replaceAll('#', '');
      if (colorStr.length == 6) colorStr = 'FF$colorStr';
      return Color(int.parse(colorStr, radix: 16));
    } catch (_) {
      return const Color(0xFF2196F3);
    }
  }

  Color getSecondaryColor() {
    try {
      String colorStr = secondaryColor.replaceAll('#', '');
      if (colorStr.length == 6) colorStr = 'FF$colorStr';
      return Color(int.parse(colorStr, radix: 16));
    } catch (_) {
      return const Color(0xFFFFC107);
    }
  }
}
