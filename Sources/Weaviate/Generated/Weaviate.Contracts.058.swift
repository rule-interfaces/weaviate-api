public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Weaviate_Types

extension WeaviateContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Mcp: Mcp.Interface, Sendable {
        public protocol Interface {
            func create(_ request: JSON) async throws(Weaviate.Failure) -> JSON
            func delete() async throws(Weaviate.Failure)
        }
    }
}

extension WeaviateContracts.API.Mcp: HTTP.Interface {}

extension WeaviateContracts.API.Mcp.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/mcp"
        HTTP.Body.json(JSON.self)
    }
}

extension WeaviateContracts.API.Mcp.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/mcp"
    }
}
