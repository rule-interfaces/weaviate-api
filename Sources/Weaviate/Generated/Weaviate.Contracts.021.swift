public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Weaviate_Types

extension WeaviateContracts.API.Authz.Roles {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Users: Users.Interface, Sendable {
        public protocol Interface {
            func list(id: String) async throws(Weaviate.Failure) -> [String]
        }
    }
}

extension WeaviateContracts.API.Authz.Roles.Users: HTTP.Interface {}

extension WeaviateContracts.API.Authz.Roles.Users.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/authz/roles"
        \.id
        "users"
    }
}
