//
//  NSImageScale.swift
//  mathclip
//
//  Created by Matteo Merz on 29.06.26.
//

import Foundation
import AppKit

extension NSImage {
    func scale(toWidth width: CGFloat) -> NSImage {
        return self.scale(toWidth: width, toHeight: nil)
    }

    func scale(toHeight height: CGFloat) -> NSImage {
        return self.scale(toWidth: nil, toHeight: height)
    }

    private func scale(
        toWidth width: CGFloat? = nil,
        toHeight height: CGFloat? = nil
    ) -> NSImage {
        guard width != nil || height != nil else {
            return self
        }

        let newSize: NSSize
        if width != nil {
            let scale = width! / self.size.width
            newSize = NSSize(width: width!, height: self.size.height * scale)
        } else {
            let scale = height! / self.size.height
            newSize = NSSize(width: self.size.width * scale, height: height!)
        }

        return NSImage(size: newSize, flipped: false) {
            self.draw(in: $0)
            return true
        }
    }
}
