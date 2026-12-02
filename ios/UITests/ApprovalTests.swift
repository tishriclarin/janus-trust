import XCTest

final class ApprovalTests: XCTestCase {
    func testEmptyDefault() {
        let app = XCUIApplication()
        app.launch()
        XCTAssertTrue(app.staticTexts["Not configured"].exists)
        XCTAssertTrue(app.staticTexts["No authorization granted"].exists)
        XCTAssertFalse(app.buttons["Approve with Face ID"].exists)
    }

    #if !DEBUG
    func testReleaseIgnoresDemoArgument() {
        let app = XCUIApplication()
        app.launchArguments = ["--synthetic-demo"]
        app.launch()
        XCTAssertTrue(app.staticTexts["Not configured"].waitForExistence(timeout: 5))
        XCTAssertFalse(app.buttons["Approve with Face ID"].exists)
    }

    #endif

    func testManagementEmptyStates() {
        let app = XCUIApplication()
        app.launch()
        let link = app.buttons["module-registered-applications"]
        if !link.isHittable { app.swipeUp() }
        XCTAssertTrue(link.waitForExistence(timeout: 5))
        link.tap()
        XCTAssertTrue(app.staticTexts["No registered applications"].waitForExistence(timeout: 5))
    }

    #if DEBUG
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
    #endif
}
