HelloAppetize — minimal SwiftUI iOS app + auto-build for Appetize
==================================================================

What this is
------------
A minimal iOS 17+ SwiftUI app (one screen: button bumps a counter and
shifts a gradient) wired up to build itself in GitHub Actions on a free
macOS runner. Output is an Appetize-ready HelloAppetize.app.zip.


Get it on Appetize (5 minutes, no Mac required)
-----------------------------------------------
You need a free GitHub account.

1. Create a new PUBLIC repo on github.com (any name).
   PUBLIC matters: GitHub Actions macOS minutes are free for public
   repos. Private repos burn paid minutes.

2. From this folder, push everything to that repo. Easiest way using
   the GitHub website:
     - On the empty repo page click "uploading an existing file"
     - Drag every file and folder from this unzipped directory
       (HelloAppetize/, HelloAppetize.xcodeproj/, .github/, README.txt)
     - Commit

   Or with git CLI:
     cd HelloAppetize
     git init -b main
     git add .
     git commit -m "initial"
     git remote add origin https://github.com/YOUR_USER/YOUR_REPO.git
     git push -u origin main

3. On the repo page, click the "Actions" tab. The workflow
   "Build iOS Simulator app for Appetize" runs automatically on push.
   Wait ~3-6 minutes for it to go green.

4. Click into the completed run. Scroll to "Artifacts" at the bottom.
   Download "HelloAppetize-Appetize-ready" — it's a zip containing
   HelloAppetize.app.zip.

5. Unzip once to get HelloAppetize.app.zip out.

6. Go to https://appetize.io/upload and upload HelloAppetize.app.zip.
   Platform: iOS. That's it — Appetize streams it in the browser.


Want to build locally on a Mac instead?
---------------------------------------
  xcodebuild \
    -project HelloAppetize.xcodeproj \
    -scheme HelloAppetize \
    -sdk iphonesimulator \
    -destination 'generic/platform=iOS Simulator' \
    -derivedDataPath build \
    CODE_SIGNING_ALLOWED=NO \
    build
  cd build/Build/Products/Debug-iphonesimulator
  zip -r -y ~/Desktop/HelloAppetize.app.zip HelloAppetize.app


Project facts
-------------
Bundle ID:  com.example.HelloAppetize
Min iOS:    17.0
Xcode req:  15.x (CI pins Xcode 15.4 on macos-14 runner)
