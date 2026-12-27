public import Weaviate_Types

extension Weaviate.Path {
    public struct Tokenize: Sendable {
        package let contract: WeaviateContracts.API
    }
}

extension Weaviate.Path {
    public var tokenize: Weaviate.Path.Tokenize { .init(contract: contract) }
}

extension Weaviate.Path.Tokenize {
    public func create(
        text: String,
        tokenization: WeaviateContracts.API.Tokenize.Request.Create.Tokenization,
        analyzerConfig: Weaviate.TextAnalyzerConfig? = nil,
        stopwords: Weaviate.StopwordConfig? = nil,
        stopwordPresets: [String: [String]]? = nil
    ) async throws(Weaviate.Failure) -> Weaviate.TokenizeResponse {
        try await self.contract.tokenize.create(
            WeaviateContracts.API.Tokenize.Request.Create(text: text, tokenization: tokenization, analyzerConfig: analyzerConfig, stopwords: stopwords, stopwordPresets: stopwordPresets)
        )
    }
}
