import UIKit
import Flutter

@main
@objc class AppDelegate: FlutterAppDelegate {
    
    lazy var flutterEngine: FlutterEngine = {
        let engine = FlutterEngine(name: "my_engine")
        engine.run()
        return engine
    }()
    
    override func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
    ) -> Bool {
        
        // 先触发 lazy 初始化
        _ = self.flutterEngine
        
        // 注册所有插件
        GeneratedPluginRegistrant.register(with: self.flutterEngine)
        
        // 注册自定义 Channel
        setupMethodChannel()
        
        // 创建 TabBarController
        let tabBarController = UITabBarController()
        
        // Tab 1: 原生首页
        let homeVC = HomeViewController()
        homeVC.tabBarItem = UITabBarItem(
            title: "首页",
            image: UIImage(systemName: "house"),
            selectedImage: UIImage(systemName: "house.fill")
        )
        let nav1 = UINavigationController(rootViewController: homeVC)
        
        // Tab 2: Flutter 页面
        let flutterVC = FlutterViewController(engine: self.flutterEngine, nibName: nil, bundle: nil)
        flutterVC.tabBarItem = UITabBarItem(
            title: "Flutter",
            image: UIImage(systemName: "sparkles"),
            selectedImage: UIImage(systemName: "sparkles")
        )
        flutterVC.view.backgroundColor = .white
        
        tabBarController.viewControllers = [nav1, flutterVC]
        tabBarController.selectedIndex = 0
        
        // 设置 window
        self.window = UIWindow(frame: UIScreen.main.bounds)
        self.window?.rootViewController = tabBarController
        self.window?.makeKeyAndVisible()
        
        return true
    }
    
    private func setupMethodChannel() {
        // ✅ 使用 self.flutterEngine，不要强制解包
        let channel = FlutterMethodChannel(
            name: "com.example/tab_switch",
            binaryMessenger: self.flutterEngine.binaryMessenger
        )
        
        channel.setMethodCallHandler { [weak self] (call, result) in
            guard let self = self else { 
                result(FlutterError(code: "UNAVAILABLE", message: "AppDelegate released", details: nil))
                return 
            }
            
            switch call.method {
            case "switchToNativeTab":
                DispatchQueue.main.async {
                    if let tabBar = self.window?.rootViewController as? UITabBarController {
                        tabBar.selectedIndex = 0
                        result(true)
                    } else {
                        result(FlutterError(code: "ERROR", message: "TabBar not found", details: nil))
                    }
                }
            default:
                result(FlutterMethodNotImplemented)
            }
        }
        
        print("✅ MethodChannel registered")
    }
}