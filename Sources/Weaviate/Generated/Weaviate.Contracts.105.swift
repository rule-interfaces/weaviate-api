public import Coder
public import IETF_RFC_9562
public import Weaviate_Types

extension Weaviate.Path.Objects {
    public struct ItemStep: Sendable {
        package let contract: WeaviateContracts.API
        package let className: String
        package let id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Weaviate.Path.Objects {
    public func callAsFunction(_ className: String, _ id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Weaviate.Path.Objects.ItemStep { .init(contract: contract, className: className, id: id) }
}

extension Weaviate.Path.Objects.ItemStep {
    public func get(include: String? = nil, consistencyLevel: String? = nil, nodeName: String? = nil, tenant: String? = nil) async throws(Weaviate.Failure) -> Weaviate.Object {
        try await self.contract.objects.get(
            className: self.className,
            id: self.id,
            WeaviateContracts.API.Objects.Request.GetClassNameQuery(include: include, consistencyLevel: consistencyLevel, nodeName: nodeName, tenant: tenant)
        )
    }

    public func replace(
        _ query: WeaviateContracts.API.Objects.Request.ReplaceClassNameQuery,
        _ request: WeaviateContracts.API.Objects.Request.ReplaceClassName
    ) async throws(Weaviate.Failure) -> Weaviate.Object {
        try await self.contract.objects.replace(className: self.className, id: self.id, query, request)
    }

    public func update(_ query: WeaviateContracts.API.Objects.Request.UpdateClassNameQuery, _ request: WeaviateContracts.API.Objects.Request.UpdateClassName) async throws(Weaviate.Failure) {
        try await self.contract.objects.update(className: self.className, id: self.id, query, request)
    }

    public func delete(consistencyLevel: String? = nil, tenant: String? = nil) async throws(Weaviate.Failure) {
        try await self.contract.objects.delete(className: self.className, id: self.id, WeaviateContracts.API.Objects.Request.DeleteClassNameQuery(consistencyLevel: consistencyLevel, tenant: tenant))
    }

    public func head(consistencyLevel: String? = nil, tenant: String? = nil) async throws(Weaviate.Failure) {
        try await self.contract.objects.head(className: self.className, id: self.id, WeaviateContracts.API.Objects.Request.HeadClassNameQuery(consistencyLevel: consistencyLevel, tenant: tenant))
    }
}
