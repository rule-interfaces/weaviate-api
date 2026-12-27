public import Weaviate_Types

extension Weaviate.Path.Schema.Item {
    public struct VectorIndex: Sendable {
        package let contract: WeaviateContracts.API
        package let className: String
        package let vectorIndexName: String
    }
}

extension Weaviate.Path.Schema.Item {
    public func vectorIndex(_ vectorIndexName: String) -> Weaviate.Path.Schema.Item.VectorIndex { .init(contract: contract, className: className, vectorIndexName: vectorIndexName) }
}
