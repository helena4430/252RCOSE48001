//
//  LoginViewModel.swift
//  Echo
//

import Foundation
import UIKit
//import Moya

protocol LoginViewModelProtocol {
    var onMainNavigate: (() -> Void)? { get set }
    func loginButtonTapped()
}

class LoginViewModel: NSObject, LoginViewModelProtocol {
    var onMainNavigate: (() -> Void)?
    
    func loginButtonTapped() {
        print("Login button tapped in ViewModel. Navigating to profile...")
        onMainNavigate?()
    }
    
}
