import Foundation

/// Versions up to 1.2.0 used the bundle ID `com.example.HandsOff`, so their settings and stats live in that domain.
enum LegacyDefaultsMigration {
    static let legacyDomain = "com.example.HandsOff"
    private static let migratedKey = "migration.legacyBundleID"
    private static let migratedPrefixes = ["settings.", "stats.", "state."]

    static func run(
        defaults: UserDefaults = .standard,
        legacyDomain: String = LegacyDefaultsMigration.legacyDomain
    ) {
        guard !defaults.bool(forKey: migratedKey) else { return }
        defaults.set(true, forKey: migratedKey)

        guard let legacyValues = defaults.persistentDomain(forName: legacyDomain) else { return }
        for (key, value) in legacyValues
        where migratedPrefixes.contains(where: key.hasPrefix) && defaults.object(forKey: key) == nil {
            defaults.set(value, forKey: key)
        }
    }
}
