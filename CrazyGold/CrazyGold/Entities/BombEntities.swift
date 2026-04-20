//
//  BombEntities.swift
//  CrazyGold
//
//  Created by Hades on 2026/3/16.
//

import SpriteKit

class NormalBombEntity: TappableEntity {
    let entityType: EntityCategory = .bomb
    let rewardValue: Int = 0
    let spriteNode: SKSpriteNode
    let lifespanDuration: TimeInterval = .infinity

    init(position: CGPoint) {
        spriteNode = SKSpriteNode(imageNamed: "bomb_normal")
        spriteNode.position = position
        spriteNode.size = CGSize(width: ArcaneConstants.VisualMetrics.entityBaseSize,
                                height: ArcaneConstants.VisualMetrics.entityBaseSize)
        spriteNode.name = "bomb_normal"
    }

    func onTapAction(in scene: SKScene) {
        // Game over will be handled by the scene
        terminateEntity()
    }
}

class CountdownBombEntity: TappableEntity {
    let entityType: EntityCategory = .bomb
    let rewardValue: Int = 0
    let spriteNode: SKSpriteNode
    let lifespanDuration: TimeInterval = ArcaneConstants.DurationLimits.countdownBomb

    init(position: CGPoint) {
        spriteNode = SKSpriteNode(imageNamed: "bomb_countdown")
        spriteNode.position = position
        spriteNode.size = CGSize(width: ArcaneConstants.VisualMetrics.entityBaseSize,
                                height: ArcaneConstants.VisualMetrics.entityBaseSize)
        spriteNode.name = "bomb_countdown"

        let pulse = SKAction.sequence([
            SKAction.scale(to: 1.1, duration: 0.3),
            SKAction.scale(to: 1.0, duration: 0.3)
        ])
        spriteNode.run(SKAction.repeatForever(pulse), withKey: "countdown_pulse")
    }

    func onTapAction(in scene: SKScene) {
        spriteNode.removeAction(forKey: "countdown_pulse")
        terminateEntity()
    }

    func terminateEntity() {
        spriteNode.removeAction(forKey: "countdown_pulse")
        spriteNode.removeAction(forKey: "lifecycle")
        let fadeOut = SKAction.fadeOut(withDuration: 0.2)
        let scaleOut = SKAction.scale(to: 0.1, duration: 0.2)
        let remove = SKAction.removeFromParent()
        spriteNode.run(SKAction.sequence([SKAction.group([fadeOut, scaleOut]), remove]))
    }
}

class DisguisedBombEntity: TappableEntity {
    let entityType: EntityCategory = .bomb
    let rewardValue: Int = 0
    let spriteNode: SKSpriteNode
    let lifespanDuration: TimeInterval = .infinity

    init(position: CGPoint) {
        spriteNode = SKSpriteNode(imageNamed: "bomb_disguised")
        spriteNode.position = position
        spriteNode.size = CGSize(width: ArcaneConstants.VisualMetrics.entityBaseSize,
                                height: ArcaneConstants.VisualMetrics.entityBaseSize)
        spriteNode.name = "bomb_disguised"
    }

    func onTapAction(in scene: SKScene) {
        terminateEntity()
    }
}

class MovingBombEntity: TappableEntity {
    let entityType: EntityCategory = .bomb
    let rewardValue: Int = 0
    let spriteNode: SKSpriteNode
    let lifespanDuration: TimeInterval = .infinity

    init(position: CGPoint, sceneSize: CGSize) {
        spriteNode = SKSpriteNode(imageNamed: "bomb_moving")
        spriteNode.position = position
        spriteNode.size = CGSize(width: ArcaneConstants.VisualMetrics.entityBaseSize,
                                height: ArcaneConstants.VisualMetrics.entityBaseSize)
        spriteNode.name = "bomb_moving"

        let randomAngle = CGFloat.random(in: 0...(2 * .pi))
        let velocity = ArcaneConstants.MotionParameters.movingBombVelocity
        let dx = cos(randomAngle) * velocity
        let dy = sin(randomAngle) * velocity

        let moveAction = SKAction.moveBy(x: dx, y: dy, duration: 1.5)
        let reverseAction = moveAction.reversed()
        let sequence = SKAction.sequence([moveAction, reverseAction])
        let repeatForever = SKAction.repeatForever(sequence)
        spriteNode.run(repeatForever, withKey: "moving")
    }

    func onTapAction(in scene: SKScene) {
        spriteNode.removeAction(forKey: "moving")
        terminateEntity()
    }
}
