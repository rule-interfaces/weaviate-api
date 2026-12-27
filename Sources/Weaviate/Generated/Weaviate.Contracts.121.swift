public import Weaviate_Types

extension Weaviate.Path.Schema.Item {
    public struct Tenants: Sendable {
        package let contract: WeaviateContracts.API
        package let className: String
    }
}

extension Weaviate.Path.Schema.Item {
    public var tenants: Weaviate.Path.Schema.Item.Tenants { .init(contract: contract, className: className) }
}

extension Weaviate.Path.Schema.Item.Tenants {
    public func list(consistency: Bool? = nil) async throws(Weaviate.Failure) -> [Weaviate.Tenant] {
        try await self.contract.schema.tenants.list(className: self.className, WeaviateContracts.API.Schema.Tenants.Request.ListHeaders(consistency: consistency))
    }

    public func create(_ request: [Weaviate.Tenant]) async throws(Weaviate.Failure) -> [Weaviate.Tenant] { try await self.contract.schema.tenants.create(className: self.className, request) }

    public func update(_ request: [Weaviate.Tenant]) async throws(Weaviate.Failure) -> [Weaviate.Tenant] { try await self.contract.schema.tenants.update(className: self.className, request) }

    public func delete(_ request: [String]) async throws(Weaviate.Failure) { try await self.contract.schema.tenants.delete(className: self.className, request) }
}
