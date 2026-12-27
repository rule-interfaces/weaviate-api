public import JSON
public import Weaviate_Types

extension Weaviate.Path {
    public struct Graphql: Sendable {
        package let contract: WeaviateContracts.API
    }
}

extension Weaviate.Path {
    public var graphql: Weaviate.Path.Graphql { .init(contract: contract) }
}

extension Weaviate.Path.Graphql {
    public func create(operationName: String? = nil, query: String? = nil, variables: JSON? = nil) async throws(Weaviate.Failure) -> Weaviate.GraphQLResponse {
        try await self.contract.graphql.create(WeaviateContracts.API.Graphql.Request.Create(operationName: operationName, query: query, variables: variables))
    }
}
