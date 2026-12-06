module top_module ( 
    input clk, 
    input [7:0] d, 
    input [1:0] sel, 
    output reg [7:0] q 
);

    // Declare internal 8-bit wires to connect the flip-flops
    wire [7:0] q1, q2, q3;

    // Instantiate three my_dff8 modules and chain them together
    my_dff8 dff1 ( .clk(clk), .d(d),  .q(q1) );
    my_dff8 dff2 ( .clk(clk), .d(q1), .q(q2) );
    my_dff8 dff3 ( .clk(clk), .d(q2), .q(q3) );

    // 4-to-1 multiplexer to select the output based on sel
    always @(*) begin
        case (sel)
            2'b00: q = d;
            2'b01: q = q1;
            2'b10: q = q2;
            2'b11: q = q3;
        endcase
    end

endmodule
