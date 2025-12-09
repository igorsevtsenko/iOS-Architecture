import Combine
import Foundation

@MainActor
open class Presenter<State, Action>: ObservableObject {

    @Published public private(set) var state: State

    private var cancellables = Set<AnyCancellable>()

    public init<Event, EventPublisher: Publisher>(
        initial: State,
        dataEvents: EventPublisher,
        reducer: @escaping @MainActor (State, Event) -> State
    ) where EventPublisher.Output == Event, EventPublisher.Failure == Never {
        state = initial
        dataEvents
            .scan(initial, reducer)
            .prepend(initial)
            .sink(receiveValue: { [weak self] in self?.state = $0 })
            .store(in: &cancellables)
    }

    public init(constantState: State) {
        state = constantState
    }

    open func send(_ action: Action) {}
}
