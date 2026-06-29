//
//  RestError.swift
//  mathclip
//
//  Created by Matteo Merz on 28.06.26.
//

import Foundation

enum RestError: Error {
    case invalidURL, badRequest, badResponse
}
