//
        //
    //  Project: AppIconDemo
    //  File: AppIconOption.swift
    //  Created by Noah Carpenter 
    //
    //  📺 YouTube: Noah Does Coding
    //  https://www.youtube.com/@NoahDoesCoding
    //  Like and Subscribe for coding tutorials and fun! 💻✨
    //  Dream Big. Code Bigger 🚀
    //

    
import Foundation

// Each case represents one icon option the user can pick from.
// The raw value must exactly match the name of the icon's entry in
// Info.plist's CFBundleAlternateIcons (Xcode generates this for you
// when you add an "App Icon" asset set named the same thing) AND the
// name of the corresponding .appiconset in Assets.xcassets.
enum AppIconOption: String, CaseIterable, Identifiable {
    case original = "AppIcon"
    case midnight = "AppIcon-Midnight"
    case sunset = "AppIcon-Sunset"
    case forest = "AppIcon-Forest"
    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .original:
            "Original"
        case .midnight:
            "Midnight"
        case .sunset:
            "Sunset"
        case .forest:
            "Forest"
        }
    }

    // A separate, smaller "Preview-*" imageset is used for the picker UI
    // instead of reusing the full appiconset directly — app icon assets
    // can't reliably be displayed inline in SwiftUI, so each icon gets a
    // matching plain image asset just for previews.
    var previewAsset: String { "Preview-\(rawValue)" }

    // UIApplication.setAlternateIconName(_:) expects `nil` to mean
    // "reset to the app's primary/original icon" — it does NOT take the
    // primary icon's name. That's why .original maps to nil here instead
    // of "AppIcon".
    var alterenateName: String? { self == .original ? nil : rawValue }

}
