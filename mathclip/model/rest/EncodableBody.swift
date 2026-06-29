//
//  EncodableBody.swift
//  mathclip
//
//  Created by Matteo Merz on 28.06.26.
//

import Foundation

public protocol EncodableBody {
    func getBody() throws -> Data?
}

extension Data: EncodableBody {
    public func getBody() throws -> Data? {
        self
    }
}

extension EncodableBody where Self: Encodable {
    public func getBody() throws -> Data? {
        let encoder = JSONEncoder()
        encoder.dateEncodingStrategy = .iso8601
        return try encoder.encode(self)
    }
}
