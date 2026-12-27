public import Weaviate_Types

extension Weaviate.Path.Export {
    public struct Item: Sendable {
        package let contract: WeaviateContracts.API
        package let backend: String
    }
}

extension Weaviate.Path.Export {
    public func callAsFunction(_ backend: String) -> Weaviate.Path.Export.Item { .init(contract: contract, backend: backend) }
}

extension Weaviate.Path.Export.Item {
    public func create(id: String, include: [String]? = nil, exclude: [String]? = nil) async throws(Weaviate.Failure) -> Weaviate.ExportCreateResponse {
        try await self.contract.export.create(backend: self.backend, WeaviateContracts.API.Export.Request.Create(id: id, include: include, exclude: exclude))
    }
}
