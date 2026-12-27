public import HTTP
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface
public import Weaviate_Types

extension WeaviateContracts.API.Replication.Rebalance {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Approve: Approve.Interface, Sendable {
        public protocol Interface {
            func create() async throws(Weaviate.Failure)
        }
    }
}

extension WeaviateContracts.API.Replication.Rebalance.Approve: HTTP.Interface {}

extension WeaviateContracts.API.Replication.Rebalance.Approve.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/replication/rebalance/approve"
    }
}
