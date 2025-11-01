//
//  HomeView.swift
//  SwiftUIApp
//
//  Created by Joe Basset on 01/11/2025.
//
import SwiftUI

struct HomeView: View {
	@Environment(PostsViewModel.self) private var model



	var body: some View {
		NavigationView {
					List(model.posts) { post in
						Text(post.title)
							.onTapGesture {
								print("hello \(post.id)")
							}
					}
			
					.overlay {
						if model.isLoading { ProgressView() }
					}
					.task {
						await model.fetchPosts()
						print("✅ Posts fetched:", model.posts[0])
					}
					.refreshable{
						await model.fetchPosts()
						print("✅ Posts fetched: 2", model.posts[1])
					}
					
				}
			
	}
}

#Preview {
	ContentView()
		.environment(PostsViewModel())
}
