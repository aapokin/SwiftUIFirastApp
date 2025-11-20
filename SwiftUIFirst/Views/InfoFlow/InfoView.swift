//
//  InfoView.swift
//  SwiftUIFirst
//
//  Created by Artem Apokin on 18.11.2025.
//

import SwiftUI

struct InfoView: View {
    var body: some View {
        NavigationView {
            List(posts) { post in
                NavigationLink(destination: InfoDetails(post: post)) {
                    InfoRow(post: post)
                }
            }
            .navigationTitle("Knowledge Base")
        }
    }
}

struct InfoView_Previews: PreviewProvider {
    static var previews: some View {
        InfoView()
    }
}
