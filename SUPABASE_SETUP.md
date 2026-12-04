# SmartMenu Kiosk - Supabase Integration

Supabase credentials have been configured for the SmartMenu Kiosk app.

## ✅ Environment Configuration

### `.env` File Created

Your Supabase credentials are saved in `.env`:

```
VITE_SUPABASE_URL=https://pnjfkrjechhyptuiddrj.supabase.co
VITE_SUPABASE_PUBLISHABLE_KEY=sb_publishable_4vy9n1cxoX0a_c9RpIMJ4g_STWFPV5N
```

### Security

**Important:** `.env` file is protected:
- ✅ Added to `.gitignore` - Won't be committed to GitHub
- ✅ Contains sensitive credentials - Keep safe
- ✅ Regenerate credentials if compromised
- ✅ Never share or upload

## 🔐 Protection in Place

```
.gitignore includes:
- .env (blocked)
- .env.local (blocked)
- .env.*.local (blocked)
- *.pem (blocked)
- *.key (blocked)
```

**Your credentials won't accidentally push to GitHub!** ✅

## 🎯 Using Supabase Credentials

### For Web/Frontend (React, Vue, Svelte)

```javascript
import { createClient } from '@supabase/supabase-js'

const supabaseUrl = import.meta.env.VITE_SUPABASE_URL
const supabaseKey = import.meta.env.VITE_SUPABASE_PUBLISHABLE_KEY

const supabase = createClient(supabaseUrl, supabaseKey)
```

### For Flutter/Dart Backend

You'll need to:
1. Add Supabase Flutter package
2. Create separate environment configuration
3. Use credentials securely

## 📁 File Locations

| File | Purpose | Status |
|------|---------|--------|
| `.env` | Active credentials | ✅ Created |
| `.env.example` | Template for docs | ✅ Created |
| `.gitignore` | Prevents leaks | ✅ Updated |

## 🚀 Next Steps

### 1. Using Supabase in Frontend

If you have a web frontend (React, Vue, etc.):

```bash
npm install @supabase/supabase-js
```

Then:

```javascript
import { createClient } from '@supabase/supabase-js'

const supabase = createClient(
  import.meta.env.VITE_SUPABASE_URL,
  import.meta.env.VITE_SUPABASE_PUBLISHABLE_KEY
)

// Use supabase client
const { data, error } = await supabase
  .from('table_name')
  .select('*')
```

### 2. Using Supabase in Flutter

If using Flutter:

```bash
flutter pub add supabase flutter_appauth
```

Create `lib/config/supabase_config.dart`:

```dart
import 'package:supabase_flutter/supabase_flutter.dart'

Future<void> initSupabase() async {
  await Supabase.initialize(
    url: 'https://pnjfkrjechhyptuiddrj.supabase.co',
    anonKey: 'sb_publishable_4vy9n1cxoX0a_c9RpIMJ4g_STWFPV5N',
  )
}

final supabase = Supabase.instance.client
```

### 3. Environment Variables in Flutter

Create `lib/config/env.dart`:

```dart
class Env {
  static const String supabaseUrl = 'https://pnjfkrjechhyptuiddrj.supabase.co'
  static const String supabaseKey = 'sb_publishable_4vy9n1cxoX0a_c9RpIMJ4g_STWFPV5N'
}
```

## 🔄 Push to GitHub (Safe)

Your `.env` file will NOT be pushed to GitHub because:

1. ✅ `.env` is in `.gitignore`
2. ✅ `.gitignore` prevents file from staging
3. ✅ Credentials remain local only

**When you push:**
```bash
git push origin main
```

- ✅ Code goes to GitHub
- ✅ Credentials stay local
- ✅ `.env.example` shows template only

## 🛡️ If Credentials Leak

**If `.env` is ever exposed:**

1. Go to Supabase Dashboard
2. Navigate to Project Settings
3. Click API Keys
4. Regenerate Publishable Key
5. Update `.env` with new key

**New key takes effect immediately!** 🔒

## 📋 Checklist

- ✅ `.env` file created with credentials
- ✅ `.env.example` created as template
- ✅ `.gitignore` updated to block `.env`
- ✅ Credentials protected from Git
- ✅ Ready for local development
- ✅ Safe to push to GitHub

## 📞 Supabase Resources

- **Dashboard**: https://app.supabase.com
- **Docs**: https://supabase.com/docs
- **API Reference**: https://supabase.com/docs/reference
- **Community**: https://discord.supabase.io

## 🎯 Development Workflow

```
1. Local Development
   └─ Uses .env credentials
   └─ Connects to your Supabase project

2. Push to GitHub
   └─ Code pushes
   └─ .env stays local (blocked by .gitignore)
   └─ Credentials safe

3. Team Development
   └─ Each developer gets .env.example
   └─ They create their own .env
   └─ Uses same Supabase project
   └─ Or their own project

4. CI/CD (GitHub Actions)
   └─ Set GitHub Secrets with credentials
   └─ GitHub Actions uses secrets
   └─ No .env files in workflows
```

## 🔐 GitHub Secrets (For CI/CD)

If you need Supabase in GitHub Actions:

1. Go to: `Settings → Secrets and variables → Actions`
2. Add secrets:
   ```
   SUPABASE_URL=https://pnjfkrjechhyptuiddrj.supabase.co
   SUPABASE_KEY=sb_publishable_4vy9n1cxoX0a_c9RpIMJ4g_STWFPV5N
   ```
3. Use in workflows:
   ```yaml
   env:
     SUPABASE_URL: ${{ secrets.SUPABASE_URL }}
     SUPABASE_KEY: ${{ secrets.SUPABASE_KEY }}
   ```

## ✨ You're Ready!

Your Supabase credentials are:
- ✅ Configured locally
- ✅ Protected from Git
- ✅ Ready to use in development
- ✅ Safe to push to GitHub

**Start using Supabase in your app!** 🚀

---

**Remember:** Never commit `.env` files. Keep credentials safe! 🔐
