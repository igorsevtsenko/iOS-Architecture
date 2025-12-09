import Testing

@testable import Architecture

@MainActor
struct TestFeatureReducerTests {

    @Test(
        arguments: zip(
            [
                TestFeaturePresenter.Event.didChangeInput("1234"),
                .didChangeRoutingToFeature2(true),
                .didChangeRoutingToFeature2(false),
            ],
            [
                TestFeaturePresenter.State(input: "1234", isRoutingToFeature2: false),
                .init(input: "", isRoutingToFeature2: true),
                .init(input: "", isRoutingToFeature2: false),
            ]
        )
    )
    func reduce(event: TestFeaturePresenter.Event, expectedState: TestFeaturePresenter.State) {
        let result = TestFeaturePresenter.Reducer.reduce(state: .init(), event: event)
        #expect(result == expectedState)
    }

}
