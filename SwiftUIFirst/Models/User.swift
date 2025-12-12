//
//  User.swift
//  SwiftUIFirst
//
//  Created by Artem Apokin on 12/9/25.
//

class User {
    let id: UInt
    let firstName: String
    let lastName: String
    
    enum Gender: String {
        case male = "Мужской"
        case female = "Женский"
    }
    
    let gender: Gender
    
    // перечень "имён" людей с кем связаны эмоции
    private(set) var namesOfAttractor: Set<String> = []
    // перечень хэштегов введённых пользователем при описании эмоций
    private(set) var hashTags: Set<String> = []
        
    
    //функция для вытаскивания имём и хэштегов из строки описания и символа
    private func getTags(description: String, symbol: Character) -> Set<String> {
        
        var tags: Set<String> = [ ]
        
        for (index, char) in description.enumerated() {
            
            // Проверяем являеся ли символ специальным и не находится ли он на последнем месте
            if char == symbol && index != description.count - 1 {
                
                var foundTag = ""
                
                let startIndex = description.index(description.startIndex, offsetBy: index)
                var endIndex = description.index(description.startIndex, offsetBy: description.count - 1)
                
                // Позиция в массиве
                var position = index + 1
                
                // Вычленяем слово после символа (до пробела или до другого такого-же специального символа)
                while description[description.index(description.startIndex, offsetBy: position)] != " " && description[description.index(description.startIndex, offsetBy: position)] != symbol && position < description.count
                {
                    foundTag += String(description[description.index(description.startIndex, offsetBy: position)])
                    position += 1
                    
                    if position == description.count {
                        break
                        }
                }
                
                // Добавляем в множество
                tags.insert(foundTag)
                
            }
            
        }
        return tags
    }
    
    // функция вытаскивания имён
    private func getNames(description: String) -> Set<String> {
        let symbol: Character = "@"
        return getTags(description: description, symbol: symbol)
    }
    
    // функция вытаскивания хештегов
    private func getHashTags(description: String) -> Set<String> {
        let symbol: Character = "#"
        return getTags(description: description, symbol: symbol)
    }
    
    func updateNames(description: String) -> Set<String> {
        namesOfAttractor = namesOfAttractor.union(getNames(description: description))
        return namesOfAttractor
    }
    
    func updateHashTags(description: String) -> Set<String> {
        hashTags = hashTags.union(getHashTags(description: description))
        return hashTags
    }
    
    func updateNamesAndHashTags(description: String) {
        namesOfAttractor = namesOfAttractor.union(getNames(description: description))
        hashTags = hashTags.union(getHashTags(description: description))
    }
    
    func removeNameOfAttractor (name: String) -> Bool {
        if let result = namesOfAttractor.remove(name) { return true } else { return false }
    }
    
    func removeHashTags (name: String) -> Bool {
        if let result = hashTags.remove(name) { return true } else { return false }
    }
    
    
    init(id: UInt, firstName: String, lastName: String, gender: Gender, namesOfAttractor: Set<String>, hashTags: Set<String>) {
        self.id = id
        self.firstName = firstName
        self.lastName = lastName
        self.gender = gender
        self.namesOfAttractor = namesOfAttractor
        self.hashTags = hashTags
    }
    
}
