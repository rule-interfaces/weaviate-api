public import Weaviate_Types

extension Weaviate.Path {
    public struct WellKnown: Sendable {
        package let contract: WeaviateContracts.API
    }
}

extension Weaviate.Path {
    public var wellKnown: Weaviate.Path.WellKnown { .init(contract: contract) }
}
