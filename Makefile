CXX = g++
CXXFLAGS = -Wall -Iinclude
AR = ar
ARFLAGS = rcs

LIB = libcalculator.a
OBJ = calculator.o
APP = calculator_app

all: $(LIB) $(APP)

$(OBJ): src/calculator.cpp
	$(CXX) $(CXXFLAGS) -c $< -o $@

$(LIB): $(OBJ)
	$(AR) $(ARFLAGS) $@ $^

$(APP): src/main.cpp $(LIB)
	$(CXX) $(CXXFLAGS) $< -L. -lcalculator -o $@

clean:
	rm -f *.o *.a $(APP)
