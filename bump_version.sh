#!/bin/bash

# Exit if any command fails
set -e

# 1. Bump version number (build number only)
echo "🔄 Bumping version number..."
flutter pub run version --build

# 2. Delete pubspec.lock and Podfile.lock
echo "🧹 Cleaning lock files..."
rm -f pubspec.lock ios/Podfile.lock

# 3. Run flutter clean
echo "🧽 Running flutter clean..."
flutter clean

# 4. Run flutter pub get
echo "📦 Getting Flutter packages..."
flutter pub get

# 5. Navigate to iOS and install pods
echo "🔧 Installing iOS pods..."
cd ios
pod install
cd ..

# 6. Commit and push
echo "📤 Committing and pushing changes..."
git add .
git commit -m "bump version"
git push

echo "✅ Done!"
