//
        //
    //  Project: AppIconDemo
    //  File: IconPickerView.swift
    //  Created by Noah Carpenter 
    //
    //  📺 YouTube: Noah Does Coding
    //  https://www.youtube.com/@NoahDoesCoding
    //  Like and Subscribe for coding tutorials and fun! 💻✨
    //  Dream Big. Code Bigger 🚀
    //

    

import SwiftUI

struct IconPickerView: View {
    @State private var store = IconStore()
    var body: some View {
        List(AppIconOption.allCases) { option in
            
            Button {
                Task { await store.select(option) }
            } label: {
                IconRow(option: option, isCurrent: store.current == option)
            }
            .buttonStyle(.plain)
            .disabled(store.isSwitching)
        }
        
        .navigationTitle("App Icon")
        .overlay(alignment: .bottom) {
            if let failure = store.failure {
                Text(failure)
                    .font(.footnote)
                    .foregroundStyle(.red)
                    .padding()
            }
        }
    }
}

#Preview {
    IconPickerView()
}
