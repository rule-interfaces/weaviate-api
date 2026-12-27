public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Weaviate_Types

extension WeaviateContracts.API.Graphql {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Batch: Batch.Interface, Sendable {
        public protocol Interface {
            func create(_ request: [Weaviate.GraphQLQuery]) async throws(Weaviate.Failure) -> [Weaviate.GraphQLResponse]
        }
    }
}

extension WeaviateContracts.API.Graphql.Batch: HTTP.Interface {}

extension WeaviateContracts.API.Graphql.Batch.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/graphql/batch"
        HTTP.Body.json([Weaviate.GraphQLQuery].self)
    }
}
