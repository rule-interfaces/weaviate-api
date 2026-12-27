import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Weaviate_Types

extension WeaviateContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Graphql: Graphql.Interface, Sendable {
        public protocol Interface {
            var batch: WeaviateContracts.API.Graphql.Batch { get }
            func create(_ request: WeaviateContracts.API.Graphql.Request.Create) async throws(Weaviate.Failure) -> Weaviate.GraphQLResponse
        }
    }
}

extension WeaviateContracts.API.Graphql: HTTP.Interface {}

extension WeaviateContracts.API.Graphql.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/graphql"
        HTTP.Body.json(WeaviateContracts.API.Graphql.Request.Create.self)
    }
}

extension WeaviateContracts.API.Graphql {
    public enum Request {}
}

extension WeaviateContracts.API.Graphql.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("operationName")
        public var operationName: String?
        public var query: String?
        public var variables: JSON?

        public init(operationName: String? = nil, query: String? = nil, variables: JSON? = nil) {
            self.operationName = operationName
            self.query = query
            self.variables = variables
        }
    }
}
