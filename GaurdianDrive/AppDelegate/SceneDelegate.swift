//
//  SceneDelegate.swift
//  GaurdianDrive
//

import GoogleSignIn
import UIKit

/// Owns the app's single window (UIScene life cycle).
///
/// Apps built with the iOS 27 SDK (Xcode 27) must use this life cycle: without it UIKit
/// stops the app at launch, on the splash screen (Apple TN3187). It works the same on every
/// iOS version the app supports.
///
/// When iOS wakes the app in the background (location event, silent push) there may be no
/// scene at all, so nothing needed for tracking or app locking may live here. That belongs
/// in `AppDelegate.restoreSessionIfNeeded()`.
final class SceneDelegate: UIResponder, UIWindowSceneDelegate {

    var window: UIWindow?

    func scene(
        _ scene: UIScene,
        willConnectTo session: UISceneSession,
        options connectionOptions: UIScene.ConnectionOptions
    ) {
        guard let windowScene = scene as? UIWindowScene else { return }

        // UIKit creates the window from Main.storyboard (see the scene manifest in Info.plist).
        let sceneWindow = self.window ?? UIWindow(windowScene: windowScene)
        sceneWindow.overrideUserInterfaceStyle = .light
        self.window = sceneWindow

        // The rest of the app reaches the window through `appDelegate.window`.
        appDelegate.window = sceneWindow
        appDelegate.checkLogin()

        self.openURLs(connectionOptions.urlContexts)
    }

    func sceneDidDisconnect(_ scene: UIScene) {
        // iOS can drop the scene of a backgrounded app and connect a new one later.
        if appDelegate.window === self.window {
            appDelegate.window = nil
        }
    }

    func scene(_ scene: UIScene, openURLContexts URLContexts: Set<UIOpenURLContext>) {
        self.openURLs(URLContexts)
    }

    private func openURLs(_ contexts: Set<UIOpenURLContext>) {
        for context in contexts {
            _ = GIDSignIn.sharedInstance.handle(context.url)
        }
    }
}
