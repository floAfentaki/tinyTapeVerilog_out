`default_nettype none
`timescale 1ns / 1ps

module tb;

  reg clk = 0;
  reg rst_n = 0;
  reg ena = 0;

  reg  [7:0] ui_in  = 8'h00;
  wire [7:0] uo_out;

  reg  [7:0] uio_in = 8'h00;
  wire [7:0] uio_out;
  wire [7:0] uio_oe;

  // DUT
  tt_um_floAfentaki_top DUT (
    .clk(clk),
    .rst_n(rst_n),
    .ena(ena),
    .ui_in(ui_in),
    .uo_out(uo_out),
    .uio_in(uio_in),
    .uio_out(uio_out),
    .uio_oe(uio_oe)
  );

  // 100MHz-ish for sim convenience
  always #5 clk = ~clk;

  // initial begin
  //   // reset
  //   #20;
  //   rst_n = 1;

  //   // enable counting
  //   ui_in[0] = 1'b1;

  //   // run a bit
  //   #200;

  //   // stop
  //   ui_in[0] = 1'b0;
  //   #50;

  //   $finish;
  // end

endmodule


// /* This testbench just instantiates the module and makes some convenient wires
//    that can be driven / tested by the cocotb test.py.
// */
// module tb ();

//   // Dump the signals to a FST file. You can view it with gtkwave or surfer.
//   initial begin
//     $dumpfile("tb.fst");
//     $dumpvars(0, tb);
//     #1;
//   end

//   // Wire up the inputs and outputs:
//   reg clk;
//   reg rst_n;
//   reg ena;
//   reg [7:0] ui_in;
//   reg [7:0] uio_in;
//   wire [7:0] uo_out;
//   wire [7:0] uio_out;
//   wire [7:0] uio_oe;

//   // Replace tt_um_example with your module name:
//   tt_um_example user_project (
//       .ui_in  (ui_in),    // Dedicated inputs
//       .uo_out (uo_out),   // Dedicated outputs
//       .uio_in (uio_in),   // IOs: Input path
//       .uio_out(uio_out),  // IOs: Output path
//       .uio_oe (uio_oe),   // IOs: Enable path (active high: 0=input, 1=output)
//       .ena    (ena),      // enable - goes high when design is selected
//       .clk    (clk),      // clock
//       .rst_n  (rst_n)     // not reset
//   );

// endmodule
