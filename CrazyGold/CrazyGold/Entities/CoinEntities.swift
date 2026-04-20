//
//  CoinEntities.swift
//  CrazyGold
//
//  Created by Hades on 2026/3/16.
//

import SpriteKit

class NormalCoinEntity: TappableEntity {
    let entityType: EntityCategory = .coin
    let rewardValue: Int = ArcaneConstants.RewardMatrix.normalCoin
    let spriteNode: SKSpriteNode
    let lifespanDuration: TimeInterval = ArcaneConstants.DurationLimits.normalEntity

    init(position: CGPoint) {
        spriteNode = SKSpriteNode(imageNamed: "coin_normal")
        spriteNode.position = position
        spriteNode.size = CGSize(width: ArcaneConstants.VisualMetrics.entityBaseSize,
                                height: ArcaneConstants.VisualMetrics.entityBaseSize)
        spriteNode.name = "coin_normal"
    }

    func onTapAction(in scene: SKScene) {
        terminateEntity()
    }
}

class LargeCoinEntity: TappableEntity {
    let entityType: EntityCategory = .coin
    let rewardValue: Int = ArcaneConstants.RewardMatrix.largeCoin
    let spriteNode: SKSpriteNode
    let lifespanDuration: TimeInterval = ArcaneConstants.DurationLimits.normalEntity

    init(position: CGPoint) {
        spriteNode = SKSpriteNode(imageNamed: "coin_large")
        spriteNode.position = position
        let size = ArcaneConstants.VisualMetrics.entityBaseSize * ArcaneConstants.VisualMetrics.largeEntityMultiplier
        spriteNode.size = CGSize(width: size, height: size)
        spriteNode.name = "coin_large"
    }

    func onTapAction(in scene: SKScene) {
        let scaleUp = SKAction.scale(to: 1.3, duration: 0.15)
        let scaleDown = SKAction.scale(to: 0.1, duration: 0.15)
        let fadeOut = SKAction.fadeOut(withDuration: 0.15)
        let remove = SKAction.removeFromParent()

        let sequence = SKAction.sequence([
            scaleUp,
            SKAction.group([scaleDown, fadeOut]),
            remove
        ])

        spriteNode.run(sequence)
    }
}

class ComboCoinEntity: TappableEntity {
    let entityType: EntityCategory = .coin
    let rewardValue: Int = ArcaneConstants.RewardMatrix.comboCoin
    let spriteNode: SKSpriteNode
    let lifespanDuration: TimeInterval = ArcaneConstants.DurationLimits.normalEntity

    init(position: CGPoint) {
        spriteNode = SKSpriteNode(imageNamed: "coin_combo")
        spriteNode.position = position
        spriteNode.size = CGSize(width: ArcaneConstants.VisualMetrics.entityBaseSize,
                                height: ArcaneConstants.VisualMetrics.entityBaseSize)
        spriteNode.name = "coin_combo"
        spriteNode.applyRotationAnimation(duration: 1.0)
    }

    func onTapAction(in scene: SKScene) {
        spriteNode.removeRotationAnimation()
        terminateEntity()
    }
}

class FlyingCoinEntity: TappableEntity {
    let entityType: EntityCategory = .coin
    let rewardValue: Int = ArcaneConstants.RewardMatrix.flyingCoin
    let spriteNode: SKSpriteNode
    let lifespanDuration: TimeInterval = ArcaneConstants.DurationLimits.normalEntity

    init(position: CGPoint, sceneSize: CGSize) {
        spriteNode = SKSpriteNode(imageNamed: "coin_flying")
        spriteNode.position = position
        spriteNode.size = CGSize(width: ArcaneConstants.VisualMetrics.entityBaseSize,
                                height: ArcaneConstants.VisualMetrics.entityBaseSize)
        spriteNode.name = "coin_flying"

        let randomAngle = CGFloat.random(in: 0...(2 * .pi))
        let velocity = ArcaneConstants.MotionParameters.flyingVelocity
        let dx = cos(randomAngle) * velocity
        let dy = sin(randomAngle) * velocity

        let moveAction = SKAction.moveBy(x: dx, y: dy, duration: 1.0)
        let reverseAction = moveAction.reversed()
        let sequence = SKAction.sequence([moveAction, reverseAction])
        let repeatForever = SKAction.repeatForever(sequence)
        spriteNode.run(repeatForever, withKey: "flying")
    }

    func onTapAction(in scene: SKScene) {
        spriteNode.removeAction(forKey: "flying")
        terminateEntity()
    }
}

class TimedCoinEntity: TappableEntity {
    let entityType: EntityCategory = .coin
    let rewardValue: Int = ArcaneConstants.RewardMatrix.timedCoin
    let spriteNode: SKSpriteNode
    let lifespanDuration: TimeInterval = ArcaneConstants.DurationLimits.timedCoin

    init(position: CGPoint) {
        spriteNode = SKSpriteNode(imageNamed: "coin_timed")
        spriteNode.position = position
        spriteNode.size = CGSize(width: ArcaneConstants.VisualMetrics.entityBaseSize,
                                height: ArcaneConstants.VisualMetrics.entityBaseSize)
        spriteNode.name = "coin_timed"

        let blink = SKAction.sequence([
            SKAction.fadeAlpha(to: 0.3, duration: 0.2),
            SKAction.fadeAlpha(to: 1.0, duration: 0.2)
        ])
        spriteNode.run(SKAction.repeatForever(blink), withKey: "blinking")
    }

    func onTapAction(in scene: SKScene) {
        spriteNode.removeAction(forKey: "blinking")
        terminateEntity()
    }
}
