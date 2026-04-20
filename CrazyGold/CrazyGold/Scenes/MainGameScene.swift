//
//  MainGameScene.swift
//  CrazyGold
//
//  Created by Hades on 2026/3/16.
//

import SpriteKit

class MainGameScene: SKScene {

    private var activeEntities: [TappableEntity] = []
    private var entitySpawner: EntitySpawner!
    private var scoreManager: ScoreStreakManager!
    private var gameTimer: Timer?
    private var spawnTimer: Timer?
    private var magnetTimer: Timer?
    private var elapsedTime: TimeInterval = 0
    private var isGameActive = false
    private var isFrozen = false
    private var gameMode: GameMode = .survival
    private var remainingTime: TimeInterval = 0

    // UI Elements
    private let scoreLabel = SKLabelNode(fontNamed: "AvenirNext-Bold")
    private let streakLabel = SKLabelNode(fontNamed: "AvenirNext-Bold")
    private let timerLabel = SKLabelNode(fontNamed: "AvenirNext-Bold")
    private let pauseButton = SKSpriteNode()

    override func didMove(to view: SKView) {
        setupScene()
        setupUI()
        startGame()
    }

    convenience init(size: CGSize, gameMode: GameMode) {
        self.init(size: size)
        self.gameMode = gameMode
    }

    private func setupScene() {
        backgroundColor = UIColor(hexString: ArcaneConstants.ChromaticScheme.backgroundGradientStart)
        addGradientBackground()
        addAnimatedParticles()
        entitySpawner = EntitySpawner(scene: self, gameMode: gameMode)
        scoreManager = ScoreStreakManager()
        scoreManager.delegate = self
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
        let topMargin = size.height - 80

        scoreLabel.fontSize = 32
        scoreLabel.fontColor = .white
        scoreLabel.position = CGPoint(x: size.width / 2, y: topMargin)
        scoreLabel.text = "Score: 0"
        scoreLabel.zPosition = 100
        addChild(scoreLabel)

        streakLabel.fontSize = 24
        streakLabel.fontColor = UIColor(hexString: ArcaneConstants.ChromaticScheme.accentGradientStart)
        streakLabel.position = CGPoint(x: size.width / 2, y: topMargin - 40)
        streakLabel.text = "Streak: 0"
        streakLabel.zPosition = 100
        addChild(streakLabel)

        timerLabel.fontSize = 20
        timerLabel.fontColor = .white
        timerLabel.position = CGPoint(x: size.width / 2, y: topMargin - 75)
        if let duration = gameMode.duration {
            remainingTime = duration
            timerLabel.text = String(format: "Time: %.0fs", remainingTime)
        } else {
            timerLabel.text = "Time: 0s"
        }
        timerLabel.zPosition = 100
        addChild(timerLabel)

        pauseButton.texture = SKTexture(imageNamed: "pause_icon")
        pauseButton.size = CGSize(width: 44, height: 44)
        pauseButton.position = CGPoint(x: size.width - 40, y: topMargin)
        pauseButton.name = "pauseButton"
        pauseButton.zPosition = 100
        addChild(pauseButton)
    }

    private func startGame() {
        isGameActive = true
        elapsedTime = 0
        if let duration = gameMode.duration {
            remainingTime = duration
        }
        activeEntities.removeAll()
        removeAllChildren()
        addGradientBackground()
        addAnimatedParticles()
        setupUI()

        gameTimer = Timer.scheduledTimer(withTimeInterval: 0.1, repeats: true) { [weak self] _ in
            self?.updateGameTimer()
        }

        scheduleNextSpawn()
    }

    private func scheduleNextSpawn() {
        guard isGameActive else { return }

        let interval = entitySpawner.getCurrentSpawnInterval()
        spawnTimer = Timer.scheduledTimer(withTimeInterval: interval, repeats: false) { [weak self] _ in
            self?.spawnEntity()
            self?.scheduleNextSpawn()
        }
    }

