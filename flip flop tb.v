`timescale 1ns/1ps

module flip_flops_tb;

reg CLK;
reg RESET;

reg S, R;
reg D;
reg J, K;
reg T;

wire Q_SR;
wire Q_D;
wire Q_JK;
wire Q_T;

flip_flops uut (
    .CLK(CLK),
    .RESET(RESET),

    .S(S),
    .R(R),
    .Q_SR(Q_SR),

    .D(D),
    .Q_D(Q_D),

    .J(J),
    .K(K),
    .Q_JK(Q_JK),

    .T(T),
    .Q_T(Q_T)
);

// Clock generation
always #5 CLK = ~CLK;

initial begin

    $monitor(
        "Time=%0t | RESET=%b | SR=%b%b Q=%b | D=%b Q=%b | JK=%b%b Q=%b | T=%b Q=%b",
        $time,
        RESET,
        S, R, Q_SR,
        D, Q_D,
        J, K, Q_JK,
        T, Q_T
    );

    // Initial values
    CLK = 0;
    RESET = 1;

    S = 0;
    R = 0;

    D = 0;

    J = 0;
    K = 0;

    T = 0;

    #10;

    RESET = 0;

    // -------------------------
    // Test 1
    // SR = Set
    // D = 1
    // JK = Set
    // T = Toggle
    // -------------------------

    S = 1;
    R = 0;

    D = 1;

    J = 1;
    K = 0;

    T = 1;

    #10;

    // -------------------------
    // Test 2
    // SR = Reset
    // D = 0
    // JK = Reset
    // T = Toggle
    // -------------------------

    S = 0;
    R = 1;

    D = 0;

    J = 0;
    K = 1;

    T = 1;

    #10;

    // -------------------------
    // Test 3
    // SR = Hold
    // D = 1
    // JK = Toggle
    // T = Hold
    // -------------------------

    S = 0;
    R = 0;

    D = 1;

    J = 1;
    K = 1;

    T = 0;

    #10;

    // -------------------------
    // Test 4
    // SR = Set
    // D = 0
    // JK = Hold
    // T = Toggle
    // -------------------------

    S = 1;
    R = 0;

    D = 0;

    J = 0;
    K = 0;

    T = 1;

    #10;

    $display("====================================");
    $display(" ALL FLIP-FLOP TESTS COMPLETED");
    $display("====================================");

    $finish;

end

endmodule