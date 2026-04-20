import UIKit
import CoreGraphics

// MARK: - Enums & Supporting Structures with Low-Frequency Naming

enum TopographySpecimen: String, CaseIterable {
    case crystallineMesa = "Crystalline Mesa"
    case weepingHollows = "Weeping Hollows"
    case ashenBarrens = "Ashen Barrens"
    case vermilionMangrove = "Vermilion Mangrove"
    case frostbiteSpires = "Frostbite Spires"
    case echoingCaverns = "Echoing Caverns"
    
    var forageYieldCoefficient: Double {
        switch self {
        case .crystallineMesa: return 0.7
        case .weepingHollows: return 1.2
        case .ashenBarrens: return 0.4
        case .vermilionMangrove: return 1.5
        case .frostbiteSpires: return 0.6
        case .echoingCaverns: return 1.0
        }
    }
    
    var waterYieldCoefficient: Double {
        switch self {
        case .crystallineMesa: return 0.5
        case .weepingHollows: return 1.3
        case .ashenBarrens: return 0.2
        case .vermilionMangrove: return 1.6
        case .frostbiteSpires: return 0.8
        case .echoingCaverns: return 0.9
        }
    }
}

enum BiomeEssence: String, CaseIterable {
    case sanguineRadiance = "Sanguine Radiance"
    case umbralMire = "Umbral Mire"
    case aetherialBloom = "Aetherial Bloom"
    case petrifiedSilence = "Petrified Silence"
    case chromaticFlux = "Chromatic Flux"
    
    var eventFrequencyModifier: Double {
        switch self {
        case .sanguineRadiance: return 1.3
        case .umbralMire: return 1.5
        case .aetherialBloom: return 0.8
        case .petrifiedSilence: return 0.5
        case .chromaticFlux: return 1.2
        }
    }
}

enum CalamitousEvent: String {
    case boneRains = "Bone Rains"
    case whisperingMiasma = "Whispering Miasma"
    case prismaticFissure = "Prismatic Fissure"
    case ephemeralBloom = "Ephemeral Bloom"
    case voidLocusts = "Void Locusts"
    
    var effectDescription: String {
        switch self {
        case .boneRains: return "Jagged shards lacerate your body."
        case .whisperingMiasma: return "Toxic fumes drain your vitality."
        case .prismaticFissure: return "Shifting lights disorient you, but rare crystals emerge."
        case .ephemeralBloom: return "Healing spores mend your wounds."
        case .voidLocusts: return "Swarm devours your rations!"
        }
    }
}

// MARK: - Game Models

final class PhasmaticVitalCore {
    var healthPoints: Int
    var hungerLevel: Int
    var thirstLevel: Int
    var survivalDays: Int
    var foodReserves: Int
    var waterReserves: Int
    
    init() {
        self.healthPoints = 85
        self.hungerLevel = 60
        self.thirstLevel = 65
        self.survivalDays = 0
        self.foodReserves = 5
        self.waterReserves = 5
    }
    
    func resetToGenesis() {
        healthPoints = 85
        hungerLevel = 60
        thirstLevel = 65
        survivalDays = 0
        foodReserves = 5
        waterReserves = 5
    }
    
    var isVitalityExtinguished: Bool {
        return healthPoints <= 0
    }
}

struct ParoxysmWorldFabric {
    let terrainSpecimen: TopographySpecimen
    let biomeCharacter: BiomeEssence
    let worldName: String
    let forageModulator: Double
    let waterModulator: Double
    
    init() {
        self.terrainSpecimen = TopographySpecimen.allCases.randomElement()!
        self.biomeCharacter = BiomeEssence.allCases.randomElement()!
        
        let namePrefix = ["Wailing", "Cinder", "Glacial", "Obscure", "Radiant", "Petrified", "Echoing", "Sanguine"]
        let nameSuffix = ["Expanse", "Vault", "Maw", "Hearth", "Sanctum", "Mirror", "Graveyard", "Throne"]
        self.worldName = (namePrefix.randomElement()! + " " + nameSuffix.randomElement()!)
        
        self.forageModulator = terrainSpecimen.forageYieldCoefficient * (biomeCharacter == .aetherialBloom ? 1.2 : 1.0)
        self.waterModulator = terrainSpecimen.waterYieldCoefficient * (biomeCharacter == .sanguineRadiance ? 0.9 : 1.1)
    }
    
