import Coder_Macros
public import JSON
public import JSON_Macros

extension Weaviate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndexStatus: Hashable, Sendable, JSON.Coded {
        public var type: Weaviate.IndexStatus.TypeValue?
        public var status: Weaviate.IndexStatus.Status?
        public var progress: Double?
        @Named("migratedTenants")
        public var migratedTenants: Int64?
        @Named("totalTenants")
        public var totalTenants: Int64?
        @Named("taskId")
        public var taskId: String?
        public var tokenization: String?
        @Named("targetTokenization")
        public var targetTokenization: String?
        public var algorithm: Weaviate.IndexStatus.Algorithm?
        @Named("targetAlgorithm")
        public var targetAlgorithm: Weaviate.IndexStatus.TargetAlgorithm?

        public init(
            type: Weaviate.IndexStatus.TypeValue? = nil,
            status: Weaviate.IndexStatus.Status? = nil,
            progress: Double? = nil,
            migratedTenants: Int64? = nil,
            totalTenants: Int64? = nil,
            taskId: String? = nil,
            tokenization: String? = nil,
            targetTokenization: String? = nil,
            algorithm: Weaviate.IndexStatus.Algorithm? = nil,
            targetAlgorithm: Weaviate.IndexStatus.TargetAlgorithm? = nil
        ) {
            self.type = type
            self.status = status
            self.progress = progress
            self.migratedTenants = migratedTenants
            self.totalTenants = totalTenants
            self.taskId = taskId
            self.tokenization = tokenization
            self.targetTokenization = targetTokenization
            self.algorithm = algorithm
            self.targetAlgorithm = targetAlgorithm
        }
    }
}

extension Weaviate.IndexStatus.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "filterable": .filterable
            case "searchable": .searchable
            case "rangeFilters": .rangeFilters
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .filterable: "filterable"
        case .searchable: "searchable"
        case .rangeFilters: "rangeFilters"
        case .other(let value): value
        }
    }
}

extension Weaviate.IndexStatus.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ready": .ready
            case "indexing": .indexing
            case "pending": .pending
            case "failed": .failed
            case "cancelled": .cancelled
            case "partial": .partial
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ready: "ready"
        case .indexing: "indexing"
        case .pending: "pending"
        case .failed: "failed"
        case .cancelled: "cancelled"
        case .partial: "partial"
        case .other(let value): value
        }
    }
}

extension Weaviate.IndexStatus.Algorithm {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "wand": .wand
            case "blockmax": .blockmax
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .wand: "wand"
        case .blockmax: "blockmax"
        case .other(let value): value
        }
    }
}

extension Weaviate.IndexStatus.TargetAlgorithm {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "wand": .wand
            case "blockmax": .blockmax
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .wand: "wand"
        case .blockmax: "blockmax"
        case .other(let value): value
        }
    }
}

extension Weaviate.IndexStatus {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case filterable
        case searchable
        case rangeFilters
        case other(String)
    }
}

extension Weaviate.IndexStatus {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ready
        case indexing
        case pending
        case failed
        case cancelled
        case partial
        case other(String)
    }
}

extension Weaviate.IndexStatus {
    public enum Algorithm: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case wand
        case blockmax
        case other(String)
    }
}

extension Weaviate.IndexStatus {
    public enum TargetAlgorithm: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case wand
        case blockmax
        case other(String)
    }
}
