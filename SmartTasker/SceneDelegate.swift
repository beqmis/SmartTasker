import UIKit
import SwiftData

class SceneDelegate: UIResponder, UIWindowSceneDelegate {

    var window: UIWindow?
    
    lazy var modelContainer: ModelContainer = {
            try! ModelContainer(for: TaskEntity.self)
        }()
    lazy var modelContext = ModelContext(modelContainer)

    func scene(_ scene: UIScene, willConnectTo session: UISceneSession,
                   options connectionOptions: UIScene.ConnectionOptions) {
            guard let ws = scene as? UIWindowScene else { return }
        
        let vm = TaskViewModel(context: modelContext)
        
        let root = TaskViewController(viewModel: vm)
        let nav = UINavigationController(rootViewController: root)
        
        // Настроим окно
        window = UIWindow(windowScene: ws)
        window?.rootViewController = nav
        window?.makeKeyAndVisible()
    }
    
    func sceneDidDisconnect(_ scene: UIScene) { }
    
    func sceneDidBecomeActive(_ scene: UIScene) { }
    
    func sceneWillResignActive(_ scene: UIScene) { }
    
    func sceneWillEnterForeground(_ scene: UIScene) { }
    
    func sceneDidEnterBackground(_ scene: UIScene) {
        try? modelContext.save()
    }
}
