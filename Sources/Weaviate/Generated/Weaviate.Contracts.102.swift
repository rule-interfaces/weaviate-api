public import Coder
public import IETF_RFC_9562
public import JSON
public import Weaviate_Types

extension Weaviate.Path.Objects {
    public struct Item: Sendable {
        package let contract: WeaviateContracts.API
        package let id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Weaviate.Path.Objects {
    public func callAsFunction(_ id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Weaviate.Path.Objects.Item { .init(contract: contract, id: id) }
}

extension Weaviate.Path.Objects.Item {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(include: String? = nil) async throws(Weaviate.Failure) -> Weaviate.Object {
        try await self.contract.objects.get(id: self.id, WeaviateContracts.API.Objects.Request.GetIdQuery(include: include))
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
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
            id: self.id,
            WeaviateContracts.API.Objects.Request.ReplaceIdQuery(consistencyLevel: consistencyLevel),
            WeaviateContracts.API.Objects.Request.ReplaceId(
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

    @available(*, deprecated, message: "The description marks this call as deprecated.")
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
            id: self.id,
            WeaviateContracts.API.Objects.Request.UpdateIdQuery(consistencyLevel: consistencyLevel),
            WeaviateContracts.API.Objects.Request.UpdateId(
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

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func delete(consistencyLevel: String? = nil, tenant: String? = nil) async throws(Weaviate.Failure) {
        try await self.contract.objects.delete(id: self.id, WeaviateContracts.API.Objects.Request.DeleteIdQuery(consistencyLevel: consistencyLevel, tenant: tenant))
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func head() async throws(Weaviate.Failure) { try await self.contract.objects.head(id: self.id) }
}
