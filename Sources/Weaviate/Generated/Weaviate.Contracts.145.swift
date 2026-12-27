public import JSON
public import Weaviate_Types

extension Weaviate.Path {
    public struct Mcp: Sendable {
        package let contract: WeaviateContracts.API
    }
}

extension Weaviate.Path {
    public var mcp: Weaviate.Path.Mcp { .init(contract: contract) }
}

extension Weaviate.Path.Mcp {
    public func create(_ request: JSON) async throws(Weaviate.Failure) -> JSON { try await self.contract.mcp.create(request) }

    public func delete() async throws(Weaviate.Failure) { try await self.contract.mcp.delete() }
}
