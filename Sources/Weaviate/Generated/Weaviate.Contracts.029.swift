public import HTTP
public import HTTP_Router_Interface
public import Interface

extension WeaviateContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Authz: Authz.Interface, Sendable {
        public protocol Interface {
            var roles: WeaviateContracts.API.Authz.Roles { get }
            var users: WeaviateContracts.API.Authz.Users { get }
            var groups: WeaviateContracts.API.Authz.Groups { get }
        }
    }
}

extension WeaviateContracts.API.Authz: HTTP.Interface {}
