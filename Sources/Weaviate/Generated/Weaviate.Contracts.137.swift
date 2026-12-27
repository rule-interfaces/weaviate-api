public import Weaviate_Types

extension Weaviate.Path.Export {
    public struct ItemStep: Sendable {
        package let contract: WeaviateContracts.API
        package let backend: String
        package let id: String
    }
}

extension Weaviate.Path.Export {
    public func callAsFunction(_ backend: String, _ id: String) -> Weaviate.Path.Export.ItemStep { .init(contract: contract, backend: backend, id: id) }
}

extension Weaviate.Path.Export.ItemStep {
    public func get() async throws(Weaviate.Failure) -> Weaviate.ExportStatusResponse { try await self.contract.export.get(backend: self.backend, id: self.id) }

    public func cancel() async throws(Weaviate.Failure) { try await self.contract.export.cancel(backend: self.backend, id: self.id) }
}
