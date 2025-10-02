module chip (/*AUTOARG*/
             // Outputs
             pwm, pll_clk,
             // Inputs
             en, ref_clk, rst_n
             );

   input wire               ref_clk;                // To U_PLL of pll.v
   input wire               rst_n;                  // To U_CORE of core.v
   input wire               en;                     // To U_CORE of core.v, ...
   output  wire             pwm;                    // From U_CORE of core.v

   /*AUTOINPUT*/
   // Beginning of automatic inputs (from unused autoinst inputs)
   // End of automatics
   /*AUTOOUTPUT*/
   // Beginning of automatic outputs (from unused autoinst outputs)
   output                   pll_clk;                // From U_PLL of pll.v

   // End of automatics

   /*AUTOREG*/
   /*AUTOWIRE*/

   /* core AUTO_TEMPLATE(
    .clk                    (ref_clk),
    ); */
   core U_CORE (
                /*AUTOINST*/
                // Outputs
                .pwm                    (pwm),
                // Inputs
                .clk                    (ref_clk),               // Templated
                .en                     (en),
                .rst_n                  (rst_n));


   /* pll AUTO_TEMPLATE(
    ); */
   pll U_PLL (
              /*AUTOINST*/
              // Outputs
              .pll_clk                  (pll_clk),
              // Inputs
              .en                       (en),
              .ref_clk                  (ref_clk));





endmodule // chip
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
