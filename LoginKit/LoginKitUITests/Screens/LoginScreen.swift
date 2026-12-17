//
//  LoginScreen.swift
//  LoginKit
//
//  Created by Andres de la Cruz on 10/7/26.
//

import XCTest

struct LoginScreen {
    let app: XCUIApplication
    
    var emailField: XCUIElement { app.textFields["email_field"] }
    var passwordField: XCUIElement { app.secureTextFields["password_field"] }
    var loginButton: XCUIElement { app.buttons["login_button"] }
    var errorLabel: XCUIElement { app.staticTexts["error_label"] }
    var rememberMe: XCUIElement { app.switches["remember_me_toggle"] }

    @discardableResult
    func login(email: String, password: String, rememberMe: Bool = false) -> Self {
        if rememberMe {
            setRememberMe(true)
        }
        emailField.tap()
        emailField.typeText(email)
        passwordField.tap()
        passwordField.typeText(password)
        loginButton.tap()
        return self
    }
    
    @discardableResult
    func setRememberMe(_ on: Bool) -> Self {
        XCTAssertTrue(rememberMe.waitForExistence(timeout: 5), "Remember Me toggle not found")
        let expected = on ? "1" : "0"
        // A coordinate tap does not wait for the switch to be ready, so confirm the value changed
        for _ in 0..<3 where (rememberMe.value as? String) != expected {
            rememberMe.coordinate(withNormalizedOffset: CGVector(dx: 0.92, dy: 0.5)).tap()
            if rememberMe.wait(until: "value == '\(expected)'", timeout: 2) { break }
        }
        XCTAssertEqual(rememberMe.value as? String, expected, "Remember Me did not switch \(on ? "ON" : "OFF")")
        return self
    }
    
}
