`timescale 1ns/1ps

module sequence_detector_tb;
    reg clk;
    reg reset;
    reg w;
    wire z;

    sequence_detector uut (
        .clk(clk),
        .reset(reset),
        .w(w),
        .z(z)
    );

    initial begin
        clk = 1'b0;
        reset = 1'b1;
        w = 1'b0;

        #12 reset = 1'b0;

        drive_bit(0);
        drive_bit(1);
        drive_bit(1);
        drive_bit(1);
        drive_bit(1);
        drive_bit(1);
        drive_bit(1);
        drive_bit(0);

        drive_bit(1);
        drive_bit(0);
        drive_bit(1);
        drive_bit(1);

        #20 $finish;
    end

    always #5 clk = ~clk;

    task drive_bit;
        input bit_value;
        begin
            @(negedge clk);
            w = bit_value;
            @(posedge clk);
            #1;
            $display("w=%b z=%b", w, z);
        end
    endtask

endmodule
