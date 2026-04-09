s= input("Введите строку: ")
if s == "":
	print("Результат: ")
else:
	result = ""
	count =1
	
	for i in range(1, len(s)):
		if s[i] == s[i-1]:
			count += 1
		else:
			result = result +s[i-1] + str(count)
			count =1
	result = result +s[-1] + str(count)

	if len(result)<len(s):
		print("Результат:", result)
	else:
		print("Результат:", s)
