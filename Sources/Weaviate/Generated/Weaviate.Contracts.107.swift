public import Coder
public import IETF_RFC_9562
public import Weaviate_Types

extension Weaviate.Path.Objects.ItemStep {
    public struct Reference: Sendable {
        package let contract: WeaviateContracts.API
        package let className: String
        package let id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let propertyName: String
    }
}

extension Weaviate.Path.Objects.ItemStep {
    public func reference(_ propertyName: String) -> Weaviate.Path.Objects.ItemStep.Reference { .init(contract: contract, className: className, id: id, propertyName: propertyName) }
}

extension Weaviate.Path.Objects.ItemStep.Reference {
    public func add(
        _ query: WeaviateContracts.API.Objects.References.Request.AddClassNameQuery,
        _ request: WeaviateContracts.API.Objects.References.Request.AddClassName
    ) async throws(Weaviate.Failure) {
        try await self.contract.objects.references.add(className: self.className, id: self.id, propertyName: self.propertyName, query, request)
    }

    public func replace(_ query: WeaviateContracts.API.Objects.References.Request.ReplaceClassNameQuery, _ request: [Weaviate.SingleRef]) async throws(Weaviate.Failure) {
        try await self.contract.objects.references.replace(className: self.className, id: self.id, propertyName: self.propertyName, query, request)
    }

    public func delete(
        _ query: WeaviateContracts.API.Objects.References.Request.DeleteClassNameQuery,
        _ request: WeaviateContracts.API.Objects.References.Request.DeleteClassName
    ) async throws(Weaviate.Failure) {
        try await self.contract.objects.references.delete(className: self.className, id: self.id, propertyName: self.propertyName, query, request)
    }
}
