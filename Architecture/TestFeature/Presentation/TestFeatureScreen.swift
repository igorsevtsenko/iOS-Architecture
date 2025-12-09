import SwiftUI

enum Routing {
    case feature2
}

struct TestFeatureScreen<RoutingView: View>: View {

    @StateObject var presenter: Presenter<TestFeaturePresenter.State, TestFeaturePresenter.Action>
    @ViewBuilder var view: (Routing) -> RoutingView

    var body: some View {
        TextField(
            "Input",
            text: Binding(
                get: { presenter.state.input },
                set: { presenter.send(.changeInput($0)) }
            )
        )
        .navigationDestination(
            isPresented: Binding(
                get: { presenter.state.isRoutingToFeature2 },
                set: { _ in presenter.send(.closeFeature2) }
            )
        ) {
            view(.feature2)
        }
    }
}


#Preview("Empty Input") {
    TestFeatureScreen(
        presenter: .init(constantState: .init(input: "")),
        view: { _ in }
    )
}


#Preview("Input") {
    TestFeatureScreen(
        presenter: .init(constantState: .init(input: "My password is 1234")),
        view: { _ in }
    )
}
