//
//  MathJaxFormulaView.swift
//  mathclip
//
//  Created by Matteo Merz on 29.06.26.
//

import AppKit
import SwiftUI

struct MathJaxFormulaView: View {
    @Environment(\.colorScheme) private var colorScheme
    @Binding var formula: String?
    let width: CGFloat
    var mathjax: MathJaxRenderer?

    init(formula: Binding<String?>, width: CGFloat = 200) {
        self._formula = formula
        self.width = width
        self.mathjax = try? MathJaxRenderer()
    }

    var formulaImage: NSImage? {
        guard formula != nil else { return nil }
        let formulaSvg = try? mathjax?.render(formula!)
        let colorCode = colorScheme == .dark ? "#000000" : "#FFFFFF"
        let coloredSvgData = formulaSvg?.replacingOccurrences(
            of: "currentColor",
            with: colorCode
        ).data(using: .ascii)
        guard coloredSvgData != nil else { return nil }
        return NSImage(data: coloredSvgData!)?.scale(toWidth: width)
    }

    var body: some View {
        if self.formulaImage != nil {
            Image(nsImage: formulaImage!)
        } else {
            Text("No formula to show")
        }
    }

}
