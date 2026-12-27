public import Coder
public import IETF_RFC_9562
public import Weaviate_Types

extension Weaviate.Path.Objects.Item {
    public struct References: Sendable {
        package let contract: WeaviateContracts.API
        package let id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Weaviate.Path.Objects.Item {
    public var references: Weaviate.Path.Objects.Item.References { .init(contract: contract, id: id) }
}
