public import Weaviate_Types

extension Weaviate.Path {
    public struct Namespace: Sendable {
        package let contract: WeaviateContracts.API
        package let namespaceId: String
    }
}

extension Weaviate.Path {
    public func namespace(_ namespaceId: String) -> Weaviate.Path.Namespace { .init(contract: contract, namespaceId: namespaceId) }
}

extension Weaviate.Path.Namespace {
    public func get() async throws(Weaviate.Failure) -> Weaviate.Namespace { try await self.contract.namespaces.get(namespaceId: self.namespaceId) }

    public func create(homeNodes: [String]? = nil, homeNode: String? = nil) async throws(Weaviate.Failure) -> Weaviate.Namespace {
        try await self.contract.namespaces.create(namespaceId: self.namespaceId, WeaviateContracts.API.Namespaces.Request.Create(homeNodes: homeNodes, homeNode: homeNode))
    }

    public func update(homeNodes: [String]? = nil, homeNode: String? = nil) async throws(Weaviate.Failure) -> Weaviate.Namespace {
        try await self.contract.namespaces.update(namespaceId: self.namespaceId, WeaviateContracts.API.Namespaces.Request.Update(homeNodes: homeNodes, homeNode: homeNode))
    }

    public func delete() async throws(Weaviate.Failure) { try await self.contract.namespaces.delete(namespaceId: self.namespaceId) }

    public func suspend() async throws(Weaviate.Failure) { try await self.contract.namespaces.suspend(namespaceId: self.namespaceId) }

    public func resume() async throws(Weaviate.Failure) { try await self.contract.namespaces.resume(namespaceId: self.namespaceId) }
}
