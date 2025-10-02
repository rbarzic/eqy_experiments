`timescale 1ns/1ps

module tb;
   reg ref_clk;
   reg rst_n;
   reg en;
   wire pwm;
   wire pll_clk;

   // Instantiate DUT
   chip U_DUT (
      .ref_clk (ref_clk),
      .rst_n   (rst_n),
      .en      (en),
      .pwm     (pwm),
      .pll_clk (pll_clk)
   );

   // Reference clock generation: 100 MHz (10 ns period)
   initial begin
      ref_clk = 1'b0;
      forever #5 ref_clk = ~ref_clk;
   end

   // Stimulus process
   initial begin
      rst_n = 1'b0;
      en    = 1'b0;

      // VCD tracing support
      $dumpfile("tb.vcd");
      $dumpvars(0, tb);

      repeat (5) @(posedge ref_clk);
      rst_n = 1'b1;

      repeat (10) @(posedge ref_clk);
      en = 1'b1;

      repeat (500) @(posedge ref_clk);
      en = 1'b0;

      repeat (20) @(posedge ref_clk);
      $finish;
   end

endmodule
