import Coder_Macros
public import JSON
public import JSON_Macros

extension Weaviate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Meta: Hashable, Sendable, JSON.Coded {
        public var hostname: String?
        public var version: String?
        public var modules: JSON?
        @Named("grpcMaxMessageSize")
        public var grpcMaxMessageSize: Int64?
        public var license: Weaviate.MetaLicense?

        public init(hostname: String? = nil, version: String? = nil, modules: JSON? = nil, grpcMaxMessageSize: Int64? = nil, license: Weaviate.MetaLicense? = nil) {
            self.hostname = hostname
            self.version = version
            self.modules = modules
            self.grpcMaxMessageSize = grpcMaxMessageSize
            self.license = license
        }
    }
}
