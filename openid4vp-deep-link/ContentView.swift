//
//  ContentView.swift
//  openid4vp-deep-link
//
//  Created by Tom Schneider on 20.08.25.
//

import SwiftUI

struct ContentView: View {
    @EnvironmentObject var deepLinkManager: DeepLinkManager
    
    var body: some View {
        VStack(spacing: 20) {
            Text("Deep Link Demo")
                .font(.title)
            
            if let url = deepLinkManager.receivedURL {
                Text("Opened via URL:")
                Text(url.absoluteString)
                    .font(.system(.body, design: .monospaced))
                    .foregroundColor(.blue)
                    .multilineTextAlignment(.center)
            } else {
                Text("No deep link received yet.")
                    .foregroundColor(.gray)
            }
        }
        .padding()
        
        //        VStack {
        //            Image(systemName: "globe")
        //                .imageScale(.large)
        //                .foregroundStyle(.tint)
        //            Text("Hello, world!")
        //        }
        //        .padding()
    }
}

#Preview {
    ContentView()
        .environmentObject(DeepLinkManager(receivedURL: URL(string: "abc012://?sdasdfkkmkfsvmkfmkmdsfvfkdmvkfmvfmvdkmkdvmdfkvmdfk&asd=sdsa")))
}
