//
//  SearchView.swift
//  SwiftUIApp
//
//  Created by Joe Basset on 01/11/2025.
//

import SwiftUI


struct SearchView: View {
	
	@Environment(PostsViewModel.self) private var model
	
	   var body: some View {
		   List(model.posts) { post in
			   Text(post.title)
		   }
		   .overlay {
			   if model.isLoading { ProgressView() }
		   }
	   }
   }


#Preview {
	ContentView()
}
