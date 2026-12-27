public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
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
    public struct Objects: Objects.Interface, Sendable {
        public protocol Interface {
            var references: WeaviateContracts.API.Objects.References { get }
            var validate: WeaviateContracts.API.Objects.Validate { get }
            func list(_ query: WeaviateContracts.API.Objects.Request.ListQuery) async throws(Weaviate.Failure) -> Weaviate.ObjectsListResponse
            func create(_ query: WeaviateContracts.API.Objects.Request.CreateQuery, _ request: WeaviateContracts.API.Objects.Request.Create) async throws(Weaviate.Failure) -> Weaviate.Object
            func get(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ query: WeaviateContracts.API.Objects.Request.GetIdQuery) async throws(Weaviate.Failure) -> Weaviate.Object
            func replace(
                id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: WeaviateContracts.API.Objects.Request.ReplaceIdQuery,
                _ request: WeaviateContracts.API.Objects.Request.ReplaceId
            ) async throws(Weaviate.Failure) -> Weaviate.Object
            func update(
                id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: WeaviateContracts.API.Objects.Request.UpdateIdQuery,
                _ request: WeaviateContracts.API.Objects.Request.UpdateId
            ) async throws(Weaviate.Failure)
            func delete(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ query: WeaviateContracts.API.Objects.Request.DeleteIdQuery) async throws(Weaviate.Failure)
            func head(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Weaviate.Failure)
            func get(className: String, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ query: WeaviateContracts.API.Objects.Request.GetClassNameQuery) async throws(Weaviate.Failure) -> Weaviate.Object
            func replace(
                className: String,
                id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: WeaviateContracts.API.Objects.Request.ReplaceClassNameQuery,
                _ request: WeaviateContracts.API.Objects.Request.ReplaceClassName
            ) async throws(Weaviate.Failure) -> Weaviate.Object
            func update(
                className: String,
                id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: WeaviateContracts.API.Objects.Request.UpdateClassNameQuery,
                _ request: WeaviateContracts.API.Objects.Request.UpdateClassName
            ) async throws(Weaviate.Failure)
            func delete(className: String, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ query: WeaviateContracts.API.Objects.Request.DeleteClassNameQuery) async throws(Weaviate.Failure)
            func head(className: String, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ query: WeaviateContracts.API.Objects.Request.HeadClassNameQuery) async throws(Weaviate.Failure)
        }
    }
}

extension WeaviateContracts.API.Objects: HTTP.Interface {}

extension WeaviateContracts.API.Objects.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/objects"
        HTTP.Query.form(WeaviateContracts.API.Objects.Request.ListQuery.self)
    }
}

extension WeaviateContracts.API.Objects.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/objects"
        HTTP.Query.form(WeaviateContracts.API.Objects.Request.CreateQuery.self)
        HTTP.Body.json(WeaviateContracts.API.Objects.Request.Create.self)
    }
}

extension WeaviateContracts.API.Objects.GetId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/objects"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(WeaviateContracts.API.Objects.Request.GetIdQuery.self)
    }
}

extension WeaviateContracts.API.Objects.ReplaceId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/objects"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(WeaviateContracts.API.Objects.Request.ReplaceIdQuery.self)
        HTTP.Body.json(WeaviateContracts.API.Objects.Request.ReplaceId.self)
    }
}

extension WeaviateContracts.API.Objects.UpdateId: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/objects"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(WeaviateContracts.API.Objects.Request.UpdateIdQuery.self)
        HTTP.Body.json(WeaviateContracts.API.Objects.Request.UpdateId.self)
    }
}

extension WeaviateContracts.API.Objects.DeleteId: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/objects"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(WeaviateContracts.API.Objects.Request.DeleteIdQuery.self)
    }
}

extension WeaviateContracts.API.Objects.HeadId: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .head
        "v1/objects"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension WeaviateContracts.API.Objects.GetClassName: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/objects"
        \.className
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(WeaviateContracts.API.Objects.Request.GetClassNameQuery.self)
    }
}

extension WeaviateContracts.API.Objects.ReplaceClassName: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/objects"
        \.className
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(WeaviateContracts.API.Objects.Request.ReplaceClassNameQuery.self)
        HTTP.Body.json(WeaviateContracts.API.Objects.Request.ReplaceClassName.self)
    }
}

extension WeaviateContracts.API.Objects.UpdateClassName: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/objects"
        \.className
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(WeaviateContracts.API.Objects.Request.UpdateClassNameQuery.self)
        HTTP.Body.json(WeaviateContracts.API.Objects.Request.UpdateClassName.self)
    }
}

extension WeaviateContracts.API.Objects.DeleteClassName: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/objects"
        \.className
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(WeaviateContracts.API.Objects.Request.DeleteClassNameQuery.self)
    }
}

extension WeaviateContracts.API.Objects.HeadClassName: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .head
        "v1/objects"
        \.className
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(WeaviateContracts.API.Objects.Request.HeadClassNameQuery.self)
    }
}

