package main

import (
	"fmt"
	"math"
	"strconv"
)

// Функция проверки: состоит ли число из одинаковых цифр
func isMonodigit(n int) bool {
	// Берем модуль числа
	absN := int(math.Abs(float64(n)))

	// Если нужно игнорировать однозначные числа (как мы решили в C++)
	if absN < 10 {
		return false
	}

	// Превращаем число в строку
	s := strconv.Itoa(absN)

	first := s[0]
	for i := 1; i < len(s); i++ {
		if s[i] != first {
			return false
		}
	}
	return true
}

func main() {
	var n int
	fmt.Print("Введите количество чисел: ")
	_, err := fmt.Scan(&n)
	if err != nil {
		return
	}

	// Срез (slice) для хранения введенных чисел
	numbers := make([]int, n)

	fmt.Printf("Введите %d чисел: ", n)
	for i := 0; i < n; i++ {
		fmt.Scan(&numbers[i])
	}

	// Вывод результата
	fmt.Print("Результат: ")
	for _, num := range numbers {
		if isMonodigit(num) {
			fmt.Printf("%d ", num)
		}
	}
	fmt.Println()
}
