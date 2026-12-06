// tmdb-swiftui/Helpers/DateFormat.swift
import Foundation

enum DateFormat {
    /// TMDB ships dates as yyyy-MM-dd; POSIX locale keeps parsing stable
    private static let inputFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        formatter.locale = Locale(identifier: "en_US_POSIX")
        return formatter
    }()

    private static let displayFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateFormat = "dd MMM yyyy"
        return formatter
    }()

    /// "2010-07-16" -> "16 Jul 2010"; returns the input untouched if it can't be parsed
    static func displayDate(_ isoDate: String) -> String {
        guard let date = inputFormatter.date(from: isoDate) else { return isoDate }
        return displayFormatter.string(from: date)
    }
}
