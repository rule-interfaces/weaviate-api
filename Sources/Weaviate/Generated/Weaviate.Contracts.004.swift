public import HTTP
public import HTTP_Router_Interface
public import Interface

extension WeaviateContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct WellKnown: WellKnown.Interface, Sendable {
        public protocol Interface {
            var live: WeaviateContracts.API.WellKnown.Live { get }
            var ready: WeaviateContracts.API.WellKnown.Ready { get }
            var openidConfiguration: WeaviateContracts.API.WellKnown.OpenidConfiguration { get }
        }
    }
}

extension WeaviateContracts.API.WellKnown: HTTP.Interface {}
