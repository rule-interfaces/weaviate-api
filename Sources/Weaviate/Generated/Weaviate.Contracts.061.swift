public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Weaviate_Types

extension WeaviateContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var wellKnown: WeaviateContracts.API.WellKnown { get }
            var replication: WeaviateContracts.API.Replication { get }
            var users: WeaviateContracts.API.Users { get }
            var experimental: WeaviateContracts.API.Experimental { get }
            var authz: WeaviateContracts.API.Authz { get }
            var objects: WeaviateContracts.API.Objects { get }
            var batch: WeaviateContracts.API.Batch { get }
            var graphql: WeaviateContracts.API.Graphql { get }
            var meta: WeaviateContracts.API.Meta { get }
            var tokenize: WeaviateContracts.API.Tokenize { get }
            var schema: WeaviateContracts.API.Schema { get }
            var aliases: WeaviateContracts.API.Aliases { get }
            var namespaces: WeaviateContracts.API.Namespaces { get }
            var backups: WeaviateContracts.API.Backups { get }
            var export: WeaviateContracts.API.Export { get }
            var cluster: WeaviateContracts.API.Cluster { get }
            var nodes: WeaviateContracts.API.Nodes { get }
            var tasks: WeaviateContracts.API.Tasks { get }
            var classifications: WeaviateContracts.API.Classifications { get }
            var mcp: WeaviateContracts.API.Mcp { get }
            var aggregate: WeaviateContracts.API.Aggregate { get }
            var search: WeaviateContracts.API.Search { get }
            func get() async throws(Weaviate.Failure) -> WeaviateContracts.API.Reply.Get
        }
    }
}

extension WeaviateContracts.API: HTTP.Interface {}

extension WeaviateContracts.API.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1"
    }
}

extension WeaviateContracts.API {
    public enum Reply {}
}

extension WeaviateContracts.API.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var links: [Weaviate.Link]?

        public init(links: [Weaviate.Link]? = nil) {
            self.links = links
        }
    }
}
