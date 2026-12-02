import XCTest

final class ApprovalTests: XCTestCase {
    func testEmptyDefault() {
        let app = XCUIApplication()
        app.launch()
        XCTAssertTrue(app.staticTexts["Not configured"].exists)
        XCTAssertTrue(app.staticTexts["No authorization granted"].exists)
        XCTAssertFalse(app.buttons["Approve with Face ID"].exists)
    }

    func testRequesterAndRevocationAreVisible() {
        let app = XCUIApplication()
        app.launchArguments = ["--synthetic-demo"]
        app.launch()
        XCTAssertTrue(app.staticTexts["Requesting app: JanusTrust local demo"].exists)
        XCTAssertTrue(app.staticTexts["Destination: business.google.com"].exists)
        XCTAssertTrue(app.buttons["Approve with Face ID"].exists)
        app.buttons["Revoke local approval"].tap()
        XCTAssertTrue(app.staticTexts["No authorization granted"].exists)
    }
}
