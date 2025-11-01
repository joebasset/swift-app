//
//  SwiftUIAppApp.swift
//  SwiftUIApp
//
//  Created by Joe Basset on 28/10/2025.
//

import SwiftUI

@main
struct SwiftUIAppApp: App {
	@State private var model = PostsViewModel()


    var body: some Scene {
        WindowGroup {
            ContentView()
				.environment(model)
        }
    }
}
