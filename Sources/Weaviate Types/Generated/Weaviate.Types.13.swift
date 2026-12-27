public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Weaviate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DBUserCredential: Hashable, Sendable, JSON.Coded {
        @Named("userId")
        public var userId: String
        @Named("userIdentifier")
        public var userIdentifier: String?
        @Named("secureHash")
        public var secureHash: String?
        @Named("apiKeyFirstLetters")
        public var apiKeyFirstLetters: String?
        public var active: Bool?
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("expiresAt")
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var namespace: String?
        public var status: Weaviate.DBUserCredential.Status?

        public init(
            userId: String,
            userIdentifier: String? = nil,
            secureHash: String? = nil,
            apiKeyFirstLetters: String? = nil,
            active: Bool? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            namespace: String? = nil,
            status: Weaviate.DBUserCredential.Status? = nil
        ) {
            self.userId = userId
            self.userIdentifier = userIdentifier
            self.secureHash = secureHash
            self.apiKeyFirstLetters = apiKeyFirstLetters
            self.active = active
            self.createdAt = createdAt
            self.expiresAt = expiresAt
            self.namespace = namespace
            self.status = status
        }
    }
}

extension Weaviate.DBUserCredential.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "exported": .exported
            case "imported_key": .importedKey
            case "revoked": .revoked
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .exported: "exported"
        case .importedKey: "imported_key"
        case .revoked: "revoked"
        case .other(let value): value
        }
    }
}

extension Weaviate.DBUserCredential {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case exported
        case importedKey
        case revoked
        case other(String)
    }
}

extension Weaviate.DBUserCredential: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "userId": userId as Any,
                "userIdentifier": userIdentifier as Any,
                "secureHash": secureHash.map { _ in "hidden" } as Any,
                "apiKeyFirstLetters": apiKeyFirstLetters as Any,
                "active": active as Any,
                "createdAt": createdAt as Any,
                "expiresAt": expiresAt as Any,
                "namespace": namespace as Any,
                "status": status as Any,
            ],
            displayStyle: .struct
        )
    }
}