extension WeaviateContracts.API.Objects {
    public enum Request {}
}

extension WeaviateContracts.API.Objects.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var after: String?
        public var offset: Int64?
        public var limit: Int64?
        public var include: String?
        public var sort: String?
        public var order: String?
        public var `class`: String?
        public var tenant: String?

        public init(after: String? = nil, offset: Int64? = nil, limit: Int64? = nil, include: String? = nil, sort: String? = nil, order: String? = nil, class: String? = nil, tenant: String? = nil) {
            self.after = after
            self.offset = offset
            self.limit = limit
            self.include = include
            self.sort = sort
            self.order = order
            self.`class` = `class`
            self.tenant = tenant
        }
    }
}

extension WeaviateContracts.API.Objects.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var consistencyLevel: String?

        public init(consistencyLevel: String? = nil) {
            self.consistencyLevel = consistencyLevel
        }
    }
}

extension WeaviateContracts.API.Objects.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var `class`: String?
        @Named("vectorWeights")
        public var vectorWeights: JSON?
        public var properties: JSON?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("creationTimeUnix")
        public var creationTimeUnix: Int64?
        @Named("lastUpdateTimeUnix")
        public var lastUpdateTimeUnix: Int64?
        public var vector: [Double]?
        public var vectors: [String: JSON]?
        public var tenant: String?
        public var additional: [String: JSON]?

        public init(
            class: String? = nil,
            vectorWeights: JSON? = nil,
            properties: JSON? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            creationTimeUnix: Int64? = nil,
            lastUpdateTimeUnix: Int64? = nil,
            vector: [Double]? = nil,
            vectors: [String: JSON]? = nil,
            tenant: String? = nil,
            additional: [String: JSON]? = nil
        ) {
            self.`class` = `class`
            self.vectorWeights = vectorWeights
            self.properties = properties
            self.id = id
            self.creationTimeUnix = creationTimeUnix
            self.lastUpdateTimeUnix = lastUpdateTimeUnix
            self.vector = vector
            self.vectors = vectors
            self.tenant = tenant
            self.additional = additional
        }
    }
}

extension WeaviateContracts.API.Objects.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetIdQuery: Hashable, Sendable, Form.Coded {
        public var include: String?

        public init(include: String? = nil) {
            self.include = include
        }
    }
}

extension WeaviateContracts.API.Objects.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceIdQuery: Hashable, Sendable, Form.Coded {
        public var consistencyLevel: String?

        public init(consistencyLevel: String? = nil) {
            self.consistencyLevel = consistencyLevel
        }
    }
}

extension WeaviateContracts.API.Objects.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplaceId: Hashable, Sendable, JSON.Coded {
        public var `class`: String?
        @Named("vectorWeights")
        public var vectorWeights: JSON?
        public var properties: JSON?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("creationTimeUnix")
        public var creationTimeUnix: Int64?
        @Named("lastUpdateTimeUnix")
        public var lastUpdateTimeUnix: Int64?
        public var vector: [Double]?
        public var vectors: [String: JSON]?
        public var tenant: String?
        public var additional: [String: JSON]?

        public init(
            class: String? = nil,
            vectorWeights: JSON? = nil,
            properties: JSON? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            creationTimeUnix: Int64? = nil,
            lastUpdateTimeUnix: Int64? = nil,
            vector: [Double]? = nil,
            vectors: [String: JSON]? = nil,
            tenant: String? = nil,
            additional: [String: JSON]? = nil
        ) {
            self.`class` = `class`
            self.vectorWeights = vectorWeights
            self.properties = properties
            self.id = id
            self.creationTimeUnix = creationTimeUnix
            self.lastUpdateTimeUnix = lastUpdateTimeUnix
            self.vector = vector
            self.vectors = vectors
            self.tenant = tenant
            self.additional = additional
        }
    }
}

extension WeaviateContracts.API.Objects.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateIdQuery: Hashable, Sendable, Form.Coded {
        public var consistencyLevel: String?

        public init(consistencyLevel: String? = nil) {
            self.consistencyLevel = consistencyLevel
        }
    }
}

extension WeaviateContracts.API.Objects.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateId: Hashable, Sendable, JSON.Coded {
        public var `class`: String?
        @Named("vectorWeights")
        public var vectorWeights: JSON?
        public var properties: JSON?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("creationTimeUnix")
        public var creationTimeUnix: Int64?
        @Named("lastUpdateTimeUnix")
        public var lastUpdateTimeUnix: Int64?
        public var vector: [Double]?
        public var vectors: [String: JSON]?
        public var tenant: String?
        public var additional: [String: JSON]?

