import Testing
import Weaviate

@Suite struct `Weaviate.Key Tests` {}

extension `Weaviate.Key Tests` {
    @Test
    func `a key is read from its text and written as it`() {
        let text = Swift::String("key")

        #expect(Weaviate.Key(text).description == text)
    }
}
