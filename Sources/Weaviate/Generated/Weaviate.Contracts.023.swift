import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Weaviate_Types

extension WeaviateContracts.API.Authz.Roles {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct GroupAssignments: GroupAssignments.Interface, Sendable {
        public protocol Interface {
            func list(id: String) async throws(Weaviate.Failure) -> [WeaviateContracts.API.Authz.Roles.GroupAssignments.Reply.List]
        }
    }
}

extension WeaviateContracts.API.Authz.Roles.GroupAssignments: HTTP.Interface {}

extension WeaviateContracts.API.Authz.Roles.GroupAssignments.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/authz/roles"
        \.id
        "group-assignments"
    }
}

extension WeaviateContracts.API.Authz.Roles.GroupAssignments {
    public enum Reply {}
}

extension WeaviateContracts.API.Authz.Roles.GroupAssignments.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("groupType")
        public let groupType: WeaviateContracts.API.Authz.Roles.GroupAssignments.Reply.List.GroupType
        @Named("groupId")
        public var groupId: String?

        public init(groupId: String? = nil) {
            self.groupId = groupId
            self.groupType = .oidc
        }

        private init(groupType: WeaviateContracts.API.Authz.Roles.GroupAssignments.Reply.List.GroupType, groupId: String?) {
            self.groupType = groupType
            self.groupId = groupId
        }
    }
}

extension WeaviateContracts.API.Authz.Roles.GroupAssignments.Reply.List.GroupType {
    public var description: String { rawValue }
}

extension WeaviateContracts.API.Authz.Roles.GroupAssignments.Reply.List {
    public enum GroupType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case oidc
    }
}
