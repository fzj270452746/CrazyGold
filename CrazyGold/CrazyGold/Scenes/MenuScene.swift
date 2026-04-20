//
//  MenuScene.swift
//  CrazyGold
//
//  Created by Hades on 2026/3/16.
//

import SpriteKit

class MenuScene: SKScene {

    private let titleLabel = SKLabelNode(fontNamed: "AvenirNext-Bold")
    private let highScoreLabel = SKLabelNode(fontNamed: "AvenirNext-Medium")
    private var playButton = SKShapeNode()
    private let playButtonLabel = SKLabelNode(fontNamed: "AvenirNext-Bold")
    private var howToPlayButton = SKShapeNode()
    private let howToPlayButtonLabel = SKLabelNode(fontNamed: "AvenirNext-Bold")

    override func didMove(to view: SKView) {
        setupScene()
        setupUI()
    }

    private func setupScene() {
        backgroundColor = UIColor(hexString: ArcaneConstants.ChromaticScheme.backgroundGradientStart)
        addGradientBackground()
        addAnimatedParticles()
    }

    private func addGradientBackground() {
        let gradientTexture = createGradientTexture()
        let gradientSprite = SKSpriteNode(texture: gradientTexture)
        gradientSprite.size = size
        gradientSprite.position = CGPoint(x: size.width / 2, y: size.height / 2)
        gradientSprite.zPosition = -1
        addChild(gradientSprite)
    }

    private func createGradientTexture() -> SKTexture {
        let gradientLayer = CAGradientLayer()
        gradientLayer.frame = CGRect(x: 0, y: 0, width: size.width, height: size.height)
        gradientLayer.colors = [
            UIColor(hexString: ArcaneConstants.ChromaticScheme.backgroundGradientStart).cgColor,
            UIColor(hexString: ArcaneConstants.ChromaticScheme.backgroundGradientEnd).cgColor
        ]
        gradientLayer.startPoint = CGPoint(x: 0.5, y: 0)
        gradientLayer.endPoint = CGPoint(x: 0.5, y: 1)

        UIGraphicsBeginImageContext(gradientLayer.frame.size)
        gradientLayer.render(in: UIGraphicsGetCurrentContext()!)
        let image = UIGraphicsGetImageFromCurrentImageContext()
        UIGraphicsEndImageContext()

        return SKTexture(image: image!)
    }

    private func addAnimatedParticles() {
        for _ in 0..<15 {
            let particle = SKShapeNode(circleOfRadius: CGFloat.random(in: 2...4))
            particle.fillColor = .white
            particle.strokeColor = .clear
            particle.alpha = CGFloat.random(in: 0.2...0.5)
            particle.position = CGPoint(
                x: CGFloat.random(in: 0...size.width),
                y: CGFloat.random(in: 0...size.height)
            )
            particle.zPosition = 0

            let moveUp = SKAction.moveBy(x: CGFloat.random(in: -20...20),
                                        y: CGFloat.random(in: 50...100),
                                        duration: Double.random(in: 3...6))
            let fadeOut = SKAction.fadeOut(withDuration: 0.5)
            let remove = SKAction.removeFromParent()
            let reset = SKAction.run { [weak self] in
                guard let self = self else { return }
                particle.position = CGPoint(
                    x: CGFloat.random(in: 0...self.size.width),
                    y: -10
                )
                particle.alpha = CGFloat.random(in: 0.2...0.5)
            }

            let sequence = SKAction.sequence([moveUp, fadeOut, remove, reset])
            particle.run(SKAction.repeatForever(sequence))
            addChild(particle)
        }
    }

