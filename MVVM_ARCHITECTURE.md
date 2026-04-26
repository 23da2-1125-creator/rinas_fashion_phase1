# Rinas Fashion Phase 1 - MVVM Architecture

This project has been upgraded from a simple screen/provider structure to a cleaner MVVM structure.

## Folder structure

```text
lib/
├── core/                 # Routes, theme, responsive helpers
├── data/                 # Static demo data for Phase 1
├── models/               # Product, cart item, onboarding models
├── repositories/         # Data access layer
├── viewmodels/           # App/business state and UI logic
├── views/
│   ├── screens/          # UI screens only
│   └── widgets/          # Reusable UI widgets
└── main.dart             # App entry point and provider injection
```

## MVVM responsibilities

### Model
Contains simple data classes:
- `Product`
- `CartItem`
- `OnboardingItem`

### View
Contains UI-only widgets and screens:
- `views/screens/`
- `views/widgets/`

Views read state from ViewModels using Provider and call ViewModel methods for actions.

### ViewModel
Contains screen/business state:
- `ProductViewModel` - products, categories, search, grid/list view
- `CartViewModel` - cart items, quantity, totals, shipping, discount
- `WishlistViewModel` - wishlist product IDs
- `CheckoutViewModel` - selected payment method
- `AuthViewModel` - authentication UI state placeholder
- `OnboardingViewModel` - onboarding UI state placeholder

### Repository
Contains data source logic:
- `ProductRepository`

For Phase 1, it reads from `DemoData`. In Phase 2, this can be changed to Firebase without changing most UI screens.

## Phase 2 upgrade path

When Firebase is added later:
1. Create Firebase services in a new `services/` folder.
2. Update `ProductRepository` to read from Firestore.
3. Add `AuthRepository` for Firebase Authentication.
4. Keep screens connected to ViewModels, not directly to Firebase.
