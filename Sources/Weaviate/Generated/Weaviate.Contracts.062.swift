public import Weaviate_Types

extension Weaviate {
    public struct Path: Sendable {
        package let contract: WeaviateContracts.API

        public init(_ api: WeaviateContracts.API) { contract = api }
    }
}

extension Weaviate.Path {
    public func get() async throws(Weaviate.Failure) -> WeaviateContracts.API.Reply.Get { try await self.contract.get() }
}
