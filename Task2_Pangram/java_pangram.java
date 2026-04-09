import java.util.Scanner;
public class java_pangram {
	public static void main(String[] args) {
		Scanner scanner = new Scanner(System.in);
 
	System.out.print("Введите строку: ");
	String s = scanner.nextLine();
 
	// Приводим всё к нижнему регистру
	s = s.toLowerCase();
 
	// Массив для отметки букв (26 букв в алфавите)
	boolean[] letters = new boolean[26];
 
	// Проходим по каждому символу строки
	for (int i = 0; i < s.length(); i++) {
		char c = s.charAt(i);
 
		// Проверяем, что символ - буква от a до z
		if (c >= 'a' && c <= 'z') {
			// Отмечаем эту букву в массиве
			letters[c - 'a'] = true;
		}
	}
 
	// Проверяем, все ли буквы встретились
	boolean allFound = true;
	for (int i = 0; i < 26; i++) {
		if (!letters[i]) {
			allFound = false;
			break;
		}
	}
 
	// Выводим результат
	if (allFound) {
		System.out.println("Результат: Yes");
	}
	else {
		System.out.println("Результат: No");
	}
 
	scanner.close();
	}
}
