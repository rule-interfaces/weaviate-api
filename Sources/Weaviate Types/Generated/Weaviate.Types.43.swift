import Coder_Macros
public import JSON
public import JSON_Macros

extension Weaviate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MultiTenancyConfig: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        @Named("autoTenantCreation")
        public var autoTenantCreation: Bool?
        @Named("autoTenantActivation")
        public var autoTenantActivation: Bool?

        public init(enabled: Bool? = nil, autoTenantCreation: Bool? = nil, autoTenantActivation: Bool? = nil) {
            self.enabled = enabled
            self.autoTenantCreation = autoTenantCreation
            self.autoTenantActivation = autoTenantActivation
        }
    }
}
