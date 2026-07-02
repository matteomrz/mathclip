//
//  FormulaView.swift
//  mathclip
//
//  Created by Matteo Merz on 29.06.26.
//

import AppKit
import SwiftUI

struct FormulaView: View {
    @Environment(\.colorScheme) private var colorScheme
    @Environment(MathController.self) private var controller

    var formulaImage: NSImage? {
        controller.getFormulaSVG(colorScheme: colorScheme)
            .flatMap(NSImage.init(data:))
    }

    var placeholder: some View = Text("No formula to show")
    var errorPlaceHolder: some View = Text("Error rendering formula")

    var body: some View {
        if !controller.isFormulaSet {
            placeholder
        } else if self.controller.showCode {
            Text(controller.formula!).font(.caption.monospaced())
        } else if let img = formulaImage {
            Image(nsImage: img)
                .resizable()
                .aspectRatio(contentMode: .fit)
        } else {
            errorPlaceHolder
        }
    }

}