    private func setupUI() {
        titleLabel.text = "Crazy Gold"
        titleLabel.fontSize = 56
        titleLabel.fontColor = .white
        titleLabel.position = CGPoint(x: size.width / 2, y: size.height * 0.7)
        titleLabel.zPosition = 10
        addChild(titleLabel)

        let pulseUp = SKAction.scale(to: 1.1, duration: 0.8)
        let pulseDown = SKAction.scale(to: 1.0, duration: 0.8)
        let pulseSequence = SKAction.sequence([pulseUp, pulseDown])
        titleLabel.run(SKAction.repeatForever(pulseSequence))

        let scoreManager = ScoreStreakManager()
        let highScore = scoreManager.getHighScore()

        let highScoreContainer = SKShapeNode(rectOf: CGSize(width: 280, height: 70), cornerRadius: 35)
        highScoreContainer.fillColor = UIColor(white: 1.0, alpha: 0.15)
        highScoreContainer.strokeColor = UIColor(white: 1.0, alpha: 0.3)
        highScoreContainer.lineWidth = 2
        highScoreContainer.position = CGPoint(x: size.width / 2, y: size.height * 0.6)
        highScoreContainer.zPosition = 9
        addChild(highScoreContainer)

        let highScoreTitleLabel = SKLabelNode(fontNamed: "AvenirNext-Medium")
        highScoreTitleLabel.text = "BEST SCORE"
        highScoreTitleLabel.fontSize = 16
        highScoreTitleLabel.fontColor = UIColor(white: 1.0, alpha: 0.7)
        highScoreTitleLabel.position = CGPoint(x: 0, y: 12)
        highScoreTitleLabel.zPosition = 1
        highScoreContainer.addChild(highScoreTitleLabel)

        highScoreLabel.text = "\(highScore)"
        highScoreLabel.fontSize = 36
        highScoreLabel.fontColor = UIColor(hexString: ArcaneConstants.ChromaticScheme.accentGradientStart)
        highScoreLabel.position = CGPoint(x: 0, y: -18)
        highScoreLabel.zPosition = 1
        highScoreContainer.addChild(highScoreLabel)

        let shimmer = SKAction.sequence([
            SKAction.fadeAlpha(to: 0.8, duration: 1.5),
            SKAction.fadeAlpha(to: 1.0, duration: 1.5)
        ])
        highScoreLabel.run(SKAction.repeatForever(shimmer))

        let buttonWidth: CGFloat = 200
        let buttonHeight: CGFloat = 60
        playButton = SKShapeNode(rectOf: CGSize(width: buttonWidth, height: buttonHeight), cornerRadius: 30)
        playButton.fillColor = UIColor(hexString: ArcaneConstants.ChromaticScheme.primaryGradientStart)
        playButton.strokeColor = .white
        playButton.lineWidth = 3
        playButton.position = CGPoint(x: size.width / 2, y: size.height * 0.4)
        playButton.name = "playButton"
        playButton.zPosition = 10
        addChild(playButton)

        playButtonLabel.text = "PLAY"
        playButtonLabel.fontSize = 32
        playButtonLabel.fontColor = .white
        playButtonLabel.verticalAlignmentMode = .center
        playButtonLabel.position = CGPoint(x: 0, y: 0)
        playButtonLabel.zPosition = 11
        playButton.addChild(playButtonLabel)

        // How to Play button
        let howToPlayButtonWidth: CGFloat = 200
        let howToPlayButtonHeight: CGFloat = 60
        howToPlayButton = SKShapeNode(rectOf: CGSize(width: howToPlayButtonWidth, height: howToPlayButtonHeight), cornerRadius: 30)
        howToPlayButton.fillColor = UIColor(white: 1.0, alpha: 0.2)
        howToPlayButton.strokeColor = .white
        howToPlayButton.lineWidth = 2
        howToPlayButton.position = CGPoint(x: size.width / 2, y: size.height * 0.28)
        howToPlayButton.name = "howToPlayButton"
        howToPlayButton.zPosition = 10
        addChild(howToPlayButton)

        howToPlayButtonLabel.text = "HOW TO PLAY"
        howToPlayButtonLabel.fontSize = 24
        howToPlayButtonLabel.fontColor = .white
        howToPlayButtonLabel.verticalAlignmentMode = .center
        howToPlayButtonLabel.position = CGPoint(x: 0, y: 0)
        howToPlayButtonLabel.zPosition = 11
        howToPlayButton.addChild(howToPlayButtonLabel)

        addFloatingCoins()
    }

    private func addFloatingCoins() {
        for _ in 0..<8 {
            let coin = SKSpriteNode(imageNamed: "coin_normal")
            coin.size = CGSize(width: 40, height: 40)
            coin.alpha = 0.6

            let randomX = CGFloat.random(in: 50...(size.width - 50))
            let randomY = CGFloat.random(in: 100...(size.height - 150))
            coin.position = CGPoint(x: randomX, y: randomY)
            coin.zPosition = 1

            let rotate = SKAction.rotate(byAngle: .pi * 2, duration: Double.random(in: 3...5))
            let moveUp = SKAction.moveBy(x: 0, y: 30, duration: Double.random(in: 2...4))
            let moveDown = moveUp.reversed()
            let moveSequence = SKAction.sequence([moveUp, moveDown])

            coin.run(SKAction.repeatForever(rotate))
            coin.run(SKAction.repeatForever(moveSequence))

            addChild(coin)
        }
    }

    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        guard let touch = touches.first else { return }
        let location = touch.location(in: self)
        let touchedNodes = nodes(at: location)

        for node in touchedNodes {
            if node.name == "playButton" {
                startGame()
                return
            }

            if node.name == "howToPlayButton" {
                showHowToPlay()
                return
            }
        }
    }

    private func startGame() {
        playButton.run(SKAction.sequence([
            SKAction.scale(to: 0.9, duration: 0.1),
            SKAction.scale(to: 1.0, duration: 0.1)
        ])) { [weak self] in
            self?.transitionToGameScene()
        }
    }

    private func transitionToGameScene() {
        let modeSelectionScene = GameModeSelectionScene(size: size)
        modeSelectionScene.scaleMode = scaleMode
        let transition = SKTransition.fade(withDuration: 0.5)
        view?.presentScene(modeSelectionScene, transition: transition)
    }

    private func showHowToPlay() {
        guard let view = self.view else { return }

        let howToPlayVC = HowToPlayViewController()
        howToPlayVC.modalPresentationStyle = .fullScreen

        if let viewController = view.window?.rootViewController {
            viewController.present(howToPlayVC, animated: true)
        }
    }
}
