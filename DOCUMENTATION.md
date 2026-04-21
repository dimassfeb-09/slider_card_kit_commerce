# API & Usage Documentation

Welcome to the detailed documentation for `slider_card_kit_commerce`. This guide provides comprehensive information on how to use, customize, and extend the library.

## Table of Contents
- [Core Data Model](#core-data-model)
- [Styling & Theming](#styling--theming)
- [Component Reference](#component-reference)
- [Advanced Usage](#advanced-usage)
- [FAQ & Troubleshooting](#faq--troubleshooting)

---

## Core Data Model

### CommerceProductModel
All widgets in this kit use the `CommerceProductModel`. This ensures that you can easily switch between layout variations without changing your data structure.

| Property | Type | Description |
| --- | --- | --- |
| `id` | `String` | Unique identifier for the product. |
| `title` | `String` | The display name of the product. |
| `price` | `double` | Numeric price value. |
| `imageWidget` | `Widget` | Use `Image.network`, `Image.asset`, or any custom widget. |
| `rating` | `double?` | Optional star rating (0.0 to 5.0). |
| `onTap` | `VoidCallback?` | Triggered when the card is clicked. |
| `onAddToCart` | `VoidCallback?` | Triggered when the "+" button or "Add" button is clicked. |

**Example:**
```dart
final myProduct = CommerceProductModel(
  id: '777',
  title: 'Classic Leather Sneakers',
  price: 85.00,
  imageWidget: Image.asset('assets/shoes.png'),
  rating: 4.8,
  onTap: () => navigateToDetails('777'),
);
```

---

## Styling & Theming

The library supports two main ways to customize looks: Global Theme and Local Style.

### 1. Global Theme (CommerceTheme)
The `CommerceTheme` class contains static tokens used by all components. You can modify these globally (ideally before `runApp`).

```dart
CommerceTheme.primary = Colors.teal;
CommerceTheme.cardRadius = BorderRadius.circular(20);
```

### 2. Local Style (CommerceCardStyle)
Each card widget accepts an optional `style` parameter. This is the recommended way to have different colored cards in the same app.

| Property | Description |
| --- | --- |
| `backgroundColor` | Changes the card's container color. |
| `primaryColor` | Changes buttons, stars, and accent highlights. |
| `buttonTextColor` | Text color inside the primary action buttons. |
| `titleColor` | Text color for the product name. |
| `priceColor` | Colors the price text. |
| `ratingColor` | Colors the small star icon. |

---

## Component Reference

### CommerceCardLarge
- **Best Use**: Hero sections, Promotion banners, Top-of-page featured items.
- **Behavior**: Occupies significant vertical space. Image scales to fill the background/top area.

### CommerceCardStandard
- **Best Use**: Main product catalog, Search results page.
- **Behavior**: Designed for a 2-column grid. Responsive to width.

### CommerceCardList
- **Best Use**: Wishlists, Cart previews, Search lists.
- **Behavior**: Compact horizontal layout with a small image on the left.

### CommerceCardMini
- **Best Use**: "Recommended for you" sliders, "Recently viewed" carousels.
- **Behavior**: Highly compact. Image is the focal point. Optimized for `ListView.horizontal`.

---

## Advanced Usage

### Implementing Dark Mode
Components automatically use `CommerceTheme.surface` (White) as background. For Dark Mode, you should provide a `CommerceCardStyle` or update `CommerceTheme` based on your `ThemeData`.

```dart
final isDark = Theme.of(context).brightness == Brightness.dark;

CommerceCardStandard(
  product: product,
  style: CommerceCardStyle(
    backgroundColor: isDark ? Color(0xFF1E1E1E) : Colors.white,
    titleColor: isDark ? Colors.white : Colors.black87,
  ),
);
```

### Handling Image Ratios
To keep your grid look uniform, ensure your `imageWidget` uses `BoxFit.cover`.

```dart
imageWidget: Image.network(
  url,
  fit: BoxFit.cover,
),
```

---

## FAQ & Troubleshooting

### Why is my Mini Card overflowing?
If you use `CommerceCardMini` in a very tight `GridView`, ensure your `childAspectRatio` is around `0.65`. If it's still overflowing, the component will automatically shrink the image to fit the available space.

### How do I use SVG images?
Since `imageWidget` accepts any `Widget`, you can use packages like `flutter_svg`:
```dart
imageWidget: SvgPicture.network('...'),
```
