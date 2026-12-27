public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Weaviate_Types

extension WeaviateContracts.API.Experimental {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ImportDbUsers: ImportDbUsers.Interface, Sendable {
        public protocol Interface {
            func create(_ request: WeaviateContracts.API.Experimental.ImportDbUsers.Request.Create) async throws(Weaviate.Failure) -> Weaviate.UserImportResponse
        }
    }
}

extension WeaviateContracts.API.Experimental.ImportDbUsers: HTTP.Interface {}

extension WeaviateContracts.API.Experimental.ImportDbUsers.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/experimental/import-db-users"
        HTTP.Body.json(WeaviateContracts.API.Experimental.ImportDbUsers.Request.Create.self)
    }
}

extension WeaviateContracts.API.Experimental.ImportDbUsers {
    public enum Request {}
}

extension WeaviateContracts.API.Experimental.ImportDbUsers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var users: [Weaviate.DBUserCredential]
        public var namespace: String?

        public init(users: [Weaviate.DBUserCredential], namespace: String? = nil) {
            self.users = users
            self.namespace = namespace
        }
    }
}
