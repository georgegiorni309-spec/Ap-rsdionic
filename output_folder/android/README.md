Android build instructions for this PWA

Overview
- This project is a Vite React PWA (see `manifest.json` and `sw.js`).
- Two recommended options to produce an Android APK:
  1. Capacitor (bundles web assets into the app — works offline)
  2. Bubblewrap / TWA (wraps a hosted PWA — requires HTTPS hosting)

Recommended: Capacitor (offline-capable)
Prerequisites
- Java JDK (11+), Android SDK / Android Studio installed and configured.
- Node.js and npm.

Quick automated steps (from `output_folder`):

1) Make the script executable and run it:

```bash
chmod +x scripts/build-android.sh
./scripts/build-android.sh
```

What the script does
- `npm install`
- `npm run build` (Vite outputs to `dist`)
- `npx @capacitor/cli init` (creates native scaffolding if missing)
- `npx cap add android` (adds Android platform)
- `npx cap sync android` (copies web assets into Android project)
- Opens Android Studio for final build/signing.

Final APK build
- In Android Studio: Build > Build Bundle(s) / APK(s) > Build APK(s).
- For Play Store, produce a signed app bundle and follow Play signing instructions.

Notes about offline behavior
- This app already contains a service worker at `sw.js` that precaches core assets (index.html and assets). Bundling the built `dist` into the APK via Capacitor makes the app fully functional without network access.

Bubblewrap / TWA alternative
- If you prefer TWA, host the built `dist` on HTTPS, then use Bubblewrap:

```bash
# install bubblewrap
npm i -g @bubblewrap/cli

# generate TWA project (requires hosted manifest URL)
bubblewrap init --manifest https://your-hosted-site/manifest.json
bubblewrap build
# produce signed APK following bubblewrap docs
```

Security & signing
- You must sign the APK/App Bundle with your key for release.
- Keep keystore and credentials secure.

If you want, I can:
- Run the script here (if Android SDK available) and attempt a full build.
- Or generate a ready-to-open Android Studio project in `output_folder/android/` using Capacitor (I can run the Capacitor commands locally if you allow).