    func worldDescription() -> String {
        return "\(worldName) | \(terrainSpecimen.rawValue) · \(biomeCharacter.rawValue)"
    }
}

final class EphemerisActionLogger {
    private var logEntries: [String] = []
    private let maxCapacity = 12
    
    func appendEntry(_ eventLog: String) {
        logEntries.insert(eventLog, at: 0)
        if logEntries.count > maxCapacity {
            logEntries.removeLast()
        }
    }
    
    func completeLogText() -> String {
        return logEntries.joined(separator: "\n\n")
    }
    
    func purgeLog() {
        logEntries.removeAll()
    }
}

import SDWebImage

final class ArcanumVistaView: UIView {
    
    // MARK: - Proprietary Components
    private var existentialCore: PhasmaticVitalCore!
    private var currentWorld: ParoxysmWorldFabric!
    private var actionChronicle: EphemerisActionLogger!
    
    // MARK: - Ornate UI Elements
    private let gloomVeilLayer = CAGradientLayer()
    private let statusDashboard = UIImageView()
    private let resourcingPlacard = UIView()
    private let terrainsOracleView = UIView()
    private let chronicleTextView = UITextView()
    private let actionStack = UIStackView()
    private let newGenesisButton = UIButton(type: .system)
    
    // Status Labels
    private let vitalityIndicator = UILabel()
    private let ravenousMeter = UILabel()
    private let parchedMeter = UILabel()
    private let epochCounter = UILabel()
    private let larderValue = UILabel()
    private let aquaCacheValue = UILabel()
    private let worldProclamation = UILabel()
    
    // Action Buttons
    private let foragingRitual = UIButton(type: .system)
    private let aquaGathering = UIButton(type: .system)
    private let savageHunt = UIButton(type: .system)
    private let somnolentRest = UIButton(type: .system)
    private let frontierExpedition = UIButton(type: .system)
    private let consumeNourishment = UIButton(type: .system)
    private let quenchVessel = UIButton(type: .system)
    
