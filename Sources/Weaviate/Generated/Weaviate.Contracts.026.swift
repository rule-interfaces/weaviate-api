import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Weaviate_Types

extension WeaviateContracts.API.Authz {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Users: Users.Interface, Sendable {
        public protocol Interface {
            var roles: WeaviateContracts.API.Authz.Users.Roles { get }
            func assign(id: String, _ request: WeaviateContracts.API.Authz.Users.Request.Assign) async throws(Weaviate.Failure)
            func revoke(id: String, _ request: WeaviateContracts.API.Authz.Users.Request.Revoke) async throws(Weaviate.Failure)
        }
    }
}

extension WeaviateContracts.API.Authz.Users: HTTP.Interface {}

extension WeaviateContracts.API.Authz.Users.Assign: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/authz/users"
        \.id
        "assign"
        HTTP.Body.json(WeaviateContracts.API.Authz.Users.Request.Assign.self)
    }
}

extension WeaviateContracts.API.Authz.Users.Revoke: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/authz/users"
        \.id
        "revoke"
        HTTP.Body.json(WeaviateContracts.API.Authz.Users.Request.Revoke.self)
    }
}

extension WeaviateContracts.API.Authz.Users {
    public enum Request {}
}

extension WeaviateContracts.API.Authz.Users.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Assign: Hashable, Sendable, JSON.Coded {
        public var roles: [String]?
        @Named("userType")
        public var userType: WeaviateContracts.API.Authz.Users.Request.Assign.UserType?

        public init(roles: [String]? = nil, userType: WeaviateContracts.API.Authz.Users.Request.Assign.UserType? = nil) {
            self.roles = roles
            self.userType = userType
        }
    }
}

extension WeaviateContracts.API.Authz.Users.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Revoke: Hashable, Sendable, JSON.Coded {
        public var roles: [String]?
        @Named("userType")
        public var userType: WeaviateContracts.API.Authz.Users.Request.Revoke.UserType?

        public init(roles: [String]? = nil, userType: WeaviateContracts.API.Authz.Users.Request.Revoke.UserType? = nil) {
            self.roles = roles
            self.userType = userType
        }
    }
}

extension WeaviateContracts.API.Authz.Users.Request.Assign.UserType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "db": .db
            case "oidc": .oidc
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .db: "db"
        case .oidc: "oidc"
        case .other(let value): value
        }
    }
}

extension WeaviateContracts.API.Authz.Users.Request.Assign {
    public enum UserType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case db
        case oidc
        case other(String)
    }
}

extension WeaviateContracts.API.Authz.Users.Request.Revoke.UserType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "db": .db
            case "oidc": .oidc
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .db: "db"
        case .oidc: "oidc"
        case .other(let value): value
        }
    }
}

extension WeaviateContracts.API.Authz.Users.Request.Revoke {
    public enum UserType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case db
        case oidc
        case other(String)
    }
}
