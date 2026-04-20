//
//  ArcaneConstants.swift
//  CrazyGold
//
//  Created by Hades on 2026/3/16.
//

import Foundation
import CoreGraphics

struct ArcaneConstants {

    // MARK: - Spawn Configuration
    struct SpawnRhythm {
        static let initialInterval: TimeInterval = 1.2
        static let minimumInterval: TimeInterval = 0.3
        static let accelerationRate: Double = 0.98
    }

    // MARK: - Entity Probabilities (must sum to exactly 1.0)
    struct EntityOdds {
        // Coins: 70% total
        static let normalCoin: Double = 0.35
        static let largeCoin: Double = 0.12
        static let comboCoin: Double = 0.08
        static let flyingCoin: Double = 0.08
        static let timedCoin: Double = 0.07

        // Bombs: 20% total
        static let normalBomb: Double = 0.10
        static let countdownBomb: Double = 0.04
        static let disguisedBomb: Double = 0.03
        static let movingBomb: Double = 0.03

        // Powerups: 10% total
        static let magnetPowerup: Double = 0.03
        static let freezePowerup: Double = 0.03
        static let clearPowerup: Double = 0.02
        static let doublePowerup: Double = 0.02
    }

    // MARK: - Score Values
    struct RewardMatrix {
        static let normalCoin: Int = 1
        static let largeCoin: Int = 3
        static let comboCoin: Int = 2
        static let flyingCoin: Int = 2
        static let timedCoin: Int = 5

        static let streakThreshold10: Int = 10
        static let streakBonus10: Int = 5
        static let streakThreshold20: Int = 20
        static let streakBonus20: Int = 10
        static let streakThreshold50: Int = 50
        static let streakBonus50: Int = 30
    }

    // MARK: - Entity Lifetimes
    struct DurationLimits {
        static let normalEntity: TimeInterval = 3.0
        static let timedCoin: TimeInterval = 1.0
        static let countdownBomb: TimeInterval = 2.0
        static let powerupDuration: TimeInterval = 5.0
        static let magnetEffect: TimeInterval = 5.0
        static let freezeEffect: TimeInterval = 3.0
        static let doubleEffect: TimeInterval = 8.0
    }

    // MARK: - Physics & Movement
    struct MotionParameters {
        static let flyingVelocity: CGFloat = 100.0
        static let movingBombVelocity: CGFloat = 50.0
        static let magnetAttractionForce: CGFloat = 500.0
        static let magnetRange: CGFloat = 200.0
    }

    // MARK: - Visual Settings
    struct VisualMetrics {
        static let entityBaseSize: CGFloat = 60.0
        static let largeEntityMultiplier: CGFloat = 1.5
        static let particleEmissionRate: CGFloat = 100.0
        static let animationDuration: TimeInterval = 0.3
    }

    // MARK: - Difficulty Progression
    struct ProgressionCurve {
        static let phase1Duration: TimeInterval = 10.0
        static let phase2Duration: TimeInterval = 30.0
        static let phase3Duration: TimeInterval = 60.0

        static let phase1SpawnMultiplier: Double = 1.0
        static let phase2SpawnMultiplier: Double = 1.5
        static let phase3SpawnMultiplier: Double = 2.0
        static let phase4SpawnMultiplier: Double = 2.5
    }

    // MARK: - UI Layout
    struct LayoutDimensions {
        static let buttonCornerRadius: CGFloat = 20.0
        static let modalCornerRadius: CGFloat = 30.0
        static let buttonHeight: CGFloat = 56.0
        static let topSafeMargin: CGFloat = 60.0
        static let bottomSafeMargin: CGFloat = 40.0
        static let horizontalPadding: CGFloat = 24.0
    }

    // MARK: - Color Palette
    struct ChromaticScheme {
        static let primaryGradientStart = "#FF6B9D"
        static let primaryGradientEnd = "#FFA06B"
        static let secondaryGradientStart = "#4FACFE"
        static let secondaryGradientEnd = "#00F2FE"
        static let accentGradientStart = "#FA709A"
        static let accentGradientEnd = "#FEE140"
        static let backgroundGradientStart = "#667EEA"
        static let backgroundGradientEnd = "#764BA2"
        static let successColor = "#00D4AA"
        static let dangerColor = "#FF4757"
        static let warningColor = "#FFA502"
    }
}
