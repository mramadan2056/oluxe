#!/bin/bash
set -e

echo "🧹 Cleaning iOS build files..."

# Go to project root regardless of where the script is called from
PROJECT_ROOT="$(cd "$(dirname "$0")"/.. && pwd)"
IOS_DIR="$PROJECT_ROOT/ios"

echo "📁 Project root: $PROJECT_ROOT"
echo "📁 iOS dir: $IOS_DIR"

echo "🗑️ Cleaning derived data..."
rm -rf ~/Library/Developer/Xcode/DerivedData || true

echo "📱 Running flutter clean..."
cd "$PROJECT_ROOT"
flutter clean

echo "📦 flutter pub get..."
flutter pub get

echo "📦 Removing Pods and Podfile.lock..."
cd "$IOS_DIR"
rm -rf Pods Podfile.lock

echo "📦 Installing pods (this may take a while)..."
pod install --repo-update

echo "✅ Pod installation completed!"
echo "🚀 You can now build the iOS app with: flutter build ios"