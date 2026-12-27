public import HTTP
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface
public import Weaviate_Types

extension WeaviateContracts.API.WellKnown {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ready: Ready.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Weaviate.Failure)
        }
    }
}

extension WeaviateContracts.API.WellKnown.Ready: HTTP.Interface {}

extension WeaviateContracts.API.WellKnown.Ready.Get: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/.well-known/ready"
    }
}
