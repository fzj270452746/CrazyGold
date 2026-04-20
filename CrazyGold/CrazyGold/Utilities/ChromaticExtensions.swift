//
//  ChromaticExtensions.swift
//  CrazyGold
//
//  Created by Hades on 2026/3/16.
//

import UIKit
import SpriteKit

extension UIColor {
    convenience init(hexString: String) {
        let hex = hexString.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3:
            (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6:
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8:
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (255, 0, 0, 0)
        }
        self.init(
            red: CGFloat(r) / 255,
            green: CGFloat(g) / 255,
            blue: CGFloat(b) / 255,
            alpha: CGFloat(a) / 255
        )
    }
}

extension SKNode {
    func applyPulseAnimation(duration: TimeInterval = 0.3) {
        let scaleUp = SKAction.scale(to: 1.2, duration: duration / 2)
        let scaleDown = SKAction.scale(to: 1.0, duration: duration / 2)
        let sequence = SKAction.sequence([scaleUp, scaleDown])
        run(sequence)
    }

    func applyRotationAnimation(duration: TimeInterval = 0.5) {
        let rotate = SKAction.rotate(byAngle: .pi * 2, duration: duration)
        let repeatForever = SKAction.repeatForever(rotate)
        run(repeatForever, withKey: "rotation")
    }

    func removeRotationAnimation() {
        removeAction(forKey: "rotation")
    }
}

extension CGPoint {
    func distanceTo(_ point: CGPoint) -> CGFloat {
        let dx = point.x - x
        let dy = point.y - y
        return sqrt(dx * dx + dy * dy)
    }

    static func randomInRect(_ rect: CGRect, margin: CGFloat = 40) -> CGPoint {
        let x = CGFloat.random(in: (rect.minX + margin)...(rect.maxX - margin))
        let y = CGFloat.random(in: (rect.minY + margin)...(rect.maxY - margin))
        return CGPoint(x: x, y: y)
    }
}

extension SKScene {
    func createGradientBackground(startColor: String, endColor: String) {
        let gradientLayer = CAGradientLayer()
        gradientLayer.frame = CGRect(x: 0, y: 0, width: size.width, height: size.height)
        gradientLayer.colors = [
            UIColor(hexString: startColor).cgColor,
            UIColor(hexString: endColor).cgColor
        ]
        gradientLayer.startPoint = CGPoint(x: 0.5, y: 0)
        gradientLayer.endPoint = CGPoint(x: 0.5, y: 1)

        if let view = self.view {
            view.layer.insertSublayer(gradientLayer, at: 0)
        }
    }
}
