//
//  PostsViewModel.swift
//  SwiftUIApp
//
//  Created by Joe Basset on 01/11/2025.
//

import SwiftUI
import Observation

@Observable
class PostsViewModel {
	var posts: [Post] = []
	var isLoading = false
	var error: String?

	func fetchPosts() async {
		isLoading = true
		defer { isLoading = false }

		do {
			let url = URL(string: "https://jsonplaceholder.typicode.com/posts")!
			let (data, _) = try await URLSession.shared.data(from: url)
			posts = try JSONDecoder().decode([Post].self, from: data)
		} catch {
			self.error = error.localizedDescription
		}
	}
}

struct Post: Codable, Identifiable {
	let id: Int
	let title: String
}
