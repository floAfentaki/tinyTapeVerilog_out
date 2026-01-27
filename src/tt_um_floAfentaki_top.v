module tt_um_floAfentaki_top (
    input  wire        clk,
    input  wire        rst_n,
    input  wire        ena,     // <-- add this

    input  wire [7:0]  ui_in,
    output wire [7:0]  uo_out,

    input  wire [7:0]  uio_in,
    output wire [7:0]  uio_out,
    output wire [7:0]  uio_oe
);

    reg [7:0] cnt;

    always @(posedge clk) begin
        if (!rst_n)
            cnt <= 8'd0;
        else if (ena)
            cnt <= cnt + 8'd1;
    end

    assign uo_out  = cnt;
    assign uio_out = 8'h00;
    assign uio_oe  = 8'h00;
    wire _unused = ^uio_in;

endmodule
