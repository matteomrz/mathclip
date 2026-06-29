//
//  OpenAIResponse.swift
//  mathclip
//
//  Created by Matteo Merz on 28.06.26.
//

import Foundation

struct OpenAIResponse: Decodable {
    let id: String
    let output: [OpenAIOutput]
}

struct OpenAIOutput: Decodable {
    let id: String
    let type: String
    var status: String? = nil
    let content: [OpenAIOutputContent]
}

struct OpenAIOutputContent: Decodable {
    enum OpenAIOutputContentType: String, Decodable {
        case outputText = "output_text"
    }
    
    let type: OpenAIOutputContentType
    var text: String? = nil
}
