package main

import "fmt"

func main() {
	var s string
	
	fmt.Print("Введите строку: ")
	fmt.Scan(&s)
	
	if s == "" {
		fmt.Println("Результат:")
		return
	}
	
	result := ""
	count := 1
	
	for i := 1; i < len(s); i++ {
		if s[i] == s[i-1] {
			count++
		} else {
			result = result + string(s[i-1]) + fmt.Sprintf("%d", count)
			count = 1
		}
	}
	
	result = result + string(s[len(s)-1]) + fmt.Sprintf("%d", count)
	
	if len(result) < len(s) {
		fmt.Println("Результат:", result)
	} else {
		fmt.Println("Результат:", s)
	}
}