        public init(
            class: String? = nil,
            vectorWeights: JSON? = nil,
            properties: JSON? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            creationTimeUnix: Int64? = nil,
            lastUpdateTimeUnix: Int64? = nil,
            vector: [Double]? = nil,
            vectors: [String: JSON]? = nil,
            tenant: String? = nil,
            additional: [String: JSON]? = nil
        ) {
            self.`class` = `class`
            self.vectorWeights = vectorWeights
            self.properties = properties
            self.id = id
            self.creationTimeUnix = creationTimeUnix
            self.lastUpdateTimeUnix = lastUpdateTimeUnix
            self.vector = vector
            self.vectors = vectors
            self.tenant = tenant
            self.additional = additional
        }
    }
}

extension WeaviateContracts.API.Objects.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteIdQuery: Hashable, Sendable, Form.Coded {
        public var consistencyLevel: String?
        public var tenant: String?

        public init(consistencyLevel: String? = nil, tenant: String? = nil) {
            self.consistencyLevel = consistencyLevel
            self.tenant = tenant
        }
    }
}

extension WeaviateContracts.API.Objects.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetClassNameQuery: Hashable, Sendable, Form.Coded {
        public var include: String?
        public var consistencyLevel: String?
        public var nodeName: String?
        public var tenant: String?

        public init(include: String? = nil, consistencyLevel: String? = nil, nodeName: String? = nil, tenant: String? = nil) {
            self.include = include
            self.consistencyLevel = consistencyLevel
            self.nodeName = nodeName
            self.tenant = tenant
        }
    }
}

extension WeaviateContracts.API.Objects.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceClassNameQuery: Hashable, Sendable, Form.Coded {
        public var consistencyLevel: String?

        public init(consistencyLevel: String? = nil) {
            self.consistencyLevel = consistencyLevel
        }
    }
}

extension WeaviateContracts.API.Objects.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplaceClassName: Hashable, Sendable, JSON.Coded {
        public var `class`: String?
        @Named("vectorWeights")
        public var vectorWeights: JSON?
        public var properties: JSON?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("creationTimeUnix")
        public var creationTimeUnix: Int64?
        @Named("lastUpdateTimeUnix")
        public var lastUpdateTimeUnix: Int64?
        public var vector: [Double]?
        public var vectors: [String: JSON]?
        public var tenant: String?
        public var additional: [String: JSON]?

        public init(
            class: String? = nil,
            vectorWeights: JSON? = nil,
            properties: JSON? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            creationTimeUnix: Int64? = nil,
            lastUpdateTimeUnix: Int64? = nil,
            vector: [Double]? = nil,
            vectors: [String: JSON]? = nil,
            tenant: String? = nil,
            additional: [String: JSON]? = nil
        ) {
            self.`class` = `class`
            self.vectorWeights = vectorWeights
            self.properties = properties
            self.id = id
            self.creationTimeUnix = creationTimeUnix
            self.lastUpdateTimeUnix = lastUpdateTimeUnix
            self.vector = vector
            self.vectors = vectors
            self.tenant = tenant
            self.additional = additional
        }
    }
}

extension WeaviateContracts.API.Objects.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateClassNameQuery: Hashable, Sendable, Form.Coded {
        public var consistencyLevel: String?

        public init(consistencyLevel: String? = nil) {
            self.consistencyLevel = consistencyLevel
        }
    }
}

extension WeaviateContracts.API.Objects.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateClassName: Hashable, Sendable, JSON.Coded {
        public var `class`: String?
        @Named("vectorWeights")
        public var vectorWeights: JSON?
        public var properties: JSON?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        @Named("creationTimeUnix")
        public var creationTimeUnix: Int64?
        @Named("lastUpdateTimeUnix")
        public var lastUpdateTimeUnix: Int64?
        public var vector: [Double]?
        public var vectors: [String: JSON]?
        public var tenant: String?
        public var additional: [String: JSON]?

        public init(
            class: String? = nil,
            vectorWeights: JSON? = nil,
            properties: JSON? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            creationTimeUnix: Int64? = nil,
            lastUpdateTimeUnix: Int64? = nil,
            vector: [Double]? = nil,
            vectors: [String: JSON]? = nil,
            tenant: String? = nil,
            additional: [String: JSON]? = nil
        ) {
            self.`class` = `class`
            self.vectorWeights = vectorWeights
            self.properties = properties
            self.id = id
            self.creationTimeUnix = creationTimeUnix
            self.lastUpdateTimeUnix = lastUpdateTimeUnix
            self.vector = vector
            self.vectors = vectors
            self.tenant = tenant
            self.additional = additional
        }
    }
}

extension WeaviateContracts.API.Objects.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteClassNameQuery: Hashable, Sendable, Form.Coded {
        public var consistencyLevel: String?
        public var tenant: String?

        public init(consistencyLevel: String? = nil, tenant: String? = nil) {
            self.consistencyLevel = consistencyLevel
            self.tenant = tenant
        }
    }
}

extension WeaviateContracts.API.Objects.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct HeadClassNameQuery: Hashable, Sendable, Form.Coded {
        public var consistencyLevel: String?
        public var tenant: String?

        public init(consistencyLevel: String? = nil, tenant: String? = nil) {
            self.consistencyLevel = consistencyLevel
            self.tenant = tenant
        }
    }
}
