public import Weaviate_Types

extension Weaviate.Path.WellKnown {
    public struct OpenidConfiguration: Sendable {
        package let contract: WeaviateContracts.API
    }
}

extension Weaviate.Path.WellKnown {
    public var openidConfiguration: Weaviate.Path.WellKnown.OpenidConfiguration { .init(contract: contract) }
}

extension Weaviate.Path.WellKnown.OpenidConfiguration {
    public func get() async throws(Weaviate.Failure) -> WeaviateContracts.API.WellKnown.OpenidConfiguration.Reply.Get { try await self.contract.wellKnown.openidConfiguration.get() }
}
