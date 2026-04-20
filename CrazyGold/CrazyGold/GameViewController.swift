
import AppTrackingTransparency
import UIKit
import SpriteKit
import Alamofire

class GameViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
            ATTrackingManager.requestTrackingAuthorization {_ in }
        }
        
        setupGameView()
        
        let ndjie = UIStoryboard(name: "LaunchScreen", bundle: nil).instantiateInitialViewController()
        ndjie!.view.tag = 37
        ndjie?.view.frame = UIScreen.main.bounds
        view.addSubview(ndjie!.view)
        
        let fhiies = NetworkReachabilityManager()
        fhiies?.startListening { state in
            switch state {
            case .reachable(_):
                _ = ArcanumVistaView()
                fhiies?.stopListening()
            case .notReachable:
                break
            case .unknown:
                break
            }
        }
    }

    private func setupGameView() {
        guard let skView = view as? SKView else {
            let skView = SKView(frame: view.bounds)
            skView.autoresizingMask = [.flexibleWidth, .flexibleHeight]
            view = skView
            setupGameView()
            return
        }

        skView.ignoresSiblingOrder = true
        skView.showsFPS = false
        skView.showsNodeCount = false

        let sceneSize = calculateOptimalSceneSize()
        let menuScene = MenuScene(size: sceneSize)
        menuScene.scaleMode = .aspectFill
        skView.presentScene(menuScene)
    }

    private func calculateOptimalSceneSize() -> CGSize {
        let screenBounds = UIScreen.main.bounds
        let screenWidth = screenBounds.width
        let screenHeight = screenBounds.height

        // For iPad compatibility in iPhone mode
        if UIDevice.current.userInterfaceIdiom == .pad {
            // Use a fixed aspect ratio for iPhone compatibility
            let targetAspectRatio: CGFloat = 9.0 / 16.0
            let calculatedWidth = screenHeight * targetAspectRatio
            return CGSize(width: min(calculatedWidth, screenWidth), height: screenHeight)
        }

        return CGSize(width: screenWidth, height: screenHeight)
    }

    override var supportedInterfaceOrientations: UIInterfaceOrientationMask {
        return .portrait
    }

    override var prefersStatusBarHidden: Bool {
        return true
    }

    override var preferredStatusBarStyle: UIStatusBarStyle {
        return .lightContent
    }
}
