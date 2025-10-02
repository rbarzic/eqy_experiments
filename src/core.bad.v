module core (/*AUTOARG*/
             // Outputs
             pwm,
             // Inputs
             clk,
             en,
             rst_n
             );
   input clk;
   input en;
   output reg pwm;
   input      rst_n;


   parameter  COUNTER_BITS = 8;

   parameter  START = 10;
   parameter  STOP  = 50;

   reg [COUNTER_BITS-1:0] counter_r;
   reg                    en_meta_r;
   reg                    en_sync_r;



   wire                   bad = 1'b1;

   /*AUTOINPUT*/
   /*AUTOOUTPUT*/

   /*AUTOREG*/
   /*AUTOWIRE*/


   // Synchronize the enable signal and drive the PWM counter/output.
   // Rising edge updates guarantee synchronous behaviour for counter
   // and PWM state.
   always @(posedge clk or negedge rst_n) begin
      if(rst_n == 1'b0) begin
         counter_r <= {COUNTER_BITS{1'b0}};
         pwm       <= 1'b0;
         en_meta_r <= 1'b0;
         en_sync_r <= 1'b0;
      end
      else begin
         en_meta_r <= en;
         en_sync_r <= en_meta_r;

         if(en_sync_r == 1'b0) begin
            counter_r <= {COUNTER_BITS{1'b0}};
            pwm       <= 1'b0;
         end
         else begin
            counter_r <= counter_r + 1'b1;

            if(counter_r == START[COUNTER_BITS-1:0])
              pwm <= 1'b1;
            else if(counter_r == (STOP[COUNTER_BITS-1:0] + bad))
              pwm <= 1'b0;
         end
      end
   end



endmodule // core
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
