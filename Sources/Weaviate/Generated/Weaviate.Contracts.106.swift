public import Coder
public import IETF_RFC_9562
public import Weaviate_Types

extension Weaviate.Path.Objects.ItemStep {
    public struct References: Sendable {
        package let contract: WeaviateContracts.API
        package let className: String
        package let id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Weaviate.Path.Objects.ItemStep {
    public var references: Weaviate.Path.Objects.ItemStep.References { .init(contract: contract, className: className, id: id) }
}
