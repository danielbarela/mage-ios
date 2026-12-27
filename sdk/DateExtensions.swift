import Foundation

public extension DateFormatter {
    static let dateDisplayFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd HH:mm zzz"
        return formatter
    }()
    
    static let dateOnlyDisplayFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        return formatter
    }()
    
    static let timeOnlyDisplayFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateFormat = "HH:mm zzz"
        return formatter
    }()
    
    private static let iso8601Style = Date.ISO8601FormatStyle(
        includingFractionalSeconds: true,
        timeZone: .gmt
    )
}

public extension Date {
    private static let wholeSecondStyle = Date.ISO8601FormatStyle(timeZone: .gmt)
    private static let fractionalStyle = Date.ISO8601FormatStyle(
        includingFractionalSeconds: true,
        timeZone: .gmt
    )
    
    /// The one place millisecond snapping happens.
    func snappedToMilliseconds() -> Date {
        let ms = (timeIntervalSince1970 * 1000).rounded()
        return Date(timeIntervalSince1970: ms / 1000)
    }
    
    func formattedISO8601() -> String {
        let totalMs = Int64((timeIntervalSince1970 * 1000).rounded())
        
        // Floor division so pre-1970 dates work too
        var seconds = totalMs / 1000
        var ms = totalMs % 1000
        if ms < 0 { ms += 1000; seconds -= 1 }
        
        let base = Date(timeIntervalSince1970: TimeInterval(seconds))
            .formatted(Date.wholeSecondStyle)   // e.g. "2026-12-14T18:33:00Z"
        
        return String(base.dropLast()) + String(format: ".%03dZ", Int(ms))
    }
    
    /// Accepts "…:00.123Z" and "…:00Z". Result is always snapped to whole milliseconds.
    static func fromISO8601(_ string: String) -> Date? {
        if let parsed = try? Date.fractionalStyle.parse(string) {
            return parsed.snappedToMilliseconds()
        }
        if let parsed = try? Date.wholeSecondStyle.parse(string) {
            return parsed.snappedToMilliseconds()
        }
        return nil
    }
    
    func formattedDisplay(gmt: Bool) -> String {
        setTimeZoneForDateFormatter(dateFormatter: DateFormatter.dateDisplayFormatter, gmt: gmt)
        return DateFormatter.dateDisplayFormatter.string(from: self)
    }
    
    func setTimeZoneForDateFormatter(dateFormatter: DateFormatter, gmt: Bool) {
        if gmt {
            dateFormatter.timeZone = TimeZone(secondsFromGMT: 0)
        } else {
            dateFormatter.timeZone = TimeZone.autoupdatingCurrent
        }
    }
}


// THIS CAN ALL GO WHEN OBJECTIVE C IS GONE
private let gmtTimeZoneKey = "gmtTimeZome"

@objc(NSDateDisplay)
public extension NSDate {
    
    @objc(formattedDisplay)
    func formattedDisplay() -> String {
        (self as Date).formattedDisplay(
            gmt: Self.isDisplayGMT()
        )
    }
    
    @objc(formattedDisplayDateWithDateStyle:andTimeStyle:)
    func formattedDisplayDate(
        withDateStyle dateStyle: DateFormatter.Style,
        andTimeStyle timeStyle: DateFormatter.Style
    ) -> String {
        let formatter = DateFormatter()
        formatter.dateStyle = dateStyle
        formatter.timeStyle = timeStyle
        
        let gmt = Self.isDisplayGMT()
        formatter.timeZone = gmt
        ? TimeZone(secondsFromGMT: 0)
        : TimeZone.autoupdatingCurrent
        
        return formatter.string(from: self as Date)
    }
    
    @objc(isDisplayGMT)
    class func isDisplayGMT() -> Bool {
        UserDefaults.standard.bool(forKey: gmtTimeZoneKey)
    }
    
    @objc(setDisplayGMT:)
    class func setDisplayGMT(_ gmt: Bool) {
        UserDefaults.standard.set(gmt, forKey: gmtTimeZoneKey)
    }
    
    @objc(iso8601String)
    func iso8601String() -> String {
        (self as Date).formattedISO8601()
    }
    
    @objc(dateFromIso8601String:)
    class func dateFromIso8601String(_ string: String) -> NSDate? {
        Date.fromISO8601(string) as NSDate?
    }
}
