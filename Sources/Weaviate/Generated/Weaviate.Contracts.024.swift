import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Weaviate_Types

extension WeaviateContracts.API.Authz {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Roles: Roles.Interface, Sendable {
        public protocol Interface {
            var users: WeaviateContracts.API.Authz.Roles.Users { get }
            var userAssignments: WeaviateContracts.API.Authz.Roles.UserAssignments { get }
            var groupAssignments: WeaviateContracts.API.Authz.Roles.GroupAssignments { get }
            func list() async throws(Weaviate.Failure) -> [Weaviate.Role]
            func create(_ request: WeaviateContracts.API.Authz.Roles.Request.Create) async throws(Weaviate.Failure)
            func addPermissions(id: String, _ request: WeaviateContracts.API.Authz.Roles.Request.AddPermissions) async throws(Weaviate.Failure)
            func removePermissions(id: String, _ request: WeaviateContracts.API.Authz.Roles.Request.RemovePermissions) async throws(Weaviate.Failure)
            func get(id: String) async throws(Weaviate.Failure) -> Weaviate.Role
            func delete(id: String) async throws(Weaviate.Failure)
            func hasPermission(id: String, _ request: WeaviateContracts.API.Authz.Roles.Request.HasPermission) async throws(Weaviate.Failure) -> Bool
        }
    }
}

extension WeaviateContracts.API.Authz.Roles: HTTP.Interface {}

extension WeaviateContracts.API.Authz.Roles.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/authz/roles"
    }
}

extension WeaviateContracts.API.Authz.Roles.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/authz/roles"
        HTTP.Body.json(WeaviateContracts.API.Authz.Roles.Request.Create.self)
    }
}

extension WeaviateContracts.API.Authz.Roles.AddPermissions: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/authz/roles"
        \.id
        "add-permissions"
        HTTP.Body.json(WeaviateContracts.API.Authz.Roles.Request.AddPermissions.self)
    }
}

extension WeaviateContracts.API.Authz.Roles.RemovePermissions: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/authz/roles"
        \.id
        "remove-permissions"
        HTTP.Body.json(WeaviateContracts.API.Authz.Roles.Request.RemovePermissions.self)
    }
}

extension WeaviateContracts.API.Authz.Roles.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/authz/roles"
        \.id
    }
}

extension WeaviateContracts.API.Authz.Roles.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/authz/roles"
        \.id
    }
}

extension WeaviateContracts.API.Authz.Roles.HasPermission: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/authz/roles"
        \.id
        "has-permission"
        HTTP.Body.json(WeaviateContracts.API.Authz.Roles.Request.HasPermission.self)
    }
}

extension WeaviateContracts.API.Authz.Roles {
    public enum Request {}
}

extension WeaviateContracts.API.Authz.Roles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var permissions: [Weaviate.Permission]

        public init(name: String, permissions: [Weaviate.Permission]) {
            self.name = name
            self.permissions = permissions
        }
    }
}

extension WeaviateContracts.API.Authz.Roles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddPermissions: Hashable, Sendable, JSON.Coded {
        public var permissions: [Weaviate.Permission]

        public init(permissions: [Weaviate.Permission]) {
            self.permissions = permissions
        }
    }
}

extension WeaviateContracts.API.Authz.Roles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemovePermissions: Hashable, Sendable, JSON.Coded {
        public var permissions: [Weaviate.Permission]

        public init(permissions: [Weaviate.Permission]) {
            self.permissions = permissions
        }
    }
}

extension WeaviateContracts.API.Authz.Roles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HasPermission: Hashable, Sendable, JSON.Coded {
        public var action: WeaviateContracts.API.Authz.Roles.Request.HasPermission.Action
        public var backups: WeaviateContracts.API.Authz.Roles.Request.HasPermission.Backups?
        public var data: WeaviateContracts.API.Authz.Roles.Request.HasPermission.Data?
        public var nodes: WeaviateContracts.API.Authz.Roles.Request.HasPermission.Nodes?
        public var users: WeaviateContracts.API.Authz.Roles.Request.HasPermission.Users?
        public var groups: WeaviateContracts.API.Authz.Roles.Request.HasPermission.Groups?
        public var tenants: WeaviateContracts.API.Authz.Roles.Request.HasPermission.Tenants?
        public var roles: WeaviateContracts.API.Authz.Roles.Request.HasPermission.Roles?
        public var collections: WeaviateContracts.API.Authz.Roles.Request.HasPermission.Collections?
        public var replicate: WeaviateContracts.API.Authz.Roles.Request.HasPermission.Replicate?
        public var aliases: WeaviateContracts.API.Authz.Roles.Request.HasPermission.Aliases?
        public var namespaces: WeaviateContracts.API.Authz.Roles.Request.HasPermission.Namespaces?

