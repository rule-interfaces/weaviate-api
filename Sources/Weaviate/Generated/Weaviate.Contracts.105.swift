public import Coder
public import IETF_RFC_9562
public import JSON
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
        consistencyLevel: String? = nil,
        class: String? = nil,
        vectorWeights: JSON? = nil,
        properties: JSON? = nil,
        id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        creationTimeUnix: Int64? = nil,
        lastUpdateTimeUnix: Int64? = nil,
        vector: [Double]? = nil,
        vectors: [String: JSON]? = nil,
        tenant: String? = nil,
        additional: [String: JSON]? = nil
    ) async throws(Weaviate.Failure) -> Weaviate.Object {
        try await self.contract.objects.replace(
            className: self.className,
            id: self.id,
            WeaviateContracts.API.Objects.Request.ReplaceClassNameQuery(consistencyLevel: consistencyLevel),
            WeaviateContracts.API.Objects.Request.ReplaceClassName(
                class: `class`,
                vectorWeights: vectorWeights,
                properties: properties,
                id: id,
                creationTimeUnix: creationTimeUnix,
                lastUpdateTimeUnix: lastUpdateTimeUnix,
                vector: vector,
                vectors: vectors,
                tenant: tenant,
                additional: additional
            )
        )
    }

    public func update(
        consistencyLevel: String? = nil,
        class: String? = nil,
        vectorWeights: JSON? = nil,
        properties: JSON? = nil,
        id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        creationTimeUnix: Int64? = nil,
        lastUpdateTimeUnix: Int64? = nil,
        vector: [Double]? = nil,
        vectors: [String: JSON]? = nil,
        tenant: String? = nil,
        additional: [String: JSON]? = nil
    ) async throws(Weaviate.Failure) {
        try await self.contract.objects.update(
            className: self.className,
            id: self.id,
            WeaviateContracts.API.Objects.Request.UpdateClassNameQuery(consistencyLevel: consistencyLevel),
            WeaviateContracts.API.Objects.Request.UpdateClassName(
                class: `class`,
                vectorWeights: vectorWeights,
                properties: properties,
                id: id,
                creationTimeUnix: creationTimeUnix,
                lastUpdateTimeUnix: lastUpdateTimeUnix,
                vector: vector,
                vectors: vectors,
                tenant: tenant,
                additional: additional
            )
        )
    }

    public func delete(consistencyLevel: String? = nil, tenant: String? = nil) async throws(Weaviate.Failure) {
        try await self.contract.objects.delete(className: self.className, id: self.id, WeaviateContracts.API.Objects.Request.DeleteClassNameQuery(consistencyLevel: consistencyLevel, tenant: tenant))
    }

    public func head(consistencyLevel: String? = nil, tenant: String? = nil) async throws(Weaviate.Failure) {
        try await self.contract.objects.head(className: self.className, id: self.id, WeaviateContracts.API.Objects.Request.HeadClassNameQuery(consistencyLevel: consistencyLevel, tenant: tenant))
    }
}
