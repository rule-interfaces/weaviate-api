import Coder_Macros
public import JSON
public import JSON_Macros

extension Weaviate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplicationAsyncConfig: Hashable, Sendable, JSON.Coded {
        @Named("hashtreeHeight")
        public var hashtreeHeight: Int64?
        public var frequency: Int64?
        @Named("frequencyWhilePropagating")
        public var frequencyWhilePropagating: Int64?
        @Named("loggingFrequency")
        public var loggingFrequency: Int64?
        @Named("diffBatchSize")
        public var diffBatchSize: Int64?
        @Named("diffPerNodeTimeout")
        public var diffPerNodeTimeout: Int64?
        @Named("prePropagationTimeout")
        public var prePropagationTimeout: Int64?
        @Named("propagationTimeout")
        public var propagationTimeout: Int64?
        @Named("propagationLimit")
        public var propagationLimit: Int64?
        @Named("propagationDelay")
        public var propagationDelay: Int64?
        @Named("propagationConcurrency")
        public var propagationConcurrency: Int64?
        @Named("propagationBatchSize")
        public var propagationBatchSize: Int64?

        public init(
            hashtreeHeight: Int64? = nil,
            frequency: Int64? = nil,
            frequencyWhilePropagating: Int64? = nil,
            loggingFrequency: Int64? = nil,
            diffBatchSize: Int64? = nil,
            diffPerNodeTimeout: Int64? = nil,
            prePropagationTimeout: Int64? = nil,
            propagationTimeout: Int64? = nil,
            propagationLimit: Int64? = nil,
            propagationDelay: Int64? = nil,
            propagationConcurrency: Int64? = nil,
            propagationBatchSize: Int64? = nil
        ) {
            self.hashtreeHeight = hashtreeHeight
            self.frequency = frequency
            self.frequencyWhilePropagating = frequencyWhilePropagating
            self.loggingFrequency = loggingFrequency
            self.diffBatchSize = diffBatchSize
            self.diffPerNodeTimeout = diffPerNodeTimeout
            self.prePropagationTimeout = prePropagationTimeout
            self.propagationTimeout = propagationTimeout
            self.propagationLimit = propagationLimit
            self.propagationDelay = propagationDelay
            self.propagationConcurrency = propagationConcurrency
            self.propagationBatchSize = propagationBatchSize
        }
    }
}
