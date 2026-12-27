public import Weaviate_Types

extension Weaviate.Path.Authz {
    public struct Roles: Sendable {
        package let contract: WeaviateContracts.API
    }
}

extension Weaviate.Path.Authz {
    public var roles: Weaviate.Path.Authz.Roles { .init(contract: contract) }
}

extension Weaviate.Path.Authz.Roles {
    public func list() async throws(Weaviate.Failure) -> [Weaviate.Role] { try await self.contract.authz.roles.list() }

    public func create(name: String, permissions: [Weaviate.Permission]) async throws(Weaviate.Failure) {
        try await self.contract.authz.roles.create(WeaviateContracts.API.Authz.Roles.Request.Create(name: name, permissions: permissions))
    }
}
