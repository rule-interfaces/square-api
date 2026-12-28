public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DisputeEvidence: Hashable, Sendable, JSON.Coded {
        public var evidenceId: String?
        public var id: String?
        public var disputeId: String?
        public var evidenceFile: Square.DisputeEvidenceFile?
        public var evidenceText: String?
        public var uploadedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var evidenceType: Square.DisputeEvidence.EvidenceType?

        public init(
            evidenceId: String? = nil,
            id: String? = nil,
            disputeId: String? = nil,
            evidenceFile: Square.DisputeEvidenceFile? = nil,
            evidenceText: String? = nil,
            uploadedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            evidenceType: Square.DisputeEvidence.EvidenceType? = nil
        ) {
            self.evidenceId = evidenceId
            self.id = id
            self.disputeId = disputeId
            self.evidenceFile = evidenceFile
            self.evidenceText = evidenceText
            self.uploadedAt = uploadedAt
            self.evidenceType = evidenceType
        }
    }
}

extension Square.DisputeEvidence.EvidenceType {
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

extension Square.DisputeEvidence {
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
