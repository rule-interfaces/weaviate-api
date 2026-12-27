import Coder_Macros
public import JSON
public import JSON_Macros

extension Weaviate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchResultMetadata: Hashable, Sendable, JSON.Coded {
        public var distance: Double?
        public var certainty: Double?
        public var score: Double?
        @Named("explainScore")
        public var explainScore: String?
        @Named("creationTime")
        public var creationTime: Int64?
        @Named("lastUpdateTime")
        public var lastUpdateTime: Int64?

        public init(distance: Double? = nil, certainty: Double? = nil, score: Double? = nil, explainScore: String? = nil, creationTime: Int64? = nil, lastUpdateTime: Int64? = nil) {
            self.distance = distance
            self.certainty = certainty
            self.score = score
            self.explainScore = explainScore
            self.creationTime = creationTime
            self.lastUpdateTime = lastUpdateTime
        }
    }
}
