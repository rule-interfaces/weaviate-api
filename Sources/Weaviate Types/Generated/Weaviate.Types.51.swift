public import JSON
public import JSON_Macros

extension Weaviate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BackupRestoreResponse: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var classes: [String]?
        public var backend: String?
        public var path: String?
        public var error: String?
        public var status: Weaviate.BackupRestoreResponse.Status?

        public init(id: String? = nil, classes: [String]? = nil, backend: String? = nil, path: String? = nil, error: String? = nil, status: Weaviate.BackupRestoreResponse.Status? = nil) {
            self.id = id
            self.classes = classes
            self.backend = backend
            self.path = path
            self.error = error
            self.status = status
        }
    }
}

extension Weaviate.BackupRestoreResponse.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STARTED": .started
            case "TRANSFERRING": .transferring
            case "TRANSFERRED": .transferred
            case "FINALIZING": .finalizing
            case "SUCCESS": .success
            case "FAILED": .failed
            case "CANCELLING": .cancelling
            case "CANCELED": .canceled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .started: "STARTED"
        case .transferring: "TRANSFERRING"
        case .transferred: "TRANSFERRED"
        case .finalizing: "FINALIZING"
        case .success: "SUCCESS"
        case .failed: "FAILED"
        case .cancelling: "CANCELLING"
        case .canceled: "CANCELED"
        case .other(let value): value
        }
    }
}

extension Weaviate.BackupRestoreResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case started
        case transferring
        case transferred
        case finalizing
        case success
        case failed
        case cancelling
        case canceled
        case other(String)
    }
}
