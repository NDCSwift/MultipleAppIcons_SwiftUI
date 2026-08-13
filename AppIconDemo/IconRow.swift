//
        //
    //  Project: AppIconDemo
    //  File: IconRow.swift
    //  Created by Noah Carpenter 
    //
    //  📺 YouTube: Noah Does Coding
    //  https://www.youtube.com/@NoahDoesCoding
    //  Like and Subscribe for coding tutorials and fun! 💻✨
    //  Dream Big. Code Bigger 🚀
    //

    

import SwiftUI

struct IconRow: View {
    let option: AppIconOption
    let isCurrent: Bool
    var body: some View {
        HStack(spacing: 16){
            Image(option.previewAsset)
                .resizable()
                .scaledToFit()
                .frame(width: 60, height: 60)
                .clipShape(.rect(cornerRadius: 14, style: .continuous))
            
            Text(option.displayName)
                .font(.headline)
            Spacer()
            if isCurrent {
                Image(systemName: "checkmark.circle.fill")
                    .font(.title3)
                    .foregroundStyle(.tint)
            }
        }
        .padding(.vertical, 4)
        .contentShape(.rect)
        
        
    }
}

#Preview {
    IconRow(option: .forest, isCurrent: false)
}
