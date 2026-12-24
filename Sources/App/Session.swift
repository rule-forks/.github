import Foundation
import Valet

public struct Session {
    let valet = Valet.valet(with: Identifier(nonEmpty: "Druidia")!, accessibility: .whenUnlocked)
    let shared = Valet.iCloudSharedGroupValet(
        with: SharedGroupIdentifier(appIDPrefix: "AppID12345", nonEmptyGroup: "Druidia")!,
        accessibility: .afterFirstUnlock
    )
    let guarded = SecureEnclaveValet.valet(with: Identifier(nonEmpty: "Druidia")!, accessControl: .userPresence)
    let once = SinglePromptSecureEnclaveValet.valet(with: Identifier(nonEmpty: "Druidia")!, accessControl: .devicePasscode)

    public init() {}

    public func save(_ token: String) throws(KeychainError) {
        try valet.setString(token, forKey: "token")
        try shared.setObject(Data(token.utf8), forKey: "token")
        try guarded.setString(token, forKey: "token")
    }

    public func token() throws -> [String] {
        [
            try valet.string(forKey: "token"),
            try guarded.string(forKey: "token", withPrompt: "to sign in"),
            try once.string(forKey: "token", withPrompt: "to sign in"),
        ]
    }

    public func adopt(_ other: Valet) throws {
        try valet.migrateObjects(from: other, removeOnCompletion: true)
        try valet.migrateObjects(from: other) { pair in
            (pair.key as? String).map { MigratableKeyValuePair(key: "old-\($0)", value: pair.value) }
        }
    }
}
