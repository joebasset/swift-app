//
//  ContentView.swift
//  SwiftUIApp
//
//  Created by Joe Basset on 28/10/2025.
//

import SwiftUI

struct ContentView: View {

	
	@State private var selectedTab = 0
	@State private var count:Int = 0


	var body: some View {
		TabView(selection: $selectedTab) {
			Tab("Received", systemImage: "tray.and.arrow.down.fill", value: 0) {
			HomeView()
			}


			Tab("Sent", systemImage: "tray.and.arrow.up.fill", value: 1) {
				SearchView()
			}


			Tab("Account", systemImage: "person.crop.circle.fill", value: 2) {
				ProfileView()
			}
		}.tabViewStyle(.sidebarAdaptable)
	}
	
    }


	


	struct ProfileView: View {
		var body: some View {
			Text("👤 Profile Tab")
				.font(.largeTitle)
		}
	}

#Preview {
    ContentView()
}
