public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Weaviate_Types

extension WeaviateContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tasks: Tasks.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Weaviate.Failure) -> [String: [Weaviate.DistributedTask]]
        }
    }
}

extension WeaviateContracts.API.Tasks: HTTP.Interface {}

extension WeaviateContracts.API.Tasks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/tasks"
    }
}
