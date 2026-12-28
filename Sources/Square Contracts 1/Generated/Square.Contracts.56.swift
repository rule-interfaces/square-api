public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Square_Types
public import Square_Types_1
public import Square_Types_2

extension SquareContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Disputes: Disputes.Interface, Sendable {
        public protocol Interface {
            var evidence: SquareContracts1.Disputes.Evidence { get }
            func list(_ query: SquareContracts1.Disputes.Request.ListQuery) async throws(Square.Failure) -> Square.ListDisputesResponse
            func get(disputeId: String) async throws(Square.Failure) -> Square.RetrieveDisputeResponse
            func accept(disputeId: String) async throws(Square.Failure) -> Square.AcceptDisputeResponse
            func evidenceFiles(disputeId: String, _ request: SquareContracts1.Disputes.Request.EvidenceFiles) async throws(Square.Failure) -> Square.CreateDisputeEvidenceFileResponse
            func evidenceText(disputeId: String, _ request: SquareContracts1.Disputes.Request.EvidenceText) async throws(Square.Failure) -> Square.CreateDisputeEvidenceTextResponse
            func submitEvidence(disputeId: String) async throws(Square.Failure) -> Square.SubmitEvidenceResponse
        }
    }
}

extension SquareContracts1.Disputes: HTTP.Interface {}

extension SquareContracts1.Disputes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/disputes"
        HTTP.Query.form(SquareContracts1.Disputes.Request.ListQuery.self)
    }
}

extension SquareContracts1.Disputes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/disputes"
        \.disputeId
    }
}

extension SquareContracts1.Disputes.Accept: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/disputes"
        \.disputeId
        "accept"
    }
}

extension SquareContracts1.Disputes.EvidenceFiles: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/disputes"
        \.disputeId
        "evidence-files"
        HTTP.Body.multipart(SquareContracts1.Disputes.Request.EvidenceFiles.self)
    }
}

extension SquareContracts1.Disputes.EvidenceText: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/disputes"
        \.disputeId
        "evidence-text"
        HTTP.Body.json(SquareContracts1.Disputes.Request.EvidenceText.self)
    }
}

extension SquareContracts1.Disputes.SubmitEvidence: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/disputes"
        \.disputeId
        "submit-evidence"
    }
}

extension SquareContracts1.Disputes {
    public enum Request {}
}

extension SquareContracts1.Disputes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var cursor: String?
        public var states: SquareContracts1.Disputes.Request.ListQuery.States?
        public var locationId: String?

        public init(cursor: String? = nil, states: SquareContracts1.Disputes.Request.ListQuery.States? = nil, locationId: String? = nil) {
            self.cursor = cursor
            self.states = states
            self.locationId = locationId
        }
    }
}

extension SquareContracts1.Disputes.Request {
    public struct EvidenceFiles: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var imageFile: HTTP.Body.Multipart.File?
        public var request: Square.Encoded<Square.CreateDisputeEvidenceFileRequest>?

        public init(imageFile: HTTP.Body.Multipart.File? = nil, request: Square.Encoded<Square.CreateDisputeEvidenceFileRequest>? = nil) {
            self.imageFile = imageFile
            self.request = request
        }
    }
}

extension SquareContracts1.Disputes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EvidenceText: Hashable, Sendable, JSON.Coded {
        public var idempotencyKey: String
        public var evidenceText: String
        public var evidenceType: SquareContracts1.Disputes.Request.EvidenceText.EvidenceType?

        public init(idempotencyKey: String, evidenceText: String, evidenceType: SquareContracts1.Disputes.Request.EvidenceText.EvidenceType? = nil) {
            self.idempotencyKey = idempotencyKey
            self.evidenceText = evidenceText
            self.evidenceType = evidenceType
        }
    }
}

extension SquareContracts1.Disputes.Request.ListQuery.States {
    public var description: String { rawValue }
}

extension SquareContracts1.Disputes.Request.ListQuery {
    public enum States: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inquiryEvidenceRequired = "INQUIRY_EVIDENCE_REQUIRED"
        case inquiryProcessing = "INQUIRY_PROCESSING"
        case inquiryClosed = "INQUIRY_CLOSED"
        case evidenceRequired = "EVIDENCE_REQUIRED"
        case processing = "PROCESSING"
        case won = "WON"
        case lost = "LOST"
        case accepted = "ACCEPTED"
    }
}

