#!/bin/bash

read -p "Enter your first number: " num1
read -p "Enter your second number: " num2

sum=$((num1 + num2))
subtraction=$((num1 - num2))
product=$((num1 * num2))

echo "Results:"
echo "$num1 + $num2 = $sum"
echo "$num1 - $num2 = $subtraction"
echo "$num1 × $num2 = $product"


if [[ $num2 -eq 0 ]];
then
	echo "$num1 ÷ $num2 = Division by zero is undefined."
else

division=$((num1 / num2))

echo "$num1 ÷ $num2 = $division"

fi
