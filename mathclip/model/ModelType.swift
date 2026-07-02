//
//  ModelType.swift
//  mathclip
//
//  Created by Matteo Merz on 02.07.26.
//

import Foundation

enum ModelType {
    case openai
    
    public func getModel() -> ImageToLatexModel {
        switch self {
        case .openai:
            return OpenAIModel()
        }
    }
}
