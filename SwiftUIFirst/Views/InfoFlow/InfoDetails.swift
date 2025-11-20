//
//  InfoDetails.swift
//  SwiftUIFirst
//
//  Created by Artem Apokin on 19.11.2025.
//

import SwiftUI

struct InfoDetails: View {
    let post: Post

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                post.image
                    .resizable()
                    .scaledToFit()
                    .cornerRadius(12)
                    .shadow(radius: 5)
                Text(post.title)
                    .font(.largeTitle)
                    .fontWeight(.bold)
                Text(post.description)
                    .font(.body)
                    .foregroundColor(.secondary)
                Spacer()
            }
            .padding()
        }
        .navigationTitle(post.title)
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct InfoDetails_Previews: PreviewProvider {
    static var previews: some View {
        NavigationView {
            InfoDetails(post: posts[0])
        }
    }
}
