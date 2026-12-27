import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Weaviate_Types

extension WeaviateContracts.API.WellKnown {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OpenidConfiguration: OpenidConfiguration.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Weaviate.Failure) -> WeaviateContracts.API.WellKnown.OpenidConfiguration.Reply.Get
        }
    }
}

extension WeaviateContracts.API.WellKnown.OpenidConfiguration: HTTP.Interface {}

extension WeaviateContracts.API.WellKnown.OpenidConfiguration.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/.well-known/openid-configuration"
    }
}

extension WeaviateContracts.API.WellKnown.OpenidConfiguration {
    public enum Reply {}
}

extension WeaviateContracts.API.WellKnown.OpenidConfiguration.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var href: String?
        @Named("clientId")
        public var clientId: String?
        public var scopes: [String]?

        public init(href: String? = nil, clientId: String? = nil, scopes: [String]? = nil) {
            self.href = href
            self.clientId = clientId
            self.scopes = scopes
        }
    }
}
