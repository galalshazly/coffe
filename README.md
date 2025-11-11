# Coffee App (Flutter)

Starter project matching a Figma coffee-shop template look-and-feel. RTL-ready, Arabic by default, GoRouter navigation, cart, checkout, orders + tracking.

## Run
```
flutter pub get
flutter run
```

## Structure
- lib/theme/theme.dart — Material 3 theme, Google Fonts (Tajawal), light/dark
- lib/routing/app_router.dart — GoRouter routes
- lib/models/* — Product & CartItem models
- lib/state/cart_controller.dart — simple cart state with Provider
- lib/services/mock_api.dart — mock product list
- lib/views/* — Onboarding, Home, Product Details, Cart, Checkout, Orders, Tracking
- lib/widgets/* — PrimaryButton, CoffeeCard, QtyStepper
- lib/tokens/tokens.dart — design tokens (replace with exported Figma variables later)

## Replace Tokens from Figma
Export variables via Tokens Studio (JSON). Map to AppTokens or load dynamically and rebuild ThemeData.