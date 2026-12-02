module immediate(input [31:0] insn,output reg [31:0] imm);
always @* case(insn[6:0])
7'h23:imm={{20{insn[31]}},insn[31:25],insn[11:7]};
7'h63:imm={{19{insn[31]}},insn[31],insn[7],insn[30:25],insn[11:8],1'b0};
7'h6f:imm={{11{insn[31]}},insn[31],insn[19:12],insn[20],insn[30:21],1'b0};
7'h17,7'h37:imm={insn[31:12],12'b0};
default:imm={{20{insn[31]}},insn[31:20]};
endcase
endmodule
