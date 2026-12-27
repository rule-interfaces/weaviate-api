public import HTTP
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface
public import Weaviate_Types

extension WeaviateContracts.API.Schema.Vectors {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Index: Index.Interface, Sendable {
        public protocol Interface {
            func delete(className: String, vectorIndexName: String) async throws(Weaviate.Failure)
        }
    }
}

extension WeaviateContracts.API.Schema.Vectors.Index: HTTP.Interface {}

extension WeaviateContracts.API.Schema.Vectors.Index.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/schema"
        \.className
        "vectors"
        \.vectorIndexName
        "index"
    }
}
