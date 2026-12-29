import XCTest
import UIKit
@testable import YNExpandableCell

@MainActor
final class ExpansionLayoutTests: XCTestCase {
    private func make(_ d: YNTableViewDelegate) -> (UIWindow, YNTableView) {
        let window = UIWindow(frame: CGRect(x: 0, y: 0, width: 320, height: 800))
        let tv = YNTableView(frame: window.bounds, style: .plain)
        tv.ynDelegate = d
        window.addSubview(tv)
        window.isHidden = false
        tv.layoutIfNeeded()
        return (window, tv)
    }

    func testCollapseKeepsOtherExpandedHeight() {
        let d = D()
        let (w, tv) = make(d)
        tv.tableView(tv, didSelectRowAt: IndexPath(row: 0, section: 0))
        tv.layoutIfNeeded()
        tv.tableView(tv, didSelectRowAt: IndexPath(row: 3, section: 0))
        tv.layoutIfNeeded()
        XCTAssertEqual(tv.rectForRow(at: IndexPath(row: 1, section: 0)).height, 100)
        XCTAssertEqual(tv.rectForRow(at: IndexPath(row: 4, section: 0)).height, 100)
        tv.tableView(tv, didDeselectRowAt: IndexPath(row: 0, section: 0))
        tv.layoutIfNeeded()
        XCTAssertEqual(tv.rectForRow(at: IndexPath(row: 3, section: 0)).height, 100, "expanded row of item 2 after collapsing item 0")
        XCTAssertEqual(tv.rectForRow(at: IndexPath(row: 2, section: 0)).height, 44)
        XCTAssertEqual(tv.rectForRow(at: IndexPath(row: 4, section: 0)).height, 44)
        _ = w
    }

    func testExpandAboveKeepsOtherExpandedHeight() {
        let d = D()
        let (w, tv) = make(d)
        tv.tableView(tv, didSelectRowAt: IndexPath(row: 2, section: 0))
        tv.layoutIfNeeded()
        XCTAssertEqual(tv.rectForRow(at: IndexPath(row: 3, section: 0)).height, 100)
        tv.tableView(tv, didSelectRowAt: IndexPath(row: 0, section: 0))
        tv.layoutIfNeeded()
        XCTAssertEqual(tv.rectForRow(at: IndexPath(row: 1, section: 0)).height, 100)
        XCTAssertEqual(tv.rectForRow(at: IndexPath(row: 4, section: 0)).height, 100, "expanded row of item 2 after expanding item 0")
        XCTAssertEqual(tv.rectForRow(at: IndexPath(row: 3, section: 0)).height, 44)
        _ = w
    }

    func testExpandsOneAtATimeCollapsesTheOtherRow() {
        let d = D()
        let (w, tv) = make(d)
        tv.expandsOneAtATime = true
        tv.tableView(tv, didSelectRowAt: IndexPath(row: 0, section: 0))
        tv.layoutIfNeeded()
        // Data row 2 sits at row 3 while row 0 is expanded.
        tv.tableView(tv, didSelectRowAt: IndexPath(row: 3, section: 0))
        tv.layoutIfNeeded()
        XCTAssertEqual(tv.numberOfRows(inSection: 0), 7)
        XCTAssertEqual(tv.rectForRow(at: IndexPath(row: 1, section: 0)).height, 44)
        XCTAssertEqual(tv.rectForRow(at: IndexPath(row: 3, section: 0)).height, 100)
        _ = w
    }

    func testDefaultsWithoutOptionalMethods() {
        let d = Minimal()
        let (w, tv) = make(d)
        XCTAssertEqual(tv.numberOfSections, 1)
        XCTAssertGreaterThan(tv.rectForRow(at: IndexPath(row: 0, section: 0)).height, 0)
        _ = w
    }
}

@MainActor
private final class D: NSObject, YNTableViewDelegate {
    func numberOfSections(in tableView: UITableView) -> Int { 1 }
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int { 6 }
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell { UITableViewCell() }
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat { 44 }
    func tableView(_ tableView: YNTableView, expandCellWithHeightAt indexPath: IndexPath) -> YNTableViewCell? {
        guard indexPath.row == 0 || indexPath.row == 2 else { return nil }
        let c = YNTableViewCell(); c.cell = UITableViewCell(); c.height = 100
        return c
    }
}

@MainActor
private final class Minimal: NSObject, YNTableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int { 3 }
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell { UITableViewCell() }
}
