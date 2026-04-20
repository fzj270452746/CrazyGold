//
//  ScoreStreakManager.swift
//  CrazyGold
//
//  Created by Hades on 2026/3/16.
//

import Foundation

protocol ScoreStreakDelegate: AnyObject {
    func didUpdateScore(_ newScore: Int)
    func didUpdateStreak(_ newStreak: Int)
    func didTriggerStreakBonus(_ bonus: Int, at threshold: Int)
    func didActivatePowerup(_ type: PowerupVariant, duration: TimeInterval)
}

class ScoreStreakManager {
    private(set) var currentScore: Int = 0
    private(set) var currentStreak: Int = 0
    private(set) var highestScore: Int = 0
    private var scoreMultiplier: Int = 1
    private var activePowerups: [PowerupVariant: Date] = [:]

    weak var delegate: ScoreStreakDelegate?

    init() {
        loadHighScore()
    }

    func addScore(_ points: Int) {
        let finalPoints = points * scoreMultiplier
        currentScore += finalPoints
        currentStreak += 1

        delegate?.didUpdateScore(currentScore)
        delegate?.didUpdateStreak(currentStreak)

        checkStreakBonuses()
    }

    func resetStreak() {
        currentStreak = 0
        delegate?.didUpdateStreak(currentStreak)
    }

    func resetGame() {
        if currentScore > highestScore {
            highestScore = currentScore
            saveHighScore()
        }
        currentScore = 0
        currentStreak = 0
        scoreMultiplier = 1
        activePowerups.removeAll()

        delegate?.didUpdateScore(currentScore)
        delegate?.didUpdateStreak(currentStreak)
    }

    func activatePowerup(_ type: PowerupVariant) {
        let duration: TimeInterval

        switch type {
        case .magnet:
            duration = ArcaneConstants.DurationLimits.magnetEffect
        case .freeze:
            duration = ArcaneConstants.DurationLimits.freezeEffect
        case .double:
            duration = ArcaneConstants.DurationLimits.doubleEffect
            scoreMultiplier = 2
        case .clear:
            duration = 0
        }

        if duration > 0 {
            activePowerups[type] = Date().addingTimeInterval(duration)
            delegate?.didActivatePowerup(type, duration: duration)

            DispatchQueue.main.asyncAfter(deadline: .now() + duration) { [weak self] in
                self?.deactivatePowerup(type)
            }
        } else {
            delegate?.didActivatePowerup(type, duration: 0)
        }
    }

    func isPowerupActive(_ type: PowerupVariant) -> Bool {
        guard let expirationDate = activePowerups[type] else { return false }
        return Date() < expirationDate
    }

    func getHighScore() -> Int {
        return highestScore
    }

    private func deactivatePowerup(_ type: PowerupVariant) {
        activePowerups.removeValue(forKey: type)

        if type == .double {
            scoreMultiplier = 1
        }
    }

    private func checkStreakBonuses() {
        if currentStreak == ArcaneConstants.RewardMatrix.streakThreshold10 {
            let bonus = ArcaneConstants.RewardMatrix.streakBonus10
            currentScore += bonus
            delegate?.didTriggerStreakBonus(bonus, at: currentStreak)
        } else if currentStreak == ArcaneConstants.RewardMatrix.streakThreshold20 {
            let bonus = ArcaneConstants.RewardMatrix.streakBonus20
            currentScore += bonus
            delegate?.didTriggerStreakBonus(bonus, at: currentStreak)
        } else if currentStreak == ArcaneConstants.RewardMatrix.streakThreshold50 {
            let bonus = ArcaneConstants.RewardMatrix.streakBonus50
            currentScore += bonus
            delegate?.didTriggerStreakBonus(bonus, at: currentStreak)
        }
    }

    private func loadHighScore() {
        highestScore = UserDefaults.standard.integer(forKey: "HighestScoreRecord")
    }

    private func saveHighScore() {
        UserDefaults.standard.set(highestScore, forKey: "HighestScoreRecord")
    }
}
