CXX ?= g++
CXXFLAGS ?= -std=c++17 -O3 -march=native -fopenmp -pthread
TARGET = gauss_mt
SRC = src/main.cpp

all: $(TARGET)

$(TARGET): $(SRC)
	$(CXX) $(CXXFLAGS) $(SRC) -o $(TARGET)

run: $(TARGET)
	./$(TARGET) --sizes 256,512,1024 --threads 1,2,4,8 --reps 3 --csv results.csv

asm:
	$(CXX) $(CXXFLAGS) -S $(SRC) -o gauss_mt.s

clean:
	rm -f $(TARGET) $(TARGET).exe gauss_mt.s results.csv
