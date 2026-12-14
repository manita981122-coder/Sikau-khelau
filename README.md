# Sikau Khelau — mobile build package

This package is prepared for building an Android APK with GitHub Actions, so Flutter and Android SDK do not need to be installed on your phone.

## Files
- `pubspec.yaml`
- `lib/main.dart`
- `.github/workflows/android.yml`

## Mobile workflow
1. Create a GitHub repository (Private is recommended while developing).
2. Extract this ZIP on your Android phone.
3. On github.com, open the repository and use **Add file → Upload files**.
4. Upload the extracted files and folders, preserving `.github/workflows/android.yml`.
5. Commit to the `main` branch. The workflow starts automatically.
6. Open the repository's **Actions** tab, select the completed “Build Sikau Khelau Android APK” run, and download the artifact named `sikau-khelau-android-apk`.
7. Extract the downloaded artifact ZIP to get `app-release.apk`, then install it.

Note: The workflow creates the standard Android project files in the cloud runner before compiling. The first build may take several minutes and uses internet data only for uploading source and downloading the finished artifact. GitHub Actions usage limits and account settings apply.

This APK is for testing. Google Play publishing needs a properly configured release signing key and an Android App Bundle (.aab), plus store policy and privacy disclosures. Do not upload signing keys or passwords into source files.
