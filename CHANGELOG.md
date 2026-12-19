# CHANGELOG
All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](http://keepachangelog.com/en/1.0.0/)
and this project adheres to [Semantic Versioning](http://semver.org/spec/v2.0.0.html).

## Unreleased

### Added
- Swift Package Manager support, for iOS, tvOS and Mac Catalyst.

### Changed
- Minimum deployment target is now iOS 15.0.
- Removed CocoaPods support.
- The leading and trailing accessors on `UIView` now follow the layout direction of the view's superview,
  so they respect `semanticContentAttribute` (eg, a container forced to left-to-right in a right-to-left app).
- `applyCornerRadius(relativeTo:)` now works with any containing view, not only the direct superview.
- `scaleBy(_:)` no longer has a default value, which made calling `scaleBy()` ambiguous.

### Fixed
- Most of the API was `internal`, so apps couldn't use it: the `UIView` corner, edge, leading and trailing
  accessors, `offsetBy`, `leadingOffsetBy` and `scaleBy` on `UIView`, the leading and trailing accessors on
  `CGRect`, and `CGSize.box(size:)`.
- `UIView.center` was redefined in terms of `frame`, which is undefined when the view has a transform.
  UIKit's own `center` is used again.
- `applyCornerRadius(relativeTo:)` producing a negative radius when the view was inset further than the radius.
- `fittingSize` and `fillingSize` returning NaN for an empty size.
- Incorrect documentation for several accessors and parameters.
- The README example used `rightCenter` instead of `centerRight`.
