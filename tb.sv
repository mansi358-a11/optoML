module tb_pipeline_reg;

    logic clk;
    logic rst_n;

    logic in_valid;
    logic in_ready;
    logic [31:0] in_data;

    logic out_valid;
    logic out_ready;
    logic [31:0] out_data;

    pipeline_reg dut (
        .clk(clk),
        .rst_n(rst_n),
        .in_valid(in_valid),
        .in_ready(in_ready),
        .in_data(in_data),
        .out_valid(out_valid),
        .out_ready(out_ready),
        .out_data(out_data)
    );

    // 10ns period
    always #5 clk = ~clk;

    initial begin
        
        $dumpfile("wave.vcd");
        $dumpvars(0, tb_pipeline_reg);

        clk = 0;
        rst_n = 0;
        in_valid = 0;
        in_data = 0;
        out_ready = 0;

        #20 rst_n = 1;

        // Send 
        #10 in_valid = 1;
            in_data  = 32'hA5A5;
            out_ready = 1;

        #10 in_valid = 0;

        // Backpressure
        #20 out_ready = 0;
        #20 out_ready = 1;

        #50 $finish;
    end

endmodule
