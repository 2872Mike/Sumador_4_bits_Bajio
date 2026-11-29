/*
 * Copyright (c) 2024 Your Name
 * SPDX-License-Identifier: Apache-2.0
 */

`default_nettype none


module tt_um_Sumador4bits(
    input  [3:0] a,
    input  [3:0] b,
    input        cin,
    output [3:0] s,
    output       cout4
);
    wire cout1, cout2, cout3;

    // Bit 0
    assign s[0]  = a[0] ^ b[0] ^ cin;
    assign cout1 = (a[0] & b[0]) | (a[0] & cin) | (b[0] & cin);

    // Bit 1
    assign s[1]  = a[1] ^ b[1] ^ cout1;
    assign cout2 = (a[1] & b[1]) | (a[1] & cout1) | (b[1] & cout1);

    // Bit 2
    assign s[2]  = a[2] ^ b[2] ^ cout2;
    assign cout3 = (a[2] & b[2]) | (a[2] & cout2) | (b[2] & cout2);

    // Bit 3
    assign s[3]  = a[3] ^ b[3] ^ cout3;
    assign cout4 = (a[3] & b[3]) | (a[3] & cout3) | (b[3] & cout3);

endmodule
