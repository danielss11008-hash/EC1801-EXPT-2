module basic_gates (
    input  wire a,
    input  wire b,
    output wire y_and,
    output wire y_or,
    output wire y_not
);
    assign y_and = a & b;   // AND gate
    assign y_or  = a | b;   // OR gate
    assign y_not = ~a;      // NOT gate (inverter)
endmodule
