public import Coder
public import IETF_RFC_9562
public import Weaviate_Types

extension Weaviate.Path.Objects.Item {
    public struct Reference: Sendable {
        package let contract: WeaviateContracts.API
        package let id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let propertyName: String
    }
}

extension Weaviate.Path.Objects.Item {
    public func reference(_ propertyName: String) -> Weaviate.Path.Objects.Item.Reference { .init(contract: contract, id: id, propertyName: propertyName) }
}

extension Weaviate.Path.Objects.Item.Reference {
    public func add(_ query: WeaviateContracts.API.Objects.References.Request.AddIdQuery, _ request: WeaviateContracts.API.Objects.References.Request.AddId) async throws(Weaviate.Failure) {
        try await self.contract.objects.references.add(id: self.id, propertyName: self.propertyName, query, request)
    }

    public func replace(_ query: WeaviateContracts.API.Objects.References.Request.ReplaceIdQuery, _ request: [Weaviate.SingleRef]) async throws(Weaviate.Failure) {
        try await self.contract.objects.references.replace(id: self.id, propertyName: self.propertyName, query, request)
    }

    public func delete(_ query: WeaviateContracts.API.Objects.References.Request.DeleteIdQuery, _ request: WeaviateContracts.API.Objects.References.Request.DeleteId) async throws(Weaviate.Failure) {
        try await self.contract.objects.references.delete(id: self.id, propertyName: self.propertyName, query, request)
    }
}
