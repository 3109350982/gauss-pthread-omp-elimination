@echo off
g++ -std=c++17 -O3 -march=native -fopenmp -pthread .\src\main.cpp -o gauss_mt.exe
if errorlevel 1 pause && exit /b %errorlevel%
gauss_mt.exe --sizes 256,512,1024 --threads 1,2,4,8 --reps 3 --csv results.csv
g++ -std=c++17 -O3 -march=native -fopenmp -pthread -S .\src\main.cpp -o gauss_mt.s
pause
