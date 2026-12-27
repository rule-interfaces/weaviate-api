import Coder_Macros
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
    public struct Aggregate: Aggregate.Interface, Sendable {
        public protocol Interface {
            func run(collection: String, _ request: WeaviateContracts.API.Aggregate.Request.Run) async throws(Weaviate.Failure) -> Weaviate.AggregateResponse
        }
    }
}

extension WeaviateContracts.API.Aggregate: HTTP.Interface {}

extension WeaviateContracts.API.Aggregate.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/aggregate"
        \.collection
        HTTP.Body.json(WeaviateContracts.API.Aggregate.Request.Run.self)
    }
}

extension WeaviateContracts.API.Aggregate {
    public enum Request {}
}

extension WeaviateContracts.API.Aggregate.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Run: Hashable, Sendable, JSON.Coded {
        @Named("groupBy")
        public var groupBy: String?
        @Named("returnMetrics")
        public var returnMetrics: [String]?
        public var `where`: Weaviate.WhereFilter?
        public var limit: Int64?
        public var tenant: String?
        public var over: JSON?
        @Named("objectLimit")
        public var objectLimit: Int64?

        public init(
            groupBy: String? = nil,
            returnMetrics: [String]? = nil,
            where: Weaviate.WhereFilter? = nil,
            limit: Int64? = nil,
            tenant: String? = nil,
            over: JSON? = nil,
            objectLimit: Int64? = nil
        ) {
            self.groupBy = groupBy
            self.returnMetrics = returnMetrics
            self.`where` = `where`
            self.limit = limit
            self.tenant = tenant
            self.over = over
            self.objectLimit = objectLimit
        }
    }
}
