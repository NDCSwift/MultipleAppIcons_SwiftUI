# 🎨 Multiple App Icons SwiftUI

A SwiftUI demo showing how to let users switch between multiple alternate app icons at runtime.

---

## 🤔 What this is

This project demonstrates how to implement dynamic/alternate app icon switching in a SwiftUI iOS app using `UIApplication.setAlternateIconName(_:)`. It includes a simple icon picker UI backed by an `@Observable` store, with four sample icon sets (Original, Midnight, Sunset, and Forest) already wired up in the asset catalog.

## ✅ Why you'd use it

- **Real `setAlternateIconName` usage** — see the async/await API called correctly, including error handling when a switch fails.
- **Clean state management** — an `@Observable` `IconStore` tracks the current icon, switching state, and failure messages so the UI stays in sync.
- **Ready-to-copy icon config** — the asset catalog already contains correctly named `.appiconset` and `Preview-*.imageset` entries, so you can see exactly how Xcode expects alternate icons to be structured.

## 📺 Watch on YouTube

[![Watch on YouTube](https://img.shields.io/badge/YouTube-Watch%20the%20Tutorial-red?style=for-the-badge&logo=youtube)](https://youtube.com/watch?v=PLACEHOLDER)

> This project was built for the [NoahDoesCoding YouTube channel](https://www.youtube.com/@NoahDoesCoding).

---

## 🚀 Getting Started

### 1. Clone

```bash
git clone https://github.com/NDCSwift/MultipleAppIcons_SwiftUI.git
```

### 2. Open

Open `AppIconDemo.xcodeproj` in Xcode.

### 3. Team

Select your Development Team under **Signing & Capabilities**.

### 4. Bundle ID

Update the Bundle Identifier if you plan to run this on a physical device.

## 🛠️ Notes

- The `Sample app-icons` folder at the repo root contains the raw source PNGs used to build each alternate icon set — including a couple of intentionally **bad** examples (`AppIcon-BAD-transparent.png`, `AppIcon-BAD-baked-radius.png`) to illustrate common icon mistakes. Use these to test your own icon pipeline or follow along with the tutorial.
- Alternate icon switching only works on a physical device or in the Simulator — it will not update in Xcode previews.
- `AppIconOption.original` maps to `nil` in `setAlternateIconName`, which resets the app back to its primary icon.

## 📦 Requirements

- Xcode 15+
- iOS 16+
- Swift 5.9+

---

📺 [Watch the guide on YouTube](https://youtube.com/watch?v=PLACEHOLDER)
