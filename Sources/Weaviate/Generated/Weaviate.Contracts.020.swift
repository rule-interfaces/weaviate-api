public import HTTP
public import HTTP_Router_Interface
public import Interface

extension WeaviateContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Experimental: Experimental.Interface, Sendable {
        public protocol Interface {
            var exportDbUsers: WeaviateContracts.API.Experimental.ExportDbUsers { get }
            var importDbUsers: WeaviateContracts.API.Experimental.ImportDbUsers { get }
        }
    }
}

extension WeaviateContracts.API.Experimental: HTTP.Interface {}
