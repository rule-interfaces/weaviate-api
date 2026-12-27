public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Weaviate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DBUserInfo: Hashable, Sendable, JSON.Coded {
        public var roles: [String]
        @Named("userId")
        public var userId: String
        @Named("dbUserType")
        public var dbUserType: Weaviate.DBUserInfo.DbUserType
        public var active: Bool
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("apiKeyFirstLetters")
        public var apiKeyFirstLetters: String?
        @Named("lastUsedAt")
        public var lastUsedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("expiresAt")
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var namespace: String?

        public init(
            roles: [String],
            userId: String,
            dbUserType: Weaviate.DBUserInfo.DbUserType,
            active: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            apiKeyFirstLetters: String? = nil,
            lastUsedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            namespace: String? = nil
        ) {
            self.roles = roles
            self.userId = userId
            self.dbUserType = dbUserType
            self.active = active
            self.createdAt = createdAt
            self.apiKeyFirstLetters = apiKeyFirstLetters
            self.lastUsedAt = lastUsedAt
            self.expiresAt = expiresAt
            self.namespace = namespace
        }
    }
}

extension Weaviate.DBUserInfo.DbUserType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "db_user": .dbUser
            case "db_env_user": .dbEnvUser
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dbUser: "db_user"
        case .dbEnvUser: "db_env_user"
        case .other(let value): value
        }
    }
}

extension Weaviate.DBUserInfo {
    public enum DbUserType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dbUser
        case dbEnvUser
        case other(String)
    }
}
