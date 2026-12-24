`timescale 1ns/1ps
module tb_controller;
    reg reset, enable, input_a, input_b, exp_bit;
    wire y;
    reg [8*128-1:0] line;
    reg [7:0] c0, c1, c2;
    integer fd, n, rows, fails;

    controller dut (.reset(reset), .enable(enable),
                    .input_a(input_a), .input_b(input_b), .y(y));

    task check(input [8*24-1:0] name, input expected);
        begin
            #10;
            if (y !== expected) fails = fails + 1;
            $display("%0s reset=%b enable=%b a=%b b=%b expected=%b observed=%b %0s",
                     name, reset, enable, input_a, input_b, expected, y,
                     (y === expected) ? "PASS" : "FAIL");
        end
    endtask

    initial begin
        rows = 0; fails = 0;
        fd = $fopen("inputs/practice-data.csv", "r");
        if (fd == 0) fd = $fopen("practice-data.csv", "r"); // online simulators
        if (fd == 0) begin
            $display("ERROR: cannot open inputs/practice-data.csv");
            $finish;
        end
        n = $fgets(line, fd); // header
        while ($fgets(line, fd) != 0) begin
            n = $sscanf(line, "%c%c%c,%b,%b,%b,%b,%b",
                        c0, c1, c2, reset, enable, input_a, input_b, exp_bit);
            if (n == 8) begin
                rows = rows + 1;
                check({c0, c1, c2}, exp_bit);
            end else begin
                fails = fails + 1;
                $display("ERROR: missing or malformed field in row: %0s", line);
            end
        end
        $fclose(fd);

        $display("--- validation cases ---");
        reset = 0; enable = 1; input_a = 1; input_b = 1;
        check("V1_normal", 1'b1);
        input_b = 1'bx;                 // input not provided
        check("V2_missing_input", 1'bx);
        input_b = 1; reset = 1'bz;      // reset left undriven
        check("V3_undriven_reset", 1'bx);

        $display("rows=%0d failures=%0d", rows, fails);
        if (rows == 16 && fails == 0) $display("RESULT: PASS");
        else $display("RESULT: FAIL");
        $finish;
    end
endmodule
