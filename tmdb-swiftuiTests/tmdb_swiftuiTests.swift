//
//  tmdb_swiftuiTests.swift
//  tmdb-swiftuiTests
//
//  Created by Amol Wankhede on 28/11/26.
//

import Testing

@testable import tmdb_swiftui

struct tmdb_swiftuiTests {

    @Test func dateFormatConvertsISOToShortMonth() {
        #expect(DateFormat.displayDate("2010-07-16") == "16 Jul 2010")
    }

    @Test func dateFormatReturnsUnparsableInputAsIs() {
        #expect(DateFormat.displayDate("") == "")
    }
}
