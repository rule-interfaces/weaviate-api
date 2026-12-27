public import Weaviate_Types

extension Weaviate.Path.Authz.Roles {
    public struct Item: Sendable {
        package let contract: WeaviateContracts.API
        package let id: String
    }
}

extension Weaviate.Path.Authz.Roles {
    public func callAsFunction(_ id: String) -> Weaviate.Path.Authz.Roles.Item { .init(contract: contract, id: id) }
}

extension Weaviate.Path.Authz.Roles.Item {
    public func addPermissions(permissions: [Weaviate.Permission]) async throws(Weaviate.Failure) {
        try await self.contract.authz.roles.addPermissions(id: self.id, WeaviateContracts.API.Authz.Roles.Request.AddPermissions(permissions: permissions))
    }

    public func removePermissions(permissions: [Weaviate.Permission]) async throws(Weaviate.Failure) {
        try await self.contract.authz.roles.removePermissions(id: self.id, WeaviateContracts.API.Authz.Roles.Request.RemovePermissions(permissions: permissions))
    }

    public func get() async throws(Weaviate.Failure) -> Weaviate.Role { try await self.contract.authz.roles.get(id: self.id) }

    public func delete() async throws(Weaviate.Failure) { try await self.contract.authz.roles.delete(id: self.id) }

    public func hasPermission(
        action: WeaviateContracts.API.Authz.Roles.Request.HasPermission.Action,
        backups: WeaviateContracts.API.Authz.Roles.Request.HasPermission.Backups? = nil,
        data: WeaviateContracts.API.Authz.Roles.Request.HasPermission.Data? = nil,
        nodes: WeaviateContracts.API.Authz.Roles.Request.HasPermission.Nodes? = nil,
        users: WeaviateContracts.API.Authz.Roles.Request.HasPermission.Users? = nil,
        groups: WeaviateContracts.API.Authz.Roles.Request.HasPermission.Groups? = nil,
        tenants: WeaviateContracts.API.Authz.Roles.Request.HasPermission.Tenants? = nil,
        roles: WeaviateContracts.API.Authz.Roles.Request.HasPermission.Roles? = nil,
        collections: WeaviateContracts.API.Authz.Roles.Request.HasPermission.Collections? = nil,
        replicate: WeaviateContracts.API.Authz.Roles.Request.HasPermission.Replicate? = nil,
        aliases: WeaviateContracts.API.Authz.Roles.Request.HasPermission.Aliases? = nil,
        namespaces: WeaviateContracts.API.Authz.Roles.Request.HasPermission.Namespaces? = nil
    ) async throws(Weaviate.Failure) -> Bool {
        try await self.contract.authz.roles.hasPermission(
            id: self.id,
            WeaviateContracts.API.Authz.Roles.Request.HasPermission(
                action: action,
                backups: backups,
                data: data,
                nodes: nodes,
                users: users,
                groups: groups,
                tenants: tenants,
                roles: roles,
                collections: collections,
                replicate: replicate,
                aliases: aliases,
                namespaces: namespaces
            )
        )
    }
}
