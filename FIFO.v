module FIFO #(
    parameter width = 32,
    parameter depth = 32
    )(
    
    input clk,
    input RSTn,
    input [width-1:0]in_data,
    input r_en,
    input wr_en,
    
    
    output reg [width-1:0]out_data,
    output  full,
    output  empty

    );   
    // memory creation 
    reg [width-1:0] space [depth-1:0];
    
    
    //calculation of address by using clog2 function
    localparam addrs_width = $clog2(depth);
    
    
    //pointers
    reg [addrs_width:0] re_ptr;
    reg [addrs_width:0] wr_ptr;


    // write logic in fio
    always@(posedge clk or negedge RSTn) begin
        if(!RSTn) begin
            wr_ptr <= 0;
            
        end
        else if(wr_en && !full)begin
            space[wr_ptr[addrs_width - 1:0]] <= in_data;
            wr_ptr <= wr_ptr + 1;
        end
    end
    
    // read logic in fifo
    always@(posedge clk or negedge RSTn)begin
        if(!RSTn) begin
            re_ptr <= 0;
            out_data <= 0;
            
        end
        else if(r_en && !empty)begin
            out_data <= space[re_ptr[addrs_width - 1:0]];
            re_ptr <= re_ptr + 1;
        end
    end
    
    //status flag
    assign empty = (wr_ptr == re_ptr);
    assign full = ((wr_ptr[addrs_width] != re_ptr[addrs_width]) && (wr_ptr[addrs_width-1:0] == re_ptr[addrs_width-1:0]));
    
endmodule
