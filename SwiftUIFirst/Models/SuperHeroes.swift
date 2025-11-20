//
//  SuperHeroes.swift
//  SwiftUIFirst
//
//  Created by Artem Apokin on 19.11.2025.
//

import Foundation
import Combine

class SuperheroesViewModel: ObservableObject {
    @Published var superheroes: [Superhero] = []
    @Published var isLoading = false
    @Published var errorMessage: String? = nil
    
    private let cacheKey = "cachedSuperheroes"
    
    init() {
        loadCachedSuperheroes()
        fetchSuperheroes()
    }
    
    func fetchSuperheroes() {
        isLoading = true
        errorMessage = nil
        
        NetworkManager.shared.fetchAllSuperheroes { [weak self] result in
            DispatchQueue.main.async {
                self?.isLoading = false
                switch result {
                case .success(let heroes):
                    self?.superheroes = heroes
                    self?.cacheSuperheroes(heroes)
                case .failure(let error):
                    self?.errorMessage = error.localizedDescription
                }
            }
        }
    }
    
    private func cacheSuperheroes(_ heroes: [Superhero]) {
        do {
            let data = try JSONEncoder().encode(heroes)
            UserDefaults.standard.set(data, forKey: cacheKey)
        } catch {
            print("Failed to cache superheroes: \(error)")
        }
    }
    
    private func loadCachedSuperheroes() {
        guard let data = UserDefaults.standard.data(forKey: cacheKey) else { return }
        do {
            let cachedHeroes = try JSONDecoder().decode([Superhero].self, from: data)
            superheroes = cachedHeroes
        } catch {
            print("Failed to load cached superheroes: \(error)")
        }
    }
}
