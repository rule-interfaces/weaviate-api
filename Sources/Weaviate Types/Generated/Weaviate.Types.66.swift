import Coder_Macros
public import JSON
public import JSON_Macros

extension Weaviate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchResponse: Hashable, Sendable, JSON.Coded {
        public var results: [Weaviate.SearchResultObject]
        @Named("tookMs")
        public var tookMs: Int64

        public init(results: [Weaviate.SearchResultObject], tookMs: Int64) {
            self.results = results
            self.tookMs = tookMs
        }
    }
}
