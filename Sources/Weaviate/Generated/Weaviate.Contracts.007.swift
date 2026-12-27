public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router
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

extension WeaviateContracts.API.Replication {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Replicate: Replicate.Interface, Sendable {
        public protocol Interface {
            var forceDelete: WeaviateContracts.API.Replication.Replicate.ForceDelete { get }
            var list: WeaviateContracts.API.Replication.Replicate.List { get }
            func create(_ request: WeaviateContracts.API.Replication.Replicate.Request.Create) async throws(Weaviate.Failure) -> Weaviate.ReplicationReplicateReplicaResponse
            func delete() async throws(Weaviate.Failure)
            func get(
                id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: WeaviateContracts.API.Replication.Replicate.Request.GetQuery
            ) async throws(Weaviate.Failure) -> Weaviate.ReplicationReplicateDetailsReplicaResponse
            func delete(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Weaviate.Failure)
            func cancel(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Weaviate.Failure)
        }
    }
}

extension WeaviateContracts.API.Replication.Replicate: HTTP.Interface {}

extension WeaviateContracts.API.Replication.Replicate.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/replication/replicate"
        HTTP.Body.json(WeaviateContracts.API.Replication.Replicate.Request.Create.self)
    }
}

extension WeaviateContracts.API.Replication.Replicate.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/replication/replicate"
    }
}

extension WeaviateContracts.API.Replication.Replicate.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v1/replication/replicate/list")
        "v1/replication/replicate"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(WeaviateContracts.API.Replication.Replicate.Request.GetQuery.self)
    }
}

extension WeaviateContracts.API.Replication.Replicate.DeleteId: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/replication/replicate"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension WeaviateContracts.API.Replication.Replicate.Cancel: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/replication/replicate"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "cancel"
    }
}

extension WeaviateContracts.API.Replication.Replicate {
    public enum Request {}
}

extension WeaviateContracts.API.Replication.Replicate.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("sourceNode")
        public var sourceNode: String
        @Named("targetNode")
        public var targetNode: String
        public var collection: String
        public var shard: String
        public var type: WeaviateContracts.API.Replication.Replicate.Request.Create.TypeValue?

        public init(sourceNode: String, targetNode: String, collection: String, shard: String, type: WeaviateContracts.API.Replication.Replicate.Request.Create.TypeValue? = nil) {
            self.sourceNode = sourceNode
            self.targetNode = targetNode
            self.collection = collection
            self.shard = shard
            self.type = type
        }
    }
}

extension WeaviateContracts.API.Replication.Replicate.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("includeHistory")
        public var includeHistory: Bool?

        public init(includeHistory: Bool? = nil) {
            self.includeHistory = includeHistory
        }
    }
}

extension WeaviateContracts.API.Replication.Replicate.Request.Create.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "COPY": .copy
            case "MOVE": .move
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .copy: "COPY"
        case .move: "MOVE"
        case .other(let value): value
        }
    }
}

extension WeaviateContracts.API.Replication.Replicate.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case copy
        case move
        case other(String)
    }
}
