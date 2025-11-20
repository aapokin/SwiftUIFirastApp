//
//  Post.swift
//  SwiftUIFirst
//
//  Created by Artem Apokin on 18.11.2025.
//

import Foundation
import SwiftUI

struct Post: Identifiable {
    let id = UUID()
    let title: String
    let description: String
    let image: Image
}
