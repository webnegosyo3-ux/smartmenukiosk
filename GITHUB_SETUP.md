# SmartMenu Kiosk - GitHub Setup Guide

Quick guide to push your project to GitHub and enable automatic builds.

## 🚀 Quick Start (5 minutes)

### Step 1: Configure Git (First Time Only)

```bash
git config --global user.name "Your Name"
git config --global user.email "your.email@example.com"
```

### Step 2: Navigate to Project

```bash
cd C:\Users\ACER\Downloads\smartmenukiosk
```

### Step 3: Initialize Git

```bash
git init
git add .
git commit -m "Initial SmartMenu Kiosk with official branding"
```

### Step 4: Add Remote Repository

```bash
git remote add origin https://github.com/webnegosyo3-ux/smartmenukiosk.git
```

### Step 5: Push to GitHub

```bash
git branch -M main
git push -u origin main
```

**Wait for it to complete...**

### Step 6: Verify on GitHub

1. Go to: `https://github.com/webnegosyo3-ux/smartmenukiosk`
2. Should see all your files
3. Go to `Actions` tab
4. Should see 3 workflows starting

---

## 📊 Expected Result

After push, you should see:

1. **Code uploaded** to `main` branch
2. **GitHub Actions** automatically start building
3. **Workflows** running:
   - Build Flutter APK ⏳
   - Build Flutter iOS ⏳
   - Build Flutter Windows ⏳

---

## ⏱️ Build Timeline

| Step | Time |
|------|------|
| Android Build | 10-15 min |
| iOS Build | 15-20 min |
| Windows Build | 10-15 min |
| **Total (parallel)** | **15-20 min** |

---

## 📥 Download Your Apps

### After Build Completes:

1. **Go to Actions:**
   ```
   https://github.com/webnegosyo3-ux/smartmenukiosk/actions
   ```

2. **Click Latest Workflow Run**

3. **Scroll Down → Download Artifacts:**
   - `smartmenukiosk-apk` → Android APK
   - `smartmenukiosk-aab` → Android App Bundle
   - `smartmenukiosk-ios` → iOS IPA
   - `smartmenukiosk-windows` → Windows EXE

---

## 🔄 Push Updates

Whenever you make changes:

```bash
git add .
git commit -m "Updated feature description"
git push origin main
```

**GitHub Actions will automatically build again!**

---

## 🏷️ Create Release (Recommended)

For versioned releases:

```bash
# Create tag
git tag v1.0.0

# Push tag
git push origin v1.0.0
```

**Result:**
- Builds automatically
- Creates GitHub Release
- APK/IPA/EXE available for download
- Shareable release link

---

## 📱 Download & Install

### Android

```bash
# Download app-arm64-v8a-release.apk

# Option 1: Via USB
adb install app-arm64-v8a-release.apk

# Option 2: Manual
# Copy APK to phone, tap to install
```

### iOS

```bash
# Download app-release.ipa
# Open in Xcode or use iOS App Installer
```

### Windows

```bash
# Download smartmenukiosk.exe
# Run directly
```

---

## 🔗 Important Links

| Link | Purpose |
|------|---------|
| https://github.com/webnegosyo3-ux/smartmenukiosk | Repository |
| https://github.com/webnegosyo3-ux/smartmenukiosk/actions | Build status |
| https://github.com/webnegosyo3-ux/smartmenukiosk/releases | Download releases |

---

## ✅ Troubleshooting

### "fatal: not a git repository"

```bash
# Navigate to project first
cd C:\Users\ACER\Downloads\smartmenukiosk
git status
```

### "fatal: remote origin already exists"

```bash
git remote remove origin
git remote add origin https://github.com/webnegosyo3-ux/smartmenukiosk.git
```

### "authentication failed"

**Option 1: Use HTTPS with token**
1. Go to GitHub Settings → Personal access tokens
2. Generate token with `repo` scope
3. Use token as password when prompted

**Option 2: Use SSH**
1. Generate SSH key
2. Add to GitHub
3. Use SSH URL: `git@github.com:webnegosyo3-ux/smartmenukiosk.git`

### "push rejected - permission denied"

Ensure you have:
- Write access to repository
- Authentication token set up
- Try: `git push -u origin main --force` (use carefully)

---

## 📋 Workflow Files

Already created and ready to go:

```
.github/workflows/
├── build-apk.yml      ✅ Android builds
├── build-ios.yml      ✅ iOS builds
└── build-windows.yml  ✅ Windows builds
```

No additional setup needed!

---

## 🎯 Next Steps

1. **Push to GitHub** using steps above
2. **Wait for builds** (15-20 minutes)
3. **Download APK** from artifacts
4. **Test on Android device**
5. **Share the link!**

---

## 💡 Pro Tips

### View Build Logs

1. Go to Actions tab
2. Click workflow run
3. Click job name
4. See all build steps

### Download All Artifacts

1. Go to workflow run
2. Click "Download all artifacts"
3. Gets ZIP with everything

### Set Up Branch Protection

1. Go to Settings → Branches
2. Add rule for `main`
3. Require status checks pass
4. Prevents bad builds

### Add Status Badge

Add to README.md:

```markdown
![Build APK](https://github.com/webnegosyo3-ux/smartmenukiosk/workflows/Build%20Flutter%20APK/badge.svg)
```

---

## 📞 Still Need Help?

### Check GitHub Actions Status

```
https://github.com/webnegosyo3-ux/smartmenukiosk/actions
```

### View Your Commits

```
https://github.com/webnegosyo3-ux/smartmenukiosk/commits
```

### See Build Details

```
https://github.com/webnegosyo3-ux/smartmenukiosk/actions/workflows/build-apk.yml
```

---

**You're all set! Push your code and watch the magic happen! 🚀**