    private func spawnEntity() {
        guard isGameActive else { return }

        if let entity = entitySpawner.generateRandomEntity() {
            activeEntities.append(entity)
            addChild(entity.spriteNode)
            entity.initiateLifecycle()
        }
    }

    private func updateGameTimer() {
        if let duration = gameMode.duration {
            // Time Attack mode: countdown
            remainingTime -= 0.1
            timerLabel.text = String(format: "Time: %.0fs", max(0, remainingTime))

            if remainingTime <= 0 {
                endGame()
            }
        } else {
            // Survival mode: count up
            elapsedTime += 0.1
            timerLabel.text = String(format: "Time: %.0fs", elapsedTime)
        }
        entitySpawner.updateDifficulty(elapsedTime: elapsedTime)
    }

    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        guard let touch = touches.first else { return }
        let location = touch.location(in: self)
        let touchedNodes = nodes(at: location)

        for node in touchedNodes {
            if node.name == "pauseButton" {
                pauseGame()
                return
            }

            if let entity = activeEntities.first(where: { $0.spriteNode == node }) {
                handleEntityTap(entity)
                return
            }
        }
    }

    private func handleEntityTap(_ entity: TappableEntity) {
        switch entity.entityType {
        case .coin:
            handleCoinTap(entity)
        case .bomb:
            handleBombTap(entity)
        case .powerup:
            handlePowerupTap(entity)
        }

        if let index = activeEntities.firstIndex(where: { $0.spriteNode == entity.spriteNode }) {
            activeEntities.remove(at: index)
        }
    }

    private func handleCoinTap(_ entity: TappableEntity) {
        scoreManager.addScore(entity.rewardValue)

        let effect = ParticleEffectFactory.createCoinCollectEffect(at: entity.spriteNode.position)
        effect.zPosition = 50
        addChild(effect)

        effect.run(SKAction.sequence([
            SKAction.wait(forDuration: 0.5),
            SKAction.run { effect.particleBirthRate = 0 },
            SKAction.wait(forDuration: 1.0),
            SKAction.removeFromParent()
        ]))

        entity.onTapAction(in: self)
    }

    private func handleBombTap(_ entity: TappableEntity) {
        let effect = ParticleEffectFactory.createBombExplosionEffect(at: entity.spriteNode.position)
        effect.zPosition = 50
        addChild(effect)

        effect.run(SKAction.sequence([
            SKAction.wait(forDuration: 0.5),
            SKAction.run { effect.particleBirthRate = 0 },
            SKAction.wait(forDuration: 1.0),
            SKAction.removeFromParent()
        ]))

        entity.onTapAction(in: self)
        endGame()
    }

    private func handlePowerupTap(_ entity: TappableEntity) {
        if let powerupEntity = entity as? MagnetPowerupEntity {
            scoreManager.activatePowerup(powerupEntity.powerupType)
            activateMagnetEffect()
        } else if let powerupEntity = entity as? FreezePowerupEntity {
            scoreManager.activatePowerup(powerupEntity.powerupType)
            activateFreezeEffect()
        } else if let powerupEntity = entity as? ClearPowerupEntity {
            scoreManager.activatePowerup(powerupEntity.powerupType)
            clearAllBombs()
        } else if let powerupEntity = entity as? DoublePowerupEntity {
            scoreManager.activatePowerup(powerupEntity.powerupType)
        }

        let effect = ParticleEffectFactory.createPowerupActivationEffect(
            at: entity.spriteNode.position,
            color: ArcaneConstants.ChromaticScheme.secondaryGradientStart
        )
        addChild(effect)
        effect.run(SKAction.sequence([
            SKAction.wait(forDuration: 1.0),
            SKAction.removeFromParent()
        ]))

        entity.onTapAction(in: self)
    }

    private func activateMagnetEffect() {
        magnetTimer?.invalidate()
        magnetTimer = Timer.scheduledTimer(withTimeInterval: 0.1, repeats: true) { [weak self] _ in
            self?.autoCollectCoins()
        }

        DispatchQueue.main.asyncAfter(deadline: .now() + ArcaneConstants.DurationLimits.magnetEffect) { [weak self] in
            self?.magnetTimer?.invalidate()
            self?.magnetTimer = nil
        }
    }

    private func autoCollectCoins() {
        guard scoreManager.isPowerupActive(.magnet) else {
            magnetTimer?.invalidate()
            magnetTimer = nil
            return
        }

        let coinsToCollect = activeEntities.filter { $0.entityType == .coin }
        for coin in coinsToCollect {
            scoreManager.addScore(coin.rewardValue)

            let effect = ParticleEffectFactory.createCoinCollectEffect(at: coin.spriteNode.position)
            effect.zPosition = 50
            addChild(effect)

            effect.run(SKAction.sequence([
                SKAction.wait(forDuration: 0.5),
                SKAction.run { effect.particleBirthRate = 0 },
                SKAction.wait(forDuration: 1.0),
                SKAction.removeFromParent()
            ]))

            coin.onTapAction(in: self)

            if let index = activeEntities.firstIndex(where: { $0.spriteNode == coin.spriteNode }) {
                activeEntities.remove(at: index)
            }
        }
    }

    private func attractNearbyCoins(from position: CGPoint) {
        for entity in activeEntities where entity.entityType == .coin {
            let distance = entity.spriteNode.position.distanceTo(position)
            if distance < ArcaneConstants.MotionParameters.magnetRange {
                let moveAction = SKAction.move(to: position, duration: 0.3)
                entity.spriteNode.run(moveAction) {
                    self.handleCoinTap(entity)
                }
            }
        }
    }

    private func activateFreezeEffect() {
        isFrozen = true
        for entity in activeEntities {
            // 只暂停移动炸弹的移动动画，不暂停生命周期
            if entity is MovingBombEntity {
                entity.spriteNode.action(forKey: "moving")?.speed = 0
            }
        }

        DispatchQueue.main.asyncAfter(deadline: .now() + ArcaneConstants.DurationLimits.freezeEffect) { [weak self] in
            guard let self = self else { return }
            self.isFrozen = false
            for entity in self.activeEntities {
                if entity is MovingBombEntity {
                    entity.spriteNode.action(forKey: "moving")?.speed = 1
                }
            }
        }
    }

    private func clearAllBombs() {
        let bombsToRemove = activeEntities.filter { $0.entityType == .bomb }
        for bomb in bombsToRemove {
            bomb.terminateEntity()
            if let index = activeEntities.firstIndex(where: { $0.spriteNode == bomb.spriteNode }) {
                activeEntities.remove(at: index)
            }
        }
    }

    private func pauseGame() {
        isGameActive = false
        isPaused = true
        gameTimer?.invalidate()
        spawnTimer?.invalidate()
        magnetTimer?.invalidate()

        showPauseModal()
    }

    private func resumeGame() {
        isGameActive = true
        isPaused = false

        gameTimer = Timer.scheduledTimer(withTimeInterval: 0.1, repeats: true) { [weak self] _ in
            self?.updateGameTimer()
        }

        scheduleNextSpawn()
    }

    private func endGame() {
        isGameActive = false
        gameTimer?.invalidate()
        spawnTimer?.invalidate()
        magnetTimer?.invalidate()

        for entity in activeEntities {
            entity.terminateEntity()
        }
        activeEntities.removeAll()

        let finalScore = scoreManager.currentScore
        let highScore = scoreManager.getHighScore()
        scoreManager.resetGame()

        showGameOverModal(score: finalScore, highScore: highScore)
    }

    private func showPauseModal() {
        guard let view = self.view else { return }

        let modal = CustomModalView(title: "Paused", message: "Game is paused")
        modal.addButton(title: "Resume", style: .primary) { [weak self] in
            self?.resumeGame()
        }
        modal.addButton(title: "Quit", style: .secondary) { [weak self] in
            self?.returnToMenu()
        }
        modal.show(in: view)
    }

    private func showGameOverModal(score: Int, highScore: Int) {
        guard let view = self.view else { return }

        var message = ""
        if gameMode == .timeAttack {
            message = "Time's Up!\nScore: \(score)"
            if score > highScore {
                message = "Time's Up!\nNew High Score!\nScore: \(score)"
            }
        } else {
            message = score > highScore ? "New High Score!\nScore: \(score)" : "Score: \(score)\nHigh Score: \(highScore)"
        }

        let modal = CustomModalView(title: "Game Over", message: message)
        modal.addButton(title: "Play Again", style: .primary) { [weak self] in
            self?.startGame()
        }
        modal.addButton(title: "Main Menu", style: .secondary) { [weak self] in
            self?.returnToMenu()
        }
        modal.show(in: view)
    }

    private func returnToMenu() {
        guard let view = self.view else { return }
        let menuScene = MenuScene(size: view.bounds.size)
        menuScene.scaleMode = .aspectFill
        view.presentScene(menuScene, transition: SKTransition.fade(withDuration: 0.5))
    }
}

