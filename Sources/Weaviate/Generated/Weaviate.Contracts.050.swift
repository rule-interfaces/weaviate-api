import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Weaviate_Types

extension WeaviateContracts.API.Backups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Restore: Restore.Interface, Sendable {
        public protocol Interface {
            func get(backend: String, id: String, _ query: WeaviateContracts.API.Backups.Restore.Request.GetQuery) async throws(Weaviate.Failure) -> Weaviate.BackupRestoreStatusResponse
            func create(backend: String, id: String, _ request: WeaviateContracts.API.Backups.Restore.Request.Create) async throws(Weaviate.Failure) -> Weaviate.BackupRestoreResponse
            func cancel(backend: String, id: String, _ query: WeaviateContracts.API.Backups.Restore.Request.CancelQuery) async throws(Weaviate.Failure)
        }
    }
}

extension WeaviateContracts.API.Backups.Restore: HTTP.Interface {}

extension WeaviateContracts.API.Backups.Restore.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/backups"
        \.backend
        \.id
        "restore"
        HTTP.Query.form(WeaviateContracts.API.Backups.Restore.Request.GetQuery.self)
    }
}

extension WeaviateContracts.API.Backups.Restore.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/backups"
        \.backend
        \.id
        "restore"
        HTTP.Body.json(WeaviateContracts.API.Backups.Restore.Request.Create.self)
    }
}

extension WeaviateContracts.API.Backups.Restore.Cancel: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/backups"
        \.backend
        \.id
        "restore"
        HTTP.Query.form(WeaviateContracts.API.Backups.Restore.Request.CancelQuery.self)
    }
}

extension WeaviateContracts.API.Backups.Restore {
    public enum Request {}
}

extension WeaviateContracts.API.Backups.Restore.Request {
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

extension WeaviateContracts.API.Backups.Restore.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var config: Weaviate.RestoreConfig?
        public var include: [String]?
        public var exclude: [String]?
        public var nodeMapping: [String: String]?
        @Named("overwriteAlias")
        public var overwriteAlias: Bool?

        public init(config: Weaviate.RestoreConfig? = nil, include: [String]? = nil, exclude: [String]? = nil, nodeMapping: [String: String]? = nil, overwriteAlias: Bool? = nil) {
            self.config = config
            self.include = include
            self.exclude = exclude
            self.nodeMapping = nodeMapping
            self.overwriteAlias = overwriteAlias
        }
    }
}

extension WeaviateContracts.API.Backups.Restore.Request {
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
