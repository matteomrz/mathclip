//
//  HttpRequest.swift
//  mathclip
//
//  Created by Matteo Merz on 28.06.26.
//

import Foundation

public struct HttpRequest {
    public let path: URL
    public let method: HttpMethod
    public let headers: [String: String]
    public let body: Data?

    public init(
        path: UrlConvertable,
        method: HttpMethod = .get,
        headers: [String: String] = [:],
        body: EncodableBody? = nil
    ) throws {
        self.path = path.url
        self.method = method
        self.headers = headers
        self.body = try body?.getBody()
    }
}
