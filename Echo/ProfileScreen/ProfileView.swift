//
//  ProfileView.swift
//  Echo
//

import Foundation
import UIKit
import SnapKit


final class ProfileView: UIView {


    let titleLabel: UILabel = {
        let label = UILabel()
        label.text = "PROFILE"
        label.font = UIFont.systemFont(ofSize: 48, weight: .bold)
        label.textColor = .white
        label.textAlignment = .center
        return label
    }()

    let subtitleLabel: UILabel = {
        let label = UILabel()
        label.text = "Connect through music taste"
        label.font = UIFont.systemFont(ofSize: 20, weight: .semibold)
        label.textColor = .white
        label.textAlignment = .center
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

extension ProfileView: BaseContentView {

    func setProperties() {
        backgroundColor = UIColor(red: 0.25, green: 0.12, blue: 0.58, alpha: 1.00)
    }

    func addSubviews() {
        addSubview(titleLabel)
        addSubview(subtitleLabel)
    }

    func setupConstraints() {
        titleLabel.snp.makeConstraints { make in
            make.center.equalToSuperview()
            make.leading.equalToSuperview().offset(40)
        }
        subtitleLabel.snp.makeConstraints { make in
            make.top.equalTo(titleLabel.snp.bottom).offset(15)
            make.centerX.equalToSuperview()
            make.leading.equalToSuperview().offset(40)
            make.trailing.equalToSuperview().inset(40)
        }
    }
}

//#Preview {
//    ProfileView()
//}
