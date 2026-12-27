public import HTTP
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface
public import Weaviate_Types

extension WeaviateContracts.API.Replication.Rebalance {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stop: Stop.Interface, Sendable {
        public protocol Interface {
            func create() async throws(Weaviate.Failure)
        }
    }
}

extension WeaviateContracts.API.Replication.Rebalance.Stop: HTTP.Interface {}

extension WeaviateContracts.API.Replication.Rebalance.Stop.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/replication/rebalance/stop"
    }
}
