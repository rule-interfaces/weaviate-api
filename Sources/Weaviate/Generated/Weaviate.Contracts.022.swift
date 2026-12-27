import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Weaviate_Types

extension WeaviateContracts.API.Authz.Roles {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct UserAssignments: UserAssignments.Interface, Sendable {
        public protocol Interface {
            func list(id: String) async throws(Weaviate.Failure) -> [WeaviateContracts.API.Authz.Roles.UserAssignments.Reply.List]
        }
    }
}

extension WeaviateContracts.API.Authz.Roles.UserAssignments: HTTP.Interface {}

extension WeaviateContracts.API.Authz.Roles.UserAssignments.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/authz/roles"
        \.id
        "user-assignments"
    }
}

extension WeaviateContracts.API.Authz.Roles.UserAssignments {
    public enum Reply {}
}

extension WeaviateContracts.API.Authz.Roles.UserAssignments.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("userType")
        public var userType: WeaviateContracts.API.Authz.Roles.UserAssignments.Reply.List.UserType
        @Named("userId")
        public var userId: String?

        public init(userType: WeaviateContracts.API.Authz.Roles.UserAssignments.Reply.List.UserType, userId: String? = nil) {
            self.userType = userType
            self.userId = userId
        }
    }
}

extension WeaviateContracts.API.Authz.Roles.UserAssignments.Reply.List.UserType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "db_user": .dbUser
            case "db_env_user": .dbEnvUser
            case "oidc": .oidc
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dbUser: "db_user"
        case .dbEnvUser: "db_env_user"
        case .oidc: "oidc"
        case .other(let value): value
        }
    }
}

extension WeaviateContracts.API.Authz.Roles.UserAssignments.Reply.List {
    public enum UserType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dbUser
        case dbEnvUser
        case oidc
        case other(String)
    }
}
