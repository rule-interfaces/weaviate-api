public import HTTP
public import HTTP_Router_Interface
public import Interface

extension WeaviateContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Replication: Replication.Interface, Sendable {
        public protocol Interface {
            var replicate: WeaviateContracts.API.Replication.Replicate { get }
            var shardingState: WeaviateContracts.API.Replication.ShardingState { get }
            var scale: WeaviateContracts.API.Replication.Scale { get }
            var rebalance: WeaviateContracts.API.Replication.Rebalance { get }
        }
    }
}

extension WeaviateContracts.API.Replication: HTTP.Interface {}
