class ApiEndpoint {
  // Base URL for the API
  static const String baseUrl = 'https://sme.sosme.api.elitevigour.com';
  
  // API endpoints
  static const String jobList = '/api/v7/public/jb-post/get-list';
  
  // Get full image URL
  static String getImageUrl(String? imagePath) {
    if (imagePath == null || imagePath.isEmpty) {
      return '';
    }

    // Remove /static/media/ prefix if present
    String cleanPath = imagePath;
    
    if (cleanPath.startsWith('/static/media/elitevigour.com')) {
      // Remove '/static/media/' prefix
      cleanPath = cleanPath.replaceFirst('/static/media/', '');
      // Return full URL with https://
      return 'https://$cleanPath';
    } else if (cleanPath.startsWith('/static/media/')) {
      // For other domains, keep after /static/media/
      cleanPath = cleanPath.replaceFirst('/static/media/', '');
      return 'https://$cleanPath';
    } else if (cleanPath.startsWith('http://') || cleanPath.startsWith('https://')) {
      // Already a full URL
      return cleanPath;
    } else if (cleanPath.startsWith('/')) {
      // Relative path starting with /
      return '$baseUrl$cleanPath';
    } else {
      // Relative path without /
      return '$baseUrl/$cleanPath';
    }
  }
}