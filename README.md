# 👗 Sarafa Fashionmart — Flutter App

A beautifully designed, fully functional women's fashion e-commerce Flutter app built with clean architecture and a warm rose-blush aesthetic.

---

## ✨ Overview

**Sarafa Fashionmart** is a curated women's fashion store app featuring a polished editorial design, smooth navigation, and a complete shopping flow — from browsing to checkout.

---

## 📱 Screens

| Screen | Route | Description |
|---|---|---|
| **Splash** | `/` | Animated brand intro, auto-navigates to Login after 3s |
| **Login** | `/login` | Email + password sign-in with form validation |
| **Registration** | `/registration` | Full account creation with Apple/Google placeholders |
| **Home** | `/home` | Hero banner, category filter, editorial product grid, featured story block, newsletter signup |
| **Product Listing** | `/products` | Filterable product list with category tabs |
| **Product Details** | `/product-details` | Full product page with size selector, add to cart, related items |
| **Cart** | `/cart` | Full cart with quantity controls, order summary, checkout CTA |
| **Checkout** | `/checkout` | Order summary with shipping address and confirm order |
| **Profile** | `/profile` | Member profile, metrics, edit sheet, order history link, settings |
| **Order History** | `/order-history` | Recent purchase list |
| **Info** | `/info` | Reusable info screen for Privacy, Terms, Support, Size Guide, etc. |

---

## 🗂️ Project Structure

```
lib/
├── main.dart                   # App entry point
├── app.dart                    # MaterialApp, theme, routing
├── models/
│   ├── product.dart            # Product model
│   ├── cart_item.dart          # CartItem model
│   └── user.dart               # UserProfile model
├── providers/
│   ├── fashion_store.dart      # Central state (ChangeNotifier)
│   ├── fashion_store_scope.dart # InheritedNotifier wrapper
│   ├── auth_provider.dart      # Re-exports fashion_store
│   ├── cart_provider.dart      # Re-exports fashion_store
│   └── product_provider.dart   # Re-exports fashion_store
├── screens/
│   ├── splash_screen.dart
│   ├── login_screen.dart
│   ├── registration_screen.dart
│   ├── home_screen.dart
│   ├── product_listing_screen.dart
│   ├── product_details_screen.dart
│   ├── cart_screen.dart
│   ├── checkout_screen.dart
│   ├── profile_screen.dart
│   ├── order_history_screen.dart
│   └── info_screen.dart
├── widgets/
│   ├── app_text_field.dart          # Branded underline text field
│   ├── category_card.dart           # Category filter chip
│   ├── custom_button.dart           # FashionButton (primary/secondary/text)
│   ├── fashion_asset_image.dart     # Asset image with graceful fallback
│   ├── fashion_bottom_nav.dart      # Bottom navigation bar
│   ├── fashion_navigation_drawer.dart # Side drawer
│   ├── product_card.dart            # Product tile (vertical & horizontal)
│   └── quantity_selector.dart       # Cart quantity +/- control
└── utils/
    ├── constants.dart               # AppColors, AppRoutes, AppAssets, AppData
    └── helpers.dart                 # formatCurrency(), initialsFor()

assets/
└── images/
    ├── hero.jpg
    ├── dress.jpg
    ├── overcoat.jpg
    ├── boots.jpg
    ├── bag.jpg
    ├── tee.jpg
    └── profile.jpg
```

---

## 🎨 Design System

### Colour Palette

| Token | Hex | Usage |
|---|---|---|
| `background` | `#FDF8F5` | App background (warm white) |
| `surface` | `#F5EDE8` | Card / surface backgrounds |
| `ink` | `#1A1118` | Primary text |
| `muted` | `#7A6672` | Secondary text |
| `rose` | `#9B3B5C` | Primary accent (CTAs, badges, highlights) |
| `border` | `#221A1118` | Dividers and outlines |
| `danger` | `#BA1A1A` | Error states |

### Typography
- **Display / Headings:** Cormorant Garamond (elegant serif)
- **Body / Labels:** Lato (clean sans-serif)
- Both served via the `google_fonts` package.

---

## ⚙️ State Management

Uses **`InheritedNotifier`** — no external state packages required.

- `FashionStoreState` (extends `ChangeNotifier`) is the single source of truth.
- `FashionStoreScope` wraps the entire app and provides `.of(context)` access.
- Handles: auth, cart, product filtering, user profile updates.

---

## 📦 Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.8
  google_fonts: ^8.0.2
```

No Firebase. No external state packages. No HTTP client needed.

---

## 🚀 Getting Started

```bash
# 1. Get packages
flutter pub get

# 2. Run on device / emulator
flutter run

# 3. Build release APK
flutter build apk --release
```

> **Minimum SDK:** Flutter 3.x · Dart 3.11+

---

## 🔐 Demo Credentials

| Field | Value |
|---|---|
| Email | `aisha@sarafafashionmart.com` |
| Password | `sarafa2024` |

(Pre-filled on the login screen for quick access)

---

## 🛍️ Product Catalogue

| ID | Name | Category | Price |
|---|---|---|---|
| p1 | Floral Wrap Dress | Dresses | $89.00 |
| p2 | Sculpted Wool Coat | Outerwear | $249.00 |
| p3 | Satin Mini Dress | Dresses | $72.00 |
| p4 | Block Heel Sandal | Footwear | $65.00 |
| p5 | Structured Tote Bag | Accessories | $110.00 |
| p6 | Ribbed Knit Top | Outerwear | $38.00 |
| p7 | Chelsea Ankle Boot | Footwear | $119.00 |
| p8 | Midi Wrap Skirt | Dresses | $55.00 |

---

## 📋 Features Checklist

- [x] Splash Screen with brand animation
- [x] Login with form validation
- [x] Registration with confirm password
- [x] Home with hero banner, categories, editorial layout
- [x] Product Listing with category filter
- [x] Product Details with size selector, add to cart
- [x] Cart with quantity controls and order summary
- [x] Checkout with address display and order confirmation
- [x] Profile with edit sheet (bottom modal)
- [x] Order History
- [x] Navigation Drawer + Bottom Navigation Bar
- [x] Responsive layouts
- [x] Asset image with graceful fallback UI
- [x] Clean project structure
- [x] No Firebase integration

---

*Built with ❤️ for Sarafa Fashionmart — Curated Women's Fashion*
