//
//  LearnOneApp.swift
//  LearnOne
//
//  Created by Srishankar Sumatharan on 2025-11-20.
//

import SwiftUI

@main
struct LearnOneApp: App {
    
    @StateObject var bookViewModel = BookViewModel()
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(bookViewModel)
        }
    }
}
