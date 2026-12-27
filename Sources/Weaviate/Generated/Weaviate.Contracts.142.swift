public import Weaviate_Types

extension Weaviate.Path {
    public struct Tasks: Sendable {
        package let contract: WeaviateContracts.API
    }
}

extension Weaviate.Path {
    public var tasks: Weaviate.Path.Tasks { .init(contract: contract) }
}

extension Weaviate.Path.Tasks {
    public func get() async throws(Weaviate.Failure) -> [String: [Weaviate.DistributedTask]] { try await self.contract.tasks.get() }
}
