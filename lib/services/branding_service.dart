import '../config/constants/api_constants.dart';
import '../models/branding_model.dart';
import 'api_service.dart';

class BrandingService {
  final ApiService _apiService = ApiService();

  Future<BrandingModel> fetchBranding() async {
    try {
      final response = await _apiService.get(ApiConstants.appBranding)
          .timeout(const Duration(seconds: 5));
      
      if (response.statusCode == 200 && response.data != null) {
        final data = response.data is Map ? response.data : {};
        final brandingData = data['data'] ?? data;
        if (brandingData is Map<String, dynamic>) {
          return BrandingModel.fromJson(brandingData);
        }
      }
      return BrandingModel.defaultBranding();
    } catch (e) {
      return BrandingModel.defaultBranding();
    }
  }
}
