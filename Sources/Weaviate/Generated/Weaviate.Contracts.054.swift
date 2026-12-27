public import HTTP
public import HTTP_Router_Interface
public import Interface

extension WeaviateContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Cluster: Cluster.Interface, Sendable {
        public protocol Interface {
            var statistics: WeaviateContracts.API.Cluster.Statistics { get }
        }
    }
}

extension WeaviateContracts.API.Cluster: HTTP.Interface {}
