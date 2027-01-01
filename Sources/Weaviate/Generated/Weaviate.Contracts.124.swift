public import Form
public import HTTP
public import HTTP_Router_Reply
public import Weaviate_Types

extension Weaviate.Path.Schema.Item.Property {
    public struct IndexStep: Sendable {
        package let contract: WeaviateContracts.API
        package let className: String
        package let propertyName: String
        package let indexName: String
    }
}

extension Weaviate.Path.Schema.Item.Property {
    public func index(_ indexName: String) -> Weaviate.Path.Schema.Item.Property.IndexStep { .init(contract: contract, className: className, propertyName: propertyName, indexName: indexName) }
}

extension Weaviate.Path.Schema.Item.Property.IndexStep {
    public func upsert(tenants: Weaviate.Joined<String>? = nil, tokenization: String? = nil, algorithm: String? = nil) async throws(Weaviate.Failure) -> Weaviate.IndexUpdateResponse {
        try await self.contract.schema.properties.index.upsert(
            className: self.className,
            propertyName: self.propertyName,
            indexName: self.indexName,
            WeaviateContracts.API.Schema.Properties.Index.Request.UpsertQuery(tenants: tenants),
            WeaviateContracts.API.Schema.Properties.Index.Request.Upsert(tokenization: tokenization, algorithm: algorithm)
        ).body
    }

    public func delete() async throws(Weaviate.Failure) {
        try await self.contract.schema.properties.index.delete(className: self.className, propertyName: self.propertyName, indexName: self.indexName)
    }

    public func rebuild(tenants: Weaviate.Joined<String>? = nil) async throws(Weaviate.Failure) -> Weaviate.IndexUpdateResponse {
        try await self.contract.schema.properties.index.rebuild(
            className: self.className,
            propertyName: self.propertyName,
            indexName: self.indexName,
            WeaviateContracts.API.Schema.Properties.Index.Request.RebuildQuery(tenants: tenants)
        )
    }

    public func cancel() async throws(Weaviate.Failure) -> Weaviate.IndexUpdateResponse {
        try await self.contract.schema.properties.index.cancel(className: self.className, propertyName: self.propertyName, indexName: self.indexName)
    }

    public func upsertReply(
        tenants: Weaviate.Joined<String>? = nil,
        tokenization: String? = nil,
        algorithm: String? = nil
    ) async throws(Weaviate.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Weaviate.IndexUpdateResponse> {
        try await self.contract.schema.properties.index.upsert(
            className: self.className,
            propertyName: self.propertyName,
            indexName: self.indexName,
            WeaviateContracts.API.Schema.Properties.Index.Request.UpsertQuery(tenants: tenants),
            WeaviateContracts.API.Schema.Properties.Index.Request.Upsert(tokenization: tokenization, algorithm: algorithm)
        )
    }
}
