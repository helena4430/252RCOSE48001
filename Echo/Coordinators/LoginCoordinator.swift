//
//  AuthenticationCoordinator.swift
//  NeoCafe Client
//

import UIKit
//import Moya

final class LoginCoordinator: BaseCoordinator {

    var onMainNavigate: EmptyCompletion?

    lazy var startController: UIViewController = {
//        let provider = MoyaProvider<UserAPI>()
        let viewModel = LoginViewModel()
        viewModel.onMainNavigate = onMainNavigate
        let viewController = LoginViewController(viewModel: viewModel)
        router.setRootModule(viewController, hideBar: true)
        return viewController
    }()

    override var toPresent: UIViewController {
        startController
    }

    deinit {
        onMainNavigate = nil
    }
}
