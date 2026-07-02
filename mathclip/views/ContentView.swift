//
//  ContentView.swift
//  mathclip
//
//  Created by Matteo Merz on 24.06.26.
//

import SwiftUI

struct ContentView: View {
    @Environment(MathController.self) private var controller: MathController

    private var newClipButton: some View {
        Button {
            Task { try await controller.makeClip() }
        } label: {
            Image(systemName: "plus")
        }
    }

    private var codeToggle: CodeToggle {
        @Bindable var controller = controller
        return CodeToggle(
            showCode: $controller.showCode,
            enabled: controller.isFormulaSet
        )
    }

    private var copyButton: some View {
        Button("Copy MathJax", action: controller.copyMathJax)
            .disabled(!controller.isFormulaSet)
    }

    var body: some View {
        return VStack {
            HStack {
                newClipButton
                Spacer()
                codeToggle
            }
            FormulaView().frame(width: 250)
            HStack {
                Spacer()
                copyButton
            }
        }
        .padding(10)
    }
}

#Preview {
    ContentView()
}
