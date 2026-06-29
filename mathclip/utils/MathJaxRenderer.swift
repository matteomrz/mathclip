//
//  MathJaxRenderer.swift
//  mathclip
//
//  Created by Matteo Merz on 29.06.26.
//

import Foundation
import MathJaxSwift

struct MathJaxRenderer {
    private let mathJax: MathJax

    public init() throws {
        self.mathJax = try MathJax()
    }

    public func render(_ math: String) throws -> String {
        return try mathJax.tex2svg(math)
    }
}
