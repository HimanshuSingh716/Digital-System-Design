module full_subtractor (
    input wire a,
    input wire b,
    input wire bin,
    output wire diff,
    output wire borrow
);

    // Hardware logic
    assign diff = a ^ b ^ bin;              // XOR operation
    assign borrow = (~a & b) | (~(a ^ b) & bin); // borrow out

endmodule
