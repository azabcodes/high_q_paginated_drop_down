# Changelog

All notable changes to this package will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [2.1.10] - 2026-12-04

### Changed
- Migrated Material imports to the official `material_ui` package.
- Updated the minimum SDK constraints to Dart `^3.14.0` and Flutter `>=3.50.1`.

## [2.1.9] - 2026-11-01

### Added
- **Grouped Items Support**: Organize items into sections with custom headers using `GroupProps` (`groupBy`, `groupHeaderBuilder`, `showGroups`) for both single and multi-select dropdowns.
- **Selection Limits**: Restrict the number of selectable items in multi-select mode with `SelectionLimitProps(maxSelectableItems, onMaxSelectionReached)`.
- **Select All / Deselect All**: One-click action to toggle all items via `PopupPropsMultiSelection.menu(showSelectAll: true)` and configurable `SelectAllProps`.
- **Native Form Validation**: Integrated single-select validation via `SingleValidatorProps` with Flutter's standard `Form` widget and `onSaved` callback.
- **Keyboard Navigation**: Added keyboard navigation support (Arrow Up, Arrow Down, Enter) for Desktop and Web applications.
- **Smart In-Memory Caching**: Added `enableCache` option to `PaginatedRequestProps` to cache previously loaded pages and reduce redundant API calls during scrolling and search.
- **Search Optimization**: Enhanced debounce duration handling and search filtering performance.
- Added comprehensive `GroupedMultiSelectExample` in the example application.

### Changed
- Updated Dart SDK constraint to `^3.13.2`.
- Updated dependencies (`async: ^2.13.1`, `version: ^3.0.2`, `flutter_lints: ^6.0.0`).
- Replaced outdated `library` declaration with modern unnamed library syntax.

---

## [2.1.7] - 2026-01-24

### Fixed
- Fixed custom model equality checks during dynamic pagination updates.
- Improved asynchronous error handling and fallback behavior in dropdown builders.

---

## [2.1.6] - 2026-01-24

### Fixed
- Fixed multi-select checkbox state persistence when reopening the dropdown or scrolling across paginated pages.

### Added
- Introduced `compareFn` in `FilterAndCompareProps` to support custom object comparison without requiring reference equality.
- Added detailed documentation and guidelines for object comparison in `IMPORTANT_COMPARE_FUNCTION.md`.

---

## [2.1.5] - 2026-01-24

### Added
- Added custom empty state widget builder (`emptyBuilder`) when search produces no results or data list is empty.
- Added comprehensive `EmptyDataExample` component in the example app.

### Changed
- Refined popup menu positioning and styling properties.

---

## [2.1.4] - 2026-01-24

### Added
- Unified API: Introduced `HighQDropDown` widget with convenient named constructors:
  - `HighQDropDown(...)`: Main constructor for basic single-selection.
  - `HighQDropDown.paginated(...)`: Asynchronous single-selection with page-by-page fetching.
  - `HighQDropDown.multiSelect(...)`: Multi-selection from a static or async list.
  - `HighQDropDown.paginatedMultiSelect(...)`: Multi-selection with paginated async data.
- Added customizable dialog and modal bottom sheet popup decorations (`DropDownDecoratorProps`, `DialogProps`, `ModalBottomSheetProps`).

---

## [2.1.3] - 2026-01-13

### Added
- Paginated multi-selection support (`HighQMultiSelectPaginatedDropDown`).
- Enhanced search properties and customizable clear button props.

---

## [2.1.2] - 2025-01-28

### Fixed
- Multi-select dropdown layout rendering issues and chip decoration styling.

---

## [2.1.1] - 2025-01-15

### Added
- Added multi-select checkbox widgets and confirmation buttons.
- Added support for custom chip rendering and item removal callbacks.

---

## [2.1.0] - 2024-07-25

### Added
- Initial multi-selection architecture and properties.
- Support for `ItemsLogicProps` and `MethodLogicProps`.

---

## [2.0.0] - 2024-05-06

### Changed
- Major architectural refactor of dropdown controller and property models.
- Modularized single-select and multi-select components for better maintainability.

---

## [1.0.9] - 2024-03-24

### Added
- Search debouncing and pagination scroll listener optimizations.

---

## [1.0.0] - 2024-01-30

### Added
- Initial release of `high_q_paginated_drop_down`.
- Asynchronous pagination support with infinite scroll.
- Search filtering for dropdown items.
