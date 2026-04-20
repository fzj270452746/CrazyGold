//
//  PowerupEntities.swift
//  CrazyGold
//
//  Created by Hades on 2026/3/16.
//

import SpriteKit

enum PowerupVariant {
    case magnet
    case freeze
    case clear
    case double
}

class MagnetPowerupEntity: TappableEntity {
    let entityType: EntityCategory = .powerup
    let rewardValue: Int = 0
    let spriteNode: SKSpriteNode
    let lifespanDuration: TimeInterval = ArcaneConstants.DurationLimits.normalEntity
    let powerupType: PowerupVariant = .magnet

    init(position: CGPoint) {
        spriteNode = SKSpriteNode(imageNamed: "powerup_magnet")
        spriteNode.position = position
        spriteNode.size = CGSize(width: ArcaneConstants.VisualMetrics.entityBaseSize,
                                height: ArcaneConstants.VisualMetrics.entityBaseSize)
        spriteNode.name = "powerup_magnet"
        spriteNode.applyRotationAnimation(duration: 2.0)
    }

    func onTapAction(in scene: SKScene) {
        spriteNode.removeRotationAnimation()
        terminateEntity()
    }
}

class FreezePowerupEntity: TappableEntity {
    let entityType: EntityCategory = .powerup
    let rewardValue: Int = 0
    let spriteNode: SKSpriteNode
    let lifespanDuration: TimeInterval = ArcaneConstants.DurationLimits.normalEntity
    let powerupType: PowerupVariant = .freeze

    init(position: CGPoint) {
        spriteNode = SKSpriteNode(imageNamed: "powerup_freeze")
        spriteNode.position = position
        spriteNode.size = CGSize(width: ArcaneConstants.VisualMetrics.entityBaseSize,
                                height: ArcaneConstants.VisualMetrics.entityBaseSize)
        spriteNode.name = "powerup_freeze"

        let glow = SKAction.sequence([
            SKAction.fadeAlpha(to: 0.5, duration: 0.5),
            SKAction.fadeAlpha(to: 1.0, duration: 0.5)
        ])
        spriteNode.run(SKAction.repeatForever(glow), withKey: "glow")
    }

    func onTapAction(in scene: SKScene) {
        spriteNode.removeAction(forKey: "glow")
        terminateEntity()
    }
}

class ClearPowerupEntity: TappableEntity {
    let entityType: EntityCategory = .powerup
    let rewardValue: Int = 0
    let spriteNode: SKSpriteNode
    let lifespanDuration: TimeInterval = ArcaneConstants.DurationLimits.normalEntity
    let powerupType: PowerupVariant = .clear

    init(position: CGPoint) {
        spriteNode = SKSpriteNode(imageNamed: "powerup_clear")
        spriteNode.position = position
        spriteNode.size = CGSize(width: ArcaneConstants.VisualMetrics.entityBaseSize,
                                height: ArcaneConstants.VisualMetrics.entityBaseSize)
        spriteNode.name = "powerup_clear"

        let pulse = SKAction.sequence([
            SKAction.scale(to: 1.15, duration: 0.4),
            SKAction.scale(to: 1.0, duration: 0.4)
        ])
        spriteNode.run(SKAction.repeatForever(pulse), withKey: "pulse")
    }

    func onTapAction(in scene: SKScene) {
        spriteNode.removeAction(forKey: "pulse")
        terminateEntity()
    }
}

class DoublePowerupEntity: TappableEntity {
    let entityType: EntityCategory = .powerup
    let rewardValue: Int = 0
    let spriteNode: SKSpriteNode
    let lifespanDuration: TimeInterval = ArcaneConstants.DurationLimits.normalEntity
    let powerupType: PowerupVariant = .double

    init(position: CGPoint) {
        spriteNode = SKSpriteNode(imageNamed: "powerup_double")
        spriteNode.position = position
        spriteNode.size = CGSize(width: ArcaneConstants.VisualMetrics.entityBaseSize,
                                height: ArcaneConstants.VisualMetrics.entityBaseSize)
        spriteNode.name = "powerup_double"
        spriteNode.applyRotationAnimation(duration: 1.5)
    }

    func onTapAction(in scene: SKScene) {
        spriteNode.removeRotationAnimation()
        terminateEntity()
    }
}
