# 📸 Images Guide for Restaurant Recommendations

## Current Setup

The app is now configured to display images for restaurant cards. Images will be loaded from `assets/images/food/` folder.

## Required Images

Place the following images in `assets/images/food/` folder:

### Image Files Needed:
1. **fastfood.jpg** - For fast food items (sandwiches, tacos)
2. **traditional.jpg** - For traditional dishes (chakchouka)
3. **pastry.jpg** - For pastries and desserts (croissant, cakes)
4. **coffee.jpg** - For coffee drinks
5. **pizza.jpg** - For pizza
6. **salad.jpg** - For salads
7. **dinner.jpg** - For restaurant meals (gratin, pasta)

## Image Specifications

- **Format**: JPG or PNG
- **Recommended size**: 800x600 pixels (4:3 ratio)
- **Max file size**: 500KB per image
- **Quality**: High quality, appetizing food photos

## Where to Get Images

### Free Stock Photo Sites:
1. **Unsplash** - https://unsplash.com/s/photos/food
2. **Pexels** - https://www.pexels.com/search/food/
3. **Pixabay** - https://pixabay.com/images/search/food/

### Search Terms:
- "fast food sandwich"
- "traditional algerian food"
- "french pastry croissant"
- "coffee latte"
- "pizza margherita"
- "caesar salad"
- "pasta carbonara"

## How to Add Images

1. Download images from stock photo sites
2. Rename them according to the list above
3. Place them in: `yoodee1/assets/images/food/`
4. Run: `flutter pub get`
5. Hot restart the app (press `R` in terminal)

## Fallback Behavior

If an image is not found, the app will automatically show an icon instead (current behavior). This means:
- ✅ App won't crash if images are missing
- ✅ You can add images gradually
- ✅ Icons show until you add real images

## Example File Structure

```
yoodee1/
├── assets/
│   └── images/
│       └── food/
│           ├── fastfood.jpg
│           ├── traditional.jpg
│           ├── pastry.jpg
│           ├── coffee.jpg
│           ├── pizza.jpg
│           ├── salad.jpg
│           └── dinner.jpg
├── lib/
└── pubspec.yaml (already configured)
```

## Testing

After adding images:
1. Run: `flutter pub get`
2. Hot restart: Press `R` in terminal
3. Complete the quiz
4. Check if images appear on restaurant cards

## Tips

- Use appetizing, high-quality photos
- Ensure good lighting in photos
- Photos should clearly show the food
- Avoid watermarked images
- Compress images if they're too large (use tinypng.com)

## Alternative: Using Network Images

If you prefer to load images from the internet instead:

1. Update `restaurant_data.dart` - change `image` field to full URL:
```dart
image: 'https://example.com/images/pizza.jpg',
```

2. Update `restaurant_recommendations_page.dart`:
```dart
Image.network(
  restaurant.image,
  fit: BoxFit.cover,
  errorBuilder: (context, error, stackTrace) {
    return Center(child: Icon(iconData, size: 70));
  },
)
```

This way you don't need to include images in the app bundle.
