//
//  ConfigReader.swift
//  mathclip
//
//  Created by Matteo Merz on 28.06.26.
//

import Foundation

final class ConfigReader {
    private let env = ProcessInfo.processInfo.environment
    private let bundle = Bundle.main

    public static let shared = ConfigReader()
    private let lock = NSLock()

    private init() {}

    public func fromEnv(key: String) -> String {
        lock.withLock {
            if let bundleRes = bundle.infoDictionary?[key] as? String,
                !bundleRes.isEmpty
            {
                return bundleRes
            }

            if let envRes = env[key], !envRes.isEmpty {
                return envRes
            }

            fatalError("Missing key \(key) in .plist or environment")
        }
    }
}
