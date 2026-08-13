module flip_flops (
    input CLK,
    input RESET,

    // SR Flip-Flop
    input S,
    input R,
    output reg Q_SR,

    // D Flip-Flop
    input D,
    output reg Q_D,

    // JK Flip-Flop
    input J,
    input K,
    output reg Q_JK,

    // T Flip-Flop
    input T,
    output reg Q_T
);

always @(posedge CLK) begin

    // Reset
    if (RESET) begin
        Q_SR <= 1'b0;
        Q_D  <= 1'b0;
        Q_JK <= 1'b0;
        Q_T  <= 1'b0;
    end

    else begin

        // ----------------
        // SR Flip-Flop
        // ----------------
        case ({S,R})
            2'b00: Q_SR <= Q_SR;     // Hold
            2'b01: Q_SR <= 1'b0;     // Reset
            2'b10: Q_SR <= 1'b1;     // Set
            2'b11: Q_SR <= 1'bx;     // Invalid
        endcase

        // ----------------
        // D Flip-Flop
        // ----------------
        Q_D <= D;

        // ----------------
        // JK Flip-Flop
        // ----------------
        case ({J,K})
            2'b00: Q_JK <= Q_JK;     // Hold
            2'b01: Q_JK <= 1'b0;     // Reset
            2'b10: Q_JK <= 1'b1;     // Set
            2'b11: Q_JK <= ~Q_JK;    // Toggle
        endcase

        // ----------------
        // T Flip-Flop
        // ----------------
        if (T == 1'b0)
            Q_T <= Q_T;              // Hold
        else
            Q_T <= ~Q_T;             // Toggle

    end
end

endmodule