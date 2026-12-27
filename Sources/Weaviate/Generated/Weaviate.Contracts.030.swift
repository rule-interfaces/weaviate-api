public import Coder
public import Form
import Form_IETF_RFC_3986
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_3986
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Weaviate_Types

extension WeaviateContracts.API.Objects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct References: References.Interface, Sendable {
        public protocol Interface {
            func add(
                id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                propertyName: String,
                _ query: WeaviateContracts.API.Objects.References.Request.AddIdQuery,
                _ request: WeaviateContracts.API.Objects.References.Request.AddId
            ) async throws(Weaviate.Failure)
            func replace(
                id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                propertyName: String,
                _ query: WeaviateContracts.API.Objects.References.Request.ReplaceIdQuery,
                _ request: [Weaviate.SingleRef]
            ) async throws(Weaviate.Failure)
            func delete(
                id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                propertyName: String,
                _ query: WeaviateContracts.API.Objects.References.Request.DeleteIdQuery,
                _ request: WeaviateContracts.API.Objects.References.Request.DeleteId
            ) async throws(Weaviate.Failure)
            func add(
                className: String,
                id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                propertyName: String,
                _ query: WeaviateContracts.API.Objects.References.Request.AddClassNameQuery,
                _ request: WeaviateContracts.API.Objects.References.Request.AddClassName
            ) async throws(Weaviate.Failure)
            func replace(
                className: String,
                id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                propertyName: String,
                _ query: WeaviateContracts.API.Objects.References.Request.ReplaceClassNameQuery,
                _ request: [Weaviate.SingleRef]
            ) async throws(Weaviate.Failure)
            func delete(
                className: String,
                id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                propertyName: String,
                _ query: WeaviateContracts.API.Objects.References.Request.DeleteClassNameQuery,
                _ request: WeaviateContracts.API.Objects.References.Request.DeleteClassName
            ) async throws(Weaviate.Failure)
        }
    }
}

extension WeaviateContracts.API.Objects.References: HTTP.Interface {}

extension WeaviateContracts.API.Objects.References.AddId: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/objects"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "references"
        \.propertyName
        HTTP.Query.form(WeaviateContracts.API.Objects.References.Request.AddIdQuery.self)
        HTTP.Body.json(WeaviateContracts.API.Objects.References.Request.AddId.self)
    }
}

extension WeaviateContracts.API.Objects.References.ReplaceId: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/objects"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "references"
        \.propertyName
        HTTP.Query.form(WeaviateContracts.API.Objects.References.Request.ReplaceIdQuery.self)
        HTTP.Body.json([Weaviate.SingleRef].self)
    }
}

extension WeaviateContracts.API.Objects.References.DeleteId: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/objects"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "references"
        \.propertyName
        HTTP.Query.form(WeaviateContracts.API.Objects.References.Request.DeleteIdQuery.self)
        HTTP.Body.json(WeaviateContracts.API.Objects.References.Request.DeleteId.self)
    }
}

extension WeaviateContracts.API.Objects.References.AddClassName: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/objects"
        \.className
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "references"
        \.propertyName
        HTTP.Query.form(WeaviateContracts.API.Objects.References.Request.AddClassNameQuery.self)
        HTTP.Body.json(WeaviateContracts.API.Objects.References.Request.AddClassName.self)
    }
}

extension WeaviateContracts.API.Objects.References.ReplaceClassName: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/objects"
        \.className
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "references"
        \.propertyName
        HTTP.Query.form(WeaviateContracts.API.Objects.References.Request.ReplaceClassNameQuery.self)
        HTTP.Body.json([Weaviate.SingleRef].self)
    }
}

extension WeaviateContracts.API.Objects.References.DeleteClassName: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/objects"
        \.className
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "references"
        \.propertyName
        HTTP.Query.form(WeaviateContracts.API.Objects.References.Request.DeleteClassNameQuery.self)
        HTTP.Body.json(WeaviateContracts.API.Objects.References.Request.DeleteClassName.self)
    }
}

