public import JSON
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateDisputeEvidenceFileRequest: Hashable, Sendable, JSON.Coded {
        public var idempotencyKey: String
        public var evidenceType: Square.CreateDisputeEvidenceFileRequest.EvidenceType?
        public var contentType: String?

        public init(idempotencyKey: String, evidenceType: Square.CreateDisputeEvidenceFileRequest.EvidenceType? = nil, contentType: String? = nil) {
            self.idempotencyKey = idempotencyKey
            self.evidenceType = evidenceType
            self.contentType = contentType
        }
    }
}

extension Square.CreateDisputeEvidenceFileRequest.EvidenceType {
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

extension Square.CreateDisputeEvidenceFileRequest {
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
