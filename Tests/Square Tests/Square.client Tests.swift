#if HTTPClient
    import Byte
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Square
    import Square_HTTP_Client
    import Synchronization
    import Testing

    @Suite struct `Square.client Tests` {}

    extension `Square.client Tests` {
        @Test
        func `the client sends a whole request with the token as bearer and the version header`() async throws {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return HTTP.Router.Response(status: .ok, headers: [], content: #"{"customer":{"id":"C1","given_name":"Ada"}}"#.utf8.map(Byte.init(bitPattern:)))
            }
            let client = try Square.client(token: "token", over: network)
            let reply = try await Square.Path(Square.API(over: client)).customers.create(givenName: "Ada")
            let request = try #require(asked.withLock { $0.first })

            #expect(reply.customer?.givenName == "Ada")
            #expect(request.method == .post)
            #expect(request.target.reference == "https://connect.squareup.com/v2/customers")
            #expect(request.headers[.authorization].map(\.text) == ["Bearer token"])
            #expect(request.headers[Square.Version.field].map(\.text) == ["2026-12-16"])
            #expect(request.headers[.contentType].map(\.text) == ["application/json"])
            #expect(Swift::String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self) == #"{"given_name":"Ada"}"#)
        }

        @Test
        func `a token is revoked with the application's secret`() async throws {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return HTTP.Router.Response(status: .ok, headers: [], content: #"{"success":true}"#.utf8.map(Byte.init(bitPattern:)))
            }
            let client = try Square.client(secret: "secret", at: .init(unchecked: Square.sandbox()), over: network)
            _ = try await Square.Path(Square.API(over: client)).oauth2.revoke.create(clientId: "app", accessToken: "token")
            let request = try #require(asked.withLock { $0.first })

            #expect(request.target.reference == "https://connect.squareupsandbox.com/oauth2/revoke")
            #expect(request.headers[.authorization].map(\.text) == ["Client secret"])
        }
    }
#endif
