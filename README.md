# Elite_shop


Elite_shop is a Flutter-based e-commerce demo app that demonstrates a modern, responsive mobile shopping interface. The project showcases product listings, category navigation, promotional banners, and resilient image handling for both network and local assets.

## Tech stack
- Flutter (Dart)
- Uses `cached_network_image` for efficient network image loading and caching

## Key features
- Home dashboard with promo slider, popular categories, and a product grid
- Using self hosted APIs to fetch 100 products with category based.(`https://hadi.olivosoft.com/products.php`)
- Circular category thumbnails with robust image normalization (network, server-relative, demo keys, local assets)
- Product list with paginated "Load More" behavior and clear loading / error states
- Centralized sizing constants for consistent spacing and layout (`lib/utils/sizes.dart`)

## Important files and behavior
- `lib/features/homescreen/screens/homescreen.dart` — home screen layout and demo category fallbacks
- `lib/common/product_category/vertical_image_text.dart` — category thumbnail widget; normalizes image sources and clips images to a circular shape using `ClipOval` + `BoxFit.cover`
- `lib/utils/demo_images.dart` — demo image helper used when API images are missing


## Project UI

<p align="center">
  <img src="assets/screenshot_1.jpg" width="150" height="350" alt="Picture 1" />
  &nbsp;&nbsp;&nbsp;
  <img src="assets/screenshot_2.jpg" width="150" height="350" alt="Picture 2" />
  &nbsp;&nbsp;&nbsp;
  <img src="assets/screenshot_3.jpg" width="150" height="350" alt="Picture 3" />
  &nbsp;&nbsp;&nbsp;
  <img src="assets/screenshot_10.jpg" width="150" height="350" alt="Picture 3" />
  &nbsp;&nbsp;&nbsp;
  <img src="assets/screenshot_11.jpg" width="150" height="350" alt="Picture 3" />
  &nbsp;&nbsp;&nbsp;
  <img src="assets/screenshot_4.jpg" width="150" height="350" alt="Picture 3" />
  &nbsp;&nbsp;&nbsp;
  <img src="assets/screenshot_5.jpg" width="150" height="350" alt="Picture 3" />
  &nbsp;&nbsp;&nbsp;
  <img src="assets/screenshot_6.jpg" width="150" height="350" alt="Picture 1" />
  &nbsp;&nbsp;&nbsp;
  <img src="assets/screenshot_7.jpg" width="150" height="350" alt="Picture 2" />
  &nbsp;&nbsp;&nbsp;
  <img src="assets/screenshot_8.jpg" width="150" height="350" alt="Picture 3" />
  &nbsp;&nbsp;&nbsp;
  <img src="assets/screenshot_9.jpg" width="150" height="350" alt="Picture 3" />
  &nbsp;&nbsp;&nbsp;
  <img src="assets/screenshot_12.jpg" width="150" height="350" alt="Picture 3" />
  &nbsp;&nbsp;&nbsp;

  
</p>

## Run the app
1. Install Flutter SDK and confirm device/emulator is available.
2. From project root:
```
flutter pub get
flutter run -d <device-id>
```
Note: The app requires network access for demo images. Android manifest includes `INTERNET` permission.

## Contributing
- To change demo category thumbnails, update the `categories` fallback in `lib/features/homescreen/screens/homescreen.dart` or ensure your API returns `image` values for categories.
- Keep sizing changes centralized in `lib/utils/sizes.dart` for consistent UI.

## License
This repository is a demo; add your preferred license if you publish it publicly.
