//
//  Observation+Section.m
//  MAGE
//
//  Created by Dan Barela on 4/5/17.
//  Copyright © 2017 National Geospatial Intelligence Agency. All rights reserved.
//

import Foundation
import Persistence

public extension ObservationCD {
    
    @objc var dateSection: String {
        (timestamp as? NSDate)?.formattedDisplayDate(
                                   withDateStyle: .long,
                                   andTimeStyle: .none
                                   ) ?? ""
    }
    
    @objc var dirtySection: String {
        guard dirty else {
            return dateSection
        }
        
        return "Observations Awaiting Sync"
    }
}
