use std::io;  // Подключаем библиотеку для ввода/вывода
 
fn main() {
	let mut s = String::new();  // Переменная s - исходная строка
    
	println!("Введите строку: ");  // Выводим приглашение
	io::stdin().read_line(&mut s).unwrap();  // Считываем строку
    
	s = s.trim().to_lowercase();  // Убираем лишние пробелы и переводим в нижний регистр
    
	let mut letters = [false; 26];  // Массив из 26 элементов, все false
    
	for ch in s.chars() {  // Цикл for - перебираем каждый символ строки
		if ch >= 'a' && ch <= 'z' {  // Если символ - буква от a до z
			let index = (ch as usize) - ('a' as usize);  // Превращаем букву в индекс (a=0, b=1...)
			letters[index] = true;  // Отмечаем, что буква есть
		}
	}
    
	let mut all_found = true;  // Переменная - все ли буквы найдены
    
	for i in 0..26 {  // Цикл for - проверяем все 26 ячеек массива
		if !letters[i] {  // Если хоть одна ячейка false (буква не найдена)
			all_found = false;  // Значит, это не панграмма
			break;  // Выходим из цикла
		}
	}
	if all_found {  // Если все буквы найдены
		println!("Yes");  // Выводим Yes
	} else {
		println!("No");   // Иначе выводим No
	}
}
