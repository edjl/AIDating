//
//  AIDatingApp.swift
//  AIDating
//
//  Created by Edward Lee on 2024-04-15.
//

import SwiftUI
import FirebaseCore
import RealmSwift

class RealmController: ObservableObject {
    var configuration: Realm.Configuration {
        let config = Realm.Configuration()
        return config
    }

    lazy var realm: Realm = {
        try! Realm(configuration: configuration)
    }()
}

class AppDelegate: NSObject, UIApplicationDelegate {
    
    func application(_ application: UIApplication,
                       didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey : Any]? = nil) -> Bool {
        
        FirebaseApp.configure()
        return true
    }
    
    func application(_ application: UIApplication, supportedInterfaceOrientationsFor window: UIWindow?) -> UIInterfaceOrientationMask {
        return .portrait
    }
}


@main
struct AIDatingApp: SwiftUI.App {
    @UIApplicationDelegateAdaptor(AppDelegate.self) var delegate
    @StateObject private var realmController = RealmController()
    var body: some Scene {
        WindowGroup {
            MainTabView(userStats: UserStats())
                .environment(\.realmConfiguration, realmController.configuration)
                .environment(\.realm, realmController.realm)
        }
    }
}
