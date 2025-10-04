//
//  SplashView.swift
//  NeoCafe Client
//

import UIKit
import SnapKit

class SplashView: UIView {
    private let contentStackView: UIStackView = {
        let stackView = UIStackView()
        stackView.axis = .vertical
        stackView.spacing = 12
        stackView.alignment = .center
        stackView.translatesAutoresizingMaskIntoConstraints = false
        return stackView
    }()

    private let logoImage: UIImageView = {
        let image = UIImageView(image: UIImage(named: "EchoLogo"))
        image.contentMode = .scaleAspectFit

        return image
    }()

    private let titleLabel: UILabel = {
        let label = UILabel()
        label.text = "ECHO"
        label.font = UIFont.systemFont(ofSize: 48, weight: .bold)
        label.textColor = .white
        label.textAlignment = .center

        return label

    }()

    private let subtitleLabel: UILabel = {
        let label = UILabel()
        label.text = "Connect through music taste"
        label.font = UIFont.systemFont(ofSize: 20, weight: .semibold)
        label.textColor = .white
        label.textAlignment = .center

        return label
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        backgroundColor = UIColor(red: 0.25, green: 0.12, blue: 0.58, alpha: 1.00)
        addSubviews()
        setupConstraints()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    func addSubviews(){
        addSubview(contentStackView)
        contentStackView.addArrangedSubview(logoImage)
        contentStackView.addArrangedSubview(titleLabel)
        contentStackView.addArrangedSubview(subtitleLabel)
    }

    func setupConstraints(){

        contentStackView.snp.makeConstraints { make in
            make.center.equalToSuperview()
            make.leading.equalToSuperview().offset(40)
            make.trailing.equalToSuperview().inset(40)
        }

    }

}
