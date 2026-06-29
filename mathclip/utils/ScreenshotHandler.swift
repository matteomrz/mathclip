//
//  ScreenshotHandler.swift
//  mathclip
//
//  Created by Matteo Merz on 24.06.26.
//

import AppKit
import Foundation

struct ScreenshotHandler {

    func takeScreenshot() throws -> Data? {
        let process = self.getProcess()

        try process.run()
        process.waitUntilExit()

        let img = NSPasteboard.general.data(forType: .png)
        NSPasteboard.general.clearContents()

        return img
    }

    private func getProcess() -> Process {
        let process = Process()
        process.executableURL = URL(fileURLWithPath: "/bin/sh")
        process.arguments = ["-c", "screencapture -cs"]
        return process
    }
}
