public import Weaviate_Types

extension Weaviate.Path.Graphql {
    public struct Batch: Sendable {
        package let contract: WeaviateContracts.API
    }
}

extension Weaviate.Path.Graphql {
    public var batch: Weaviate.Path.Graphql.Batch { .init(contract: contract) }
}

extension Weaviate.Path.Graphql.Batch {
    public func create(_ request: [Weaviate.GraphQLQuery]) async throws(Weaviate.Failure) -> [Weaviate.GraphQLResponse] { try await self.contract.graphql.batch.create(request) }
}
