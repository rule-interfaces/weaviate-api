import Coder_Macros
public import JSON
public import JSON_Macros

extension Weaviate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplicationConfig: Hashable, Sendable, JSON.Coded {
        public var factor: Int64?
        @Named("asyncConfig")
        public var asyncConfig: Weaviate.ReplicationAsyncConfig?
        @Named("deletionStrategy")
        public var deletionStrategy: Weaviate.ReplicationConfig.DeletionStrategy?

        public init(factor: Int64? = nil, asyncConfig: Weaviate.ReplicationAsyncConfig? = nil, deletionStrategy: Weaviate.ReplicationConfig.DeletionStrategy? = nil) {
            self.factor = factor
            self.asyncConfig = asyncConfig
            self.deletionStrategy = deletionStrategy
        }
    }
}

extension Weaviate.ReplicationConfig.DeletionStrategy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NoAutomatedResolution": .noAutomatedResolution
            case "DeleteOnConflict": .deleteOnConflict
            case "TimeBasedResolution": .timeBasedResolution
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .noAutomatedResolution: "NoAutomatedResolution"
        case .deleteOnConflict: "DeleteOnConflict"
        case .timeBasedResolution: "TimeBasedResolution"
        case .other(let value): value
        }
    }
}

extension Weaviate.ReplicationConfig {
    public enum DeletionStrategy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case noAutomatedResolution
        case deleteOnConflict
        case timeBasedResolution
        case other(String)
    }
}
