# ✅ Push Workflows Using Personal Access Token

Since GitHub CLI isn't available, let's use a Personal Access Token (PAT) instead.

---

## 🎯 Step 1: Create Personal Access Token

**Go to:** https://github.com/settings/tokens

**Click:** "Generate new token (classic)"

**Fill in:**
- **Token name:** `SmartMenu Workflows`
- **Expiration:** 90 days (or longer)

**Enable these scopes (IMPORTANT):**
- ✅ `repo` (full control of private repositories)
- ✅ `workflow` (update GitHub Action workflows) ← **THIS IS KEY**
- ✅ `admin:repo_hook` (access to hooks and services)

**Click:** "Generate token"

**COPY THE TOKEN IMMEDIATELY** (you won't see it again!)

---

## 🎯 Step 2: Configure Git to Use the Token

In PowerShell, run:

```powershell
git config --global credential.helper manager-core
```

This stores credentials in Windows Credential Manager.

---

## 🎯 Step 3: Push the Workflows

```powershell
cd C:\Users\ACER\Downloads\smartmenukiosk
git push origin main
```

**When prompted:**
- **Username:** `webnegosyo3-ux`
- **Password:** Paste your Personal Access Token (not your GitHub password!)

---

## ✅ Expected Output

```
Enumerating objects: 3, done.
Counting objects: 100% (3/3), done.
Delta compression using up to X threads.
Compressing objects: 100% (3/3), done.
Writing objects: 100% (3/3), 2.XX KiB | 2.XX MiB/s, done.
Total 3 (delta 1), reused 0 (delta 0), pack-reused 0
remote: Resolving deltas: 100% (1/1), completed with 1 local object.
To https://github.com/webnegosyo3-ux/smartmenukiosk.git
 + 4362a51...main       main -> main
✅ Success!
```

---

## 🎯 Verify It Worked

Go to: https://github.com/webnegosyo3-ux/smartmenukiosk/actions

You should see:
- ✅ Build Flutter APK
- ✅ Build Flutter iOS
- ✅ Build Flutter Windows

---

## 💡 Important Notes

**Token has workflow scope:**
- ✅ Allows pushing GitHub Actions
- ✅ Required for `.github/workflows/` files
- ✅ More secure than using password

**Token is stored safely:**
- ✅ Windows Credential Manager
- ✅ Encrypted locally
- ✅ Won't be exposed

**Can regenerate anytime:**
- ✅ Go to GitHub Settings
- ✅ Regenerate token
- ✅ Update credentials

---

## 🚀 Final Command

```powershell
cd C:\Users\ACER\Downloads\smartmenukiosk
git push origin main
```

Then paste your PAT when asked for password.

---

## ✨ You're Done!

Workflows will be on GitHub and automatic builds will be active! 🎉

---

**Next:** Check your GitHub Actions tab at:
https://github.com/webnegosyo3-ux/smartmenukiosk/actions
