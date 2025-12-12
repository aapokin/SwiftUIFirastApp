//
//  SuperHeroView.swift
//  SwiftUIFirst
//
//  Created by Artem Apokin on 19.11.2025.
//

import SwiftUI

struct SuperHeroView: View {
    @StateObject private var viewModel = SuperheroesViewModel()
        
        var body: some View {
            NavigationView {
                Group {
                    if viewModel.isLoading && viewModel.superheroes.isEmpty {
                        ProgressView("Загрузка супергероев...")
                    } else if let error = viewModel.errorMessage, viewModel.superheroes.isEmpty {
                        VStack(spacing: 20) {
                            Text("Ошибка загрузки: \(error)")
                                .foregroundColor(.red)
                                .multilineTextAlignment(.center)
                                .padding()
                            Button("Повторить попытку") {
                                viewModel.fetchSuperheroes()
                            }
                        }
                    } else {
                        List(viewModel.superheroes) { hero in
                            HStack(spacing: 15) {
                                AsyncImage(url: URL(string: hero.images.sm)) { phase in
                                    switch phase {
                                    case .empty:
                                        ProgressView()
                                            .frame(width: 50, height: 75)
                                    case .success(let image):
                                        image.resizable()
                                            .aspectRatio(contentMode: .fit)
                                            .frame(width: 50, height: 75)
                                            .cornerRadius(5)
                                    case .failure:
                                        Image(systemName: "photo")
                                            .resizable()
                                            .scaledToFit()
                                            .frame(width: 50, height: 75)
                                            .foregroundColor(.gray)
                                    @unknown default:
                                        EmptyView()
                                    }
                                }
                                Text(hero.name)
                                    .font(.headline)
                            }
                            .padding(.vertical, 5)
                        }
                    }
                }
                .navigationTitle("Супергерои")
            }
        }
}

#Preview {
    SuperHeroView()
}
