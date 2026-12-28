#if HTTPClient
    public import HTTP
    public import HTTP_Client
    public import IETF_RFC_3986
    import IETF_RFC_6750
    public import IETF_RFC_9110
    public import Square

    extension Square {
        public static func client(
            token: Square.Token,
            at origin: IETF.RFC.`3986`.URI = IETF.RFC.`3986`.URI(unchecked: Square.origin()),
            version: Square.Version = .described,
            over client: HTTP.Client
        ) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            let bearer: IETF.RFC.`6750`.Bearer
            do throws(IETF.RFC.`6750`.Bearer.Error) {
                bearer = try IETF.RFC.`6750`.Bearer(token: token.text)
            } catch {
                throw .invalidFieldValue(value: "", reason: error.description)
            }
            return try Square.client(at: origin, version: version, over: client).bearer(bearer)
        }

        public static func client(
            secret: Square.Secret,
            at origin: IETF.RFC.`3986`.URI = IETF.RFC.`3986`.URI(unchecked: Square.origin()),
            version: Square.Version = .described,
            over client: HTTP.Client
        ) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            try Square.client(at: origin, version: version, over: client)
                .header(IETF.RFC.`9110`.Field(name: .authorization, value: try .init("Client \(secret.text)")))
        }

        public static func client(
            at origin: IETF.RFC.`3986`.URI = IETF.RFC.`3986`.URI(unchecked: Square.origin()),
            version: Square.Version = .described,
            over client: HTTP.Client
        ) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            client
                .origin(origin)
                .header(IETF.RFC.`9110`.Field(name: Square.Version.field, value: try .init(version.text)))
        }
    }
#endif
