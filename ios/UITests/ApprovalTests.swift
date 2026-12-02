import XCTest

final class ApprovalTests: XCTestCase {
    func testRequesterAndRevocationAreVisible() {
        let app = XCUIApplication()
        app.launch()
        XCTAssertTrue(app.staticTexts["Requesting app: JanusTrust local demo"].exists)
        XCTAssertTrue(app.staticTexts["Destination: business.google.com"].exists)
        XCTAssertTrue(app.buttons["Approve with Face ID"].exists)
        app.buttons["Revoke local approval"].tap()
        XCTAssertTrue(app.staticTexts["No authorization granted"].exists)
    }
}