extension SquareContracts1.Disputes.Request.EvidenceFiles {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(imageFile: files["image_file"]?.first, request: values.request)
    }

    public var values: Values { .init(request: request) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["image_file"] = imageFile.map { [$0] }
        return parts
    }

    public static var contentTypes: [String: String] { ["request": "application/json"] }
}

extension SquareContracts1.Disputes.Request.EvidenceFiles {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var request: Square.Encoded<Square.CreateDisputeEvidenceFileRequest>?

        public init(request: Square.Encoded<Square.CreateDisputeEvidenceFileRequest>? = nil) {
            self.request = request
        }
    }
}

extension SquareContracts1.Disputes.Request.EvidenceText.EvidenceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GENERIC_EVIDENCE": .genericEvidence
            case "ONLINE_OR_APP_ACCESS_LOG": .onlineOrAppAccessLog
            case "AUTHORIZATION_DOCUMENTATION": .authorizationDocumentation
            case "CANCELLATION_OR_REFUND_DOCUMENTATION": .cancellationOrRefundDocumentation
            case "CARDHOLDER_COMMUNICATION": .cardholderCommunication
            case "CARDHOLDER_INFORMATION": .cardholderInformation
            case "PURCHASE_ACKNOWLEDGEMENT": .purchaseAcknowledgement
            case "DUPLICATE_CHARGE_DOCUMENTATION": .duplicateChargeDocumentation
            case "PRODUCT_OR_SERVICE_DESCRIPTION": .productOrServiceDescription
            case "RECEIPT": .receipt
            case "SERVICE_RECEIVED_DOCUMENTATION": .serviceReceivedDocumentation
            case "PROOF_OF_DELIVERY_DOCUMENTATION": .proofOfDeliveryDocumentation
            case "RELATED_TRANSACTION_DOCUMENTATION": .relatedTransactionDocumentation
            case "REBUTTAL_EXPLANATION": .rebuttalExplanation
            case "TRACKING_NUMBER": .trackingNumber
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .genericEvidence: "GENERIC_EVIDENCE"
        case .onlineOrAppAccessLog: "ONLINE_OR_APP_ACCESS_LOG"
        case .authorizationDocumentation: "AUTHORIZATION_DOCUMENTATION"
        case .cancellationOrRefundDocumentation: "CANCELLATION_OR_REFUND_DOCUMENTATION"
        case .cardholderCommunication: "CARDHOLDER_COMMUNICATION"
        case .cardholderInformation: "CARDHOLDER_INFORMATION"
        case .purchaseAcknowledgement: "PURCHASE_ACKNOWLEDGEMENT"
        case .duplicateChargeDocumentation: "DUPLICATE_CHARGE_DOCUMENTATION"
        case .productOrServiceDescription: "PRODUCT_OR_SERVICE_DESCRIPTION"
        case .receipt: "RECEIPT"
        case .serviceReceivedDocumentation: "SERVICE_RECEIVED_DOCUMENTATION"
        case .proofOfDeliveryDocumentation: "PROOF_OF_DELIVERY_DOCUMENTATION"
        case .relatedTransactionDocumentation: "RELATED_TRANSACTION_DOCUMENTATION"
        case .rebuttalExplanation: "REBUTTAL_EXPLANATION"
        case .trackingNumber: "TRACKING_NUMBER"
        case .other(let value): value
        }
    }
}

extension SquareContracts1.Disputes.Request.EvidenceText {
    public enum EvidenceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case genericEvidence
        case onlineOrAppAccessLog
        case authorizationDocumentation
        case cancellationOrRefundDocumentation
        case cardholderCommunication
        case cardholderInformation
        case purchaseAcknowledgement
        case duplicateChargeDocumentation
        case productOrServiceDescription
        case receipt
        case serviceReceivedDocumentation
        case proofOfDeliveryDocumentation
        case relatedTransactionDocumentation
        case rebuttalExplanation
        case trackingNumber
        case other(String)
    }
}
