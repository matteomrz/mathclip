//
//  ContentView.swift
//  mathclip
//
//  Created by Matteo Merz on 24.06.26.
//

import SwiftUI

private let screenshotHandler = ScreenshotHandler()
private let openAIModel = OpenAIModel()

struct ContentView: View {

    @State private var formula: String?

    var body: some View {
        VStack {
            Button("New Clip", systemImage: "hammer") {
                Task {
                    let data = try screenshotHandler.takeScreenshot()
                    guard data != nil else { return }
                    formula = await openAIModel.convert(data!)
                }
            }
            MathJaxFormulaView(formula: $formula, width: 200)
            if formula != nil {
                Button("Copy MathJax", systemImage: "hammer") {
                    NSPasteboard.general.setString(formula!, forType: .string)
                }
            }
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
