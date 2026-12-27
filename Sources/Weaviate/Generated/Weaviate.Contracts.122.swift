public import Weaviate_Types

extension Weaviate.Path.Schema.Item {
    public struct Property: Sendable {
        package let contract: WeaviateContracts.API
        package let className: String
        package let propertyName: String
    }
}

extension Weaviate.Path.Schema.Item {
    public func property(_ propertyName: String) -> Weaviate.Path.Schema.Item.Property { .init(contract: contract, className: className, propertyName: propertyName) }
}

extension Weaviate.Path.Schema.Item.Property {
    public func tokenize(text: String) async throws(Weaviate.Failure) -> Weaviate.TokenizeResponse {
        try await self.contract.schema.properties.tokenize(className: self.className, propertyName: self.propertyName, WeaviateContracts.API.Schema.Properties.Request.Tokenize(text: text))
    }
}
