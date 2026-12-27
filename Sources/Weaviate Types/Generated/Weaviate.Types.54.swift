public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Weaviate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BackupCreateStatusResponse: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var backend: String?
        public var path: String?
        public var error: String?
        public var status: Weaviate.BackupCreateStatusResponse.Status?
        @Named("startedAt")
        public var startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("completedAt")
        public var completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var size: Double?
        public var incrementalBaseBackupId: String?

        public init(
            id: String? = nil,
            backend: String? = nil,
            path: String? = nil,
            error: String? = nil,
            status: Weaviate.BackupCreateStatusResponse.Status? = nil,
            startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            size: Double? = nil,
            incrementalBaseBackupId: String? = nil
        ) {
            self.id = id
            self.backend = backend
            self.path = path
            self.error = error
            self.status = status
            self.startedAt = startedAt
            self.completedAt = completedAt
            self.size = size
            self.incrementalBaseBackupId = incrementalBaseBackupId
        }
    }
}

extension Weaviate.BackupCreateStatusResponse.Status {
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

extension Weaviate.BackupCreateStatusResponse {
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
