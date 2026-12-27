public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Weaviate_Types

extension WeaviateContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Export: Export.Interface, Sendable {
        public protocol Interface {
            func create(backend: String, _ request: WeaviateContracts.API.Export.Request.Create) async throws(Weaviate.Failure) -> Weaviate.ExportCreateResponse
            func get(backend: String, id: String) async throws(Weaviate.Failure) -> Weaviate.ExportStatusResponse
            func cancel(backend: String, id: String) async throws(Weaviate.Failure)
        }
    }
}

extension WeaviateContracts.API.Export: HTTP.Interface {}

extension WeaviateContracts.API.Export.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/export"
        \.backend
        HTTP.Body.json(WeaviateContracts.API.Export.Request.Create.self)
    }
}

extension WeaviateContracts.API.Export.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/export"
        \.backend
        \.id
    }
}

extension WeaviateContracts.API.Export.Cancel: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/export"
        \.backend
        \.id
    }
}

extension WeaviateContracts.API.Export {
    public enum Request {}
}

extension WeaviateContracts.API.Export.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let fileFormat: WeaviateContracts.API.Export.Request.Create.FileFormat
        public var include: [String]?
        public var exclude: [String]?

        public init(id: String, include: [String]? = nil, exclude: [String]? = nil) {
            self.id = id
            self.include = include
            self.exclude = exclude
            self.fileFormat = .parquet
        }

        private init(id: String, fileFormat: WeaviateContracts.API.Export.Request.Create.FileFormat, include: [String]?, exclude: [String]?) {
            self.id = id
            self.fileFormat = fileFormat
            self.include = include
            self.exclude = exclude
        }
    }
}

extension WeaviateContracts.API.Export.Request.Create.FileFormat {
    public var description: String { rawValue }
}

extension WeaviateContracts.API.Export.Request.Create {
    public enum FileFormat: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case parquet
    }
}
