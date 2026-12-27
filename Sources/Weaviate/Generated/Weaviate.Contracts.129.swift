public import Weaviate_Types

extension Weaviate.Path {
    public struct Aliases: Sendable {
        package let contract: WeaviateContracts.API
    }
}

extension Weaviate.Path {
    public var aliases: Weaviate.Path.Aliases { .init(contract: contract) }
}

extension Weaviate.Path.Aliases {
    public func list(class: String? = nil) async throws(Weaviate.Failure) -> Weaviate.AliasResponse {
        try await self.contract.aliases.list(WeaviateContracts.API.Aliases.Request.ListQuery(class: `class`))
    }

    public func create(alias: String? = nil, class: String? = nil) async throws(Weaviate.Failure) -> Weaviate.Alias {
        try await self.contract.aliases.create(WeaviateContracts.API.Aliases.Request.Create(alias: alias, class: `class`))
    }
}
