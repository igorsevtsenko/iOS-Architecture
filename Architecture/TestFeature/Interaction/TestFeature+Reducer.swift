extension TestFeaturePresenter {
    
    enum Reducer {
        
        @MainActor
        static func reduce(state: TestFeaturePresenter.State, event: TestFeaturePresenter.Event) -> TestFeaturePresenter.State {
            var state = state
            switch event {
            case .didChangeInput(let input):
                state.input = input
                
            case .didChangeRoutingToFeature2(let isRouting):
                state.isRoutingToFeature2 = isRouting
            }
            return state
        }
    }
}
