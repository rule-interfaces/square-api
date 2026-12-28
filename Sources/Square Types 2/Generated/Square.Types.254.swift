public import JSON
public import JSON_Macros
public import Square_Types_1

extension Square {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomerFilter: Hashable, Sendable, JSON.Coded {
        public var creationSource: Square.CustomerCreationSourceFilter?
        public var createdAt: Square.TimeRange?
        public var updatedAt: Square.TimeRange?
        public var emailAddress: Square.CustomerTextFilter?
        public var phoneNumber: Square.CustomerTextFilter?
        public var referenceId: Square.CustomerTextFilter?
        public var groupIds: Square.FilterValue?
        public var customAttribute: Square.CustomerCustomAttributeFilters?
        public var segmentIds: Square.FilterValue?

        public init(
            creationSource: Square.CustomerCreationSourceFilter? = nil,
            createdAt: Square.TimeRange? = nil,
            updatedAt: Square.TimeRange? = nil,
            emailAddress: Square.CustomerTextFilter? = nil,
            phoneNumber: Square.CustomerTextFilter? = nil,
            referenceId: Square.CustomerTextFilter? = nil,
            groupIds: Square.FilterValue? = nil,
            customAttribute: Square.CustomerCustomAttributeFilters? = nil,
            segmentIds: Square.FilterValue? = nil
        ) {
            self.creationSource = creationSource
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.emailAddress = emailAddress
            self.phoneNumber = phoneNumber
            self.referenceId = referenceId
            self.groupIds = groupIds
            self.customAttribute = customAttribute
            self.segmentIds = segmentIds
        }
    }
}
