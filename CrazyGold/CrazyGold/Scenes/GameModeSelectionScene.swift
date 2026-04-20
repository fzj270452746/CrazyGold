//
//  GameModeSelectionScene.swift
//  CrazyGold
//
//  Created by Hades on 2026/3/16.
//

import SpriteKit

class GameModeSelectionScene: SKScene {

    private let titleLabel = SKLabelNode(fontNamed: "AvenirNext-Bold")
    private var modeButtons: [SKShapeNode] = []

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
        titleLabel.text = "Select Mode"
        titleLabel.fontSize = 40
        titleLabel.fontColor = .white
        titleLabel.position = CGPoint(x: size.width / 2, y: size.height - 100)
        titleLabel.zPosition = 10
        addChild(titleLabel)

        let modes: [GameMode] = [.survival, .timeAttack, .noBomb, .bombRush]
        let buttonWidth: CGFloat = 260
        let buttonHeight: CGFloat = 75
        let spacing: CGFloat = 12

        // 计算总高度
        let totalButtonsHeight = CGFloat(modes.count) * buttonHeight + CGFloat(modes.count - 1) * spacing
        let startY = (size.height - 60 - 40 + 50 + totalButtonsHeight) / 2 - buttonHeight / 2

        for (index, mode) in modes.enumerated() {
            let yPosition = startY - CGFloat(index) * (buttonHeight + spacing)

            let button = SKShapeNode(rectOf: CGSize(width: buttonWidth, height: buttonHeight), cornerRadius: 18)
            button.fillColor = UIColor(hexString: ArcaneConstants.ChromaticScheme.primaryGradientStart).withAlphaComponent(0.8)
            button.strokeColor = .white
            button.lineWidth = 2
            button.position = CGPoint(x: size.width / 2, y: yPosition)
            button.name = "mode_\(mode.displayName)"
            button.zPosition = 10
            addChild(button)
            modeButtons.append(button)

            let titleLabel = SKLabelNode(fontNamed: "AvenirNext-Bold")
            titleLabel.text = mode.displayName
            titleLabel.fontSize = 22
            titleLabel.fontColor = .white
            titleLabel.verticalAlignmentMode = .center
            titleLabel.position = CGPoint(x: 0, y: 8)
            titleLabel.zPosition = 1
            button.addChild(titleLabel)

            let descLabel = SKLabelNode(fontNamed: "AvenirNext-Medium")
            descLabel.text = mode.description
            descLabel.fontSize = 12
            descLabel.fontColor = UIColor(white: 1.0, alpha: 0.8)
            descLabel.verticalAlignmentMode = .center
            descLabel.position = CGPoint(x: 0, y: -10)
            descLabel.zPosition = 1
            button.addChild(descLabel)
        }

        let backButton = SKShapeNode(rectOf: CGSize(width: 110, height: 45), cornerRadius: 22)
        backButton.fillColor = UIColor(white: 1.0, alpha: 0.2)
        backButton.strokeColor = .white
        backButton.lineWidth = 2
        backButton.position = CGPoint(x: size.width / 2, y: 50)
        backButton.name = "backButton"
        backButton.zPosition = 10
        addChild(backButton)

        let backLabel = SKLabelNode(fontNamed: "AvenirNext-Bold")
        backLabel.text = "Back"
        backLabel.fontSize = 18
        backLabel.fontColor = .white
        backLabel.verticalAlignmentMode = .center
        backLabel.position = CGPoint(x: 0, y: 0)
        backLabel.zPosition = 1
        backButton.addChild(backLabel)
    }

    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        guard let touch = touches.first else { return }
        let location = touch.location(in: self)
        let touchedNodes = nodes(at: location)

        for node in touchedNodes {
            if node.name == "backButton" {
                returnToMenu()
                return
            }

            if let nodeName = node.name, nodeName.hasPrefix("mode_") {
                let modeName = nodeName.replacingOccurrences(of: "mode_", with: "")
                if let mode = getGameMode(from: modeName) {
                    startGame(with: mode)
                }
                return
            }
        }
    }

    private func getGameMode(from name: String) -> GameMode? {
        switch name {
        case "Survival":
            return .survival
        case "Time Attack":
            return .timeAttack
        case "No Bomb":
            return .noBomb
        case "Bomb Rush":
            return .bombRush
        default:
            return nil
        }
    }

    private func startGame(with mode: GameMode) {
        let gameScene = MainGameScene(size: size, gameMode: mode)
        gameScene.scaleMode = scaleMode
        let transition = SKTransition.fade(withDuration: 0.5)
        view?.presentScene(gameScene, transition: transition)
    }

    private func returnToMenu() {
        let menuScene = MenuScene(size: size)
        menuScene.scaleMode = scaleMode
        let transition = SKTransition.fade(withDuration: 0.5)
        view?.presentScene(menuScene, transition: transition)
    }
}
