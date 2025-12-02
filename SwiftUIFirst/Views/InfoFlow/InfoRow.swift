//
//  InfoRow.swift
//  SwiftUIFirst
//
//  Created by Artem Apokin on 19.11.2025.
//

import SwiftUI

import SwiftUI

struct InfoRow: View {
    let post: Post
    let height: CGFloat

    var body: some View {
        HStack(spacing: 15) {
            post.image
                .resizable()
                .scaledToFill()
                .frame(width: 60, height: 60)
                .clipShape(RoundedRectangle(cornerRadius: 8))
                .shadow(radius: 2)
            Text(post.title)
                .frame(height: height)
                .font(.headline)
                .foregroundColor(.primary)
            Spacer()
        }
        .padding(.vertical, 8)
    }
}

struct InfoRow_Previews: PreviewProvider {
    static var previews: some View {
        InfoRow(post: posts[0], height: 100)
            .previewLayout(.sizeThatFits)
            .padding()
    }
}
