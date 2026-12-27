import Coder_Macros
public import JSON
public import JSON_Macros

extension Weaviate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserImportResult: Hashable, Sendable, JSON.Coded {
        @Named("userId")
        public var userId: String
        public var status: Weaviate.UserImportResult.Status
        public var error: String?

        public init(userId: String, status: Weaviate.UserImportResult.Status, error: String? = nil) {
            self.userId = userId
            self.status = status
            self.error = error
        }
    }
}

extension Weaviate.UserImportResult.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "created": .created
            case "reconciled": .reconciled
            case "skipped_exists": .skippedExists
            case "error": .error
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .created: "created"
        case .reconciled: "reconciled"
        case .skippedExists: "skipped_exists"
        case .error: "error"
        case .other(let value): value
        }
    }
}

extension Weaviate.UserImportResult {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case created
        case reconciled
        case skippedExists
        case error
        case other(String)
    }
}
