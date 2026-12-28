public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Customer: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var givenName: String?
        public var familyName: String?
        public var nickname: String?
        public var companyName: String?
        public var emailAddress: String?
        public var address: Square.Address?
        public var phoneNumber: String?
        public var birthday: String?
        public var referenceId: String?
        public var note: String?
        public var preferences: Square.CustomerPreferences?
        public var creationSource: Square.Customer.CreationSource?
        public var groupIds: [String]?
        public var segmentIds: [String]?
        public var version: Int64?
        public var taxIds: Square.CustomerTaxIds?

        public init(
            id: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            givenName: String? = nil,
            familyName: String? = nil,
            nickname: String? = nil,
            companyName: String? = nil,
            emailAddress: String? = nil,
            address: Square.Address? = nil,
            phoneNumber: String? = nil,
            birthday: String? = nil,
            referenceId: String? = nil,
            note: String? = nil,
            preferences: Square.CustomerPreferences? = nil,
            creationSource: Square.Customer.CreationSource? = nil,
            groupIds: [String]? = nil,
            segmentIds: [String]? = nil,
            version: Int64? = nil,
            taxIds: Square.CustomerTaxIds? = nil
        ) {
            self.id = id
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.givenName = givenName
            self.familyName = familyName
            self.nickname = nickname
            self.companyName = companyName
            self.emailAddress = emailAddress
            self.address = address
            self.phoneNumber = phoneNumber
            self.birthday = birthday
            self.referenceId = referenceId
            self.note = note
            self.preferences = preferences
            self.creationSource = creationSource
            self.groupIds = groupIds
            self.segmentIds = segmentIds
            self.version = version
            self.taxIds = taxIds
        }
    }
}

extension Square.Customer.CreationSource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OTHER": .other
            case "APPOINTMENTS": .appointments
            case "COUPON": .coupon
            case "DELETION_RECOVERY": .deletionRecovery
            case "DIRECTORY": .directory
            case "EGIFTING": .egifting
            case "EMAIL_COLLECTION": .emailCollection
            case "FEEDBACK": .feedback
            case "IMPORT": .`import`
            case "INVOICES": .invoices
            case "LOYALTY": .loyalty
            case "MARKETING": .marketing
            case "MERGE": .merge
            case "ONLINE_STORE": .onlineStore
            case "INSTANT_PROFILE": .instantProfile
            case "TERMINAL": .terminal
            case "THIRD_PARTY": .thirdParty
            case "THIRD_PARTY_IMPORT": .thirdPartyImport
            case "UNMERGE_RECOVERY": .unmergeRecovery
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .other: "OTHER"
        case .appointments: "APPOINTMENTS"
        case .coupon: "COUPON"
        case .deletionRecovery: "DELETION_RECOVERY"
        case .directory: "DIRECTORY"
        case .egifting: "EGIFTING"
        case .emailCollection: "EMAIL_COLLECTION"
        case .feedback: "FEEDBACK"
        case .`import`: "IMPORT"
        case .invoices: "INVOICES"
        case .loyalty: "LOYALTY"
        case .marketing: "MARKETING"
        case .merge: "MERGE"
        case .onlineStore: "ONLINE_STORE"
        case .instantProfile: "INSTANT_PROFILE"
        case .terminal: "TERMINAL"
        case .thirdParty: "THIRD_PARTY"
        case .thirdPartyImport: "THIRD_PARTY_IMPORT"
        case .unmergeRecovery: "UNMERGE_RECOVERY"
        case .otherValue(let value): value
        }
    }
}

extension Square.Customer {
    public enum CreationSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case other
        case appointments
        case coupon
        case deletionRecovery
        case directory
        case egifting
        case emailCollection
        case feedback
        case `import`
        case invoices
        case loyalty
        case marketing
        case merge
        case onlineStore
        case instantProfile
        case terminal
        case thirdParty
        case thirdPartyImport
        case unmergeRecovery
        case otherValue(String)
    }
}
