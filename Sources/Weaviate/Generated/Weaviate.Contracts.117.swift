public import JSON
public import Weaviate_Types

extension Weaviate.Path.Schema.Item {
    public struct Properties: Sendable {
        package let contract: WeaviateContracts.API
        package let className: String
    }
}

extension Weaviate.Path.Schema.Item {
    public var properties: Weaviate.Path.Schema.Item.Properties { .init(contract: contract, className: className) }
}

extension Weaviate.Path.Schema.Item.Properties {
    public func create(
        dataType: [String]? = nil,
        description: String? = nil,
        moduleConfig: JSON? = nil,
        name: String? = nil,
        indexInverted: Bool? = nil,
        bucketGeneration: Int64? = nil,
        searchableBlockmax: Bool? = nil,
        indexFilterable: Bool? = nil,
        indexSearchable: Bool? = nil,
        indexRangeFilters: Bool? = nil,
        tokenization: WeaviateContracts.API.Schema.Properties.Request.Create.Tokenization? = nil,
        nestedProperties: [Weaviate.NestedProperty]? = nil,
        disableDuplicatedReferences: Bool? = nil,
        textAnalyzer: Weaviate.TextAnalyzerConfig? = nil
    ) async throws(Weaviate.Failure) -> Weaviate.Property {
        try await self.contract.schema.properties.create(
            className: self.className,
            WeaviateContracts.API.Schema.Properties.Request.Create(
                dataType: dataType,
                description: description,
                moduleConfig: moduleConfig,
                name: name,
                indexInverted: indexInverted,
                bucketGeneration: bucketGeneration,
                searchableBlockmax: searchableBlockmax,
                indexFilterable: indexFilterable,
                indexSearchable: indexSearchable,
                indexRangeFilters: indexRangeFilters,
                tokenization: tokenization,
                nestedProperties: nestedProperties,
                disableDuplicatedReferences: disableDuplicatedReferences,
                textAnalyzer: textAnalyzer
            )
        )
    }
}
