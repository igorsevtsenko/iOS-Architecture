import Foundation

public final class TestReducer<State, Event> {

    private var events = [Event]()

    public init() {}

    @MainActor
    public func reduce(state: State, event: Event) -> State {
        events.append(event)
        return state
    }

    public func collectEvents() async -> [Event] {
        try? await Task.sleep(for: .seconds(0.1))
        return events
    }
}
