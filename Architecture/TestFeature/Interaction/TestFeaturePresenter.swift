import Combine

final class TestFeaturePresenter: Presenter<TestFeaturePresenter.State, TestFeaturePresenter.Action> {

    private let events = PassthroughSubject<TestFeaturePresenter.Event, Never>()
    
    init(reducer: @escaping @MainActor (State, Event) -> State = Reducer.reduce) {
        super.init(
            initial: .init(),
            dataEvents: events,
            reducer: reducer
        )
    }
    
    override func send(_ action: Action) {
        switch action {
        case .changeInput(let input):
            events.send(.didChangeInput(input))
            
        case .openFeature2:
            events.send(.didChangeRoutingToFeature2(true))
            
        case .closeFeature2:
            events.send(.didChangeRoutingToFeature2(false))
        }
    }
}
