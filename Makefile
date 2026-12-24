CXX := g++
CXXFLAGS := -Wall -Wextra -std=c++11
AR := ar
ARFLAGS := rcs
LIB := libcalculator.a
TARGET := calc_app
.PHONY: all clean
all: $(TARGET)
$(LIB): calculator.o
	$(AR) $(ARFLAGS) $@ $^
calculator.o: calculator.cpp calculator.h
	$(CXX) $(CXXFLAGS) -c $< -o $@
main.o: main.cpp calculator.h
	$(CXX) $(CXXFLAGS) -c $< -o $@
$(TARGET): main.o $(LIB)
	$(CXX) $(CXXFLAGS) main.o -L. -lcalculator -o $@
clean:
	rm -f *.o $(LIB) $(TARGET)
