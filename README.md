# quinones_mobprog

Flutter newsfeed app configured for Android.

## Run on Android

1. Start an Android emulator or connect an Android device with USB debugging enabled.
2. From the project root, run `flutter devices` to find its device ID.
3. Run `flutter run -d <device-id>` to build and launch the app on that Android device.

To build an Android APK, run `flutter build apk`.

## Newsfeed image discussion

The post image is optional. In `NewsfeedCard`, render it only when `imageUrl`
is not `null` or empty. For a local placeholder or bundled photo, use
`Image.asset`; for a remote photo, use `Image.network`. This keeps posts
without images from reserving an empty image area and lets each post choose its
own image source.
