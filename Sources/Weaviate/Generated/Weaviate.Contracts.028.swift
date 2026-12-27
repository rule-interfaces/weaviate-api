import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Weaviate_Types

extension WeaviateContracts.API.Authz {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Groups: Groups.Interface, Sendable {
        public protocol Interface {
            var roles: WeaviateContracts.API.Authz.Groups.Roles { get }
            func assign(id: String, _ request: WeaviateContracts.API.Authz.Groups.Request.Assign) async throws(Weaviate.Failure)
            func revoke(id: String, _ request: WeaviateContracts.API.Authz.Groups.Request.Revoke) async throws(Weaviate.Failure)
            func list(groupType: String) async throws(Weaviate.Failure) -> [String]
        }
    }
}

extension WeaviateContracts.API.Authz.Groups: HTTP.Interface {}

extension WeaviateContracts.API.Authz.Groups.Assign: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/authz/groups"
        \.id
        "assign"
        HTTP.Body.json(WeaviateContracts.API.Authz.Groups.Request.Assign.self)
    }
}

extension WeaviateContracts.API.Authz.Groups.Revoke: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/authz/groups"
        \.id
        "revoke"
        HTTP.Body.json(WeaviateContracts.API.Authz.Groups.Request.Revoke.self)
    }
}

extension WeaviateContracts.API.Authz.Groups.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/authz/groups"
        \.groupType
    }
}

extension WeaviateContracts.API.Authz.Groups {
    public enum Request {}
}

extension WeaviateContracts.API.Authz.Groups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Assign: Hashable, Sendable, JSON.Coded {
        public var roles: [String]?
        @Named("groupType")
        public var groupType: String?

        public init(roles: [String]? = nil, groupType: String? = nil) {
            self.roles = roles
            self.groupType = groupType
        }
    }
}

extension WeaviateContracts.API.Authz.Groups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Revoke: Hashable, Sendable, JSON.Coded {
        public var roles: [String]?
        @Named("groupType")
        public var groupType: String?

        public init(roles: [String]? = nil, groupType: String? = nil) {
            self.roles = roles
            self.groupType = groupType
        }
    }
}
