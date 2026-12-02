import XCTest

@testable import WhoopProtocol

final class Tests : XCTestCase{
    func test_crc8_zero() {
        let res = crc8([])
        XCTAssertEqual(res, 0, "expected 0, got \(res)")
    }

    func test_crc8_single(){
        let res = crc8(Array("1".utf8))
        XCTAssertEqual(res, 151, "expected 151, got \(res)")
    }

    func test_crc8_standard(){
        let res = crc8(Array("123456789".utf8))
        XCTAssertEqual(res, 0xF4, "expected \(0xF4), got \(res)")
    }

     func test_crc32_zero(){
        let res = crc32([])
        XCTAssertEqual(res, 0)
    }

      func test_crc32_single(){
        let res = crc32(Array("a".utf8))
        XCTAssertEqual(res, 0xE8B7BE43)
    }

    func test_crc32_standard(){
        let res = crc32(Array("123456789".utf8))
        XCTAssertEqual(res, 0xCBF43926)
    }
}