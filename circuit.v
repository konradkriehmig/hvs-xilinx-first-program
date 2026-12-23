`default_nettype none

module circuit (
    output wire [3:0] led
    );

    wire tck, tdi, sel, capture, shift, update, jtag_clk;

    reg [7:0] shift_reg = 8'h00;
    reg [3:0] led_value = 4'h0;

    BSCANE2 #(
        .JTAG_CHAIN(1)
    ) bscan (
        .TCK(tck),
        .TDI(tdi),
        .TDO(shift_reg[0]),
        .SEL(sel),
        .CAPTURE(capture),
        .SHIFT(shift),
        .UPDATE(update),
        .DRCK(),
        .RESET(),
        .RUNTEST(),
        .TMS()
    );

    BUFG tck_bufg (
        .I(tck),
        .O(jtag_clk)
    );

    always @(posedge jtag_clk) begin
        if (sel && capture)
            shift_reg <= 8'd69;
        else if (sel && shift)
            shift_reg <= {tdi, shift_reg[7:1]};

        if (sel && update)
            led_value <= shift_reg[3:0];
    end

    assign led = led_value;
endmodule
