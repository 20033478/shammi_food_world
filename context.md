# Food World — Flutter Project Context
## ICT-725 Assessment 4 | King's Own Institute

---

## Project Overview

- **App Name:** Food World
- **Platform:** Flutter (cross-platform)
- **Purpose:** A food delivery app targeting Australian users. Users can browse food categories, view product details, manage a cart, and complete checkout with multiple payment options.
- **Folder Name:** `Food_World_Shammi`
- **Assessment:** Front-end only. No real backend, no real auth, no real payments.

---

## Color Scheme & Theme

```dart
Primary:        #5C4EFA  (purple/indigo — buttons, active states)
Accent:         #FF5722  (orange-red — badges, highlights, ratings)
Background:     #FFFFFF  (white)
Surface/Card:   #F5F5F5  (light grey cards)
Text Primary:   #1A1A2E  (dark navy)
Text Secondary: #888888  (grey)
Success:        #4CAF50  (green — order confirmed)
```

Use `google_fonts` — font family: **Poppins** throughout the app.

---

## Required Packages (pubspec.yaml)

```yaml
dependencies:
  flutter:
    sdk: flutter
  google_fonts: ^6.1.0
  provider: ^6.1.2
  cached_network_image: ^3.3.1
  flutter_rating_bar: ^4.0.1
```

---

## Screen List (8 Screens)

| # | Screen Name | Route | Notes |
|---|---|---|---|
| 01 | Splash / Start | `/` | App logo, tagline, Get Started + Login buttons |
| 02 | Create Account | `/register` | Name, email, phone, password fields |
| 03 | Login | `/login` | Email + password, navigate to Home on tap |
| 04 | Home | `/home` | Search bar, categories, food grid, nearby restaurants |
| 05 | Product Details | `/details` | Food image, name, desc, quantity, ratings, Add to Cart |
| 06 | Cart | `/cart` | Cart items, quantity controls, subtotal, checkout button |
| 07 | Payment | `/payment` | Payment method selector, order summary, Place Order |
| 08 | Profile | `/profile` | User info, order history list, logout button |

---

## 4 Main Implemented Features (for rubric)

1. **Home Screen** — horizontal category chips, food grid with CachedNetworkImage, price tags, search bar, "Nearby Restaurants" section
2. **Product Details Screen** — large food image, description, star ratings, quantity stepper, Add to Cart with Provider
3. **Cart Screen** — list of cart items, increase/decrease/remove, subtotal + delivery fee + total calculation
4. **Payment Screen** — radio selector for payment methods (Credit Card, Apple Pay, Google Pay, Cash on Delivery), order summary, Place Order → success dialog

---

## State Management

Use **Provider** for cart state only.

```dart
// CartProvider holds:
List<CartItem> items
void addItem(FoodItem)
void removeItem(String id)
void incrementQty(String id)
void decrementQty(String id)
double get subtotal
double get total  // subtotal + $3.99 delivery
int get itemCount
```

No auth state needed — Login just navigates to Home on button tap.

---

## Mock Data

All data is hardcoded in a `lib/data/mock_data.dart` file.

### Food Categories
```
All, Fast Food, Healthy, Desserts, Beverages, Pizza, Burgers
```

### Food Items (minimum 10)
Each item has: id, name, category, price, rating, reviewCount, description, imageUrl

Use **Unsplash** image URLs for food:
```
https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=400  (burger)
https://images.unsplash.com/photo-1565299624946-b28f40a0ae38?w=400  (pizza)
https://images.unsplash.com/photo-1512621776951-a57141f2eefd?w=400  (salad)
https://images.unsplash.com/photo-1563805042-7684c019e1cb?w=400  (dessert)
https://images.unsplash.com/photo-1544145945-f90425340c7e?w=400  (drinks)
https://images.unsplash.com/photo-1551782450-a2132b4ba21d?w=400  (burger 2)
https://images.unsplash.com/photo-1604382354936-07c5d9983bd3?w=400  (pizza 2)
https://images.unsplash.com/photo-1540189549336-e6e99c3679fe?w=400  (salad 2)
https://images.unsplash.com/photo-1529042410759-befb1204b468?w=400  (sushi)
https://images.unsplash.com/photo-1473093295043-cdd812d0e601?w=400  (pasta)
```

### Nearby Restaurants (minimum 4)
Each has: name, cuisine, rating, deliveryTime, imageUrl

---

## File Structure

```
lib/
  main.dart
  theme/
    app_theme.dart
  data/
    mock_data.dart
  models/
    food_item.dart
    cart_item.dart
    restaurant.dart
  providers/
    cart_provider.dart
  screens/
    splash_screen.dart
    register_screen.dart
    login_screen.dart
    home_screen.dart
    product_detail_screen.dart
    cart_screen.dart
    payment_screen.dart
    profile_screen.dart
  widgets/
    food_card.dart
    category_chip.dart
    cart_item_tile.dart
    restaurant_card.dart
```

---

## Coding Rules (STRICT — follow every time)

- **No `// ----------` separator comment lines. Ever.**
- Comments should be natural and inconsistent — like a real student wrote them. Only comment where it genuinely helps.
- No over-engineered abstractions. Keep code simple and readable.
- Always use `CachedNetworkImage` for all images — never local assets.
- Use `google_fonts` (Poppins) — never default Flutter font.
- Use `provider` for cart state — no setState for cart logic.
- No real backend, no Firebase, no HTTP calls to real APIs.
- No authentication logic — Login button just pushes to HomeScreen.
- No payments logic — Place Order shows a success dialog.
- Keep widgets reasonably sized — split into separate widget files where it makes sense.
- Use `const` constructors where possible.
- Navigation: use `Navigator.pushNamed` with named routes defined in `main.dart`.

---

## Navigation Flow

```
SplashScreen
  ├── "Get Started" → RegisterScreen → LoginScreen → HomeScreen
  └── "Login" → LoginScreen → HomeScreen

HomeScreen
  └── tap food card → ProductDetailScreen
        └── "Add to Cart" → stays on screen, cart badge updates

HomeScreen (bottom nav or AppBar icon)
  └── Cart icon → CartScreen
        └── "Checkout" → PaymentScreen
              └── "Place Order" → success dialog → back to HomeScreen

HomeScreen
  └── Profile icon → ProfileScreen
```

---

## UI Notes

- Bottom navigation bar on HomeScreen with icons: Home, Cart (with badge), Profile
- Cart badge shows item count from Provider
- AppBar on detail screens has back arrow
- Payment success: show `AlertDialog` with a checkmark, "Order Placed!" message, and "Back to Home" button
- Profile screen shows hardcoded user info (name, email, avatar from Unsplash)
- All forms (Login, Register) have no validation logic — just navigate on button tap

---

## Figma Prototype Link
`[FIGMA_LINK]` — to be inserted by student

## GitHub Link
`[GITHUB_LINK]` — to be inserted by student
