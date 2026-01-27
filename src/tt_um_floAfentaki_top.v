module tt_um_floAfentaki_top (
    input  wire        clk,       // clock
    input  wire        rst_n,     // reset_n - low to reset
    input  wire        ena,       // will go high when the design is enabled


    input  wire [7:0]  ui_in,     // Dedicated inputs
    output wire [7:0]  uo_out,    // Dedicated outputs

    input  wire [7:0]  uio_in,     // IOs: Input path
    output wire [7:0]  uio_out,    // IOs: Output path
    output wire [7:0]  uio_oe      // IOs: Enable path (active high: 0=input, 1=output)  
);

    wire en;
    assign en = ui_in[0];

    reg [7:0] cnt;

    always @(posedge clk) begin
        if (!rst_n) begin
            cnt <= 8'd0;
        end else if (en) begin
            cnt <= cnt + 8'd1;
        end
    end

    assign uo_out  = cnt;
    assign uio_out = 8'h00;   // not used
    assign uio_oe  = 8'h00;   // keep uio as inputs
    wire _unused = ^uio_in;

endmodule
