const readline = require('readline');

const rl = readline.createInterface({
	input: process.stdin,
	output: process.stdout
});

rl.question("Введите строку: ", function(s){
	if (s === ""){
		console.log("Результат:");
	} else {
		let result = "";
		let count =1;
		for (let i=1;i<s.length; i++) {
			if (s[i] === s[i-1]) {
				count++;
			} else {
				result = result + s[i-1] + count;
				count = 1;
			}
		}
		result = result + s[s.length-1]+count;
		if (result.length < s.length) {
			console.log("Результат:", result);
		} else {
			console.log("Результат:", s);
		}
	}
	rl.close();
});
