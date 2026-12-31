```verilog
module testbench;

reg reset, enable, input_a, input_b;
wire Y;

digital_controller dut (
    .reset(reset),
    .enable(enable),
    .input_a(input_a),
    .input_b(input_b),
    .Y(Y)
);

initial begin

    $display("Reset Enable A B | Y");

    for (integer i = 0; i < 16; i = i + 1) begin

        {reset, enable, input_a, input_b} = i;
        #10;

        $display("  %b     %b    %b %b | %b",
                  reset, enable, input_a, input_b, Y);

    end

    $finish;

end

endmodule
```
