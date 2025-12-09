extension TestFeaturePresenter {
    
    enum Event: Equatable {
        case didChangeInput(String)
        case didChangeRoutingToFeature2(Bool)
    }
}
