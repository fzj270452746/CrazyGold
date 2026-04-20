//
//  HowToPlayViewController.swift
//  CrazyGold
//
//  Created by Hades on 2026/3/16.
//

import UIKit

class HowToPlayViewController: UIViewController {

    private let scrollView = UIScrollView()
    private let contentView = UIView()
    private let closeButton = UIButton(type: .system)

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupContent()
    }

    private func setupUI() {
        view.backgroundColor = UIColor(hexString: ArcaneConstants.ChromaticScheme.backgroundGradientStart)
        addGradientBackground()

        // Setup scroll view
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        scrollView.showsVerticalScrollIndicator = true
        scrollView.alwaysBounceVertical = true
        view.addSubview(scrollView)

        // Setup content view
        contentView.translatesAutoresizingMaskIntoConstraints = false
        scrollView.addSubview(contentView)

        // Setup close button
        closeButton.translatesAutoresizingMaskIntoConstraints = false
        closeButton.setTitle("✕", for: .normal)
        closeButton.titleLabel?.font = UIFont.systemFont(ofSize: 32, weight: .bold)
        closeButton.tintColor = .white
        closeButton.addTarget(self, action: #selector(closeTapped), for: .touchUpInside)
        view.addSubview(closeButton)

        NSLayoutConstraint.activate([
            // Close button
            closeButton.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20),
            closeButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            closeButton.widthAnchor.constraint(equalToConstant: 44),
            closeButton.heightAnchor.constraint(equalToConstant: 44),

            // Scroll view
            scrollView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),

            // Content view
            contentView.topAnchor.constraint(equalTo: scrollView.topAnchor),
            contentView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
            contentView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor),
            contentView.widthAnchor.constraint(equalTo: scrollView.widthAnchor)
        ])
    }

    private func addGradientBackground() {
        let gradientLayer = CAGradientLayer()
        gradientLayer.frame = view.bounds
        gradientLayer.colors = [
            UIColor(hexString: ArcaneConstants.ChromaticScheme.backgroundGradientStart).cgColor,
            UIColor(hexString: ArcaneConstants.ChromaticScheme.backgroundGradientEnd).cgColor
        ]
        gradientLayer.startPoint = CGPoint(x: 0.5, y: 0)
        gradientLayer.endPoint = CGPoint(x: 0.5, y: 1)
        view.layer.insertSublayer(gradientLayer, at: 0)
    }

    private func setupContent() {
        var currentY: CGFloat = 80

        // Title
        let titleLabel = createLabel(text: "How to Play", fontSize: 42, weight: .bold, color: .white)
        titleLabel.textAlignment = .center
        contentView.addSubview(titleLabel)
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            titleLabel.topAnchor.constraint(equalTo: contentView.topAnchor, constant: currentY),
            titleLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            titleLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20)
        ])
        currentY += 60

        // Objective
        currentY = addSection(
            title: "OBJECTIVE",
            content: "Collect coins and avoid bombs to get the highest score!",
            startY: currentY
        )

        // Coins
        currentY = addSection(
            title: "COINS",
            content: """
            • Normal Coin: +1 point
            • Large Coin: +3 points
            • Combo Coin: +2 points (rotating)
            • Flying Coin: +2 points (moving)
            • Timed Coin: +5 points (disappears quickly)
            """,
            startY: currentY
        )

        // Bombs
        currentY = addSection(
            title: "BOMBS",
            content: """
            • Normal Bomb: Game over if tapped
            • Countdown Bomb: Explodes after 2s
            • Disguised Bomb: Looks like a coin
            • Moving Bomb: Moves around the screen
            """,
            startY: currentY
        )

        // Powerups
        currentY = addSection(
            title: "POWERUPS",
            content: """
            • Magnet: Auto-collect coins (5s)
            • Freeze: Stop moving bombs (3s)
            • Clear: Remove all bombs
            • Double: 2x score multiplier (8s)
            """,
            startY: currentY
        )

        // Streak
        currentY = addSection(
            title: "STREAK BONUS",
            content: """
            • 10 streak: +5 bonus
            • 20 streak: +10 bonus
            • 50 streak: +30 bonus
            """,
            startY: currentY
        )

        // Game Modes
        currentY = addSection(
            title: "GAME MODES",
            content: """
            • Survival: Survive as long as possible
            • Time Attack: Get highest score in 60s
            • No Bomb: Only coins, test your speed
            • Bomb Rush: Bombs everywhere!
            """,
            startY: currentY
        )

        // Set content height
        contentView.heightAnchor.constraint(equalToConstant: currentY + 40).isActive = true
    }

    private func addSection(title: String, content: String, startY: CGFloat) -> CGFloat {
        let margin: CGFloat = 20

        // Section title
        let titleLabel = createLabel(
            text: title,
            fontSize: 22,
            weight: .bold,
            color: UIColor(hexString: ArcaneConstants.ChromaticScheme.accentGradientStart)
        )
        contentView.addSubview(titleLabel)
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            titleLabel.topAnchor.constraint(equalTo: contentView.topAnchor, constant: startY),
            titleLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: margin),
            titleLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -margin)
        ])

        // Content label
        let contentLabel = createLabel(
            text: content,
            fontSize: 16,
            weight: .medium,
            color: .white
        )
        contentLabel.numberOfLines = 0
        contentView.addSubview(contentLabel)
        contentLabel.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            contentLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 12),
            contentLabel.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: margin),
            contentLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -margin)
        ])

        // Calculate height
        let contentHeight = contentLabel.sizeThatFits(CGSize(width: UIScreen.main.bounds.width - margin * 2, height: .greatestFiniteMagnitude)).height

        return startY + 30 + contentHeight + 30
    }

    private func createLabel(text: String, fontSize: CGFloat, weight: UIFont.Weight, color: UIColor) -> UILabel {
        let label = UILabel()
        label.text = text
        label.font = UIFont.systemFont(ofSize: fontSize, weight: weight)
        label.textColor = color
        return label
    }

    @objc private func closeTapped() {
        dismiss(animated: true)
    }
}
