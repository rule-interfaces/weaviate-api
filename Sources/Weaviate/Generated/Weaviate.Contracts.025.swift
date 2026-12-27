import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Weaviate_Types

extension WeaviateContracts.API.Authz.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Roles: Roles.Interface, Sendable {
        public protocol Interface {
            func list(id: String) async throws(Weaviate.Failure) -> [Weaviate.Role]
            func list(id: String, userType: String, _ query: WeaviateContracts.API.Authz.Users.Roles.Request.ListIdUserTypeQuery) async throws(Weaviate.Failure) -> [Weaviate.Role]
        }
    }
}

extension WeaviateContracts.API.Authz.Users.Roles: HTTP.Interface {}

extension WeaviateContracts.API.Authz.Users.Roles.ListId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/authz/users"
        \.id
        "roles"
    }
}

extension WeaviateContracts.API.Authz.Users.Roles.ListIdUserType: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/authz/users"
        \.id
        "roles"
        \.userType
        HTTP.Query.form(WeaviateContracts.API.Authz.Users.Roles.Request.ListIdUserTypeQuery.self)
    }
}

extension WeaviateContracts.API.Authz.Users.Roles {
    public enum Request {}
}

extension WeaviateContracts.API.Authz.Users.Roles.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListIdUserTypeQuery: Hashable, Sendable, Form.Coded {
        @Named("includeFullRoles")
        public var includeFullRoles: Bool?

        public init(includeFullRoles: Bool? = nil) {
            self.includeFullRoles = includeFullRoles
        }
    }
}
