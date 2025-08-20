//
//  openid4vp_deep_linkApp.swift
//  openid4vp-deep-link
//
//  Created by Tom Schneider on 20.08.25.
//

import SwiftUI

@main
struct openid4vp_deep_linkApp: App {

    @StateObject private var deepLinkManager = DeepLinkManager()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(deepLinkManager)
                .onOpenURL { url in
                    deepLinkManager.handle(url: url)
                }
        }
    }
    
}
