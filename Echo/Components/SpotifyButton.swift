//
//  SpotifyButton.swift
//  Echo
//

import UIKit

final class SpotifyButton: UIButton {

    override init(frame: CGRect) {
        super.init(frame: frame)
        configure()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func configure() {
        var config = UIButton.Configuration.filled()

        config.image = UIImage(named: "SpotifyLogo")
        config.imagePadding = 12
        config.imagePlacement = .leading

        var titleContainer = AttributeContainer()
        titleContainer.font = UIFont.systemFont(ofSize: 16, weight: .semibold)
        config.attributedTitle = AttributedString("Continue with Spotify", attributes: titleContainer)

        config.baseBackgroundColor = UIColor(red: 0.12, green: 0.84, blue: 0.37, alpha: 1.00)
        config.baseForegroundColor = .white

        config.cornerStyle = .capsule
        config.contentInsets = NSDirectionalEdgeInsets(top: 14, leading: 20, bottom: 14, trailing: 20)

        self.configuration = config

        self.layer.shadowColor = UIColor.black.cgColor
        self.layer.shadowOffset = CGSize(width: 0, height: 2)
        self.layer.shadowRadius = 4
        self.layer.shadowOpacity = 0.1
    }
}
