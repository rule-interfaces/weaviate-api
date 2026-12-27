public import HTTP
public import HTTP_Router_Interface
public import Interface

extension WeaviateContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Users: Users.Interface, Sendable {
        public protocol Interface {
            var ownInfo: WeaviateContracts.API.Users.OwnInfo { get }
            var db: WeaviateContracts.API.Users.Db { get }
        }
    }
}

extension WeaviateContracts.API.Users: HTTP.Interface {}
