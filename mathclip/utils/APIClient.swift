//
//  APIClient.swift
//  mathclip
//
//  Created by Matteo Merz on 28.06.26.
//

import Foundation
import OSLog

public class APIClient {

    let session = URLSession.shared

    public func get(
        _ path: String,
        _ headers: [String: String] = [:]
    ) async throws -> HttpResponse {
        let req = try HttpRequest(
            path: path,
            method: .get,
            headers: headers
        )
        return try await send(req)
    }

    public func post(
        _ path: String,
        _ headers: [String: String] = [:],
        _ body: EncodableBody? = nil
    ) async throws -> HttpResponse {
        let req = try HttpRequest(
            path: path,
            method: .post,
            headers: headers,
            body: body
        )
        return try await send(req)
    }

    private func send(
        _ request: HttpRequest
    ) async throws -> HttpResponse {
        let components = URLComponents(
            url: request.path,
            resolvingAgainstBaseURL: false
        )!

        guard let url = components.url else {
            throw RestError.invalidURL
        }

        var urlRequest = URLRequest(url: url)
        urlRequest.httpMethod = request.method.rawValue
        urlRequest.httpBody = request.body
        urlRequest.setValue(
            "application/json",
            forHTTPHeaderField: "Content-Type"
        )

        request.headers.forEach {
            urlRequest.setValue($0.value, forHTTPHeaderField: $0.key)
        }

        let (data, response) = try await session.data(for: urlRequest)

        guard let httpResponse = response as? HTTPURLResponse else {
            throw RestError.badResponse
        }

        let headers = Dictionary(
            uniqueKeysWithValues:
                httpResponse.allHeaderFields.compactMap {
                    (key, value) -> (String, String)? in
                    guard let stringKey = key as? String,
                        let stringValue = value as? String
                    else {
                        return nil
                    }
                    return (stringKey, stringValue)
                }
        )
        
        let statusCode = httpResponse.statusCode
        
        switch statusCode {
        case 200..<300:
            return HttpResponse(
                data: data,
                statusCode: statusCode,
                headers: headers
            )
        case 400..<500:
            throw RestError.badRequest
        default:
            throw RestError.badResponse
        }
    }
}
