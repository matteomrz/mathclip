//
//  CodeToggle.swift
//  mathclip
//
//  Created by Matteo Merz on 02.07.26.
//

import SwiftUI

struct CodeToggle: View {
    @Binding var showCode: Bool
    var enabled: Bool

    var body: some View {
        Toggle(isOn: $showCode) {
            Image(systemName: showCode ? "squareroot" : "photo")
        }
        .toggleStyle(.button)
        .disabled(!enabled)
    }
}
