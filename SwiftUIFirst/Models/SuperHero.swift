//
//  SuperHero.swift
//  SwiftUIFirst
//
//  Created by Artem Apokin on 19.11.2025.
//

struct Superhero: Codable, Identifiable {
    let id: Int
    let name: String
    let slug: String
    let images: Images
    
    struct Images: Codable {
        let xs: String
        let sm: String
        let md: String
        let lg: String
    }
}
