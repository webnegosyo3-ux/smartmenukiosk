# SmartMenu Kiosk - GitHub Actions CI/CD

Automatic building and release management using GitHub Actions.

## ✨ What's Automated

### Workflows Created

1. **build-apk.yml** - Android APK & AAB builds
2. **build-ios.yml** - iOS IPA builds
3. **build-windows.yml** - Windows EXE builds

### What Gets Built

- ✅ Android APK (split per ABI for smaller size)
- ✅ Android App Bundle (for Google Play Store)
- ✅ iOS IPA (for App Store)
- ✅ Windows EXE (desktop application)

### Where to Download

Built artifacts available at:
- **GitHub Actions Tab** → Select workflow → Download artifacts
- **GitHub Releases** → When you create a tagged release

---

## 🚀 How to Use

### Option 1: Automatic Build on Push

**Simply push to main branch:**

```bash
git add .
git commit -m "Update SmartMenu Kiosk"
git push origin main
```

**GitHub Actions will automatically:**
1. ✅ Checkout code
2. ✅ Setup Flutter & dependencies
3. ✅ Run analysis
4. ✅ Build APK, AAB, IPA, EXE
5. ✅ Upload as artifacts

**Download from:**
- Go to `Actions` tab on GitHub
- Click latest workflow run
- Download `smartmenukiosk-apk`, `smartmenukiosk-aab`, etc.

### Option 2: Manual Trigger

**Run workflow manually:**

1. Go to GitHub repository
2. Click `Actions` tab
3. Select workflow (e.g., "Build Flutter APK")
4. Click "Run workflow"
5. Click green "Run workflow" button
6. Wait for build to complete
7. Download artifacts

### Option 3: Create Release (Recommended)

**For tagged releases:**

```bash
# Tag a release
git tag v1.0.0
git push origin v1.0.0
```

**GitHub Actions will:**
1. Build all platforms
2. Create GitHub Release
3. Upload APK, AAB, IPA, EXE as release assets
4. Available for public download

**Download from:**
- Go to `Releases` section
- Download APK/IPA/EXE files

---

## 📊 Workflow Details

### Android Build (build-apk.yml)

**Triggers:**
- Push to `main` or `develop` branch
- Pull requests to `main`
- Manual trigger via "Run workflow"
- Tag creation (auto-releases)

**Output:**
- `app-arm64-v8a-release.apk` (64-bit, recommended)
- `app-armeabi-v7a-release.apk` (32-bit)
- `app-x86_64-release.apk` (emulator)
- `app-release.aab` (Play Store)

**Time:** ~10-15 minutes

### iOS Build (build-ios.yml)

**Triggers:**
- Push to `main` or `develop` branch
- Pull requests to `main`
- Manual trigger via "Run workflow"
- Tag creation (auto-releases)

**Output:**
- `app-release.ipa` (iOS app bundle)

**Time:** ~15-20 minutes

**Note:** Requires signing certificates for production release

### Windows Build (build-windows.yml)

**Triggers:**
- Push to `main` or `develop` branch
- Pull requests to `main`
- Manual trigger via "Run workflow"
- Tag creation (auto-releases)

**Output:**
- `smartmenukiosk.exe` (Windows desktop app)
- `smartmenukiosk-windows.zip` (portable version)

**Time:** ~10-15 minutes

---

## 📥 Downloading Built Apps

### From Artifacts (Recommended)

1. Go to: `https://github.com/webnegosyo3-ux/smartmenukiosk/actions`
2. Click the latest workflow run
3. Scroll down to "Artifacts"
4. Download desired file:
   - `smartmenukiosk-apk` → Android APK
   - `smartmenukiosk-aab` → Android App Bundle
   - `smartmenukiosk-ios` → iOS IPA
   - `smartmenukiosk-windows` → Windows EXE

### From Releases

1. Go to: `https://github.com/webnegosyo3-ux/smartmenukiosk/releases`
2. Click desired release tag (e.g., v1.0.0)
3. Download APK/IPA/EXE files

### Direct Links

Replace `webnegosyo3-ux` and `v1.0.0` with your username and version:

```
Android APK:
https://github.com/webnegosyo3-ux/smartmenukiosk/releases/download/v1.0.0/app-arm64-v8a-release.apk

iOS IPA:
https://github.com/webnegosyo3-ux/smartmenukiosk/releases/download/v1.0.0/app-release.ipa

Windows EXE:
https://github.com/webnegosyo3-ux/smartmenukiosk/releases/download/v1.0.0/smartmenukiosk.exe
```

---

## 🎯 Workflow Triggers

### Automatic Triggers

| Event | Action |
|-------|--------|
| Push to `main` | Builds APK, AAB, IPA, EXE |
| Push to `develop` | Builds APK, AAB, IPA, EXE |
| Pull Request to `main` | Builds + comments on PR |
| Create Tag (v1.0.0) | Builds + creates Release |

### Manual Trigger

1. Go to `Actions` tab
2. Select workflow
3. Click "Run workflow"
4. Choose branch
5. Click "Run workflow"

---

## 🔄 Continuous Integration

### What Gets Checked

Each build automatically:

1. ✅ **Checkout** - Gets latest code
2. ✅ **Dependencies** - `flutter pub get`
3. ✅ **Analysis** - `flutter analyze` (lint check)
4. ✅ **Build** - Compiles for each platform
5. ✅ **Upload** - Saves as artifacts
6. ✅ **Comment** - Posts status on PR

### Status Badges

Add to README.md:

