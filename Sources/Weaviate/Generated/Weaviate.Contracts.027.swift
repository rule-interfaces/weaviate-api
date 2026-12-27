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

extension WeaviateContracts.API.Authz.Groups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Roles: Roles.Interface, Sendable {
        public protocol Interface {
            func list(id: String, groupType: String, _ query: WeaviateContracts.API.Authz.Groups.Roles.Request.ListQuery) async throws(Weaviate.Failure) -> [Weaviate.Role]
        }
    }
}

extension WeaviateContracts.API.Authz.Groups.Roles: HTTP.Interface {}

extension WeaviateContracts.API.Authz.Groups.Roles.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/authz/groups"
        \.id
        "roles"
        \.groupType
        HTTP.Query.form(WeaviateContracts.API.Authz.Groups.Roles.Request.ListQuery.self)
    }
}

extension WeaviateContracts.API.Authz.Groups.Roles {
    public enum Request {}
}

extension WeaviateContracts.API.Authz.Groups.Roles.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("includeFullRoles")
        public var includeFullRoles: Bool?

        public init(includeFullRoles: Bool? = nil) {
            self.includeFullRoles = includeFullRoles
        }
    }
}
