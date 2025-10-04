//
//  ProfileCoordinator.swift
//  Echo
//

import UIKit

final class ProfileCoordinator: BaseCoordinator {
    var onLogout: (() -> Void)?

    lazy var startController: UIViewController = {
//        let provider = MoyaProvider<UserAPI>()
        let viewModel = ProfileViewModel()
//        viewModel.onMainNavigate = onMainNavigate
        let viewController = ProfileViewController(viewModel: viewModel)
        router.setRootModule(viewController, hideBar: true)
        return viewController
    }()

    override var toPresent: UIViewController {
        startController
    }

    deinit {
        onLogout = nil
    }
}
