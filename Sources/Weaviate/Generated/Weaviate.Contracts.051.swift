public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Weaviate_Types

extension WeaviateContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Backups: Backups.Interface, Sendable {
        public protocol Interface {
            var restore: WeaviateContracts.API.Backups.Restore { get }
            func list(backend: String, _ query: WeaviateContracts.API.Backups.Request.ListQuery) async throws(Weaviate.Failure) -> [WeaviateContracts.API.Backups.Reply.List]
            func create(backend: String, _ request: WeaviateContracts.API.Backups.Request.Create) async throws(Weaviate.Failure) -> Weaviate.BackupCreateResponse
            func get(backend: String, id: String, _ query: WeaviateContracts.API.Backups.Request.GetQuery) async throws(Weaviate.Failure) -> Weaviate.BackupCreateStatusResponse
            func cancel(backend: String, id: String, _ query: WeaviateContracts.API.Backups.Request.CancelQuery) async throws(Weaviate.Failure)
        }
    }
}

extension WeaviateContracts.API.Backups: HTTP.Interface {}

extension WeaviateContracts.API.Backups.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/backups"
        \.backend
        HTTP.Query.form(WeaviateContracts.API.Backups.Request.ListQuery.self)
    }
}

extension WeaviateContracts.API.Backups.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/backups"
        \.backend
        HTTP.Body.json(WeaviateContracts.API.Backups.Request.Create.self)
    }
}

extension WeaviateContracts.API.Backups.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/backups"
        \.backend
        \.id
        HTTP.Query.form(WeaviateContracts.API.Backups.Request.GetQuery.self)
    }
}

extension WeaviateContracts.API.Backups.Cancel: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/backups"
        \.backend
        \.id
        HTTP.Query.form(WeaviateContracts.API.Backups.Request.CancelQuery.self)
    }
}

extension WeaviateContracts.API.Backups {
    public enum Request {}
}

extension WeaviateContracts.API.Backups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var order: WeaviateContracts.API.Backups.Request.ListQuery.Order?

        public init(order: WeaviateContracts.API.Backups.Request.ListQuery.Order? = nil) {
            self.order = order
        }
    }
}

extension WeaviateContracts.API.Backups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var config: Weaviate.BackupConfig?
        public var include: [String]?
        public var exclude: [String]?
        @Named("includeUsers")
        public var includeUsers: [String]?
        @Named("includeRoles")
        public var includeRoles: [String]?
        public var incrementalBaseBackupId: String?

        public init(
            id: String? = nil,
            config: Weaviate.BackupConfig? = nil,
            include: [String]? = nil,
            exclude: [String]? = nil,
            includeUsers: [String]? = nil,
            includeRoles: [String]? = nil,
            incrementalBaseBackupId: String? = nil
        ) {
            self.id = id
            self.config = config
            self.include = include
            self.exclude = exclude
            self.includeUsers = includeUsers
            self.includeRoles = includeRoles
            self.incrementalBaseBackupId = incrementalBaseBackupId
        }
    }
}

extension WeaviateContracts.API.Backups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var bucket: String?
        public var path: String?

        public init(bucket: String? = nil, path: String? = nil) {
            self.bucket = bucket
            self.path = path
        }
    }
}

extension WeaviateContracts.API.Backups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CancelQuery: Hashable, Sendable, Form.Coded {
        public var bucket: String?
        public var path: String?

        public init(bucket: String? = nil, path: String? = nil) {
            self.bucket = bucket
            self.path = path
        }
    }
}

extension WeaviateContracts.API.Backups {
    public enum Reply {}
}

extension WeaviateContracts.API.Backups.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var classes: [String]?
        public var status: WeaviateContracts.API.Backups.Reply.List.Status?
        @Named("startedAt")
        public var startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("completedAt")
        public var completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var size: Double?
        public var incrementalBaseBackupId: String?

        public init(
            id: String? = nil,
            classes: [String]? = nil,
            status: WeaviateContracts.API.Backups.Reply.List.Status? = nil,
            startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            size: Double? = nil,
            incrementalBaseBackupId: String? = nil
        ) {
            self.id = id
            self.classes = classes
            self.status = status
            self.startedAt = startedAt
            self.completedAt = completedAt
            self.size = size
            self.incrementalBaseBackupId = incrementalBaseBackupId
        }
    }
}

extension WeaviateContracts.API.Backups.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension WeaviateContracts.API.Backups.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension WeaviateContracts.API.Backups.Reply.List.Status {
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

extension WeaviateContracts.API.Backups.Reply.List {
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
