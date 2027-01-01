import Coder_Macros
public import JSON
public import JSON_Macros

extension Weaviate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShardProgress: Hashable, Sendable, JSON.Coded {
        public var status: Weaviate.ShardProgress.Status?
        @Named("objectsExported")
        public var objectsExported: Int64?
        public var error: String?
        @Named("skipReason")
        public var skipReason: String?

        public init(status: Weaviate.ShardProgress.Status? = nil, objectsExported: Int64? = nil, error: String? = nil, skipReason: String? = nil) {
            self.status = status
            self.objectsExported = objectsExported
            self.error = error
            self.skipReason = skipReason
        }
    }
}

extension Weaviate.ShardProgress.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TRANSFERRING": .transferring
            case "SUCCESS": .success
            case "FAILED": .failed
            case "SKIPPED": .skipped
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .transferring: "TRANSFERRING"
        case .success: "SUCCESS"
        case .failed: "FAILED"
        case .skipped: "SKIPPED"
        case .other(let value): value
        }
    }
}

extension Weaviate.ShardProgress {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case transferring
        case success
        case failed
        case skipped
        case other(String)
    }
}
