/*

 String.swift
 SwiftTaggerID3

 Copyright ©2020 Nolaine Crusher. All rights reserved.

 */

import Foundation
import SwiftConvenienceExtensions

extension String {

    /// Fixed version of convertCamelToUpperCase that doesn't crash
    /// Overrides the buggy version from SwiftConvenienceExtensions
    func convertCamelToUpperCase() -> String {
        return self
            .replacingOccurrences(of: " ", with: "")
            .replacingOccurrences(of: "([A-Z])",
                                  with: " $1",
                                  options: .regularExpression,
                                  range: nil)  // FIX: Use nil instead of range(of: self)
            .trimmingCharacters(in: .whitespaces)
            .uppercased()
    }

    /// Convert camelCase to "Camel Case" (capitalized with spaces)
    /// Replaces the missing convertedCamelCase from SwiftConvenienceExtensions
    func convertedCamelCase() -> String {
        return self
            .replacingOccurrences(of: " ", with: "")
            .replacingOccurrences(of: "([A-Z])",
                                  with: " $1",
                                  options: .regularExpression,
                                  range: nil)
            .trimmingCharacters(in: .whitespaces)
            .capitalized
    }

    init<S>(ascii: S) throws where S: Sequence, S.Element == UInt8 {
        let scalars = String.UnicodeScalarView(ascii.lazy.map({ Unicode.Scalar($0) }))
        self = String(scalars)
    }
    
    /// Convert a string to data and append a null termination byte (or pair of null bytes)
    func attemptTerminatedStringEncoding(_ encoding: String.Encoding = .isoLatin1) -> Data {
        if var encoded = self.data(using: encoding) {
            encoded.append(encoding.nullTerminator)
            return encoded
        } else {
            return encoding.nullTerminator
        }
    }
    
    /// Convert a string to data without null terminator
    func attemptStringEncoding(_ encoding: String.Encoding = .isoLatin1) -> Data {
        if let encoded = self.data(using: encoding) {
            return encoded
        } else {
            return Data()
        }
    }

    func components(withLength length: Int) -> [String] {
        return stride(from: 0, to: self.count, by: length).map {
            let start = self.index(self.startIndex, offsetBy: $0)
            let end = self.index(start, offsetBy: length, limitedBy: self.endIndex) ?? self.endIndex
            return String(self[start..<end])
        }
    }
    
    /// Convert 4-character numeric string representing a day/month value to a ISO-8601 compliant date
    func dateFromDDMMString() throws -> Date? {
        let calendar = Calendar(identifier: .iso8601)
        let timeZone = TimeZone(secondsFromGMT: 0) ?? .current

        // split the four-character string into an array of 2-character strings
        let dayMonthArray = self.components(withLength: 2)
        // make sure the array has at least two elements so we don't go out of bounds
        guard dayMonthArray.count >= 2 else {
            throw FrameError.InvalidDateString
        }

        // If parsed dateString is not spec-compliant, there may be more than two elements. We'll use the first two, rather than .first and .last because those should be day and month. If they're not, we'll probably get nil when we try to make a date out of them.
        // The first array element is the day, make the string an Int
        let day = Int(dayMonthArray[0])
        // second element is the month, make it an Int
        let month = Int(dayMonthArray[1])
        // use day and month as components for a date
        let dateComponents = DateComponents(calendar: calendar,
                                            timeZone: timeZone,
                                            month: month,
                                            day: day)
        return dateComponents.date
    }
    
    /// Convert 4-character numeric string representing a hour/minute value to a ISO-8601 compliant date
    func timefromHHMMString() throws -> Date? {
        let calendar = Calendar(identifier: .iso8601)
        let timeZone = TimeZone(secondsFromGMT: 0) ?? .current

        // split the four-character string into an array of 2-character strings
        let hourMinuteArray = self.components(withLength: 2)
        // make sure the array has at least two elements so we don't go out of bounds
        guard hourMinuteArray.count >= 2 else {
            throw FrameError.InvalidDateString
        }
        // the first array element is the hour, make the string an Int
        let hour = Int(hourMinuteArray[0])
        // the second array element is the minute, make the string an Int
        let minute = Int(hourMinuteArray[1])
        // use hour and minute as components
        let dateComponents = DateComponents(calendar: calendar,
                                            timeZone: timeZone,
                                            hour: hour,
                                            minute: minute)
        return dateComponents.date
    }
    
    /// Convert 4-character numeric string representing a year value to a ISO-8601 compliant date
    func yearFromYYYYString() throws -> Date? {
        let calendar = Calendar(identifier: .iso8601)
        let timeZone = TimeZone(secondsFromGMT: 0) ?? .current
        // make the string into an Int
        let year = Int(self)
        // use it as a component
        let dateComponents = DateComponents(calendar: calendar,
                                            timeZone: timeZone,
                                            year: year)
        return dateComponents.date
    }
        
    /// The parts of a version 2.2 or 2.3 string for `ComplexTypesFrame`: the references in
    /// parentheses it starts with, such as "17" from "(17)Slow", and then its text as written.
    /// Parentheses after the references are part of the text, as in "Rock (Live)". Text that
    /// starts with one after them doubles it: "(17)((I think)".
    /// - Parameter isReference: Whether what a leading pair of parentheses holds is a
    /// reference. The first that isn't starts the text.
    func parseParentheticalString(where isReference: (String) -> Bool = { _ in true }) -> [String] {
        var parts: [String] = []
        var text = self[...]
        while text.hasPrefix("("), !text.hasPrefix("(("), let close = text.firstIndex(of: ")") {
            let reference = String(text[text.index(after: text.startIndex)..<close])
            guard isReference(reference) else { break }
            parts.append(reference)
            text = text[text.index(after: close)...]
        }

        if text.hasPrefix("((") {
            text.removeFirst()
        } else if text == "(", !parts.isEmpty {
            // left over after a reference, and no text of its own
            text = ""
        }
        if !text.isEmpty {
            parts.append(String(text))
        }
        return parts
    }

    /// Whether this is what a genre reference holds: an ID3v1 number, RX or CR. Some
    /// taggers put a genre's name there.
    var isGenreReference: Bool {
        Int(self) != nil || self == "RX" || self == "CR" || GenreType(rawValue: self) != nil
    }

}
