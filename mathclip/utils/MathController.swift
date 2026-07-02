//
//  MathController.swift
//  mathclip
//
//  Created by Matteo Merz on 02.07.26.
//

import AppKit
import MathJaxSwift
import Observation
import SwiftUI

@Observable
class MathController {
    public static let shared = MathController()

    var formula: String?
    var showCode: Bool = false

    var isFormulaSet: Bool {
        formula != nil
    }

    private let model: ImageToLatexModel
    private var mathJax: MathJaxRenderer?
    private let screenshotHandler: ScreenshotHandler = .shared

    private init(_ modelType: ModelType = .openai) {
        self.model = modelType.getModel()
        self.mathJax = try? .init()
    }

    public func makeClip() async throws {
        let data = try screenshotHandler.takeScreenshot()
        if data == nil { return }
        formula = await model.convert(data!)
    }

    public func copyMathJax() {
        NSPasteboard.general.setString(formula!, forType: .string)
    }

    public func getFormulaSVG(colorScheme: ColorScheme = .light) -> Data? {
        guard isFormulaSet else { return nil }
        if mathJax == nil { mathJax = try? .init() }

        let formulaSvg = try? mathJax?.render(formula!)
        let hex = colorScheme == .dark ? "#FFFFFF" : "#000000"
        return
            formulaSvg
            .flatMap { $0.replacingOccurrences(of: "currentColor", with: hex) }
            .flatMap { $0.data(using: .ascii) }
    }
}
