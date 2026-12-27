public import JSON
public import JSON_Macros

extension Weaviate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserExportResponse: Hashable, Sendable, JSON.Coded {
        public var users: [Weaviate.DBUserCredential]

        public init(users: [Weaviate.DBUserCredential]) {
            self.users = users
        }
    }
}