        public init(
            action: WeaviateContracts.API.Authz.Roles.Request.HasPermission.Action,
            backups: WeaviateContracts.API.Authz.Roles.Request.HasPermission.Backups? = nil,
            data: WeaviateContracts.API.Authz.Roles.Request.HasPermission.Data? = nil,
            nodes: WeaviateContracts.API.Authz.Roles.Request.HasPermission.Nodes? = nil,
            users: WeaviateContracts.API.Authz.Roles.Request.HasPermission.Users? = nil,
            groups: WeaviateContracts.API.Authz.Roles.Request.HasPermission.Groups? = nil,
            tenants: WeaviateContracts.API.Authz.Roles.Request.HasPermission.Tenants? = nil,
            roles: WeaviateContracts.API.Authz.Roles.Request.HasPermission.Roles? = nil,
            collections: WeaviateContracts.API.Authz.Roles.Request.HasPermission.Collections? = nil,
            replicate: WeaviateContracts.API.Authz.Roles.Request.HasPermission.Replicate? = nil,
            aliases: WeaviateContracts.API.Authz.Roles.Request.HasPermission.Aliases? = nil,
            namespaces: WeaviateContracts.API.Authz.Roles.Request.HasPermission.Namespaces? = nil
        ) {
            self.action = action
            self.backups = backups
            self.data = data
            self.nodes = nodes
            self.users = users
            self.groups = groups
            self.tenants = tenants
            self.roles = roles
            self.collections = collections
            self.replicate = replicate
            self.aliases = aliases
            self.namespaces = namespaces
        }
    }
}

extension WeaviateContracts.API.Authz.Roles.Request.HasPermission.Nodes.Verbosity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "verbose": .verbose
            case "minimal": .minimal
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .verbose: "verbose"
        case .minimal: "minimal"
        case .other(let value): value
        }
    }
}

extension WeaviateContracts.API.Authz.Roles.Request.HasPermission.Nodes {
    public enum Verbosity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case verbose
        case minimal
        case other(String)
    }
}

extension WeaviateContracts.API.Authz.Roles.Request.HasPermission.Roles.Scope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "all": .all
            case "match": .match
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "all"
        case .match: "match"
        case .other(let value): value
        }
    }
}

extension WeaviateContracts.API.Authz.Roles.Request.HasPermission.Roles {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case match
        case other(String)
    }
}

extension WeaviateContracts.API.Authz.Roles.Request.HasPermission.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "manage_backups": .manageBackups
            case "read_backups": .readBackups
            case "read_cluster": .readCluster
            case "create_data": .createData
            case "read_data": .readData
            case "update_data": .updateData
            case "delete_data": .deleteData
            case "read_nodes": .readNodes
            case "create_roles": .createRoles
            case "read_roles": .readRoles
            case "update_roles": .updateRoles
            case "delete_roles": .deleteRoles
            case "create_collections": .createCollections
            case "read_collections": .readCollections
            case "update_collections": .updateCollections
            case "delete_collections": .deleteCollections
            case "assign_and_revoke_users": .assignAndRevokeUsers
            case "create_users": .createUsers
            case "read_users": .readUsers
            case "update_users": .updateUsers
            case "delete_users": .deleteUsers
            case "create_tenants": .createTenants
            case "read_tenants": .readTenants
            case "update_tenants": .updateTenants
            case "delete_tenants": .deleteTenants
            case "create_replicate": .createReplicate
            case "read_replicate": .readReplicate
            case "update_replicate": .updateReplicate
            case "delete_replicate": .deleteReplicate
            case "create_aliases": .createAliases
            case "read_aliases": .readAliases
            case "update_aliases": .updateAliases
            case "delete_aliases": .deleteAliases
            case "assign_and_revoke_groups": .assignAndRevokeGroups
            case "read_groups": .readGroups
            case "create_mcp": .createMcp
            case "read_mcp": .readMcp
            case "update_mcp": .updateMcp
            case "manage_namespaces": .manageNamespaces
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .manageBackups: "manage_backups"
        case .readBackups: "read_backups"
        case .readCluster: "read_cluster"
        case .createData: "create_data"
        case .readData: "read_data"
        case .updateData: "update_data"
        case .deleteData: "delete_data"
        case .readNodes: "read_nodes"
        case .createRoles: "create_roles"
        case .readRoles: "read_roles"
        case .updateRoles: "update_roles"
        case .deleteRoles: "delete_roles"
        case .createCollections: "create_collections"
        case .readCollections: "read_collections"
        case .updateCollections: "update_collections"
        case .deleteCollections: "delete_collections"
        case .assignAndRevokeUsers: "assign_and_revoke_users"
        case .createUsers: "create_users"
        case .readUsers: "read_users"
        case .updateUsers: "update_users"
        case .deleteUsers: "delete_users"
        case .createTenants: "create_tenants"
        case .readTenants: "read_tenants"
        case .updateTenants: "update_tenants"
        case .deleteTenants: "delete_tenants"
        case .createReplicate: "create_replicate"
        case .readReplicate: "read_replicate"
        case .updateReplicate: "update_replicate"
        case .deleteReplicate: "delete_replicate"
        case .createAliases: "create_aliases"
        case .readAliases: "read_aliases"
        case .updateAliases: "update_aliases"
        case .deleteAliases: "delete_aliases"
        case .assignAndRevokeGroups: "assign_and_revoke_groups"
        case .readGroups: "read_groups"
        case .createMcp: "create_mcp"
        case .readMcp: "read_mcp"
        case .updateMcp: "update_mcp"
        case .manageNamespaces: "manage_namespaces"
        case .other(let value): value
        }
    }
}

