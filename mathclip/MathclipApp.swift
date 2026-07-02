//
//  MathclipApp.swift
//  mathclip
//
//  Created by Matteo Merz on 24.06.26.
//

import SwiftUI

@main
struct MathclipApp: App {
    var body: some Scene {
        MenuBarExtra("mathclip", systemImage: "hammer") {
            ContentView()
                .environment(MathController.shared)
        }
        .menuBarExtraStyle(.window)
    }
}
