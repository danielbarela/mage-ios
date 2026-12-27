//
//  UIImageView+IB.m
//  MAGE
//
//

import UIKit

@objc extension UIImageView {
    
    var imageRenderingMode: UIImage.RenderingMode {
        get {
            image?.renderingMode ?? .automatic
        }
        set {
            image = image?.withRenderingMode(newValue)
        }
    }
}
