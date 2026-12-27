public import Weaviate_Types

extension Weaviate.Path {
    public struct Nodes: Sendable {
        package let contract: WeaviateContracts.API
    }
}

extension Weaviate.Path {
    public var nodes: Weaviate.Path.Nodes { .init(contract: contract) }
}

extension Weaviate.Path.Nodes {
    public func get(output: String? = nil) async throws(Weaviate.Failure) -> Weaviate.NodesStatusResponse {
        try await self.contract.nodes.get(WeaviateContracts.API.Nodes.Request.GetQuery(output: output))
    }
}
