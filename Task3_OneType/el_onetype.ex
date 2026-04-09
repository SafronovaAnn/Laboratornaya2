#!/usr/bin/env elixir
 
# Ввод количества
IO.write "Введите количество чисел: "
_ = IO.gets("")
 
# Ввод чисел
IO.write "Введите числа: "
input = IO.gets("") |> String.trim()
 
# Логика в одну строку
result = input
  |> String.split()
  |> Enum.filter(fn s ->
       abs_s = String.replace(s, "-", "")
       digits = String.graphemes(abs_s)
       length(digits) > 1 and length(Enum.uniq(digits)) == 1
     end)
 
IO.puts "Результат: #{Enum.join(result, " ")}"
 