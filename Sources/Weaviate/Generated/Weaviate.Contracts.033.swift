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

extension WeaviateContracts.API.Batch {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Objects: Objects.Interface, Sendable {
        public protocol Interface {
            func create(
                _ query: WeaviateContracts.API.Batch.Objects.Request.CreateQuery,
                _ request: WeaviateContracts.API.Batch.Objects.Request.Create
            ) async throws(Weaviate.Failure) -> [Weaviate.ObjectsGetResponse]
            func delete(
                _ query: WeaviateContracts.API.Batch.Objects.Request.DeleteQuery,
                _ request: WeaviateContracts.API.Batch.Objects.Request.Delete
            ) async throws(Weaviate.Failure) -> Weaviate.BatchDeleteResponse
        }
    }
}

extension WeaviateContracts.API.Batch.Objects: HTTP.Interface {}

extension WeaviateContracts.API.Batch.Objects.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/batch/objects"
        HTTP.Query.form(WeaviateContracts.API.Batch.Objects.Request.CreateQuery.self)
        HTTP.Body.json(WeaviateContracts.API.Batch.Objects.Request.Create.self)
    }
}

extension WeaviateContracts.API.Batch.Objects.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/batch/objects"
        HTTP.Query.form(WeaviateContracts.API.Batch.Objects.Request.DeleteQuery.self)
        HTTP.Body.json(WeaviateContracts.API.Batch.Objects.Request.Delete.self)
    }
}

extension WeaviateContracts.API.Batch.Objects {
    public enum Request {}
}

extension WeaviateContracts.API.Batch.Objects.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var consistencyLevel: String?

        public init(consistencyLevel: String? = nil) {
            self.consistencyLevel = consistencyLevel
        }
    }
}

extension WeaviateContracts.API.Batch.Objects.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var fields: [WeaviateContracts.API.Batch.Objects.Request.Create.Fields]?
        public var objects: [Weaviate.Object]?

        public init(fields: [WeaviateContracts.API.Batch.Objects.Request.Create.Fields]? = nil, objects: [Weaviate.Object]? = nil) {
            self.fields = fields
            self.objects = objects
        }
    }
}

extension WeaviateContracts.API.Batch.Objects.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var consistencyLevel: String?
        public var tenant: String?

        public init(consistencyLevel: String? = nil, tenant: String? = nil) {
            self.consistencyLevel = consistencyLevel
            self.tenant = tenant
        }
    }
}

extension WeaviateContracts.API.Batch.Objects.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var match: WeaviateContracts.API.Batch.Objects.Request.Delete.Match?
        public var output: String?
        @Named("deletionTimeUnixMilli")
        public var deletionTimeUnixMilli: Int64?
        @Named("dryRun")
        public var dryRun: Bool?

        public init(match: WeaviateContracts.API.Batch.Objects.Request.Delete.Match? = nil, output: String? = nil, deletionTimeUnixMilli: Int64? = nil, dryRun: Bool? = nil) {
            self.match = match
            self.output = output
            self.deletionTimeUnixMilli = deletionTimeUnixMilli
            self.dryRun = dryRun
        }
    }
}

extension WeaviateContracts.API.Batch.Objects.Request.Create.Fields {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALL": .all
            case "class": .`class`
            case "schema": .schema
            case "id": .id
            case "creationTimeUnix": .creationTimeUnix
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "ALL"
        case .`class`: "class"
        case .schema: "schema"
        case .id: "id"
        case .creationTimeUnix: "creationTimeUnix"
        case .other(let value): value
        }
    }
}

extension WeaviateContracts.API.Batch.Objects.Request.Create {
    public enum Fields: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case `class`
        case schema
        case id
        case creationTimeUnix
        case other(String)
    }
}

extension WeaviateContracts.API.Batch.Objects.Request.Delete {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Match: Hashable, Sendable, JSON.Coded {
        public var `class`: String?
        public var `where`: Weaviate.WhereFilter?

        public init(class: String? = nil, where: Weaviate.WhereFilter? = nil) {
            self.`class` = `class`
            self.`where` = `where`
        }
    }
}
