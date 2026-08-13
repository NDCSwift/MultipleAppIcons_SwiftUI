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

@Observable
@MainActor
final class IconStore{
    private(set) var current: AppIconOption
    private(set) var failure: String?
    private(set) var isSwitching = false
    
    init() {
        let active = UIApplication.shared.alternateIconName ?? AppIconOption.original.rawValue
        current = AppIconOption(rawValue: active) ?? .original
    }
    
    
    func select(_ option: AppIconOption) async {
        guard option != current, !isSwitching else { return }
        isSwitching = true
        defer { isSwitching = false }
        
        do {
            try await UIApplication.shared.setAlternateIconName(option.alterenateName)
            current = option
            failure = nil
        } catch {
            failure = error.localizedDescription
            print("setAlternateIconName failed:", error)
        }
    }
}
