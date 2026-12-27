public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Weaviate_Types

extension WeaviateContracts.API.Schema {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Indexes: Indexes.Interface, Sendable {
        public protocol Interface {
            func get(className: String) async throws(Weaviate.Failure) -> Weaviate.IndexStatusResponse
        }
    }
}

extension WeaviateContracts.API.Schema.Indexes: HTTP.Interface {}

extension WeaviateContracts.API.Schema.Indexes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/schema"
        \.className
        "indexes"
    }
}
