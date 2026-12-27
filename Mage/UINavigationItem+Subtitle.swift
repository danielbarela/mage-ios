//
//  UINavigationItem+Subtitle.m
//  MAGE
//
//  Created by William Newman on 5/12/16.
//  Copyright © 2016 National Geospatial Intelligence Agency. All rights reserved.
//

import UIKit
import MaterialComponents
import ObjectiveC

private var subtitleLabelKey: UInt8 = 0
private var titleLabelKey: UInt8 = 0

@objc extension UINavigationItem {
    
    var subtitleLabel: UILabel? {
        get {
            objc_getAssociatedObject(self, &subtitleLabelKey) as? UILabel
        }
        set {
            objc_setAssociatedObject(
                                     self,
                                     &subtitleLabelKey,
                                     newValue,
                                     .OBJC_ASSOCIATION_RETAIN_NONATOMIC
                                     )
        }
    }
    
    var titleLabel: UILabel? {
        get {
            objc_getAssociatedObject(self, &titleLabelKey) as? UILabel
        }
        set {
            objc_setAssociatedObject(
                                     self,
                                     &titleLabelKey,
                                     newValue,
                                     .OBJC_ASSOCIATION_RETAIN_NONATOMIC
                                     )
        }
    }
    
    func setTitle(
                  _ title: String,
                  subtitle: String?,
                  scheme containerScheme: MDCContainerScheming?
                  ) {
                      guard let subtitle, !subtitle.isEmpty else {
                          self.title = title
                          titleView = nil
                          return
                      }
                      
                      titleLabel = UILabel(frame: .zero)
                      titleLabel?.backgroundColor = .clear
                      titleLabel?.textColor = containerScheme?.colorScheme.onSecondaryColor
                      titleLabel?.font = .systemFont(ofSize: 17, weight: .semibold)
                      titleLabel?.text = title
                      titleLabel?.sizeToFit()
                      
                      subtitleLabel = UILabel(frame: CGRect(x: 0, y: 22, width: 0, height: 0))
                      subtitleLabel?.backgroundColor = .clear
                      subtitleLabel?.textColor = containerScheme?.colorScheme.onSecondaryColor.withAlphaComponent(0.87)
                      subtitleLabel?.font = .systemFont(ofSize: 11, weight: .regular)
                      subtitleLabel?.text = subtitle
                      subtitleLabel?.sizeToFit()
                      
                      guard let titleLabel, let subtitleLabel else { return }
                      
                      let titleView = UIView(
                                             frame: CGRect(
                                                           x: 0,
                                                           y: 0,
                                                           width: max(titleLabel.frame.width, subtitleLabel.frame.width),
                                                           height: 30
                                                           )
                                             )
                      
                      titleView.addSubview(titleLabel)
                      titleView.addSubview(subtitleLabel)
                      
                      // Center title or subtitle on screen (depending on which is larger).
                      if titleLabel.frame.width >= subtitleLabel.frame.width {
                          var adjustment = subtitleLabel.frame
                          adjustment.origin.x = titleView.frame.midX - subtitleLabel.frame.width / 2
                          subtitleLabel.frame = adjustment
                      } else {
                          var adjustment = titleLabel.frame
                          adjustment.origin.x = titleView.frame.midX - titleLabel.frame.width / 2
                          titleLabel.frame = adjustment
                      }
                      
                      self.titleView = titleView
                  }
}