extension WeaviateContracts.API.Authz.Roles.Request.HasPermission {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Backups: Hashable, Sendable, JSON.Coded {
        public var collection: String?
        public var user: String?
        public var role: String?

        public init(collection: String? = nil, user: String? = nil, role: String? = nil) {
            self.collection = collection
            self.user = user
            self.role = role
        }
    }
}

extension WeaviateContracts.API.Authz.Roles.Request.HasPermission {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var collection: String?
        public var tenant: String?
        public var object: String?

        public init(collection: String? = nil, tenant: String? = nil, object: String? = nil) {
            self.collection = collection
            self.tenant = tenant
            self.object = object
        }
    }
}

extension WeaviateContracts.API.Authz.Roles.Request.HasPermission {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Nodes: Hashable, Sendable, JSON.Coded {
        public var verbosity: WeaviateContracts.API.Authz.Roles.Request.HasPermission.Nodes.Verbosity?
        public var collection: String?

        public init(verbosity: WeaviateContracts.API.Authz.Roles.Request.HasPermission.Nodes.Verbosity? = nil, collection: String? = nil) {
            self.verbosity = verbosity
            self.collection = collection
        }
    }
}

extension WeaviateContracts.API.Authz.Roles.Request.HasPermission {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Users: Hashable, Sendable, JSON.Coded {
        public var users: String?

        public init(users: String? = nil) {
            self.users = users
        }
    }
}

extension WeaviateContracts.API.Authz.Roles.Request.HasPermission {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Groups: Hashable, Sendable, JSON.Coded {
        public var group: String?
        @Named("groupType")
        public var groupType: String?

        public init(group: String? = nil, groupType: String? = nil) {
            self.group = group
            self.groupType = groupType
        }
    }
}

extension WeaviateContracts.API.Authz.Roles.Request.HasPermission {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tenants: Hashable, Sendable, JSON.Coded {
        public var collection: String?
        public var tenant: String?

        public init(collection: String? = nil, tenant: String? = nil) {
            self.collection = collection
            self.tenant = tenant
        }
    }
}

extension WeaviateContracts.API.Authz.Roles.Request.HasPermission {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Roles: Hashable, Sendable, JSON.Coded {
        public var role: String?
        public var scope: WeaviateContracts.API.Authz.Roles.Request.HasPermission.Roles.Scope?

        public init(role: String? = nil, scope: WeaviateContracts.API.Authz.Roles.Request.HasPermission.Roles.Scope? = nil) {
            self.role = role
            self.scope = scope
        }
    }
}

extension WeaviateContracts.API.Authz.Roles.Request.HasPermission {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Collections: Hashable, Sendable, JSON.Coded {
        public var collection: String?

        public init(collection: String? = nil) {
            self.collection = collection
        }
    }
}

extension WeaviateContracts.API.Authz.Roles.Request.HasPermission {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replicate: Hashable, Sendable, JSON.Coded {
        public var collection: String?
        public var shard: String?

        public init(collection: String? = nil, shard: String? = nil) {
            self.collection = collection
            self.shard = shard
        }
    }
}

extension WeaviateContracts.API.Authz.Roles.Request.HasPermission {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Aliases: Hashable, Sendable, JSON.Coded {
        public var collection: String?
        public var alias: String?

        public init(collection: String? = nil, alias: String? = nil) {
            self.collection = collection
            self.alias = alias
        }
    }
}

extension WeaviateContracts.API.Authz.Roles.Request.HasPermission {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Namespaces: Hashable, Sendable, JSON.Coded {
        public var namespace: String?

        public init(namespace: String? = nil) {
            self.namespace = namespace
        }
    }
}

extension WeaviateContracts.API.Authz.Roles.Request.HasPermission {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case manageBackups
        case readBackups
        case readCluster
        case createData
        case readData
        case updateData
        case deleteData
        case readNodes
        case createRoles
        case readRoles
        case updateRoles
        case deleteRoles
        case createCollections
        case readCollections
        case updateCollections
        case deleteCollections
        case assignAndRevokeUsers
        case createUsers
        case readUsers
        case updateUsers
        case deleteUsers
        case createTenants
        case readTenants
        case updateTenants
        case deleteTenants
        case createReplicate
        case readReplicate
        case updateReplicate
        case deleteReplicate
        case createAliases
        case readAliases
        case updateAliases
        case deleteAliases
        case assignAndRevokeGroups
        case readGroups
        case createMcp
        case readMcp
        case updateMcp
        case manageNamespaces
        case other(String)
    }
}
