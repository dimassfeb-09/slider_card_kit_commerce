# slider_card_kit_commerce

A premium marketplace product card kit for Flutter. Scalable, modular, and designed for a professional aesthetic with deep customization support.

[Read Detailed Documentation](DOCUMENTATION.md)

<p align="left">
  <img src="https://img.shields.io/pub/v/slider_card_kit_commerce?label=version&color=blue" alt="Version" />
  <img src="https://img.shields.io/github/stars/dimassfeb-09/slider_card_kit_commerce?style=flat&color=brightgreen" alt="Stars" />
  <img src="https://img.shields.io/github/license/dimassfeb-09/slider_card_kit_commerce?color=lightgrey" alt="License" />
  <a href="https://ko-fi.com/dimassfeb" target="_blank"><img src="https://img.shields.io/badge/Ko--fi-Support%20Me-F16061?style=flat&logo=ko-fi&logoColor=white" alt="Support Me on Ko-fi" /></a>
</p>

---

## Support the Project

If you find this library helpful and want to support its development, you can buy me a coffee!

<a href="https://ko-fi.com/dimassfeb" target="_blank"><img src="https://ko-fi.com/img/githubbutton_sm.svg" height="36" alt="Support Me on Ko-fi" /></a>

---

## Visual Showcase

|                                     Large Hero                                     |                                 Standard Grid                                 |                                   List View                                   |                                    Mini Carousel                                    |
| :--------------------------------------------------------------------------------: | :---------------------------------------------------------------------------: | :---------------------------------------------------------------------------: | :---------------------------------------------------------------------------------: |
| <img src="https://raw.githubusercontent.com/dimassfeb-09/slider_card_kit_commerce/main/assets/images/storefront_slider.png" width="180" height="250" style=""/> | <img src="https://raw.githubusercontent.com/dimassfeb-09/slider_card_kit_commerce/main/assets/images/product_grid.png" width="180" height="250" style=""/> | <img src="https://raw.githubusercontent.com/dimassfeb-09/slider_card_kit_commerce/main/assets/images/product_list.png" width="180" height="250" style=""/> | <img src="https://raw.githubusercontent.com/dimassfeb-09/slider_card_kit_commerce/main/assets/images/mini_card_showcase.png" width="180" height="250" style=""/> |

---

## Full Previews

|                                    Layout Showcase                                    |                                     Custom Color Palette                                     |
| :-----------------------------------------------------------------------------------: | :------------------------------------------------------------------------------------------: |
| <img src="https://raw.githubusercontent.com/dimassfeb-09/slider_card_kit_commerce/main/assets/images/layout_showcase.png" width="380" alt="Full Layout Preview" /> | <img src="https://raw.githubusercontent.com/dimassfeb-09/slider_card_kit_commerce/main/assets/images/custom_color_showcase.png" width="380" alt="Custom Style Preview" /> |

---

## Table of Contents

- [Features](#features)
- [Getting Started](#getting-started)
- [API & Technical Reference (Full Documentation)](DOCUMENTATION.md)
- [Usage per Widget](#usage-per-widget)
  - [CommerceCardLarge](#1-commercecardlarge)
  - [CommerceCardStandard](#2-commercecardstandard)
  - [CommerceCardList](#3-commercecardlist)
  - [CommerceCardMini](#4-commercecardmini)
- [Showcase Feature](#showcase-feature)
- [Theming & Customization](#theming--customization)
- [Breaking Changes](#breaking-changes)
- [License](#license)

---

## Features

- **Modular Components**: 4 distinct card variations tailored for different layout requirements.
- **Unified Data Model**: One source of truth (`CommerceProductModel`) for all widgets.
- **Per-Instance Styling**: Override colors for individual cards via `CommerceCardStyle`.
- **Built-in Showcase**: Access a complete preview system with `CommerceShowcase`.
- **Pixel Perfect**: Designed with an 8pt grid system and premium typography.

---

## Getting Started

Add the dependency to your `pubspec.yaml`:

```yaml
dependencies:
  slider_card_kit_commerce: ^1.0.0
```

---

## Usage per Widget

### Shared Data Model

All widgets utilize the same model for consistency:

```dart
final product = CommerceProductModel(
  id: '1',
  title: 'Premium Product Name',
  price: 199.00,
  imageWidget: Image.network('...'),
  onTap: () => print('Open Details'),
);
```

### 1. CommerceCardLarge

Ideal for **Hero sections** or featured banners.

```dart
CommerceCardLarge(
  product: product,
  style: CommerceCardStyle(primaryColor: Colors.deepPurple),
)
```

### 2. CommerceCardStandard

Optimized for **2-column Grid** layouts. Common for catalog pages.

```dart
CommerceCardStandard(product: product)
```

### 3. CommerceCardList

Perfect for **Vertical scrolling lists** with horizontal item layouts.

```dart
CommerceCardList(product: product)
```

### 4. CommerceCardMini

Designed for **Horizontal carousels** and compact sliders.

```dart
CommerceCardMini(
  product: product,
  style: CommerceCardStyle(ratingColor: Colors.orange),
)
```

---

## Showcase Feature

The library includes an internal showcase widget that you can use to preview all components in your own app during development.

```dart
import 'package:slider_card_kit_commerce/slider_card_kit_commerce.dart';

// Use it as a page or within a Navigator
return const CommerceShowcase();
```

---

## Theming & Customization

### `CommerceCardStyle`

You can inject specific styles into individual widgets for brand-specific layouts:

| Property          | Description                        |
| ----------------- | ---------------------------------- |
| `backgroundColor` | Card container background.         |
| `primaryColor`    | Action button and accent color.    |
| `buttonTextColor` | Text color within primary buttons. |
| `titleColor`      | Product title text color.          |
| `priceColor`      | Product price text color.          |
| `ratingColor`     | Star rating icon color.            |

---

## Breaking Changes

### Version 1.0.0

- **Flexible Image**: `imageWidget` is now mandatory to support both Network and Asset images.
- **Structure**: Internal example moved to a dedicated `CommerceShowcase` widget.
- **Layout**: `CommerceCardMini` now supports flexible resizing to prevent overflow.

---

## License

This project is licensed under the [MIT License](LICENSE).
