# Makefile for Redis_clone project

CXX = g++
CXXFLAGS = -std=c++11 -Wall

# Directories
SRV_DIR = server
CLI_DIR = client
DS_DIR = datastructs
TST_DIR = test

# Sources
SRV_SRC = $(SRV_DIR)/server.cpp $(DS_DIR)/avl.cpp $(DS_DIR)/hashtable.cpp
CLI_SRC = $(CLI_DIR)/client.cpp
TST_SRC = $(TST_DIR)/test_avl.cpp $(DS_DIR)/avl.cpp

# Executables
SRV_EXE = $(SRV_DIR)/server.exe
CLI_EXE = $(CLI_DIR)/client.exe
TST_EXE = $(TST_DIR)/test_avl.exe

all: $(SRV_EXE) $(CLI_EXE) $(TST_EXE)

$(SRV_EXE): $(SRV_SRC)
	$(CXX) $(CXXFLAGS) -o $@ $^ -lws2_32

$(CLI_EXE): $(CLI_SRC)
	$(CXX) $(CXXFLAGS) -o $@ $^ -lws2_32

$(TST_EXE): $(TST_SRC)
	$(CXX) $(CXXFLAGS) -o $@ $^

clean:
	del /Q $(SRV_DIR)\*.exe $(CLI_DIR)\*.exe $(TST_DIR)\*.exe

.PHONY: all clean
