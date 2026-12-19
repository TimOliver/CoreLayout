//
//  UIViewTests.swift
//  SpackleTests
//
//  Created by Tim Oliver on 15/5/2022.
//

import XCTest
#if SWIFT_PACKAGE
@testable import CoreLayout
#else
@testable import CoreLayoutExample
#endif

class UIViewTests: XCTestCase {

    func testGeometry() {
        let view = UIView(frame: CGRect(x: 10, y: 10, width: 100, height: 100))

        // Basic geometry
        XCTAssertEqual(view.x, 10)
        XCTAssertEqual(view.y, 10)
        XCTAssertEqual(view.width, 100)
        XCTAssertEqual(view.height, 100)

        // Dimensions
        XCTAssertEqual(view.origin, CGPoint(x: 10, y: 10))
        XCTAssertEqual(view.size, CGSize(width: 100, height: 100))
    }

    func testViewCorners() throws {
        let view = UIView(frame: CGRect(x: 10, y: 10, width: 100, height: 100))

        // Outer corners
        XCTAssertEqual(view.topLeft, CGPoint(x: 10, y: 10))
        XCTAssertEqual(view.topRight, CGPoint(x: 110, y: 10))
        XCTAssertEqual(view.bottomLeft, CGPoint(x: 10, y: 110))
        XCTAssertEqual(view.bottomRight, CGPoint(x: 110, y: 110))

        // Middle edges
        XCTAssertEqual(view.topCenter, CGPoint(x: 60, y: 10))
        XCTAssertEqual(view.centerRight, CGPoint(x: 110, y: 60))
        XCTAssertEqual(view.centerLeft, CGPoint(x: 10, y: 60))
        XCTAssertEqual(view.bottomCenter, CGPoint(x: 60, y: 110))
    }

    func testSemanticViewCorners() throws {
        // Forcefully set our environment to the default left-to-right
        CGPoint.setIsRightToLeftLayoutDirection(false)

        let view = UIView(frame: CGRect(x: 10, y: 10, width: 100, height: 100))

        // Outer corners
        XCTAssertEqual(view.topLeading, CGPoint(x: 10, y: 10))
        XCTAssertEqual(view.topTrailing, CGPoint(x: 110, y: 10))
        XCTAssertEqual(view.bottomLeading, CGPoint(x: 10, y: 110))
        XCTAssertEqual(view.bottomTrailing, CGPoint(x: 110, y: 110))

        // Middle edges
        XCTAssertEqual(view.topCenter, CGPoint(x: 60, y: 10))
        XCTAssertEqual(view.centerTrailing, CGPoint(x: 110, y: 60))
        XCTAssertEqual(view.centerLeading, CGPoint(x: 10, y: 60))
        XCTAssertEqual(view.bottomCenter, CGPoint(x: 60, y: 110))

        // Forcefully set our environment to be flipped
        CGPoint.setIsRightToLeftLayoutDirection(true)

        // Outer corners
        XCTAssertEqual(view.topLeading, CGPoint(x: 110, y: 10))
        XCTAssertEqual(view.topTrailing, CGPoint(x: 10, y: 10))
        XCTAssertEqual(view.bottomLeading, CGPoint(x: 110, y: 110))
        XCTAssertEqual(view.bottomTrailing, CGPoint(x: 10, y: 110))

        // Middle edges
        XCTAssertEqual(view.topCenter, CGPoint(x: 60, y: 10))
        XCTAssertEqual(view.centerTrailing, CGPoint(x: 10, y: 60))
        XCTAssertEqual(view.centerLeading, CGPoint(x: 110, y: 60))
        XCTAssertEqual(view.bottomCenter, CGPoint(x: 60, y: 110))
    }

    func testOffsetting() {
        let view = UIView(frame: CGRect(x: 10, y: 10, width: 100, height: 100))

        // Test positive offset
        view.offsetBy(dx: 10, dy: 10)
        XCTAssertEqual(view.origin, CGPoint(x: 20, y: 20))

        view.offsetBy(dx: -5, dy: -5)
        XCTAssertEqual(view.origin, CGPoint(x: 15, y: 15))
    }

