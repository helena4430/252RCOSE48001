//
//  ApplicationCoordinator.swift
//  NeoCafe Client
//

import UIKit

typealias LaunchOptions = [UIApplication.LaunchOptionsKey: Any]

final class ApplicationCoordinator: BaseCoordinator {

    private let window: UIWindow

    init(window: UIWindow, router: Router = RouterImpl()) {
        self.window = window
        super.init(router: router)
        window.rootViewController = router.navigationController
        window.makeKeyAndVisible()
    }

    override func start() {
        performSplashFlow()
    }

    private func performSplashFlow() {
        let splashCoordinator = InitializationCoordinator(router: router)
        addChild(splashCoordinator)
        splashCoordinator.start()

        splashCoordinator.onLoginNavigate = { [weak self, weak splashCoordinator] in
            self?.removeChild(splashCoordinator)
            self?.performLoginFlow()
        }
        router.setRootModule(splashCoordinator, hideBar: true)
    }

    private func performLoginFlow() {
        let loginCoordinator = LoginCoordinator(router: router)
        addChild(loginCoordinator)
        loginCoordinator.start()

        loginCoordinator.onMainNavigate = { [weak self, weak loginCoordinator] in
            self?.removeChild(loginCoordinator)
            self?.performProfileFlow()
        }
        router.setRootModule(loginCoordinator, hideBar: true)
    }

    private func performProfileFlow() {
        let profileCoordinator = ProfileCoordinator(router: router)
        addChild(profileCoordinator)
        profileCoordinator.start()
        // Here you could handle logout, for example:
        // profileCoordinator.onLogout = { ... }
        router.setRootModule(profileCoordinator, hideBar: true)
    }
    //
    //    private func setupColors() {
    //        window.tintColor = .white
    //    }
}
