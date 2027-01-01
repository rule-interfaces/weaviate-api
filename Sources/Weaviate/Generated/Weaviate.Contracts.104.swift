public import Coder
public import IETF_RFC_3986
public import IETF_RFC_9562
public import JSON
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
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func add(
        tenant: String? = nil,
        class: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        schema: JSON? = nil,
        beacon: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        href: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        classification: Weaviate.ReferenceMetaClassification? = nil
    ) async throws(Weaviate.Failure) {
        try await self.contract.objects.references.add(
            id: self.id,
            propertyName: self.propertyName,
            WeaviateContracts.API.Objects.References.Request.AddIdQuery(tenant: tenant),
            WeaviateContracts.API.Objects.References.Request.AddId(class: `class`, schema: schema, beacon: beacon, href: href, classification: classification)
        )
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func replace(_ query: WeaviateContracts.API.Objects.References.Request.ReplaceIdQuery, _ request: [Weaviate.SingleRef]) async throws(Weaviate.Failure) {
        try await self.contract.objects.references.replace(id: self.id, propertyName: self.propertyName, query, request)
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func delete(
        tenant: String? = nil,
        class: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        schema: JSON? = nil,
        beacon: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        href: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        classification: Weaviate.ReferenceMetaClassification? = nil
    ) async throws(Weaviate.Failure) {
        try await self.contract.objects.references.delete(
            id: self.id,
            propertyName: self.propertyName,
            WeaviateContracts.API.Objects.References.Request.DeleteIdQuery(tenant: tenant),
            WeaviateContracts.API.Objects.References.Request.DeleteId(class: `class`, schema: schema, beacon: beacon, href: href, classification: classification)
        )
    }
}
