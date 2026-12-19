setactivelib -work
#Compiling UUT module design files

comp -include "$dsn\src\TestBench\PWM_TB.v"
asim +access +r PWM_tb

wave
wave -noreg CLK
wave -noreg D
wave -noreg CE
wave -noreg Q

run

#End simulation macro
