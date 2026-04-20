//
//  ParticleEffectFactory.swift
//  CrazyGold
//
//  Created by Hades on 2026/3/16.
//

import SpriteKit

class ParticleEffectFactory {

    static func createCoinCollectEffect(at position: CGPoint) -> SKEmitterNode {
        let emitter = SKEmitterNode()
        emitter.position = position

        // 使用圆形粒子而不是金币纹理
        emitter.particleTexture = SKTexture(imageNamed: "spark")

        // 爆发式效果
        emitter.particleBirthRate = 200
        emitter.numParticlesToEmit = 30
        emitter.particleLifetime = 0.6
        emitter.particleLifetimeRange = 0.3

        // 360度全方向爆发
        emitter.emissionAngle = 0
        emitter.emissionAngleRange = .pi * 2

        // 速度设置
        emitter.particleSpeed = 200
        emitter.particleSpeedRange = 100

        // 透明度动画
        emitter.particleAlpha = 1.0
        emitter.particleAlphaSpeed = -2.0

        // 缩放动画 - 从小变大再缩小
        emitter.particleScale = 0.1
        emitter.particleScaleRange = 0.05
        emitter.particleScaleSpeed = 0.3

        // 颜色渐变 - 金色到橙色
        emitter.particleColorBlendFactor = 1.0
        emitter.particleColor = UIColor(hexString: "#FFD700")
        emitter.particleColorSequence = nil
        emitter.particleColorBlendFactorSequence = nil

        // 添加重力效果
        emitter.yAcceleration = -200

        // 旋转效果
        emitter.particleRotation = 0
        emitter.particleRotationRange = .pi * 2
        emitter.particleRotationSpeed = 3.0

        // 混合模式
        emitter.particleBlendMode = .add

        return emitter
    }

    static func createBombExplosionEffect(at position: CGPoint) -> SKEmitterNode {
        let emitter = SKEmitterNode()
        emitter.position = position
        emitter.particleTexture = SKTexture(imageNamed: "bomb_normal")
        emitter.particleBirthRate = 100
        emitter.numParticlesToEmit = 30
        emitter.particleLifetime = 1.0
        emitter.particleLifetimeRange = 0.3
        emitter.emissionAngle = 0
        emitter.emissionAngleRange = .pi * 2
        emitter.particleSpeed = 200
        emitter.particleSpeedRange = 80
        emitter.particleAlpha = 1.0
        emitter.particleAlphaSpeed = -1.2
        emitter.particleScale = 0.4
        emitter.particleScaleRange = 0.15
        emitter.particleScaleSpeed = -0.4
        emitter.particleColorBlendFactor = 1.0
        emitter.particleColor = UIColor(hexString: ArcaneConstants.ChromaticScheme.dangerColor)

        return emitter
    }

    static func createStreakBonusEffect(at position: CGPoint) -> SKEmitterNode {
        let emitter = SKEmitterNode()
        emitter.position = position
        emitter.particleTexture = SKTexture(imageNamed: "coin_combo")
        emitter.particleBirthRate = 80
        emitter.numParticlesToEmit = 40
        emitter.particleLifetime = 1.2
        emitter.particleLifetimeRange = 0.4
        emitter.emissionAngle = .pi / 2
        emitter.emissionAngleRange = .pi / 4
        emitter.particleSpeed = 180
        emitter.particleSpeedRange = 60
        emitter.particleAlpha = 1.0
        emitter.particleAlphaSpeed = -1.0
        emitter.particleScale = 0.35
        emitter.particleScaleRange = 0.1
        emitter.particleScaleSpeed = -0.25
        emitter.particleColorBlendFactor = 1.0
        emitter.particleColor = UIColor(hexString: ArcaneConstants.ChromaticScheme.successColor)
        emitter.yAcceleration = -100

        return emitter
    }

    static func createPowerupActivationEffect(at position: CGPoint, color: String) -> SKEmitterNode {
        let emitter = SKEmitterNode()
        emitter.position = position
        emitter.particleBirthRate = 60
        emitter.numParticlesToEmit = 25
        emitter.particleLifetime = 1.0
        emitter.particleLifetimeRange = 0.3
        emitter.emissionAngle = 0
        emitter.emissionAngleRange = .pi * 2
        emitter.particleSpeed = 120
        emitter.particleSpeedRange = 40
        emitter.particleAlpha = 1.0
        emitter.particleAlphaSpeed = -1.3
        emitter.particleScale = 0.5
        emitter.particleScaleRange = 0.2
        emitter.particleScaleSpeed = -0.5
        emitter.particleColorBlendFactor = 1.0
        emitter.particleColor = UIColor(hexString: color)

        return emitter
    }
}
