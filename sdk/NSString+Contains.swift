//
//  NSString+Contains.m
//  mage-ios-sdk
//
//

import Foundation

public extension NSString {
    
    @objc(safeContainsString:)
    func safeContainsString(_ other: String) -> Bool {
        range(of: other).length != 0
    }
}
