public import HTTP
public import HTTP_Router_Interface
public import Interface

extension WeaviateContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Batch: Batch.Interface, Sendable {
        public protocol Interface {
            var objects: WeaviateContracts.API.Batch.Objects { get }
            var references: WeaviateContracts.API.Batch.References { get }
        }
    }
}

extension WeaviateContracts.API.Batch: HTTP.Interface {}
