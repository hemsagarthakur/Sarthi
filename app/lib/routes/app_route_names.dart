/// Names and paths for the routes that currently have working views.
abstract final class AppRouteNames {
  static const foundation = 'foundation';
  static const navigationCheck = 'navigationCheck';
  static const componentGallery = 'componentGallery';
}

abstract final class AppRoutePaths {
  static const foundation = '/';
  static const navigationCheck = '/navigation-check';

  /// Debug builds only (FD19).
  static const componentGallery = '/debug/components';
}
