public import Weaviate_Types

extension Weaviate.Path {
    public struct Alias: Sendable {
        package let contract: WeaviateContracts.API
        package let aliasName: String
    }
}

extension Weaviate.Path {
    public func alias(_ aliasName: String) -> Weaviate.Path.Alias { .init(contract: contract, aliasName: aliasName) }
}

extension Weaviate.Path.Alias {
    public func get() async throws(Weaviate.Failure) -> Weaviate.Alias { try await self.contract.aliases.get(aliasName: self.aliasName) }

    public func replace(class: String? = nil) async throws(Weaviate.Failure) -> Weaviate.Alias {
        try await self.contract.aliases.replace(aliasName: self.aliasName, WeaviateContracts.API.Aliases.Request.Replace(class: `class`))
    }

    public func delete() async throws(Weaviate.Failure) { try await self.contract.aliases.delete(aliasName: self.aliasName) }
}