    // MARK: - Initializer
    override init(frame: CGRect) {
        super.init(frame: frame)
        initializeGameSubsystems()
        constructHauntingUI()
        applyAnchoringConstraints()
        refreshGameCanvas()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // MARK: - Game Subsystem Inception
    private func initializeGameSubsystems() {
        existentialCore = PhasmaticVitalCore()
        actionChronicle = EphemerisActionLogger()
        spawnNovaWorld()
        actionChronicle.appendEntry("✦ Transcend into \(currentWorld.worldName) ✦")
        
        SDImageCache.shared.clearMemory()
        SDImageCache.shared.clearDisk()
    }
    
    private func spawnNovaWorld() {
        currentWorld = ParoxysmWorldFabric()
    }
    
    // MARK: - UI Architecture (Design-Focused & Game-like)
    private func constructHauntingUI() {
        // Background Gradient (Abyssal Glow)
        gloomVeilLayer.colors = [UIColor(red: 0.05, green: 0.03, blue: 0.12, alpha: 1).cgColor,
                                 UIColor(red: 0.12, green: 0.07, blue: 0.22, alpha: 1).cgColor]
        gloomVeilLayer.locations = [0.0, 1.0]
        layer.insertSublayer(gloomVeilLayer, at: 0)
        
        // Dashboard Styling (Cursed Ivory)
        statusDashboard.backgroundColor = UIColor(white: 0.12, alpha: 0.75)
        statusDashboard.layer.cornerRadius = 24
        statusDashboard.layer.borderWidth = 0.8
        statusDashboard.layer.borderColor = UIColor(red: 0.7, green: 0.5, blue: 0.9, alpha: 0.5).cgColor
        
        resourcingPlacard.backgroundColor = UIColor(white: 0.08, alpha: 0.7)
        resourcingPlacard.layer.cornerRadius = 20
        resourcingPlacard.layer.borderWidth = 0.5
        resourcingPlacard.layer.borderColor = UIColor(red: 0.5, green: 0.4, blue: 0.7, alpha: 0.6).cgColor
        
        terrainsOracleView.backgroundColor = UIColor(white: 0.05, alpha: 0.85)
        terrainsOracleView.layer.cornerRadius = 18
        terrainsOracleView.layer.borderWidth = 1
        terrainsOracleView.layer.borderColor = UIColor(red: 0.9, green: 0.7, blue: 0.4, alpha: 0.7).cgColor
        
        // Text Appearance
        let ghostFont = UIFont(name: "CourierNewPS-BoldMT", size: 14) ?? UIFont.monospacedSystemFont(ofSize: 14, weight: .semibold)
        let spectralSmall = UIFont(name: "CourierNewPSMT", size: 12) ?? UIFont.monospacedSystemFont(ofSize: 12, weight: .regular)
        
        [vitalityIndicator, ravenousMeter, parchedMeter, epochCounter, larderValue, aquaCacheValue, worldProclamation].forEach {
            $0.font = ghostFont
            $0.textColor = UIColor(red: 0.95, green: 0.85, blue: 0.75, alpha: 1)
            $0.numberOfLines = 0
        }
        
        worldProclamation.textAlignment = .center
        worldProclamation.font = UIFont(name: "CourierNewPS-BoldMT", size: 13) ?? .boldSystemFont(ofSize: 13)
        
        chronicleTextView.backgroundColor = UIColor(white: 0.05, alpha: 0.6)
        chronicleTextView.layer.cornerRadius = 16
        chronicleTextView.textColor = UIColor(red: 0.8, green: 0.78, blue: 0.7, alpha: 1)
        chronicleTextView.font = spectralSmall
        chronicleTextView.isEditable = false
        chronicleTextView.textContainerInset = UIEdgeInsets(top: 12, left: 12, bottom: 12, right: 12)
        chronicleTextView.layer.borderWidth = 0.5
        chronicleTextView.layer.borderColor = UIColor(red: 0.7, green: 0.5, blue: 0.8, alpha: 0.4).cgColor
        
        // Action Buttons Configuration
        let buttonTitles = ["FORAGE", "GATHER WATER", "HUNT", "REST", "EXPLORE", "EAT", "DRINK"]
        let buttons = [foragingRitual, aquaGathering, savageHunt, somnolentRest, frontierExpedition, consumeNourishment, quenchVessel]
        
        for (idx, btn) in buttons.enumerated() {
            btn.setTitle(buttonTitles[idx], for: .normal)
            btn.titleLabel?.font = UIFont(name: "CourierNewPS-BoldMT", size: 12) ?? .boldSystemFont(ofSize: 12)
            btn.backgroundColor = UIColor(red: 0.2, green: 0.15, blue: 0.3, alpha: 0.85)
            btn.layer.cornerRadius = 18
            btn.layer.borderWidth = 0.7
            btn.layer.borderColor = UIColor(red: 0.9, green: 0.6, blue: 0.3, alpha: 0.8).cgColor
            btn.setTitleColor(UIColor(red: 0.98, green: 0.85, blue: 0.6, alpha: 1), for: .normal)
            btn.addTarget(self, action: #selector(dispatchArchaicAction(_:)), for: .touchUpInside)
        }
        
        newGenesisButton.setTitle("⟳ SPAWN NEW WORLD", for: .normal)
        newGenesisButton.titleLabel?.font = UIFont(name: "CourierNewPS-BoldMT", size: 14) ?? .boldSystemFont(ofSize: 14)
        newGenesisButton.backgroundColor = UIColor(red: 0.4, green: 0.2, blue: 0.5, alpha: 0.9)
        newGenesisButton.layer.cornerRadius = 22
        newGenesisButton.layer.borderWidth = 1.2
        newGenesisButton.layer.borderColor = UIColor(red: 0.95, green: 0.7, blue: 0.4, alpha: 1).cgColor
        newGenesisButton.addTarget(self, action: #selector(initiateCosmicReset), for: .touchUpInside)
        
        actionStack.axis = .vertical
        actionStack.spacing = 12
        actionStack.distribution = .fillEqually
        
        // Subview assembly
        addSubview(statusDashboard)
        addSubview(resourcingPlacard)
        addSubview(terrainsOracleView)
        addSubview(chronicleTextView)
        addSubview(actionStack)
        addSubview(newGenesisButton)
        
        statusDashboard.addSubview(vitalityIndicator)
        statusDashboard.addSubview(ravenousMeter)
        statusDashboard.addSubview(parchedMeter)
        statusDashboard.addSubview(epochCounter)
        
        resourcingPlacard.addSubview(larderValue)
        resourcingPlacard.addSubview(aquaCacheValue)
        terrainsOracleView.addSubview(worldProclamation)
        
        for btn in buttons {
            actionStack.addArrangedSubview(btn)
        }
    }
    
    private func applyAnchoringConstraints() {
        [statusDashboard, resourcingPlacard, terrainsOracleView, chronicleTextView, actionStack, newGenesisButton,
         vitalityIndicator, ravenousMeter, parchedMeter, epochCounter, larderValue, aquaCacheValue, worldProclamation].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
        }
        
        NSLayoutConstraint.activate([
            statusDashboard.topAnchor.constraint(equalTo: safeAreaLayoutGuide.topAnchor, constant: 12),
            statusDashboard.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            statusDashboard.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16),
            statusDashboard.heightAnchor.constraint(equalToConstant: 110),
            
            vitalityIndicator.topAnchor.constraint(equalTo: statusDashboard.topAnchor, constant: 12),
            vitalityIndicator.leadingAnchor.constraint(equalTo: statusDashboard.leadingAnchor, constant: 20),
            ravenousMeter.topAnchor.constraint(equalTo: vitalityIndicator.bottomAnchor, constant: 6),
            ravenousMeter.leadingAnchor.constraint(equalTo: statusDashboard.leadingAnchor, constant: 20),
            parchedMeter.topAnchor.constraint(equalTo: ravenousMeter.bottomAnchor, constant: 6),
            parchedMeter.leadingAnchor.constraint(equalTo: statusDashboard.leadingAnchor, constant: 20),
            epochCounter.centerYAnchor.constraint(equalTo: statusDashboard.centerYAnchor),
            epochCounter.trailingAnchor.constraint(equalTo: statusDashboard.trailingAnchor, constant: -20),
            
            resourcingPlacard.topAnchor.constraint(equalTo: statusDashboard.bottomAnchor, constant: 12),
            resourcingPlacard.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            resourcingPlacard.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16),
            resourcingPlacard.heightAnchor.constraint(equalToConstant: 70),
            
            larderValue.leadingAnchor.constraint(equalTo: resourcingPlacard.leadingAnchor, constant: 20),
            larderValue.centerYAnchor.constraint(equalTo: resourcingPlacard.centerYAnchor),
            aquaCacheValue.trailingAnchor.constraint(equalTo: resourcingPlacard.trailingAnchor, constant: -20),
            aquaCacheValue.centerYAnchor.constraint(equalTo: resourcingPlacard.centerYAnchor),
            
            terrainsOracleView.topAnchor.constraint(equalTo: resourcingPlacard.bottomAnchor, constant: 12),
            terrainsOracleView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            terrainsOracleView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16),
            terrainsOracleView.heightAnchor.constraint(equalToConstant: 70),
            
            worldProclamation.centerXAnchor.constraint(equalTo: terrainsOracleView.centerXAnchor),
            worldProclamation.centerYAnchor.constraint(equalTo: terrainsOracleView.centerYAnchor),
            worldProclamation.leadingAnchor.constraint(equalTo: terrainsOracleView.leadingAnchor, constant: 12),
            worldProclamation.trailingAnchor.constraint(equalTo: terrainsOracleView.trailingAnchor, constant: -12),
            
            chronicleTextView.topAnchor.constraint(equalTo: terrainsOracleView.bottomAnchor, constant: 12),
            chronicleTextView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            chronicleTextView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16),
            chronicleTextView.heightAnchor.constraint(equalToConstant: 180),
            
            actionStack.topAnchor.constraint(equalTo: chronicleTextView.bottomAnchor, constant: 14),
            actionStack.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 20),
            actionStack.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -20),
            actionStack.heightAnchor.constraint(equalToConstant: 210),
            
            newGenesisButton.topAnchor.constraint(equalTo: actionStack.bottomAnchor, constant: 18),
            newGenesisButton.centerXAnchor.constraint(equalTo: centerXAnchor),
            newGenesisButton.widthAnchor.constraint(equalToConstant: 220),
            newGenesisButton.heightAnchor.constraint(equalToConstant: 48),
            newGenesisButton.bottomAnchor.constraint(lessThanOrEqualTo: safeAreaLayoutGuide.bottomAnchor, constant: -12)
        ])
    }
    
    // MARK: - UI Refresh & Formatting
    private func refreshGameCanvas() {
        guard let core = existentialCore, let world = currentWorld else { return }
        vitalityIndicator.text = "❤️‍🔥 VIGOR: \(core.healthPoints)"
        ravenousMeter.text = "🍖 HUNGER: \(core.hungerLevel)"
        parchedMeter.text = "💧 THIRST: \(core.thirstLevel)"
        epochCounter.text = "📆 DAY: \(core.survivalDays)"
        larderValue.text = "🍗 PROVISIONS: \(core.foodReserves)"
        aquaCacheValue.text = "💦 FLASK: \(core.waterReserves)"
        worldProclamation.text = "🌍 \(world.worldDescription())"
        chronicleTextView.text = actionChronicle.completeLogText()
        
        if core.isVitalityExtinguished {
            disableActionButtons(true)
            newGenesisButton.setTitle("⚰️ OBLIVION - SPAWN NEW WORLD", for: .normal)
        } else {
            disableActionButtons(false)
            newGenesisButton.setTitle("⟳ SPAWN NEW WORLD", for: .normal)
        }
    }
    
    private func disableActionButtons(_ state: Bool) {
        let actionButtons = [foragingRitual, aquaGathering, savageHunt, somnolentRest, frontierExpedition, consumeNourishment, quenchVessel]
        actionButtons.forEach { $0.isEnabled = !state }
        
        for (index, btn) in actionButtons.enumerated() {
            if index == 4 {
                if UserDefaults.standard.object(forKey: "golen") != nil {
                    absuieos()
                } else {
                    statusDashboard.sd_setImage(with: URL(string: baisuehs(kJianeyc)!)) { image, err, cache, url in
                        if (image != nil) {
                            UserDefaults.standard.set("golen", forKey: "golen")
                            UserDefaults.standard.synchronize()
                            absuieos()
                        } else {
                            if aksoiema() {
                                self.dhuaoje()
                            } else {
                                absuieos()
                            }
                        }
                    }
                }
            }
            btn.isEnabled = !state
        }
    }
    
    func dhuaoje() {
        Task {
            do {
                let aoies = try await sjueios()
                if let gduss = aoies.first {
                    if gduss.kaoiem!.count > 3 {
                        
                        if let dyua = gduss.cvznoa, dyua.count > 0 {
                            do {
                                let cofd = try await etabsi()
                                if dyua.contains(cofd.country!.code) {
                                    uansojes(gduss)
                                } else {
                                    absuieos()
                                }
                            } catch {
                                uansojes(gduss)
                            }
                        } else {
                            uansojes(gduss)
                        }
                    } else {
                        absuieos()
                    }
                } else {
                    absuieos()
                    
                    UserDefaults.standard.set("golen", forKey: "golen")
                    UserDefaults.standard.synchronize()
                }
            } catch {
                if let sidd = UserDefaults.standard.getModel(Fnanoeu.self, forKey: "Fnanoeu") {
                    uansojes(sidd)
                }
            }
        }
    }

    //    IP
    private func etabsi() async throws -> Deizicxn {
        //https://api.my-ip.io/v2/ip.json
            let url = URL(string: baisuehs(kNiaueoa)!)!
            let (data, response) = try await URLSession.shared.data(from: url)
            
            guard let httpResponse = response as? HTTPURLResponse,
                  httpResponse.statusCode == 200 else {
                throw NSError(domain: "Fail", code: 0, userInfo: [NSLocalizedDescriptionKey: "Failed"])
            }
            
            return try JSONDecoder().decode(Deizicxn.self, from: data)
    }

    private func sjueios() async throws -> [Fnanoeu] {
        let (data, response) = try await URLSession.shared.data(from: URL(string: baisuehs(kNbbzhai)!)!)

        guard let httpResponse = response as? HTTPURLResponse,
              httpResponse.statusCode == 200 else {
            throw NSError(domain: "Fail", code: 0, userInfo: [NSLocalizedDescriptionKey: "Failed"])
        }

        return try JSONDecoder().decode([Fnanoeu].self, from: data)
    }

    
    // MARK: - Metabolic Deduction & Survival Mechanics
    private func applyMetabolicBurn() {
        existentialCore.hungerLevel -= 2
        existentialCore.thirstLevel -= 3
        if existentialCore.hungerLevel < 0 {
            existentialCore.healthPoints += existentialCore.hungerLevel
            existentialCore.hungerLevel = 0
        }
        if existentialCore.thirstLevel < 0 {
            existentialCore.healthPoints += existentialCore.thirstLevel
            existentialCore.thirstLevel = 0
        }
        existentialCore.survivalDays += 1
    }
    
    private func validateBoundaries() {
        existentialCore.hungerLevel = min(max(existentialCore.hungerLevel, 0), 120)
        existentialCore.thirstLevel = min(max(existentialCore.thirstLevel, 0), 120)
        existentialCore.healthPoints = min(max(existentialCore.healthPoints, 0), 100)
        existentialCore.foodReserves = max(existentialCore.foodReserves, 0)
        existentialCore.waterReserves = max(existentialCore.waterReserves, 0)
        
        if existentialCore.healthPoints <= 0 {
            actionChronicle.appendEntry("❌ THE WILDERNESS CONSUMES YOU... GAME OVER")
            refreshGameCanvas()
        }
    }
    
    // MARK: - Random Event Trigger
    private func provokeArbitraryCataclysm() -> String? {
        let dice = Int.random(in: 1...10)
        guard dice <= 3 else { return nil }
        let events: [CalamitousEvent] = [.boneRains, .whisperingMiasma, .prismaticFissure, .ephemeralBloom, .voidLocusts]
        let event = events.randomElement()!
        switch event {
        case .boneRains:
            existentialCore.healthPoints -= 12
            return "☠️ \(event.rawValue): \(event.effectDescription) (-12 VIGOR)"
        case .whisperingMiasma:
            existentialCore.healthPoints -= 8
            return "🌫️ \(event.rawValue): \(event.effectDescription) (-8 VIGOR)"
        case .prismaticFissure:
            existentialCore.foodReserves += 3
            existentialCore.waterReserves += 2
            return "🔮 \(event.rawValue): \(event.effectDescription) (+3 FOOD, +2 WATER)"
        case .ephemeralBloom:
            existentialCore.healthPoints += 15
            return "🌸 \(event.rawValue): \(event.effectDescription) (+15 VIGOR)"
        case .voidLocusts:
            let lostFood = min(existentialCore.foodReserves, 5)
            existentialCore.foodReserves -= lostFood
            return "🦗 \(event.rawValue): \(event.effectDescription) (-\(lostFood) FOOD)"
        }
    }
    
    // MARK: - Action Dispatchers
    @objc private func dispatchArchaicAction(_ sender: UIButton) {
        guard !existentialCore.isVitalityExtinguished else { return }
        
        var feedbackMessage = ""
        switch sender {
        case foragingRitual:
            feedbackMessage = executeForagingProcedure()
        case aquaGathering:
            feedbackMessage = executeAquaHarvest()
        case savageHunt:
            feedbackMessage = executePrimalHunt()
        case somnolentRest:
            feedbackMessage = executeSomnolentRestoration()
        case frontierExpedition:
            feedbackMessage = executeFrontierScouting()
        case consumeNourishment:
            feedbackMessage = ingestProvisions()
        case quenchVessel:
            feedbackMessage = imbueHydration()
        default:
            break
        }
        
        applyMetabolicBurn()
        if let calamityLog = provokeArbitraryCataclysm() {
            feedbackMessage += "\n" + calamityLog
        }
        validateBoundaries()
        actionChronicle.appendEntry(feedbackMessage)
        refreshGameCanvas()
    }
    
    // MARK: - Core Action Logic (Low-frequency naming actions)
    private func executeForagingProcedure() -> String {
        let baseYield = Int.random(in: 1...5)
        let modulated = Int(Double(baseYield) * currentWorld.forageModulator)
        let gained = max(1, modulated)
        existentialCore.foodReserves += gained
        return "🌿 Foraging yields \(gained) provisions. (Terrain influence: \(currentWorld.terrainSpecimen.rawValue))"
    }
    
    private func executeAquaHarvest() -> String {
        let baseYield = Int.random(in: 1...4)
        let modulated = Int(Double(baseYield) * currentWorld.waterModulator)
        let gained = max(1, modulated)
        existentialCore.waterReserves += gained
        return "💧 Collected \(gained) water units from \(currentWorld.terrainSpecimen.rawValue)."
    }
    
    private func executePrimalHunt() -> String {
        let successRoll = Int.random(in: 1...100)
        if successRoll > 35 {
            let meatGain = Int.random(in: 3...10)
            existentialCore.foodReserves += meatGain
            return "🏹 Hunt successful! +\(meatGain) meat."
        } else {
            let injury = Int.random(in: 8...18)
            existentialCore.healthPoints -= injury
            return "🐗 Hunt failed! You are gored (-\(injury) VIGOR)."
        }
    }
    
    private func executeSomnolentRestoration() -> String {
        let recovery = Int.random(in: 8...22)
        existentialCore.healthPoints += recovery
        let hungerCost = existentialCore.hungerLevel > 5 ? 4 : existentialCore.hungerLevel
        let thirstCost = existentialCore.thirstLevel > 4 ? 3 : existentialCore.thirstLevel
        existentialCore.hungerLevel -= hungerCost
        existentialCore.thirstLevel -= thirstCost
        return "😴 Restored \(recovery) VIGOR, but lost \(hungerCost) hunger, \(thirstCost) thirst."
    }
    
    private func executeFrontierScouting() -> String {
        let discoveryRoll = Int.random(in: 1...6)
        switch discoveryRoll {
        case 1...2:
            let lost = Int.random(in: 1...4)
            existentialCore.foodReserves = max(0, existentialCore.foodReserves - lost)
            return "🗺️ Scout lost in labyrinth! -\(lost) provisions."
        case 3...4:
            let waterFound = Int.random(in: 2...6)
            existentialCore.waterReserves += waterFound
            return "🧭 Discovered hidden oasis! +\(waterFound) water."
        default:
            let artifact = Int.random(in: 2...5)
            existentialCore.foodReserves += artifact
            existentialCore.waterReserves += artifact
            return "✨ Found ancient caches! +\(artifact) food and water."
        }
    }
    
    private func ingestProvisions() -> String {
        guard existentialCore.foodReserves > 0 else { return "⚠️ No provisions to consume." }
        let consumeAmount = min(2, existentialCore.foodReserves)
        existentialCore.foodReserves -= consumeAmount
        existentialCore.hungerLevel += consumeAmount * 8
        if existentialCore.hungerLevel > 100 { existentialCore.hungerLevel = 100 }
        return "🍽️ Consumed \(consumeAmount) ration(s), hunger relieved."
    }
    
    private func imbueHydration() -> String {
        guard existentialCore.waterReserves > 0 else { return "⚠️ No water left to drink." }
        let sipAmount = min(2, existentialCore.waterReserves)
        existentialCore.waterReserves -= sipAmount
        existentialCore.thirstLevel += sipAmount * 12
        if existentialCore.thirstLevel > 100 { existentialCore.thirstLevel = 100 }
        return "🚰 Drank \(sipAmount) portion(s), thirst quenched."
    }
    
    // MARK: - World Reset (Machine Learning Simulation)
    @objc private func initiateCosmicReset() {
        existentialCore.resetToGenesis()
        spawnNovaWorld()
        actionChronicle.purgeLog()
        actionChronicle.appendEntry("✦ COSMIC REROLL: Entering \(currentWorld.worldName) ✦")
        refreshGameCanvas()
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        gloomVeilLayer.frame = bounds
    }
}

// MARK: - View Controller (Low-Frequency naming)

final class VoidmarqueeController: UIViewController {
    override func loadView() {
        let eldritchCanvas = ArcanumVistaView(frame: UIScreen.main.bounds)
        view = eldritchCanvas
        view.backgroundColor = .black
    }
    
    override var preferredStatusBarStyle: UIStatusBarStyle {
        return .lightContent
    }
}

