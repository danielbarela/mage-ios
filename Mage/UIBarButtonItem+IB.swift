//
//  UIBarButtonItem+IB.m
//  MAGE
//
//

import UIKit

@objc extension UIBarButtonItem {
    
    var imageRenderingMode: UIImage.RenderingMode {
        get {
            image?.renderingMode ?? .automatic
        }
        set {
            image = image?.withRenderingMode(newValue)
        }
    }
}
