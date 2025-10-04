//
//  SplashViewModel.swift
//  NeoCafe Client
//

import Foundation

protocol SplashViewModelProtocol {
    var onLoginNavigate: EmptyCompletion? { get set }
    func toLoginNavigate()
}

final class SplashViewModel: SplashViewModelProtocol {
    var onLoginNavigate: EmptyCompletion?

    func toLoginNavigate() {
        DispatchQueue.main.asyncAfter(deadline: DispatchTime.now() + .seconds(5)) {
            self.onLoginNavigate?()
        }
    }
}
