//
        //
    //  Project: AppIconDemo
    //  File: ContentView.swift
    //  Created by Noah Carpenter 
    //
    //  📺 YouTube: Noah Does Coding
    //  https://www.youtube.com/@NoahDoesCoding
    //  Like and Subscribe for coding tutorials and fun! 💻✨
    //  Dream Big. Code Bigger 🚀
    //

    

import SwiftUI

// Root view — just wraps IconPickerView in a NavigationStack so it gets
// a navigation title bar. All the actual icon-switching logic lives in
// IconPickerView and IconStore.
struct ContentView: View {
    var body: some View {

        NavigationStack{
            IconPickerView()
        }


    }

}

#Preview {
    ContentView()
}
