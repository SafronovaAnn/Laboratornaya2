#include <iostream>
#include <string>
#include <cmath>
 
using namespace std;
 
// Функция проверки
bool oneType(int n) {
    // abs(n) убирает минус, чтобы он не мешал строке
	if (abs(n)<10) return false;
    string s = to_string(abs(n));
    char first = s[0];
    
    for (int i = 1; i < s.length(); i++) {
        if (s[i] != first) return false;
    }
    return true;
}
 
int main() {
    int n;
    cout << "Введите количество чисел: ";
    cin >> n;
 
    // Сюда будем складывать числа, которые подошли
    string result = "";
 
    cout << "Введите числа: ";
    for (int i = 0; i < n; i++) {
        int num;
        cin >> num;
        
        if (oneType(num)) {
            // Добавляем число и пробел в строку результата
            result += to_string(num) + " ";
        }
    }
 
    // Выводим всё накопленное в самом конце
    cout << "Результат: " << result << endl;
 
    return 0;
}
 