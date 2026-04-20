//
//  EntitySpawner.swift
//  CrazyGold
//
//  Created by Hades on 2026/3/16.
//

import SpriteKit

class EntitySpawner {
    private var spawnInterval: TimeInterval = ArcaneConstants.SpawnRhythm.initialInterval
    private var elapsedTime: TimeInterval = 0
    private weak var targetScene: SKScene?
    private var gameMode: GameMode = .survival

    init(scene: SKScene, gameMode: GameMode = .survival) {
        self.targetScene = scene
        self.gameMode = gameMode
    }

    func updateDifficulty(elapsedTime: TimeInterval) {
        self.elapsedTime = elapsedTime

        if elapsedTime < ArcaneConstants.ProgressionCurve.phase1Duration {
            spawnInterval = ArcaneConstants.SpawnRhythm.initialInterval
        } else if elapsedTime < ArcaneConstants.ProgressionCurve.phase2Duration {
            spawnInterval = ArcaneConstants.SpawnRhythm.initialInterval * 0.8
        } else if elapsedTime < ArcaneConstants.ProgressionCurve.phase3Duration {
            spawnInterval = ArcaneConstants.SpawnRhythm.initialInterval * 0.6
        } else {
            spawnInterval = max(
                ArcaneConstants.SpawnRhythm.minimumInterval,
                ArcaneConstants.SpawnRhythm.initialInterval * 0.4
            )
        }
    }

    func generateRandomEntity() -> TappableEntity? {
        guard let scene = targetScene else { return nil }

        let safeArea = calculateSafeSpawnArea(for: scene)
        let position = CGPoint.randomInRect(safeArea)

        let coinMult = gameMode.coinProbabilityMultiplier
        let bombMult = gameMode.bombProbabilityMultiplier

        var entries: [(Double, () -> TappableEntity)] = [
            (ArcaneConstants.EntityOdds.normalCoin * coinMult, { NormalCoinEntity(position: position) }),
            (ArcaneConstants.EntityOdds.largeCoin * coinMult, { LargeCoinEntity(position: position) }),
            (ArcaneConstants.EntityOdds.comboCoin * coinMult, { ComboCoinEntity(position: position) }),
            (ArcaneConstants.EntityOdds.flyingCoin * coinMult, { FlyingCoinEntity(position: position, sceneSize: scene.size) }),
            (ArcaneConstants.EntityOdds.timedCoin * coinMult, { TimedCoinEntity(position: position) }),
            (ArcaneConstants.EntityOdds.normalBomb * bombMult, { NormalBombEntity(position: position) }),
            (ArcaneConstants.EntityOdds.countdownBomb * bombMult, { CountdownBombEntity(position: position) }),
            (ArcaneConstants.EntityOdds.disguisedBomb * bombMult, { DisguisedBombEntity(position: position) }),
            (ArcaneConstants.EntityOdds.movingBomb * bombMult, { MovingBombEntity(position: position, sceneSize: scene.size) }),
            (ArcaneConstants.EntityOdds.magnetPowerup, { MagnetPowerupEntity(position: position) }),
            (ArcaneConstants.EntityOdds.freezePowerup, { FreezePowerupEntity(position: position) }),
            (ArcaneConstants.EntityOdds.clearPowerup, { ClearPowerupEntity(position: position) }),
            (ArcaneConstants.EntityOdds.doublePowerup, { DoublePowerupEntity(position: position) })
        ]

        // 归一化概率
        let total = entries.reduce(0) { $0 + $1.0 }
        let randomValue = Double.random(in: 0...total)
        var cumulative: Double = 0

        for (probability, creator) in entries {
            cumulative += probability
            if randomValue <= cumulative {
                return creator()
            }
        }

        return NormalCoinEntity(position: position)
    }

    func getCurrentSpawnInterval() -> TimeInterval {
        return spawnInterval
    }

    private func calculateSafeSpawnArea(for scene: SKScene) -> CGRect {
        let topMargin = ArcaneConstants.LayoutDimensions.topSafeMargin + 80
        let bottomMargin = ArcaneConstants.LayoutDimensions.bottomSafeMargin + 60
        let horizontalMargin = ArcaneConstants.LayoutDimensions.horizontalPadding

        return CGRect(
            x: horizontalMargin,
            y: bottomMargin,
            width: scene.size.width - (horizontalMargin * 2),
            height: scene.size.height - topMargin - bottomMargin
        )
    }
}
