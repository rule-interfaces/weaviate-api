public import Weaviate_Types

extension Weaviate.Path.Nodes {
    public struct Item: Sendable {
        package let contract: WeaviateContracts.API
        package let className: String
    }
}

extension Weaviate.Path.Nodes {
    public func callAsFunction(_ className: String) -> Weaviate.Path.Nodes.Item { .init(contract: contract, className: className) }
}

extension Weaviate.Path.Nodes.Item {
    public func get(shardName: String? = nil, output: String? = nil) async throws(Weaviate.Failure) -> Weaviate.NodesStatusResponse {
        try await self.contract.nodes.get(className: self.className, WeaviateContracts.API.Nodes.Request.GetClassNameQuery(shardName: shardName, output: output))
    }
}
