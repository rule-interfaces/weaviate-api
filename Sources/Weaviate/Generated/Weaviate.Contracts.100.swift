public import Coder
public import IETF_RFC_9562
public import JSON
public import Weaviate_Types

extension Weaviate.Path {
    public struct Objects: Sendable {
        package let contract: WeaviateContracts.API
    }
}

extension Weaviate.Path {
    public var objects: Weaviate.Path.Objects { .init(contract: contract) }
}

extension Weaviate.Path.Objects {
    public func list(
        after: String? = nil,
        offset: Int64? = nil,
        limit: Int64? = nil,
        include: String? = nil,
        sort: String? = nil,
        order: String? = nil,
        class: String? = nil,
        tenant: String? = nil
    ) async throws(Weaviate.Failure) -> Weaviate.ObjectsListResponse {
        try await self.contract.objects.list(
            WeaviateContracts.API.Objects.Request.ListQuery(after: after, offset: offset, limit: limit, include: include, sort: sort, order: order, class: `class`, tenant: tenant)
        )
    }

    public func create(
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
        try await self.contract.objects.create(
            WeaviateContracts.API.Objects.Request.CreateQuery(consistencyLevel: consistencyLevel),
            WeaviateContracts.API.Objects.Request.Create(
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
}