    func testSemanticOffsetting() {
        // Forcefully set our environment to the default left-to-right
        CGPoint.setIsRightToLeftLayoutDirection(false)

        let view = UIView(frame: CGRect(x: 10, y: 10, width: 100, height: 100))

        // Test positive offset
        view.leadingOffsetBy(dx: 10, dy: 10)
        XCTAssertEqual(view.origin, CGPoint(x: 20, y: 20))

        view.leadingOffsetBy(dx: -5, dy: -5)
        XCTAssertEqual(view.origin, CGPoint(x: 15, y: 15))

        // Forcefully set our environment to be flipped
        CGPoint.setIsRightToLeftLayoutDirection(true)

        // Reset the position
        view.origin = CGPoint(x: 10, y: 10)

        // Test positive offset
        view.leadingOffsetBy(dx: 10, dy: 10)
        XCTAssertEqual(view.origin, CGPoint(x: 0, y: 20))

        view.leadingOffsetBy(dx: -5, dy: -5)
        XCTAssertEqual(view.origin, CGPoint(x: 5, y: 15))
    }

    func testSemanticPositioningFollowsSuperview() {
        let rect = CGRect(x: 10, y: 10, width: 100, height: 100)

        // A superview forced to right-to-left flips its subviews, even in a left-to-right app
        CGPoint.setIsRightToLeftLayoutDirection(false)
        let rightToLeftContainer = UIView(frame: CGRect(x: 0, y: 0, width: 300, height: 300))
        rightToLeftContainer.semanticContentAttribute = .forceRightToLeft
        let view = UIView(frame: rect)
        rightToLeftContainer.addSubview(view)
        XCTAssertEqual(view.topLeading, CGPoint(x: 110, y: 10))
        XCTAssertEqual(view.bottomTrailing, CGPoint(x: 10, y: 110))

        view.topLeading = CGPoint(x: 200, y: 20)
        XCTAssertEqual(view.frame, CGRect(x: 100, y: 20, width: 100, height: 100))

        view.leadingOffsetBy(dx: 10)
        XCTAssertEqual(view.origin, CGPoint(x: 90, y: 20))

        // A superview forced to left-to-right doesn't flip its subviews, even in a right-to-left app
        CGPoint.setIsRightToLeftLayoutDirection(true)
        let leftToRightContainer = UIView(frame: CGRect(x: 0, y: 0, width: 300, height: 300))
        leftToRightContainer.semanticContentAttribute = .forceLeftToRight
        let otherView = UIView(frame: rect)
        leftToRightContainer.addSubview(otherView)
        XCTAssertEqual(otherView.topLeading, CGPoint(x: 10, y: 10))
        XCTAssertEqual(otherView.centerTrailing, CGPoint(x: 110, y: 60))

        CGPoint.setIsRightToLeftLayoutDirection(nil)
    }

    func testScaling() {
        let view = UIView(frame: CGRect(x: 10, y: 10, width: 100, height: 50))
        view.scaleBy(2)
        XCTAssertEqual(view.size, CGSize(width: 200, height: 100))
        view.scaleBy(dw: 0.5)
        XCTAssertEqual(view.size, CGSize(width: 100, height: 100))
        XCTAssertEqual(view.origin, CGPoint(x: 10, y: 10))
    }

    func testCenterIsUIKitCenter() {
        // Setting the center must not go through the frame, which is undefined for transformed views
        let view = UIView(frame: CGRect(x: 0, y: 0, width: 100, height: 100))
        view.transform = CGAffineTransform(scaleX: 2, y: 2)
        view.center = CGPoint(x: 300, y: 300)
        XCTAssertEqual(view.center, CGPoint(x: 300, y: 300))
        XCTAssertEqual(view.bounds.size, CGSize(width: 100, height: 100))
    }

    func testConcentricCornerRadius() {
        let container = UIView(frame: CGRect(x: 0, y: 0, width: 300, height: 300))
        container.cornerRadius = 20

        let view = UIView(frame: CGRect(x: 8, y: 12, width: 100, height: 100))
        container.addSubview(view)
        view.applyCornerRadius(relativeTo: container)
        XCTAssertEqual(view.cornerRadius, 12)
        XCTAssertEqual(view.layer.cornerCurve, .continuous)

        // Inset further than the radius, the corner is square rather than negative
        view.origin = CGPoint(x: 30, y: 30)
        view.applyCornerRadius(relativeTo: container)
        XCTAssertEqual(view.cornerRadius, 0)

        // The containing view doesn't have to be the direct superview
        let middle = UIView(frame: CGRect(x: 5, y: 5, width: 200, height: 200))
        container.addSubview(middle)
        let nested = UIView(frame: CGRect(x: 5, y: 5, width: 50, height: 50))
        middle.addSubview(nested)
        nested.applyCornerRadius(relativeTo: container)
        XCTAssertEqual(nested.cornerRadius, 10)
    }
}
