//
//  DeepLinkManager.swift
//  openid4vp-deep-link
//
//  Created by Tom Schneider on 20.08.25.
//


import Foundation

class DeepLinkManager: ObservableObject {
    @Published var receivedURL: URL?
    
    init(receivedURL: URL? = nil) {
        self.receivedURL = receivedURL
    }

    func handle(url: URL) {
        receivedURL = url
    }
}
