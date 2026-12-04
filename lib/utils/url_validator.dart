class UrlValidator {
  static Map<String, dynamic> validate(String url) {
    if (url.isEmpty) {
      return {
        'isValid': false,
        'message': 'URL cannot be empty',
      };
    }

    try {
      final uri = Uri.parse(url);

      // Check if scheme is present
      if (uri.scheme.isEmpty) {
        return {
          'isValid': false,
          'message': 'URL must start with http:// or https://',
        };
      }

      // Check if scheme is http or https
      if (uri.scheme != 'http' && uri.scheme != 'https') {
        return {
          'isValid': false,
          'message': 'Only HTTP and HTTPS URLs are allowed',
        };
      }

      // Check if host is present
      if (uri.host.isEmpty) {
        return {
          'isValid': false,
          'message': 'Invalid URL format',
        };
      }

      return {
        'isValid': true,
        'message': null,
      };
    } catch (e) {
      return {
        'isValid': false,
        'message': 'Invalid URL format',
      };
    }
  }

  static String ensureScheme(String url) {
    if (!url.startsWith('http://') && !url.startsWith('https://')) {
      return 'https://$url';
    }
    return url;
  }
}
