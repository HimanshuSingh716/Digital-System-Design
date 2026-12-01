module half_subtractor (
    input wire a,
    input wire b,
    output wire diff,
    output wire borrow
);

    // Hardware logic
    assign diff = a ^ b;   // XOR operation
    assign borrow = ~a & b; // borrow out

endmodule
