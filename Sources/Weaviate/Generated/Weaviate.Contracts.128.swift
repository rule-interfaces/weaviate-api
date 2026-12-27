public import Weaviate_Types

extension Weaviate.Path.Schema.Item {
    public struct Tenant: Sendable {
        package let contract: WeaviateContracts.API
        package let className: String
        package let tenantName: String
    }
}

extension Weaviate.Path.Schema.Item {
    public func tenant(_ tenantName: String) -> Weaviate.Path.Schema.Item.Tenant { .init(contract: contract, className: className, tenantName: tenantName) }
}

extension Weaviate.Path.Schema.Item.Tenant {
    public func get(consistency: Bool? = nil) async throws(Weaviate.Failure) -> Weaviate.Tenant {
        try await self.contract.schema.tenants.get(className: self.className, tenantName: self.tenantName, WeaviateContracts.API.Schema.Tenants.Request.GetHeaders(consistency: consistency))
    }

    public func head(consistency: Bool? = nil) async throws(Weaviate.Failure) {
        try await self.contract.schema.tenants.head(className: self.className, tenantName: self.tenantName, WeaviateContracts.API.Schema.Tenants.Request.HeadHeaders(consistency: consistency))
    }
}
