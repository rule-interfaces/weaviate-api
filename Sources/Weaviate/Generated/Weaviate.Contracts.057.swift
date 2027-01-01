public import Coder
import Coder_Macros
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Weaviate_Types

extension WeaviateContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Classifications: Classifications.Interface, Sendable {
        public protocol Interface {
            func create(_ request: WeaviateContracts.API.Classifications.Request.Create) async throws(Weaviate.Failure) -> Weaviate.Classification
            func get(id: String) async throws(Weaviate.Failure) -> Weaviate.Classification
        }
    }
}

extension WeaviateContracts.API.Classifications: HTTP.Interface {}

extension WeaviateContracts.API.Classifications.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/classifications"
        HTTP.Segment("")
        HTTP.Body.json(WeaviateContracts.API.Classifications.Request.Create.self)
    }
}

extension WeaviateContracts.API.Classifications.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/classifications"
        \.id
    }
}

extension WeaviateContracts.API.Classifications {
    public enum Request {}
}

extension WeaviateContracts.API.Classifications.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var `class`: String?
        @Named("classifyProperties")
        public var classifyProperties: [String]?
        @Named("basedOnProperties")
        public var basedOnProperties: [String]?
        public var status: WeaviateContracts.API.Classifications.Request.Create.Status?
        public var meta: Weaviate.ClassificationMeta?
        public var type: String?
        public var settings: JSON?
        public var error: String?
        public var filters: WeaviateContracts.API.Classifications.Request.Create.Filters?

        @inline(never)
        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            class: String? = nil,
            classifyProperties: [String]? = nil,
            basedOnProperties: [String]? = nil,
            status: WeaviateContracts.API.Classifications.Request.Create.Status? = nil,
            meta: Weaviate.ClassificationMeta? = nil,
            type: String? = nil,
            settings: JSON? = nil,
            error: String? = nil,
            filters: WeaviateContracts.API.Classifications.Request.Create.Filters? = nil
        ) {
            self.id = id
            self.`class` = `class`
            self.classifyProperties = classifyProperties
            self.basedOnProperties = basedOnProperties
            self.status = status
            self.meta = meta
            self.type = type
            self.settings = settings
            self.error = error
            self.filters = filters
        }
    }
}

extension WeaviateContracts.API.Classifications.Request.Create.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "running": .running
            case "completed": .completed
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .running: "running"
        case .completed: "completed"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension WeaviateContracts.API.Classifications.Request.Create {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case running
        case completed
        case failed
        case other(String)
    }
}

extension WeaviateContracts.API.Classifications.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Filters: Hashable, Sendable, JSON.Coded {
        @Named("sourceWhere")
        public var sourceWhere: Weaviate.WhereFilter?
        @Named("trainingSetWhere")
        public var trainingSetWhere: Weaviate.WhereFilter?
        @Named("targetWhere")
        public var targetWhere: Weaviate.WhereFilter?

        @inline(never)
        public init(sourceWhere: Weaviate.WhereFilter? = nil, trainingSetWhere: Weaviate.WhereFilter? = nil, targetWhere: Weaviate.WhereFilter? = nil) {
            self.sourceWhere = sourceWhere
            self.trainingSetWhere = trainingSetWhere
            self.targetWhere = targetWhere
        }
    }
}
