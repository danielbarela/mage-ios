//
//  UIImage+Thumbnail.m
//  MAGE
//
//  Created by William Newman on 6/29/16.
//  Copyright © 2016 National Geospatial Intelligence Agency. All rights reserved.
//

import UIKit

@objc extension UIImage {
    
    func thumbnail(withSize size: CGSize) -> UIImage? {
        let squareImage = squareImage()
        
        UIGraphicsBeginImageContextWithOptions(size, false, 0.0)
        squareImage.draw(in: CGRect(origin: .zero, size: size))
        let scaledImage = UIGraphicsGetImageFromCurrentImageContext()
        UIGraphicsEndImageContext()
        
        return scaledImage
    }
    
    func squareImage() -> UIImage {
        let imageSize = size
        
        guard imageSize.width != imageSize.height else {
            return self
        }
        
        let smallerDimension = min(imageSize.width, imageSize.height)
        var cropRect = CGRect(
                              x: 0,
                              y: 0,
                              width: smallerDimension,
                              height: smallerDimension
                              )
        
        if imageSize.width <= imageSize.height {
            cropRect.origin.y = round((imageSize.height - smallerDimension) / 2.0)
        } else {
            cropRect.origin.x = round((imageSize.width - smallerDimension) / 2.0)
        }
        
        guard let croppedImage = cgImage?.cropping(to: cropRect) else {
            return self
        }
        
        return UIImage(cgImage: croppedImage)
    }
}
