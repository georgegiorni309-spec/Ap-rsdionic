#!/usr/bin/env bash
set -euo pipefail

# Minimal automation script to prepare an Android project using Capacitor.
# Requires: Node.js, npm, Java JDK, Android SDK/Android Studio installed on host.

ROOT_DIR=$(cd "$(dirname "$0")/.." && pwd)
cd "$ROOT_DIR"

echo "1) Installing dependencies..."
npm install

echo "2) Installing Capacitor packages (if not present)..."
npm run cap:install || true

echo "3) Building web app (Vite)..."
npm run build

echo "4) Initializing Capacitor native project (id=com.example.apd)..."
# init is idempotent; skip if android folder already exists
if [ ! -d "android" ]; then
  npm run cap:init
fi

echo "5) Adding Android platform (if missing)..."
if ! [ -d "android" ]; then
  npm run cap:add-android
fi

echo "6) Syncing web assets to native project..."
npm run cap:sync

echo "7) Opening Android project in Android Studio..."
npm run cap:open-android

echo "Done. Build the APK from Android Studio (Build > Build Bundle(s) / APK(s))."
