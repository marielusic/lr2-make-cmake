#include <iostream>
#include "calculator.h"

int main()
{
	std::cout << "Add: " << Calculator::Add(5, 3) << std::endl;
	std::cout << "Sub: " << Calculator::Sub(5, 3) << std::endl;
	return 0;
}