```markdown
![Build Flutter APK](https://github.com/webnegosyo3-ux/smartmenukiosk/workflows/Build%20Flutter%20APK/badge.svg)
![Build Flutter iOS](https://github.com/webnegosyo3-ux/smartmenukiosk/workflows/Build%20Flutter%20iOS/badge.svg)
![Build Flutter Windows](https://github.com/webnegosyo3-ux/smartmenukiosk/workflows/Build%20Flutter%20Windows/badge.svg)
```

---

## 📋 Setup Instructions

### Step 1: Clone Repository

```bash
git clone https://github.com/webnegosyo3-ux/smartmenukiosk.git
cd smartmenukiosk
```

### Step 2: Workflow Files Already Added

The workflows are located at:
```
.github/workflows/
├── build-apk.yml
├── build-ios.yml
└── build-windows.yml
```

### Step 3: Push to GitHub

```bash
git add .github/
git commit -m "Add GitHub Actions workflows"
git push origin main
```

### Step 4: Verify

1. Go to GitHub repository
2. Click `Actions` tab
3. Should see 3 workflows: APK, iOS, Windows
4. Wait for first run to complete
5. Download artifacts

---

## 🐛 Troubleshooting

### Build Failed: "Flutter not found"

**Solution:** Workflow automatically installs Flutter
- Usually temporary issue
- Try running again

### Build Failed: "Out of disk space"

**Solution:** GitHub provides sufficient space
- Check workflow logs for exact error
- May need to split builds

### Artifacts Not Found

**Solution:**
1. Check if build succeeded
2. Scroll to "Artifacts" section
3. Files retained for 30 days
4. Older builds get auto-deleted

### How to View Logs

1. Go to `Actions` tab
2. Click workflow run
3. Click job name
4. View build logs

---

## 🔐 Security

### GitHub Token

Automatically provided by GitHub (no setup needed):
- `${{ secrets.GITHUB_TOKEN }}`
- Used for uploading releases
- Revoked automatically

### Code Analysis

`flutter analyze` runs automatically:
- Checks for lint issues
- Verifies code quality
- Reports warnings

---

## 📱 Installing Downloaded Apps

### Android APK

```bash
# Via adb (connected device)
adb install app-arm64-v8a-release.apk

# Or manually
# Copy file to phone, tap to install
```

### iOS IPA

Requires:
- Mac computer
- Xcode
- iOS device or simulator

```bash
# Via Xcode
open app-release.ipa
```

### Windows EXE

```bash
# Simply run the EXE
smartmenukiosk.exe

# Or install portable version from ZIP
```

---

## 🚀 Release Process

### Step 1: Create Git Tag

```bash
git tag v1.0.0
git push origin v1.0.0
```

### Step 2: Workflow Builds

Automatically builds all platforms

### Step 3: GitHub Release

Auto-created with download links

### Step 4: Download

Access from Releases page

---

## 📊 Build History

Access at:
```
https://github.com/webnegosyo3-ux/smartmenukiosk/actions
```

Shows:
- ✅ All build runs
- ✅ Success/failure status
- ✅ Build duration
- ✅ Download artifacts
- ✅ Build logs

---

## 🎯 Next Steps

1. **Push code to GitHub:**
   ```bash
   git push origin main
   ```

2. **Watch build start:**
   - Go to `Actions` tab
   - See workflows running

3. **Download artifacts:**
   - After build completes
   - Download APK/IPA/EXE

4. **Test on devices:**
   - Install downloaded apps
   - Verify functionality

5. **Create release:**
   ```bash
   git tag v1.0.0
   git push origin v1.0.0
   ```

---

## 💡 Tips

### Speed Up Builds

Add to code:
```dart
// Minimal dependencies
// Avoid heavy packages
```

### Cache Dependencies

GitHub Actions automatically caches:
- Flutter SDK
- Pub packages
- Build artifacts

### Parallel Builds

Each platform builds simultaneously:
- APK: Ubuntu
- iOS: macOS
- Windows: Windows

### Monitor Builds

Subscribe to notifications:
1. Go to repository
2. Click "Watch"
3. Select "Custom"
4. Enable "Actions"

---

## 📞 Support

### View Build Logs

1. Go to `Actions` tab
2. Click failed workflow
3. Click job
4. Scroll through logs
5. Find error message

### Common Issues

- **Network timeout:** Retry workflow
- **Disk full:** Builds clean automatically
- **Dependency error:** `flutter pub get` retry
- **Compiler error:** Check Dart code

---

## 📈 Statistics

### Build Performance

- Android: 10-15 minutes
- iOS: 15-20 minutes
- Windows: 10-15 minutes
- Total: ~30-45 minutes (parallel)

### Storage

- Artifacts retained: 30 days
- Storage limit: Generous (usually not an issue)
- Release assets: Unlimited

### Bandwidth

- Downloads: Unlimited
- API calls: Generous limit
- No overage charges

---

## 🎉 You're All Set!

Your SmartMenu Kiosk app is now:

✅ Automatically built on every push
✅ Available for download as artifacts
✅ Released to GitHub Releases
✅ Ready for distribution

**Next:** Push to GitHub and watch it build! 🚀

---

**Workflow Files Location:**
```
.github/workflows/
├── build-apk.yml
├── build-ios.yml
└── build-windows.yml
```

**GitHub Actions Dashboard:**
```
https://github.com/webnegosyo3-ux/smartmenukiosk/actions
```

**Releases Page:**
```
https://github.com/webnegosyo3-ux/smartmenukiosk/releases
```
