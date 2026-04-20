//
//  CustomModalView.swift
//  CrazyGold
//
//  Created by Hades on 2026/3/16.
//

import UIKit

class CustomModalView: UIView {

    private let containerView = UIView()
    private let titleLabel = UILabel()
    private let messageLabel = UILabel()
    private let buttonStackView = UIStackView()

    var onDismiss: (() -> Void)?

    init(title: String, message: String) {
        super.init(frame: .zero)
        setupView(title: title, message: message)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func setupView(title: String, message: String) {
        backgroundColor = UIColor.black.withAlphaComponent(0.6)

        containerView.backgroundColor = .white
        containerView.layer.cornerRadius = ArcaneConstants.LayoutDimensions.modalCornerRadius
        containerView.layer.shadowColor = UIColor.black.cgColor
        containerView.layer.shadowOpacity = 0.3
        containerView.layer.shadowOffset = CGSize(width: 0, height: 10)
        containerView.layer.shadowRadius = 20
        containerView.translatesAutoresizingMaskIntoConstraints = false
        addSubview(containerView)

        titleLabel.text = title
        titleLabel.font = UIFont.systemFont(ofSize: 28, weight: .bold)
        titleLabel.textAlignment = .center
        titleLabel.textColor = UIColor(hexString: ArcaneConstants.ChromaticScheme.primaryGradientStart)
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        containerView.addSubview(titleLabel)

        messageLabel.text = message
        messageLabel.font = UIFont.systemFont(ofSize: 18, weight: .medium)
        messageLabel.textAlignment = .center
        messageLabel.textColor = .darkGray
        messageLabel.numberOfLines = 0
        messageLabel.translatesAutoresizingMaskIntoConstraints = false
        containerView.addSubview(messageLabel)

        buttonStackView.axis = .vertical
        buttonStackView.spacing = 12
        buttonStackView.distribution = .fillEqually
        buttonStackView.translatesAutoresizingMaskIntoConstraints = false
        containerView.addSubview(buttonStackView)

        NSLayoutConstraint.activate([
            containerView.centerXAnchor.constraint(equalTo: centerXAnchor),
            containerView.centerYAnchor.constraint(equalTo: centerYAnchor),
            containerView.widthAnchor.constraint(equalToConstant: 320),

            titleLabel.topAnchor.constraint(equalTo: containerView.topAnchor, constant: 30),
            titleLabel.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: 20),
            titleLabel.trailingAnchor.constraint(equalTo: containerView.trailingAnchor, constant: -20),

            messageLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 16),
            messageLabel.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: 20),
            messageLabel.trailingAnchor.constraint(equalTo: containerView.trailingAnchor, constant: -20),

            buttonStackView.topAnchor.constraint(equalTo: messageLabel.bottomAnchor, constant: 24),
            buttonStackView.leadingAnchor.constraint(equalTo: containerView.leadingAnchor, constant: 20),
            buttonStackView.trailingAnchor.constraint(equalTo: containerView.trailingAnchor, constant: -20),
            buttonStackView.bottomAnchor.constraint(equalTo: containerView.bottomAnchor, constant: -30),
            buttonStackView.heightAnchor.constraint(greaterThanOrEqualToConstant: 56)
        ])
    }

    func addButton(title: String, style: ButtonStyle = .primary, action: @escaping () -> Void) {
        let button = GradientButton(title: title, style: style)
        button.onTap = { [weak self] in
            action()
            self?.dismiss()
        }
        buttonStackView.addArrangedSubview(button)
    }

    func show(in view: UIView) {
        frame = view.bounds
        alpha = 0
        view.addSubview(self)

        containerView.transform = CGAffineTransform(scaleX: 0.8, y: 0.8)

        UIView.animate(withDuration: 0.3, delay: 0, usingSpringWithDamping: 0.8, initialSpringVelocity: 0, options: .curveEaseOut) {
            self.alpha = 1
            self.containerView.transform = .identity
        }
    }

    func dismiss() {
        UIView.animate(withDuration: 0.2, animations: {
            self.alpha = 0
            self.containerView.transform = CGAffineTransform(scaleX: 0.8, y: 0.8)
        }) { _ in
            self.removeFromSuperview()
            self.onDismiss?()
        }
    }
}

enum ButtonStyle {
    case primary
    case secondary
    case danger
}

class GradientButton: UIView {

    private let button = UIButton(type: .system)
    private let gradientLayer = CAGradientLayer()
    var onTap: (() -> Void)?

    init(title: String, style: ButtonStyle) {
        super.init(frame: .zero)
        setupButton(title: title, style: style)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func setupButton(title: String, style: ButtonStyle) {
        layer.cornerRadius = ArcaneConstants.LayoutDimensions.buttonCornerRadius
        layer.masksToBounds = true

        let colors: [CGColor]
        switch style {
        case .primary:
            colors = [
                UIColor(hexString: ArcaneConstants.ChromaticScheme.primaryGradientStart).cgColor,
                UIColor(hexString: ArcaneConstants.ChromaticScheme.primaryGradientEnd).cgColor
            ]
        case .secondary:
            colors = [
                UIColor(hexString: ArcaneConstants.ChromaticScheme.secondaryGradientStart).cgColor,
                UIColor(hexString: ArcaneConstants.ChromaticScheme.secondaryGradientEnd).cgColor
            ]
        case .danger:
            colors = [
                UIColor(hexString: ArcaneConstants.ChromaticScheme.dangerColor).cgColor,
                UIColor(hexString: "#FF6B9D").cgColor
            ]
        }

        gradientLayer.colors = colors
        gradientLayer.startPoint = CGPoint(x: 0, y: 0.5)
        gradientLayer.endPoint = CGPoint(x: 1, y: 0.5)
        layer.insertSublayer(gradientLayer, at: 0)

        button.setTitle(title, for: .normal)
        button.setTitleColor(.white, for: .normal)
        button.titleLabel?.font = UIFont.systemFont(ofSize: 18, weight: .semibold)
        button.addTarget(self, action: #selector(buttonTapped), for: .touchUpInside)
        button.translatesAutoresizingMaskIntoConstraints = false
        addSubview(button)

        NSLayoutConstraint.activate([
            button.topAnchor.constraint(equalTo: topAnchor),
            button.leadingAnchor.constraint(equalTo: leadingAnchor),
            button.trailingAnchor.constraint(equalTo: trailingAnchor),
            button.bottomAnchor.constraint(equalTo: bottomAnchor),
            button.heightAnchor.constraint(equalToConstant: ArcaneConstants.LayoutDimensions.buttonHeight)
        ])
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        gradientLayer.frame = bounds
    }

    @objc private func buttonTapped() {
        animateTap()
        onTap?()
    }

    private func animateTap() {
        UIView.animate(withDuration: 0.1, animations: {
            self.transform = CGAffineTransform(scaleX: 0.95, y: 0.95)
        }) { _ in
            UIView.animate(withDuration: 0.1) {
                self.transform = .identity
            }
        }
    }
}
