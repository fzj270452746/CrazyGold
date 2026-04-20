//
//  GameMode.swift
//  CrazyGold
//
//  Created by Hades on 2026/3/16.
//

import Foundation

enum GameMode {
    case survival      // 生存模式：当前默认模式
    case timeAttack    // 限时模式：60秒内获得最高分
    case noBomb        // 无炸弹模式：只有金币，考验速度
    case bombRush      // 炸弹狂潮：炸弹出现概率大幅提升

    var displayName: String {
        switch self {
        case .survival:
            return "Survival"
        case .timeAttack:
            return "Time Attack"
        case .noBomb:
            return "No Bomb"
        case .bombRush:
            return "Bomb Rush"
        }
    }

    var description: String {
        switch self {
        case .survival:
            return "Survive as long as possible"
        case .timeAttack:
            return "Get highest score in 60s"
        case .noBomb:
            return "Only coins, test your speed"
        case .bombRush:
            return "Bombs everywhere, test your reaction"
        }
    }

    var duration: TimeInterval? {
        switch self {
        case .timeAttack:
            return 60.0
        default:
            return nil
        }
    }

    // 炸弹生成概率调整
    var bombProbabilityMultiplier: Double {
        switch self {
        case .noBomb:
            return 0.0  // 无炸弹
        case .bombRush:
            return 3.0  // 炸弹概率提升3倍
        default:
            return 1.0  // 正常概率
        }
    }

    // 金币生成概率调整
    var coinProbabilityMultiplier: Double {
        switch self {
        case .noBomb:
            return 1.3  // 金币概率提升以填补炸弹空缺
        case .bombRush:
            return 0.7  // 金币概率降低
        default:
            return 1.0  // 正常概率
        }
    }
}
