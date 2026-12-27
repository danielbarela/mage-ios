//
//  UIColor+Hex.m
//  MAGE
//
//  Created by William Newman on 3/11/21.
//  Copyright © 2021 National Geospatial Intelligence Agency. All rights reserved.
//
//import UIKit
//
//@objc extension UIColor {
//    
//    var hex: String {
//        let colorSpace = cgColor.colorSpace?.model
//        let components = cgColor.components ?? []
//        
//        let red: CGFloat
//        let green: CGFloat
//        let blue: CGFloat
//        
//        switch colorSpace {
//        case .monochrome where components.count >= 1:
//            red = components[0]
//            green = components[0]
//            blue = components[0]
//            
//        case .rgb where components.count >= 3:
//            red = components[0]
//            green = components[1]
//            blue = components[2]
//            
//        default:
//            red = 0
//            green = 0
//            blue = 0
//        }
//        
//        return String(
//                      format: "#%02lX%02lX%02lX",
//                      lround(Double(red * 255)),
//                      lround(Double(green * 255)),
//                      lround(Double(blue * 255))
//                      )
//    }
//}
