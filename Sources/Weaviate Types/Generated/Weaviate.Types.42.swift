import Coder_Macros
public import JSON
public import JSON_Macros

extension Weaviate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvertedIndexConfig: Hashable, Sendable, JSON.Coded {
        @Named("cleanupIntervalSeconds")
        public var cleanupIntervalSeconds: Double?
        public var bm25: Weaviate.BM25Config?
        public var stopwords: Weaviate.StopwordConfig?
        @Named("indexTimestamps")
        public var indexTimestamps: Bool?
        @Named("indexNullState")
        public var indexNullState: Bool?
        @Named("indexPropertyLength")
        public var indexPropertyLength: Bool?
        @Named("usingBlockMaxWAND")
        public var usingBlockMaxWand: Bool?
        @Named("tokenizerUserDict")
        public var tokenizerUserDict: [Weaviate.TokenizerUserDictConfig]?
        @Named("stopwordPresets")
        public var stopwordPresets: [String: [String]]?

        public init(
            cleanupIntervalSeconds: Double? = nil,
            bm25: Weaviate.BM25Config? = nil,
            stopwords: Weaviate.StopwordConfig? = nil,
            indexTimestamps: Bool? = nil,
            indexNullState: Bool? = nil,
            indexPropertyLength: Bool? = nil,
            usingBlockMaxWand: Bool? = nil,
            tokenizerUserDict: [Weaviate.TokenizerUserDictConfig]? = nil,
            stopwordPresets: [String: [String]]? = nil
        ) {
            self.cleanupIntervalSeconds = cleanupIntervalSeconds
            self.bm25 = bm25
            self.stopwords = stopwords
            self.indexTimestamps = indexTimestamps
            self.indexNullState = indexNullState
            self.indexPropertyLength = indexPropertyLength
            self.usingBlockMaxWand = usingBlockMaxWand
            self.tokenizerUserDict = tokenizerUserDict
            self.stopwordPresets = stopwordPresets
        }
    }
}
