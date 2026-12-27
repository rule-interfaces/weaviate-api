public import JSON
public import JSON_Macros

extension Weaviate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserApiKey: Hashable, Sendable, JSON.Coded {
        public var apikey: String

        public init(apikey: String) {
            self.apikey = apikey
        }
    }
}

extension Weaviate.UserApiKey: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "apikey": "hidden"
            ],
            displayStyle: .struct
        )
    }
}
