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
    // Owned here with @State since this view creates and holds the only
    // instance — @Observable classes use @State for ownership, not
    // @StateObject/@ObservedObject like the older ObservableObject system.
    @State private var store = IconStore()
    var body: some View {
        List(AppIconOption.allCases) { option in

            Button {
                // setAlternateIconName is async, so the call has to be
                // wrapped in a Task from this synchronous button action.
                Task { await store.select(option) }
            } label: {
                IconRow(option: option, isCurrent: store.current == option)
            }
            .buttonStyle(.plain)
            // Prevents tapping another row while a switch is already in
            // progress, matching the guard in IconStore.select.
            .disabled(store.isSwitching)
        }

        .navigationTitle("App Icon")
        .overlay(alignment: .bottom) {
            // Surfaces any error from a failed icon switch (e.g. a bad
            // icon name) directly in the UI instead of only logging it.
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