extension MainGameScene: ScoreStreakDelegate {
    func didUpdateScore(_ newScore: Int) {
        scoreLabel.text = "Score: \(newScore)"
    }

    func didUpdateStreak(_ newStreak: Int) {
        streakLabel.text = "Streak: \(newStreak)"

        if newStreak > 0 && newStreak % 5 == 0 {
            streakLabel.run(SKAction.sequence([
                SKAction.scale(to: 1.3, duration: 0.1),
                SKAction.scale(to: 1.0, duration: 0.1)
            ]))
        }
    }

    func didTriggerStreakBonus(_ bonus: Int, at threshold: Int) {
        let bonusLabel = SKLabelNode(fontNamed: "AvenirNext-Bold")
        bonusLabel.text = "+\(bonus) Bonus!"
        bonusLabel.fontSize = 36
        bonusLabel.fontColor = UIColor(hexString: ArcaneConstants.ChromaticScheme.successColor)
        bonusLabel.position = CGPoint(x: size.width / 2, y: size.height / 2)
        bonusLabel.zPosition = 200
        addChild(bonusLabel)

        let effect = ParticleEffectFactory.createStreakBonusEffect(at: bonusLabel.position)
        effect.zPosition = 50
        addChild(effect)

        effect.run(SKAction.sequence([
            SKAction.wait(forDuration: 0.5),
            SKAction.run { effect.particleBirthRate = 0 },
            SKAction.wait(forDuration: 1.2),
            SKAction.removeFromParent()
        ]))

        bonusLabel.run(SKAction.sequence([
            SKAction.group([
                SKAction.scale(to: 1.5, duration: 0.3),
                SKAction.fadeOut(withDuration: 0.3)
            ]),
            SKAction.removeFromParent()
        ]))
    }

    func didActivatePowerup(_ type: PowerupVariant, duration: TimeInterval) {
        let powerupLabel = SKLabelNode(fontNamed: "AvenirNext-Bold")
        powerupLabel.fontSize = 24
        powerupLabel.fontColor = .white
        powerupLabel.position = CGPoint(x: size.width / 2, y: size.height / 2 + 100)
        powerupLabel.zPosition = 200

        switch type {
        case .magnet:
            powerupLabel.text = "Magnet Activated!"
        case .freeze:
            powerupLabel.text = "Time Frozen!"
        case .clear:
            powerupLabel.text = "Bombs Cleared!"
        case .double:
            powerupLabel.text = "Double Score!"
        }

        addChild(powerupLabel)

        powerupLabel.run(SKAction.sequence([
            SKAction.fadeOut(withDuration: 1.0),
            SKAction.removeFromParent()
        ]))
    }
}
