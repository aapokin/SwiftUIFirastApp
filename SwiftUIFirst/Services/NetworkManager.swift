//
//  NetworkManager.swift
//  SwiftUIFirst
//
//  Created by Artem Apokin on 19.11.2025.
//

import Foundation

class NetworkManager {
    static let shared = NetworkManager()
    private init() {}
    
    private let baseURL = "https://akabab.github.io/superhero-api/api"
    
    func fetchAllSuperheroes(completion: @escaping (Result<[Superhero], Error>) -> Void) {
        guard let url = URL(string: "\(baseURL)/all.json") else {
            completion(.failure(NSError(domain: "Invalid URL", code: -1)))
            return
        }
        
        let task = URLSession.shared.dataTask(with: url) { data, _, error in
            if let error = error {
                completion(.failure(error))
                return
            }
            
            guard let data = data else {
                completion(.failure(NSError(domain: "No data", code: -1)))
                return
            }
            
            do {
                let heroes = try JSONDecoder().decode([Superhero].self, from: data)
                completion(.success(heroes))
            } catch {
                completion(.failure(error))
            }
        }
        task.resume()
    }
}
