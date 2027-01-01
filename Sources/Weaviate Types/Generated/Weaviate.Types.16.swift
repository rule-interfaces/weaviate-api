import Coder_Macros
public import JSON
public import JSON_Macros

extension Weaviate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Permission: Hashable, Sendable, JSON.Coded {
        public var action: Weaviate.Permission.Action
        public var backups: Weaviate.Permission.Backups?
        public var data: Weaviate.Permission.Data?
        public var nodes: Weaviate.Permission.Nodes?
        public var users: Weaviate.Permission.Users?
        public var groups: Weaviate.Permission.Groups?
        public var tenants: Weaviate.Permission.Tenants?
        public var roles: Weaviate.Permission.Roles?
        public var collections: Weaviate.Permission.Collections?
        public var replicate: Weaviate.Permission.Replicate?
        public var aliases: Weaviate.Permission.Aliases?
        public var namespaces: Weaviate.Permission.Namespaces?

        public init(
            action: Weaviate.Permission.Action,
            backups: Weaviate.Permission.Backups? = nil,
            data: Weaviate.Permission.Data? = nil,
            nodes: Weaviate.Permission.Nodes? = nil,
            users: Weaviate.Permission.Users? = nil,
            groups: Weaviate.Permission.Groups? = nil,
            tenants: Weaviate.Permission.Tenants? = nil,
            roles: Weaviate.Permission.Roles? = nil,
            collections: Weaviate.Permission.Collections? = nil,
            replicate: Weaviate.Permission.Replicate? = nil,
            aliases: Weaviate.Permission.Aliases? = nil,
            namespaces: Weaviate.Permission.Namespaces? = nil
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

extension Weaviate.Permission.Nodes.Verbosity {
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

extension Weaviate.Permission.Nodes {
    public enum Verbosity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case verbose
        case minimal
        case other(String)
    }
}

extension Weaviate.Permission.Roles.Scope {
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

extension Weaviate.Permission.Roles {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case match
        case other(String)
    }
}

extension Weaviate.Permission.Action {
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

extension Weaviate.Permission {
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

extension Weaviate.Permission {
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

extension Weaviate.Permission {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Nodes: Hashable, Sendable, JSON.Coded {
        public var verbosity: Weaviate.Permission.Nodes.Verbosity?
        public var collection: String?

        public init(verbosity: Weaviate.Permission.Nodes.Verbosity? = nil, collection: String? = nil) {
            self.verbosity = verbosity
            self.collection = collection
        }
    }
}

extension Weaviate.Permission {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Users: Hashable, Sendable, JSON.Coded {
        public var users: String?

        public init(users: String? = nil) {
            self.users = users
        }
    }
}

extension Weaviate.Permission {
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

extension Weaviate.Permission {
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

extension Weaviate.Permission {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Roles: Hashable, Sendable, JSON.Coded {
        public var role: String?
        public var scope: Weaviate.Permission.Roles.Scope?

        public init(role: String? = nil, scope: Weaviate.Permission.Roles.Scope? = nil) {
            self.role = role
            self.scope = scope
        }
    }
}

extension Weaviate.Permission {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Collections: Hashable, Sendable, JSON.Coded {
        public var collection: String?

        public init(collection: String? = nil) {
            self.collection = collection
        }
    }
}

extension Weaviate.Permission {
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

extension Weaviate.Permission {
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

extension Weaviate.Permission {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Namespaces: Hashable, Sendable, JSON.Coded {
        public var namespace: String?

        public init(namespace: String? = nil) {
            self.namespace = namespace
        }
    }
}

extension Weaviate.Permission {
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
