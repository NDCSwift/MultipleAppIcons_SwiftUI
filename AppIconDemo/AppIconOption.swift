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
    
    var previewAsset: String { "Preview-\(rawValue)" }
    
    var alterenateName: String? { self == .original ? nil : rawValue }
    
}
