# Synchronous-FIFO
A synchronous FIFO is a sequential RAM used to provide the data whenever the module is ready to receive the data. Basically, it is a RAM with some combinational digital logic functional module. It works with same clock for sender and receiver.

In the PNG file, I confirmed my simulation meet my logic for the FIFO.
1. Whenever the FIOF is full, It wont accept any incoming data eventhough write enable is active.
2. I deternmined that the first input is come out first when read enable is high.

So, Verilog code for this FIFO is correct conerned through testbench.
