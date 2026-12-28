public import HTTP
public import HTTP_Router_Interface
public import Interface

extension SquareContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Labor: Labor.Interface, Sendable {
        public protocol Interface {
            var breakTypes: SquareContracts2.Labor.BreakTypes { get }
            var employeeWages: SquareContracts2.Labor.EmployeeWages { get }
            var scheduledShifts: SquareContracts2.Labor.ScheduledShifts { get }
            var shifts: SquareContracts2.Labor.Shifts { get }
            var teamMemberWages: SquareContracts2.Labor.TeamMemberWages { get }
            var timecards: SquareContracts2.Labor.Timecards { get }
            var workweekConfigs: SquareContracts2.Labor.WorkweekConfigs { get }
        }
    }
}

extension SquareContracts2.Labor: HTTP.Interface {}
