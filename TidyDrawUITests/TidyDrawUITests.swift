import XCTest

final class TidyDrawUITests: XCTestCase {
    private func pause(_ seconds: Double = 1.0) {
        Thread.sleep(forTimeInterval: seconds)
    }

    @MainActor private func snap(_ name: String) {
        let shot = XCTAttachment(screenshot: XCUIScreen.main.screenshot())
        shot.name = name
        shot.lifetime = .keepAlways
        add(shot)
    }

    @MainActor func testDemoFlow() {
        continueAfterFailure = false
        let app = XCUIApplication()
        app.launch()
        pause(1.5)
        snap("home")

        let draw = app.buttons["drawButton"]
        XCTAssertTrue(draw.waitForExistence(timeout: 5))
        draw.tap()
        let title = app.staticTexts["taskTitle"]
        XCTAssertTrue(title.waitForExistence(timeout: 5))
        pause(1.5)
        let first = title.label
        snap("draw_first")

        // 「換一件」保證抽到和目前不同的卡片
        draw.tap()
        pause(1.5)
        let second = app.staticTexts["taskTitle"].label
        XCTAssertNotEqual(first, second)
        snap("draw_second")

        draw.tap()
        pause(1.5)
        let third = app.staticTexts["taskTitle"].label
        XCTAssertNotEqual(second, third)
        pause(0.8)

        app.buttons["doneButton"].tap()
        pause(1.5)
        XCTAssertTrue(app.staticTexts["今天完成 1 件"].exists)
        snap("done_one")
    }
}
