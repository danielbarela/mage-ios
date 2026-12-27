//
//  CALayer+IB.m
//  MAGE
//
//

import UIKit

@objc extension CALayer {
    
    var borderUIColor: UIColor? {
        get {
            guard let borderColor else { return nil }
            return UIColor(cgColor: borderColor)
        }
        set {
            borderColor = newValue?.cgColor
        }
    }
    
    var shadowUIColor: UIColor? {
        get {
            guard let shadowColor else { return nil }
            return UIColor(cgColor: shadowColor)
        }
        set {
            shadowColor = newValue?.cgColor
        }
    }
}
