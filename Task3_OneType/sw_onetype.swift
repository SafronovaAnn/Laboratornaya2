import Foundation
 
print("Введите числа:", terminator: " ")
if let line = readLine() {
    // Делим строку на части
    let parts = line.split(separator: " ").map { String($0) }
    
    let result = parts.filter { s in
        // Убираем минус для проверки, если он есть
        let absoluteS = s.hasPrefix("-") ? String(s.dropFirst()) : s
        
        // Условие: цифр больше одной и все они одинаковые
        return absoluteS.count > 1 && absoluteS.allSatisfy { $0 == absoluteS.first }
    }
    
    // 3. Вывод результата
    print("Результат: \(result.joined(separator: " "))")
}
 