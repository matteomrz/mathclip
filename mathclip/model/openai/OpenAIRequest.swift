//
//  OpenAIRequest.swift
//  mathclip
//
//  Created by Matteo Merz on 28.06.26.
//

import Foundation

struct OpenAIRequest: Encodable, EncodableBody {
    let model: String
    var reasoning: OpenAIReasoning = OpenAIReasoning()
    let input: [OpenAIInput]
}

struct OpenAIReasoning: Encodable {
    enum OpenAIReasoningLevel: String, Encodable {
        case none, minimal, low, medium, high, xhigh
    }

    var effort: OpenAIReasoningLevel = .medium
}

struct OpenAIInput: Encodable {
    enum OpenAIInputRole: String, Encodable {
        case user, developer
    }

    enum CodingKeys: String, CodingKey {
        case role, content
    }

    var role: OpenAIInputRole = .user
    let content: [OpenAIContent]

    func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(role, forKey: .role)
        try container.encode(content, forKey: .content)
    }
}

struct OpenAIContent: Encodable {
    enum OpenAIContentType: String, Encodable {
        case inputText = "input_text"
        case inputImage = "input_image"
    }

    enum ImageDetail: String, Encodable {
        case low, high, original, auto
    }

    enum CodingKeys: String, CodingKey {
        case type, text, detail
        case imageUrl = "image_url"
    }

    let type: OpenAIContentType
    var text: String? = nil
    var imageUrl: String? = nil
    var detail: ImageDetail = .auto

    func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(type, forKey: .type)

        switch type {
        case .inputText:
            try container.encode(text, forKey: .text)
        case .inputImage:
            try container.encode(imageUrl, forKey: .imageUrl)
            try container.encode(detail, forKey: .detail)
        }
    }
}
