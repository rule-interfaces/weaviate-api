public import HTTP
public import HTTP_Router_Interface
public import Interface

extension WeaviateContracts.API.Schema {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Vectors: Vectors.Interface, Sendable {
        public protocol Interface {
            var index: WeaviateContracts.API.Schema.Vectors.Index { get }
        }
    }
}

extension WeaviateContracts.API.Schema.Vectors: HTTP.Interface {}
