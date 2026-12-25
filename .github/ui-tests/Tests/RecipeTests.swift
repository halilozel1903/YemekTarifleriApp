import XCTest

final class RecipeTests: AppTestCase {
    func testOpensARecipeAndGoesBack() throws {
        waitFor(app.staticTexts["Lentil soup (Mercimek çorbası)"])
        try screenshot("recipes")

        app.staticTexts["Yogurt drink (Ayran)"].tap()
        let steps = app.textViews.firstMatch
        waitFor(steps)
        XCTAssertTrue((steps.value as? String)?.contains("plain yogurt") == true)

        app.navigationBars.buttons.element(boundBy: 0).tap()
        app.staticTexts["Cheese pastry in syrup (Künefe)"].tap()
        waitFor(steps)
        sleep(1)
        try screenshot("recipe")
    }
}
