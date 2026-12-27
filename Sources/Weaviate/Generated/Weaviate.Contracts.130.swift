public import Weaviate_Types

extension Weaviate.Path {
    public struct Namespaces: Sendable {
        package let contract: WeaviateContracts.API
    }
}

extension Weaviate.Path {
    public var namespaces: Weaviate.Path.Namespaces { .init(contract: contract) }
}

extension Weaviate.Path.Namespaces {
    public func list() async throws(Weaviate.Failure) -> [Weaviate.Namespace] { try await self.contract.namespaces.list() }
}
