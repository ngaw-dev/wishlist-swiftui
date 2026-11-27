import XCTest
@testable import tmdb_swiftui

final class ApiErrorTest: XCTestCase {
    func testErrors() {
        let d: Int = 1;
        
        XCTAssertEqual(d, 1)
    }
    
    func testApiErrorModel() {
        let error = ApiErrorMapper.map(statusCode: 404)
        
        XCTAssertEqual(error.errorCode, 404)
        XCTAssertEqual(
            error.userMsg,
            "We couldn't find what you were looking for. Maybe it moved? Error code #404"
        )
        XCTAssertTrue(error.serverMsg.contains("ERR:"))
    }
}
