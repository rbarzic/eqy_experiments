`timescale 1ns/1ps
module pll (/*AUTOARG*/
            // Outputs
            pll_clk,
            // Inputs
            en,
            ref_clk
            );

   input       en;
   input       ref_clk;
   output reg  pll_clk;
`ifndef FORMAL
   time        last_ref_edge;
   time        ref_period;
   time        pll_half_period;
   time        measured_period;

   initial begin
      pll_clk          = 1'b0;
      last_ref_edge    = 0;
      ref_period       = 0;
      pll_half_period  = 0;
      measured_period  = 0;
   end

   // Track the reference clock period each cycle and derive the
   // half-period for the x10 multiplied output clock
   always @(posedge ref_clk or negedge en) begin
      if (!en) begin
         last_ref_edge   <= 0;
         ref_period      <= 0;
         pll_half_period <= 0;
         measured_period <= 0;
      end else begin
         if (last_ref_edge != 0) begin
            measured_period = $time - last_ref_edge;
            ref_period      <= measured_period;
            if (measured_period >= 20)
              pll_half_period <= measured_period / 20;
            else
              pll_half_period <= 1; // Prevent zero-delay oscillation
         end
         last_ref_edge <= $time;
      end
   end

   // Generate the multiplied clock whenever the PLL is enabled and
   // a valid half-period is available
   always begin : pll_clock_generator
      wait (en && pll_half_period > 0);
      while (en && pll_half_period > 0) begin
         #(pll_half_period) pll_clk = ~pll_clk;
      end
      pll_clk = 1'b0;
   end
`endif
endmodule // pll
/*
 Local Variables:
 verilog-library-directories:(
 "."
 )
 eval: (flymake-mode 1)
 eval: (ignore-errors (flycheck-mode -1))
 eval: (make-variable-buffer-local 'before-save-hook)
 eval: (add-hook 'before-save-hook 'verilog-indent-buffer)
 End:
 */
