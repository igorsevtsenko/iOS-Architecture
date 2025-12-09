import Testing
@testable import Architecture

@MainActor
struct TestFeatureTests {
    
    private let reducer = TestReducer<TestFeaturePresenter.State, TestFeaturePresenter.Event>()
    private let presenter: TestFeaturePresenter
    
    init() {
        self.presenter = TestFeaturePresenter(reducer: reducer.reduce)
    }

    @Test(
        arguments: zip(
            [
                TestFeaturePresenter.Action.changeInput("1234"),
                .openFeature2,
                .closeFeature2,
            ],
            [
                [TestFeaturePresenter.Event.didChangeInput("1234")],
                [.didChangeRoutingToFeature2(true)],
                [.didChangeRoutingToFeature2(false)],
            ]
        )
    )
    func send(action: TestFeaturePresenter.Action, expectedEvents: [TestFeaturePresenter.Event]) async throws {
        presenter.send(action)
        let events = await reducer.collectEvents()
        #expect(events == expectedEvents)
    }

}
