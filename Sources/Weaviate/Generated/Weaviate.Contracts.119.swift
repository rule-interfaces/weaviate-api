public import Weaviate_Types

extension Weaviate.Path.Schema.Item {
    public struct Vectors: Sendable {
        package let contract: WeaviateContracts.API
        package let className: String
    }
}

extension Weaviate.Path.Schema.Item {
    public var vectors: Weaviate.Path.Schema.Item.Vectors { .init(contract: contract, className: className) }
}
