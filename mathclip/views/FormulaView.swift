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
    let width: CGFloat

    init(width: CGFloat = 200) {
        self.width = width
    }

    var formulaImage: NSImage? {
        controller.getFormulaSVG(colorScheme: colorScheme)
            .flatMap(NSImage.init(data:))
            .map { $0.scale(toWidth: width) }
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
                .frame(minWidth: 0.6 * width, maxWidth: width)
        } else {
            errorPlaceHolder
        }
    }

}
