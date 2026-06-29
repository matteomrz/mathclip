//
//  ImageToLatexModel.swift
//  mathclip
//
//  Created by Matteo Merz on 28.06.26.
//

import Foundation

public protocol ImageToLatexModel {

    func convert(_ imageData: Data) async -> String?

}
