import Coder_Macros
public import JSON
public import JSON_Macros

extension Weaviate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchStats: Hashable, Sendable, JSON.Coded {
        @Named("queueLength")
        public var queueLength: Double?
        @Named("ratePerSecond")
        public var ratePerSecond: Double?

        public init(queueLength: Double? = nil, ratePerSecond: Double? = nil) {
            self.queueLength = queueLength
            self.ratePerSecond = ratePerSecond
        }
    }
}
