//
//  HttpResponse.swift
//  mathclip
//
//  Created by Matteo Merz on 28.06.26.
//

import Foundation

public struct HttpResponse {
    let data: Data
    let statusCode: Int
    let headers: [String: String]
}
