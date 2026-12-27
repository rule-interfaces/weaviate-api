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

    public func create(_ query: WeaviateContracts.API.Objects.Request.CreateQuery, _ request: WeaviateContracts.API.Objects.Request.Create) async throws(Weaviate.Failure) -> Weaviate.Object {
        try await self.contract.objects.create(query, request)
    }
}
