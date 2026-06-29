//
//  UrlConvertable.swift
//  mathclip
//
//  Created by Matteo Merz on 28.06.26.
//

import Foundation

public protocol UrlConvertable {
    var url: URL { get }
}

extension String: UrlConvertable {
    public var url: URL { URL(string: self)! }
}

extension URL: UrlConvertable {
    public var url: URL { self }
}
