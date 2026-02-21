module cross_correlation (
  input   wire  clk,
  input   wire  reset,

  input   wire  sig_x_i,
  input   wire  sig_y_i,

  output  wire  z_o
);

  // Write your logic here...
  reg [6:0] count;
  
//assign z_o = (count != 7'd0);
//if a vector/bus is not equal to 0, then its bitwise reduction OR will be 1. 
  assign z_o = (|count);
  
  always @ (posedge clk or posedge reset) begin 
    if (reset) begin 
      count <= 7'd0;
    end else begin 
    // No priority between sig_x_i and sig_y_i
      if (sig_x_i & (~sig_y_i)) 
        count <= count + 1'd1;
      else if ((~sig_x_i) & sig_y_i) 
        count <= count - 1'd1;
      else 
        count <= count;
    end 
  end 

endmodule
