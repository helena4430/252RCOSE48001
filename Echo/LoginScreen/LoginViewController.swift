//
//  ViewController.swift
//  Echo
//

import UIKit
import SwiftUI
//import Moya

class LoginViewController: BaseViewController<LoginViewModel, LoginView> {
    override func viewDidLoad() {
        super.viewDidLoad()
        addTargets()
    }

    private func addTargets() {
        contentView.loginWithSpotifyButton.addTarget(self, action: #selector(loginButtonTapped), for: .touchUpInside)
    }

    @objc private func loginButtonTapped() {
        viewModel.loginButtonTapped()
    }

//    @objc private func getCodeButtonTapped() {
        //        guard let username = contentView.loginTextField.text, !username.isEmpty,
        //              let password = contentView.passwordTextField.text, !password.isEmpty else {
        //            return
        //        }
        //
        //        viewModel.requestConfirmationCode(username: username, password: password)
//    }
}
