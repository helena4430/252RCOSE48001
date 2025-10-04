//
//  LoginView.swift
//  Echo
//

import Foundation
import UIKit
import SnapKit


final class LoginView: UIView {

    let contentStackView: UIStackView = {
        let stackView = UIStackView()
        stackView.axis = .vertical
        stackView.spacing = 12
        stackView.alignment = .leading
        stackView.translatesAutoresizingMaskIntoConstraints = false
        return stackView
    }()

    let logoImageView: UIImageView = {
        //        let imageView = UIImageView(image: UIImage(named: "EchoLogo"))
        let image = UIImage(systemName: "waveform")?.withTintColor(.white, renderingMode: .alwaysOriginal)
        let imageView = UIImageView(image: image)
        imageView.contentMode = .scaleAspectFit
        imageView.snp.makeConstraints { make in
            make.height.equalTo(80)
            make.width.equalTo(50)

        }
        return imageView
    }()

    let titleLabel: UILabel = {
        let label = UILabel()
        label.text = "Echo"
        label.font = UIFont.systemFont(ofSize: 48, weight: .bold)
        label.textColor = .white
        label.textAlignment = .left
        return label
    }()

    let subtitleLabel: UILabel = {
        let label = UILabel()
        label.text = "Connect through music taste"
        label.font = UIFont.systemFont(ofSize: 20, weight: .semibold)
        label.textColor = .white
        label.textAlignment = .left
        return label
    }()

    lazy var loginWithSpotifyButton: SpotifyButton = {
        let button = SpotifyButton(type: .system)
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()

    let requiredInfoLabel: UILabel = {
        let label = UILabel()
        label.text = "Spotify account required"
        label.font = UIFont.systemFont(ofSize: 14)
        label.textColor = .lightGray
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    // MARK: - Initializers

    override init(frame: CGRect) {
        super.init(frame: frame)
        setProperties()
        addSubviews()
        setupConstraints()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}


// MARK: - BaseContentView

extension LoginView: BaseContentView {

    func setProperties() {
        backgroundColor = UIColor(red: 99/255, green: 35/255, blue: 188/255, alpha: 1.00)
    }

    func addSubviews() {
        addSubview(contentStackView)
        contentStackView.addArrangedSubview(logoImageView)
        contentStackView.addArrangedSubview(titleLabel)
        contentStackView.addArrangedSubview(subtitleLabel)

        addSubview(loginWithSpotifyButton)
        addSubview(requiredInfoLabel)
    }

    func setupConstraints() {
        contentStackView.snp.makeConstraints { make in
            make.top.equalToSuperview().offset(224)
            make.leading.equalToSuperview().offset(40)
            make.trailing.equalToSuperview().inset(40)

        }

        loginWithSpotifyButton.snp.makeConstraints { make in
            make.top.equalTo(contentStackView.snp.bottom).offset(110)
            make.leading.trailing.equalTo(contentStackView)
            make.height.equalTo(35)
        }

        requiredInfoLabel.snp.makeConstraints { make in
            make.top.equalTo(loginWithSpotifyButton.snp.bottom).offset(16)
            make.centerX.equalToSuperview()
        }
    }
}

//#Preview {
//    LoginView()
//}
