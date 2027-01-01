public import Coder
public import IETF_RFC_3986
public import IETF_RFC_9562
public import JSON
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
        consistencyLevel: String? = nil,
        tenant: String? = nil,
        class: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        schema: JSON? = nil,
        beacon: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        href: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        classification: Weaviate.ReferenceMetaClassification? = nil
    ) async throws(Weaviate.Failure) {
        try await self.contract.objects.references.add(
            className: self.className,
            id: self.id,
            propertyName: self.propertyName,
            WeaviateContracts.API.Objects.References.Request.AddClassNameQuery(consistencyLevel: consistencyLevel, tenant: tenant),
            WeaviateContracts.API.Objects.References.Request.AddClassName(class: `class`, schema: schema, beacon: beacon, href: href, classification: classification)
        )
    }

    public func replace(_ query: WeaviateContracts.API.Objects.References.Request.ReplaceClassNameQuery, _ request: [Weaviate.SingleRef]) async throws(Weaviate.Failure) {
        try await self.contract.objects.references.replace(className: self.className, id: self.id, propertyName: self.propertyName, query, request)
    }

    public func delete(
        consistencyLevel: String? = nil,
        tenant: String? = nil,
        class: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        schema: JSON? = nil,
        beacon: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        href: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        classification: Weaviate.ReferenceMetaClassification? = nil
    ) async throws(Weaviate.Failure) {
        try await self.contract.objects.references.delete(
            className: self.className,
            id: self.id,
            propertyName: self.propertyName,
            WeaviateContracts.API.Objects.References.Request.DeleteClassNameQuery(consistencyLevel: consistencyLevel, tenant: tenant),
            WeaviateContracts.API.Objects.References.Request.DeleteClassName(class: `class`, schema: schema, beacon: beacon, href: href, classification: classification)
        )
    }
}
