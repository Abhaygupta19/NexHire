import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/branding_model.dart';
import '../services/branding_service.dart';

final brandingServiceProvider = Provider((ref) => BrandingService());

final brandingProvider = FutureProvider<BrandingModel>((ref) async {
  final service = ref.watch(brandingServiceProvider);
  return await service.fetchBranding();
});
