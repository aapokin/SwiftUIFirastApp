//
//  InfoView.swift
//  SwiftUIFirst
//
//  Created by Artem Apokin on 18.11.2025.
//

import SwiftUI

struct InfoView: View {
    
    var titleOn: Bool
    var rowHeight: CGFloat
    
    var body: some View {
        NavigationView {
            List(posts) { post in
                NavigationLink(destination: InfoDetails(post: post)) {
                    InfoRow(post: post, height: rowHeight)
                }
            }
            .navigationTitle("Knowledge Base")
            .navigationBarHidden(!titleOn) // скрываем панель, если titleOn == false
        }
    }
}

struct InfoView_Previews: PreviewProvider {
    static var previews: some View {
        InfoView(titleOn: .random(), rowHeight: 100)
    }
}
