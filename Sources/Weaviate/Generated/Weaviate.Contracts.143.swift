public import Coder
public import IETF_RFC_9562
public import JSON
public import Weaviate_Types

extension Weaviate.Path {
    public struct Classifications: Sendable {
        package let contract: WeaviateContracts.API
    }
}

extension Weaviate.Path {
    public var classifications: Weaviate.Path.Classifications { .init(contract: contract) }
}

extension Weaviate.Path.Classifications {
    public func create(
        id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        class: String? = nil,
        classifyProperties: [String]? = nil,
        basedOnProperties: [String]? = nil,
        status: WeaviateContracts.API.Classifications.Request.Create.Status? = nil,
        meta: Weaviate.ClassificationMeta? = nil,
        type: String? = nil,
        settings: JSON? = nil,
        error: String? = nil,
        filters: WeaviateContracts.API.Classifications.Request.Create.Filters? = nil
    ) async throws(Weaviate.Failure) -> Weaviate.Classification {
        try await self.contract.classifications.create(
            WeaviateContracts.API.Classifications.Request.Create(
                id: id,
                class: `class`,
                classifyProperties: classifyProperties,
                basedOnProperties: basedOnProperties,
                status: status,
                meta: meta,
                type: type,
                settings: settings,
                error: error,
                filters: filters
            )
        )
    }
}