extension WeaviateContracts.API.Objects.References {
    public enum Request {}
}

extension WeaviateContracts.API.Objects.References.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct AddIdQuery: Hashable, Sendable, Form.Coded {
        public var tenant: String?

        public init(tenant: String? = nil) {
            self.tenant = tenant
        }
    }
}

extension WeaviateContracts.API.Objects.References.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddId: Hashable, Sendable, JSON.Coded {
        public var `class`: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var schema: JSON?
        public var beacon: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var href: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var classification: Weaviate.ReferenceMetaClassification?

        public init(
            class: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            schema: JSON? = nil,
            beacon: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            href: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            classification: Weaviate.ReferenceMetaClassification? = nil
        ) {
            self.`class` = `class`
            self.schema = schema
            self.beacon = beacon
            self.href = href
            self.classification = classification
        }
    }
}

extension WeaviateContracts.API.Objects.References.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceIdQuery: Hashable, Sendable, Form.Coded {
        public var tenant: String?

        public init(tenant: String? = nil) {
            self.tenant = tenant
        }
    }
}

extension WeaviateContracts.API.Objects.References.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteIdQuery: Hashable, Sendable, Form.Coded {
        public var tenant: String?

        public init(tenant: String? = nil) {
            self.tenant = tenant
        }
    }
}

extension WeaviateContracts.API.Objects.References.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteId: Hashable, Sendable, JSON.Coded {
        public var `class`: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var schema: JSON?
        public var beacon: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var href: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var classification: Weaviate.ReferenceMetaClassification?

        public init(
            class: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            schema: JSON? = nil,
            beacon: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            href: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            classification: Weaviate.ReferenceMetaClassification? = nil
        ) {
            self.`class` = `class`
            self.schema = schema
            self.beacon = beacon
            self.href = href
            self.classification = classification
        }
    }
}

extension WeaviateContracts.API.Objects.References.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct AddClassNameQuery: Hashable, Sendable, Form.Coded {
        public var consistencyLevel: String?
        public var tenant: String?

        public init(consistencyLevel: String? = nil, tenant: String? = nil) {
            self.consistencyLevel = consistencyLevel
            self.tenant = tenant
        }
    }
}

extension WeaviateContracts.API.Objects.References.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddClassName: Hashable, Sendable, JSON.Coded {
        public var `class`: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var schema: JSON?
        public var beacon: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var href: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var classification: Weaviate.ReferenceMetaClassification?

        public init(
            class: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            schema: JSON? = nil,
            beacon: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            href: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            classification: Weaviate.ReferenceMetaClassification? = nil
        ) {
            self.`class` = `class`
            self.schema = schema
            self.beacon = beacon
            self.href = href
            self.classification = classification
        }
    }
}

extension WeaviateContracts.API.Objects.References.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceClassNameQuery: Hashable, Sendable, Form.Coded {
        public var consistencyLevel: String?
        public var tenant: String?

        public init(consistencyLevel: String? = nil, tenant: String? = nil) {
            self.consistencyLevel = consistencyLevel
            self.tenant = tenant
        }
    }
}

extension WeaviateContracts.API.Objects.References.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteClassNameQuery: Hashable, Sendable, Form.Coded {
        public var consistencyLevel: String?
        public var tenant: String?

        public init(consistencyLevel: String? = nil, tenant: String? = nil) {
            self.consistencyLevel = consistencyLevel
            self.tenant = tenant
        }
    }
}

extension WeaviateContracts.API.Objects.References.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteClassName: Hashable, Sendable, JSON.Coded {
        public var `class`: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var schema: JSON?
        public var beacon: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var href: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var classification: Weaviate.ReferenceMetaClassification?

        public init(
            class: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            schema: JSON? = nil,
            beacon: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            href: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            classification: Weaviate.ReferenceMetaClassification? = nil
        ) {
            self.`class` = `class`
            self.schema = schema
            self.beacon = beacon
            self.href = href
            self.classification = classification
        }
    }
}
