import XCTest
@testable import HandsOff

final class LegacyDefaultsMigrationTests: XCTestCase {
    private let suiteName = "HandsOffTests.Migration.\(UUID().uuidString)"
    private let legacyDomain = "HandsOffTests.MigrationLegacy.\(UUID().uuidString)"
    private var defaults: UserDefaults!

    override func setUp() {
        super.setUp()
        defaults = UserDefaults(suiteName: suiteName)
    }

    override func tearDown() {
        defaults.removePersistentDomain(forName: suiteName)
        defaults.removePersistentDomain(forName: legacyDomain)
        defaults = nil
        super.tearDown()
    }

    func testCopiesSettingsStatsAndState() {
        setLegacy([
            "settings.alertSoundEnabled": false,
            "stats.touchFreeStreakDays": 4,
            "state.resumeMonitoringOnLaunch": true
        ])

        migrate()

        XCTAssertEqual(defaults.object(forKey: "settings.alertSoundEnabled") as? Bool, false)
        XCTAssertEqual(defaults.integer(forKey: "stats.touchFreeStreakDays"), 4)
        XCTAssertTrue(defaults.bool(forKey: "state.resumeMonitoringOnLaunch"))
    }

    func testIgnoresUnrelatedKeys() {
        setLegacy(["NSWindow Frame": "0 0 10 10"])

        migrate()

        XCTAssertNil(defaults.persistentDomain(forName: suiteName)?["NSWindow Frame"])
    }

    func testKeepsExistingValues() {
        defaults.set(9, forKey: "stats.touchFreeStreakDays")
        setLegacy(["stats.touchFreeStreakDays": 4])

        migrate()

        XCTAssertEqual(defaults.integer(forKey: "stats.touchFreeStreakDays"), 9)
    }

    func testRunsOnlyOnce() {
        migrate()
        setLegacy(["stats.touchFreeStreakDays": 4])

        migrate()

        XCTAssertNil(defaults.object(forKey: "stats.touchFreeStreakDays"))
    }

    private func setLegacy(_ values: [String: Any]) {
        defaults.setPersistentDomain(values, forName: legacyDomain)
    }

    private func migrate() {
        LegacyDefaultsMigration.run(defaults: defaults, legacyDomain: legacyDomain)
    }
}
