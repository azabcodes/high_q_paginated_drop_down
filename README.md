# High Q Paginated DropDown

[![pub package](https://img.shields.io/pub/v/high_q_paginated_drop_down.svg)](https://pub.dev/packages/high_q_paginated_drop_down)
[![pub points](https://img.shields.io/pub/points/high_q_paginated_drop_down.svg)](https://pub.dev/packages/high_q_paginated_drop_down/score)
[![license](https://img.shields.io/badge/license-MIT-blue.svg)](https://github.com/azabcodes/high_q_paginated_drop_down/blob/master/LICENSE)

A powerful, performant, and highly customizable Flutter dropdown package. It supports **single and multi-selection**, **asynchronous pagination** with infinite scrolling, **in-memory caching**, **live search with debouncing**, **item grouping with headers**, **selection limits**, **keyboard navigation**, and **native Flutter Form validation**.

---

## 📸 Preview

<table>
  <tr>
    <td align="center"><b>Single & Multi-Select</b></td>
    <td align="center"><b>Paginated Search</b></td>
    <td align="center"><b>Custom Styling & Dialogs</b></td>
  </tr>
  <tr>
    <td><img width="280" alt="Screenshot" src="https://github.com/user-attachments/assets/65a015e5-030d-44d8-bfc4-4219ecac8767" /></td>
    <td><video src="https://github.com/user-attachments/assets/d5e814e9-40b1-477f-91f9-e526838985df" width="280" /></td>
    <td><video src="https://github.com/user-attachments/assets/febe2be0-6d12-4625-965e-75b384d0eaef" width="280" /></td>
  </tr>
</table>

---

## ✨ Features

- 📄 **Asynchronous Pagination**: Efficiently load massive datasets page-by-page as the user scrolls.
- 💾 **Smart In-Memory Caching**: Cache fetched pages with `enableCache: true` to prevent redundant network requests.
- 🔍 **Search & Debouncing**: Live search filtering with configurable debouncing durations.
- 🏷️ **Grouped Items**: Organize items into sections with custom header widgets using `GroupProps`.
- ☑️ **Single & Multi-Select**: Support for both single-item picking and multi-item checkbox selection.
- 🚫 **Selection Limits**: Restrict the maximum number of selectable items (`SelectionLimitProps`).
- 📋 **Select All / Deselect All**: Built-in one-click bulk selection for multi-select dropdowns.
- ⌨️ **Keyboard Navigation**: Navigate dropdown items using Arrow Up/Down and select with Enter (Desktop & Web ready).
- 📝 **Native Form Integration**: Works seamlessly with Flutter's `Form` widget and validation.
- 🎨 **Deep Customization**: Multiple display modes (Dropdown Menu, Dialog, Modal Bottom Sheet) and custom item, header, loading, error, and empty builders.
- ⚡ **Unified API**: Clean, intuitive widget constructors under `HighQDropDown`.

---

## 📦 Installation

Add `high_q_paginated_drop_down` to your `pubspec.yaml`:

```bash
flutter pub add high_q_paginated_drop_down
```

Or manually:

```yaml
dependencies:
  high_q_paginated_drop_down: ^2.1.9
```

Import it in your Dart code:

```dart
import 'package:high_q_paginated_drop_down/high_q_paginated_drop_down.dart';
```

---

## 🚀 Unified Constructors Overview

Use `HighQDropDown` with the constructor that best fits your use case:

| Constructor | Description |
| :--- | :--- |
| `HighQDropDown(...)` | Single-selection with a static in-memory list |
| `HighQDropDown.paginated(...)` | Single-selection with asynchronous page-by-page fetching |
| `HighQDropDown.multiSelect(...)` | Multi-selection with a local list or asynchronous search |
| `HighQDropDown.paginatedMultiSelect(...)` | Multi-selection with asynchronous pagination |

> **Note**: For backward compatibility, the underlying widgets (`HighQSingleDropDown`, `HighQPaginatedDropdown`, `HighQMultiSelectDropDown`, `HighQMultiSelectPaginatedDropDown`) remain available and accessible.

---

## 💻 Usage Examples

### 1. Basic Single Select (Static List)

```dart
HighQDropDown<String>(
  items: ['Flutter', 'Dart', 'React Native', 'Kotlin']
      .map(
        (lang) => MenuItemModel<String>(
          value: lang,
          label: lang,
          child: Text(lang),
        ),
      )
      .toList(),
  initialValue: 'Flutter',
  searchProps: const SearchProps(
    showTextField: true,
    searchDelayDuration: Duration(milliseconds: 300),
  ),
  onChanged: (value) {
    debugPrint('Selected: $value');
  },
)
```

---

### 2. Paginated Single Select (with Caching & Search)

```dart
HighQDropDown<UserModel>.paginated(
  requestProps: PaginatedRequestProps<UserModel>(
    requestItemCount: 15,
    enableCache: true, // Caches loaded pages to eliminate redundant API calls
    paginatedRequest: (int page, String? searchText) async {
      final List<UserModel> users = await ApiService.fetchUsers(
        page: page,
        query: searchText,
      );
      return users
          .map(
            (user) => MenuItemModel<UserModel>(
              value: user,
              label: user.name,
              child: Text(user.name),
            ),
          )
          .toList();
    },
  ),
  validatorProps: SingleValidatorProps(
    validator: (user) => user == null ? 'Please select a user' : null,
  ),
  onChanged: (UserModel? user) {
    debugPrint('Selected User: ${user?.name}');
  },
)
```

---

### 3. Multi-Select (with Selection Limits & Select All)

```dart
HighQDropDown<String>.multiSelect(
  itemsLogicProps: ItemsLogicProps<String>(
    items: ['Apple', 'Banana', 'Orange', 'Mango', 'Strawberry'],
  ),
  // Limit max selections:
  selectionLimitProps: SelectionLimitProps(
    maxSelectableItems: 3,
    onMaxSelectionReached: (context, limit) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('You can select a maximum of $limit items!')),
      );
    },
  ),
  // Enable search and Select All button:
  popupProps: const PopupPropsMultiSelection.menu(
    showSearchBox: true,
    showSelectAll: true,
  ),
  methodLogicProps: MethodLogicProps<String>(
    onChanged: (List<String> selectedList) {
      debugPrint('Selected items: $selectedList');
    },
  ),
)
```

---

### 4. Paginated Multi-Select (with Custom Objects & compareFn)

When dealing with custom objects fetched from an API, always provide `compareFn`:

```dart
HighQDropDown<UserModel>.paginatedMultiSelect(
  paginatedRequest: (int page, String? filter) async {
    return await ApiService.fetchUsers(page: page, query: filter);
  },
  requestItemCount: 20,
  itemsLogicProps: ItemsLogicProps<UserModel>(
    itemAsString: (UserModel? user) => user?.name ?? '',
  ),
  // Essential for custom objects across paginated pages:
  filterAndCompareProps: FilterAndCompareProps<UserModel>(
    compareFn: (item1, item2) => item1.id == item2.id,
  ),
  popupProps: const PopupPropsMultiSelection.menu(
    showSearchBox: true,
    showSelectAll: true,
  ),
  methodLogicProps: MethodLogicProps<UserModel>(
    onChanged: (List<UserModel> users) {
      debugPrint('Selected ${users.length} users');
    },
  ),
)
```

---

### 5. Grouped Items Dropdown

Organize items into grouped sections with custom header widgets:

```dart
HighQDropDown<ProductModel>.multiSelect(
  itemsLogicProps: ItemsLogicProps<ProductModel>(
    items: productList,
    itemAsString: (product) => product?.title ?? '',
  ),
  filterAndCompareProps: FilterAndCompareProps<ProductModel>(
    compareFn: (p1, p2) => p1.id == p2.id,
  ),
  groupProps: GroupProps<ProductModel>(
    showGroups: true,
    groupBy: (product) => product.category, // Extract category string
    groupHeaderBuilder: (context, groupName) {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        color: Colors.indigo.shade50,
        child: Text(
          groupName,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.indigo,
          ),
        ),
      );
    },
  ),
  methodLogicProps: MethodLogicProps<ProductModel>(
    onChanged: (selectedProducts) {
      debugPrint('Selected count: ${selectedProducts.length}');
    },
  ),
)
```

---

### 6. Form Integration & Validation

The dropdown integrates directly with Flutter's standard `Form` widget:

```dart
final formKey = GlobalKey<FormState>();

Form(
  key: formKey,
  child: Column(
    children: [
      HighQDropDown<String>(
        items: items,
        validatorProps: SingleValidatorProps(
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Selection is required';
            }
            return null;
          },
        ),
        onSaved: (val) {
          // Save value
        },
      ),
      ElevatedButton(
        onPressed: () {
          if (formKey.currentState?.validate() ?? false) {
            formKey.currentState?.save();
            debugPrint('Form is valid!');
          }
        },
        child: const Text('Submit'),
      ),
    ],
  ),
)
```

---

## ⚠️ Important: Handling Custom Objects (`compareFn`)

When working with **custom model classes** (e.g., `UserModel`, `Product`), Dart compares objects by reference (memory address) by default.

When new pages are fetched or the dropdown is closed and reopened, newly instantiated models have different memory addresses, even if they have the exact same `id`.

To ensure the dropdown correctly identifies selected items across pagination pages, provide a `compareFn`:

```dart
filterAndCompareProps: FilterAndCompareProps<MyModel>(
  compareFn: (item1, item2) => item1.id == item2.id,
)
```

*Alternatively, override `==` and `hashCode` in your model class (or use packages like `equatable` or `freezed`).*

---

## 🎛️ Display Modes

In multi-select mode, you can display the selection popup as a **Dropdown Menu**, **Dialog**, or **Modal Bottom Sheet**:

```dart
// 1. Popup Menu (Default)
popupProps: const PopupPropsMultiSelection.menu(
  showSearchBox: true,
)

// 2. Dialog Mode
popupProps: const PopupPropsMultiSelection.dialog(
  showSearchBox: true,
  dialogProps: DialogProps(
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
  ),
)

// 3. Modal Bottom Sheet
popupProps: const PopupPropsMultiSelection.modalBottomSheet(
  showSearchBox: true,
  modalBottomSheetProps: ModalBottomSheetProps(
    isScrollControlled: true,
    backgroundColor: Colors.white,
  ),
)
```

---

## 📋 Properties Reference

| Property Class | Description |
| :--- | :--- |
| `PaginatedRequestProps` | Handles async pagination callbacks, item count per page, and `enableCache` flag |
| `GroupProps` | Configures item grouping (`showGroups`, `groupBy`, `groupHeaderBuilder`, `groupHeaderStyle`) |
| `SelectionLimitProps` | Sets `maxSelectableItems` limit and triggers `onMaxSelectionReached` callback |
| `SingleValidatorProps` | Provides `validator` and `autoValidateMode` for single-select form validation |
| `ValidatorProps` | Provides `validator` for multi-select form validation |
| `SearchProps` | Configures search visibility, decoration, and debounce delay duration |
| `DropDownDecoratorProps` | Customizes dropdown container border, label text, and hint styling |
| `SelectedItemDecorationPros` | Customizes multi-select selected chips decoration and layout |
| `PopupPropsMultiSelection` | Configures popup behavior, display mode, search box, builders, and Select All |

---

## 💡 Keyboard Navigation

Desktop and Web navigation is supported out of the box:
- **Arrow Down (↓)**: Focus next item
- **Arrow Up (↑)**: Focus previous item
- **Enter (⏎)**: Select / Toggle focused item

---

## 📂 Example App

A full example project demonstrating all dropdown variants, empty states, grouping, and styling can be found in the [`example/`](https://github.com/azabcodes/high_q_paginated_drop_down/tree/master/example) folder.

To run the example app:

```bash
cd example
flutter run
```

---

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](https://github.com/azabcodes/high_q_paginated_drop_down/blob/master/LICENSE) file for details.
