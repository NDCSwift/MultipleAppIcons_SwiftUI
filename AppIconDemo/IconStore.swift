//
        //
    //  Project: AppIconDemo
    //  File: IconStore.swift
    //  Created by Noah Carpenter 
    //
    //  📺 YouTube: Noah Does Coding
    //  https://www.youtube.com/@NoahDoesCoding
    //  Like and Subscribe for coding tutorials and fun! 💻✨
    //  Dream Big. Code Bigger 🚀
    //

    
import SwiftUI
import UIKit

// @Observable (not ObservableObject) is the modern SwiftUI observation
// macro — views that read `current`, `failure`, or `isSwitching` in their
// body automatically re-render when those properties change, with no
// @Published needed.
@Observable
@MainActor
final class IconStore{
    private(set) var current: AppIconOption
    private(set) var failure: String?
    private(set) var isSwitching = false

    init() {
        // UIApplication.alternateIconName is nil when the primary icon is
        // active, so we fall back to .original's raw value to look up the
        // matching case.
        let active = UIApplication.shared.alternateIconName ?? AppIconOption.original.rawValue
        current = AppIconOption(rawValue: active) ?? .original
    }


    func select(_ option: AppIconOption) async {
        // Bail out early if we're already on this icon, or a switch is
        // already in flight — prevents redundant system calls and
        // double-taps from racing each other.
        guard option != current, !isSwitching else { return }
        isSwitching = true
        defer { isSwitching = false }

        do {
            // setAlternateIconName is the actual API call that changes the
            // home screen icon. It's async and throwing — it can fail if,
            // for example, the app isn't in the foreground or the icon name
            // doesn't match an entry in Info.plist.
            try await UIApplication.shared.setAlternateIconName(option.alterenateName)
            current = option
            failure = nil
        } catch {
            failure = error.localizedDescription
            print("setAlternateIconName failed:", error)
        }
    }
}
