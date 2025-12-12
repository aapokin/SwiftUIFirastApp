//
//  EmotionDiary.swift
//  SwiftUIFirst
//
//  Created by Artem Apokin on 12/11/25.
//

import Foundation

var emotionDiary: [EmotionEntry] = []


// ViewModel
class EmotionDiaryViewModel: ObservableObject {
    @Published var emotionDiary: [EmotionEntry] = []
    @Published var errorMessage: String? = nil
    
    private let cacheKey = "cachedEmotionDiary"
    
    init() {
        loadCachedDiary()
    }
    
    // Добавить новую запись
    func addEntry(date: Date, emotions: [Emotion], description: String) {
        let newEntry = EmotionEntry(date: date, emotions: emotions, description: description)
        emotionDiary.append(newEntry)
        saveDiary()
    }
    
    // Обновить существующую запись
    func updateEntry(_ entry: EmotionEntry) {
        guard let index = emotionDiary.firstIndex(where: { $0.id == entry.id }) else { return }
        emotionDiary[index] = entry
        saveDiary()
    }
    
    // Удалить запись
    func deleteEntry(id: UUID) {
        emotionDiary.removeAll { $0.id == id }
        saveDiary()
    }
    
    // Сохранить в UserDefaults
    private func saveDiary() {
        do {
            let data = try JSONEncoder().encode(emotionDiary)
            UserDefaults.standard.set(data, forKey: cacheKey)
        } catch {
            errorMessage = "Не удалось сохранить дневник: \(error.localizedDescription)"
        }
    }
    
    // Загрузить из UserDefaults
    private func loadCachedDiary() {
        guard let data = UserDefaults.standard.data(forKey: cacheKey) else { return }
        do {
            let cachedDiary = try JSONDecoder().decode([EmotionEntry].self, from: data)
            emotionDiary = cachedDiary
        } catch {
            errorMessage = "Не удалось загрузить дневник: \(error.localizedDescription)"
        }
    }
}
