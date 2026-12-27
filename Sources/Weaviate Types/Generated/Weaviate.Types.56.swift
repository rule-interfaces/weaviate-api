public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Weaviate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExportStatusResponse: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var backend: String?
        public var path: String?
        public var status: Weaviate.ExportStatusResponse.Status?
        @Named("startedAt")
        public var startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("completedAt")
        public var completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("tookInMs")
        public var tookInMs: Int64?
        public var classes: [String]?
        @Named("shardStatus")
        public var shardStatus: [String: [String: Weaviate.ShardProgress]]?
        public var error: String?

        public init(
            id: String? = nil,
            backend: String? = nil,
            path: String? = nil,
            status: Weaviate.ExportStatusResponse.Status? = nil,
            startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            tookInMs: Int64? = nil,
            classes: [String]? = nil,
            shardStatus: [String: [String: Weaviate.ShardProgress]]? = nil,
            error: String? = nil
        ) {
            self.id = id
            self.backend = backend
            self.path = path
            self.status = status
            self.startedAt = startedAt
            self.completedAt = completedAt
            self.tookInMs = tookInMs
            self.classes = classes
            self.shardStatus = shardStatus
            self.error = error
        }
    }
}

extension Weaviate.ExportStatusResponse.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STARTED": .started
            case "TRANSFERRING": .transferring
            case "SUCCESS": .success
            case "FAILED": .failed
            case "CANCELED": .canceled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .started: "STARTED"
        case .transferring: "TRANSFERRING"
        case .success: "SUCCESS"
        case .failed: "FAILED"
        case .canceled: "CANCELED"
        case .other(let value): value
        }
    }
}

extension Weaviate.ExportStatusResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case started
        case transferring
        case success
        case failed
        case canceled
        case other(String)
    }
}
