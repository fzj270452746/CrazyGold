//
//  EntityProtocol.swift
//  CrazyGold
//
//  Created by Hades on 2026/3/16.
//

import SpriteKit

enum EntityCategory: String {
    case coin
    case bomb
    case powerup
}

protocol TappableEntity: AnyObject {
    var entityType: EntityCategory { get }
    var rewardValue: Int { get }
    var spriteNode: SKSpriteNode { get }
    var lifespanDuration: TimeInterval { get }

    func onTapAction(in scene: SKScene)
    func initiateLifecycle()
    func terminateEntity()
}

extension TappableEntity {
    func initiateLifecycle() {
        let fadeIn = SKAction.fadeIn(withDuration: 0.2)
        let scaleIn = SKAction.scale(to: 1.0, duration: 0.2)
        scaleIn.timingMode = .easeOut
        spriteNode.setScale(0.3)
        spriteNode.alpha = 0
        spriteNode.run(SKAction.group([fadeIn, scaleIn]))

        let wait = SKAction.wait(forDuration: lifespanDuration)
        let remove = SKAction.run { [weak self] in
            self?.terminateEntity()
        }
        spriteNode.run(SKAction.sequence([wait, remove]), withKey: "lifecycle")
    }

    func terminateEntity() {
        spriteNode.removeAction(forKey: "lifecycle")
        let fadeOut = SKAction.fadeOut(withDuration: 0.2)
        let scaleOut = SKAction.scale(to: 0.1, duration: 0.2)
        let remove = SKAction.removeFromParent()
        spriteNode.run(SKAction.sequence([SKAction.group([fadeOut, scaleOut]), remove]))
    }
}
