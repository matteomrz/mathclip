//
//  OpenAIModel.swift
//  mathclip
//
//  Created by Matteo Merz on 28.06.26.
//

import Foundation

private let apiKeyName: String = "OPENAI_API_KEY"
private let path: String = "https://api.openai.com/v1/responses"
private let modelName: String = "gpt-5.4-mini"

private let prompt: String =
    "Extract the mathematical expression from the image. Only answer with the Mathjax code. You MUST NOT include any other text."

public class OpenAIModel: APIClient, ImageToLatexModel {

    public func convert(_ imageData: Data) async -> String? {
        let reqBody = buildRequestBody(imageData)
        do {
            return try await getResponse(reqBody)
        } catch {
            print("Error while extracting latex: ", error)
            return nil
        }
    }

    private func buildRequestBody(_ imageData: Data) -> OpenAIRequest {
        let imageUrl =
            "data:image/jpeg;base64," + imageData.base64EncodedString()

        var inputs: [OpenAIInput] = []
        inputs.append(
            OpenAIInput(
                role: .developer,
                content: [
                    OpenAIContent(type: .inputText, text: prompt)
                ]
            )
        )
        inputs.append(
            OpenAIInput(
                content: [
                    OpenAIContent(
                        type: .inputImage,
                        imageUrl: imageUrl,
                        detail: .low
                    )
                ]
            )
        )

        return OpenAIRequest(model: modelName, input: inputs)
    }

    private func getResponse(_ request: OpenAIRequest) async throws -> String? {
        var headers: [String: String] = [:]
        let apiKey = ConfigReader.shared.fromEnv(key: apiKeyName)
        headers["Authorization"] = "Bearer \(apiKey)"

        let httpRes = try await self.post(path, headers, request)
        let response = try JSONDecoder().decode(OpenAIResponse.self, from: httpRes.data)
        
        return response.output.first(where: {$0.type == "message"})?.content.first?.text
    }
}
