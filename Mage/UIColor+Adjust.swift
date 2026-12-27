//
//  UIColor+Adjust.m
//  MAGE
//
//  Created by William Newman on 6/25/19.
//  Copyright © 2019 National Geospatial Intelligence Agency. All rights reserved.
//
import UIKit

@objc extension UIColor {
    
    func lighter(_ percentage: CGFloat) -> UIColor? {
        adjustColor(abs(percentage))
    }
    
    func darker(_ percentage: CGFloat) -> UIColor? {
        adjustColor(-abs(percentage))
    }
    
    func brightness(_ percentage: CGFloat) -> UIColor {
        var brightness: CGFloat = 0
        
        if getHue(nil, saturation: nil, brightness: &brightness, alpha: nil) {
            if brightness > 0.5 {
                return darker(percentage) ?? self
            } else {
                return lighter(percentage) ?? self
            }
        }
        
        return self
    }
    
    private func adjustColor(_ percentage: CGFloat) -> UIColor? {
        var red: CGFloat = 0
        var green: CGFloat = 0
        var blue: CGFloat = 0
        var alpha: CGFloat = 0
        
        guard getRed(&red, green: &green, blue: &blue, alpha: &alpha) else {
            return nil
        }
        
        return UIColor(
                       red: min(red + percentage / 100, 1.0),
                       green: min(green + percentage / 100, 1.0),
                       blue: min(blue + percentage / 100, 1.0),
                       alpha: alpha
                       )
    }
}
