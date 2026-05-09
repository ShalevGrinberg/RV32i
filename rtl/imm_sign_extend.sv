/********************************************************************************************
 * File Name   : imm_sign_extend.sv
 * Description : This sign extends the immediate value from instructions, not applicable
                 for R-type instruction as it uses data from RegistreFile instead.
 * Author      : Shalev Grinberg
 * Date        : 25/03/2026
 *
 * Revision History:
 * Date       Author       Comments
 * ------------------------------------------------------------------------------------------
 * YY/MM/DD   <Name>       <Short description of changes>
 ******************************************************************************************** */
import risc_v_32_i_pkg::*;

module imm_sign_extend
(
	input	wire				[31:7]				imm_i							,
	input	imm_sel_t								imm_sel_i						,
	output	wire				[31:0]				imm_o							
);

always_comb begin
	case (imm_sel_i)
	IMM_B_TYPE			:	imm_o	=	$signed({imm_i[31],		imm_i[7],		imm_i[30:25],	imm_i[11:8],	1'b0})	;
	IMM_S_TYPE			:	imm_o	=	$signed({imm_i[31:25],	imm_i[11:7],										})	;
	IMM_U_TYPE			:	imm_o	=			{imm_i[31:12],	12'd0												}	;
	IMM_I_TYPE			:	imm_o	=	$signed({imm_i[31:25]														})	;
	IMM_J_TYPE			:	imm_o	=	$signed({imm_i[31],		imm_i[19:12],	imm_i[20],		imm_i[30:21],	1'b0})	;
	IMM_UNKNOWN_TYPE	:	imm_o	=	32'd0																			;
	default				:	imm_o	=	32'd0																			;
	endcase
end

/*
Core Instruction Formats
_____________________________________________________________________________________________________________________________
|31	27	26	25	|	24			20	|	19			15	|	14		12	|	11			7	|	6			0	|
|_______________|___________________|___________________|_______________|___________________|___________________|____________
|funct7			|		rs2			|		rs1				funct3		|		rd			|		opcode		|	R-type
|_______________|___________________|___________________|_______________|___________________|___________________|____________
|imm[11:0]							|		rs1			|	funct3		|		rd			|		opcode		|	I-type
|___________________________________|___________________|_______________|___________________|___________________|____________
|imm[11:5]		|		rs2			|		rs1			|	funct3		|	imm[4:0]		|		opcode		|	S-type
|_______________|___________________|___________________|_______________|___________________|___________________|____________
|imm[12|10:5]	|		rs2			|		rs1			|	funct3		|	imm[4:1|11]		|		opcode		|	B-type
|_______________|___________________|___________________|_______________|___________________|___________________|____________
|imm[31:12]																|		rd			|		opcode		|	U-type
|_______________________________________________________________________|___________________|___________________|____________
|imm[20|10:1|11|19:12]													|		rd			|		opcode		|	J-type
|_______________________________________________________________________|___________________|___________________|____________

NOTE:	Notice how the opcode position is absolute for every instruction type --> thats why imm_i [31:*7*].
*/


endmodule