public import Weaviate_Types

extension Weaviate.Path.Schema.Item.Property {
    public struct Index: Sendable {
        package let contract: WeaviateContracts.API
        package let className: String
        package let propertyName: String
    }
}

extension Weaviate.Path.Schema.Item.Property {
    public var index: Weaviate.Path.Schema.Item.Property.Index { .init(contract: contract, className: className, propertyName: propertyName) }
}
