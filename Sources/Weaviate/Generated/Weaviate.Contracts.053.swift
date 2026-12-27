public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Weaviate_Types

extension WeaviateContracts.API.Cluster {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Statistics: Statistics.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Weaviate.Failure) -> Weaviate.ClusterStatisticsResponse
        }
    }
}

extension WeaviateContracts.API.Cluster.Statistics: HTTP.Interface {}

extension WeaviateContracts.API.Cluster.Statistics.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/cluster/statistics"
    }
}
