/********************************************************************************************
 * File Name   : arithmetic_logic_unit.sv
 * Description : Arithmetic and logic unit responsible for making mathematical and logical
				 operations on 32-bit operands.
 * Author      : Shalev Grinberg
 * Date        : 18/03/2026
 *
 * Revision History:
 * Date       Author       Comments
 * ------------------------------------------------------------------------------------------
 * YY/MM/DD   <Name>       <Short description of changes>
 ******************************************************************************************** */
import risc_v_32_i_pkg::*;

module arithmetic_logic_unit (
	input	wire			[31:0]			alu_a_i								,	//	32-bit Input Source
	input	wire			[31:0]			alu_b_i								,	//	32-bit Input Source
	input	alu_sel_t						alu_op_sel_i						,	//	ALU Conrol For Wanted Operation
	output	reg				[31:0]			alu_o								,	//	ALU Calculation Result
);


always_comb begin
	
end

always_comb	begin
	case (alu_op_sel_i)
	//	R-type instructions
		OP_ADD			:	alu_o	=			in1		+	in2					;	//	ADD
		OP_SUB			:	alu_o	=			in1		-	in2					;	//	SUB
		OP_XOR			:	alu_o	=			in1		^	in2					;	//	XOR
		OP_OR			:	alu_o	=			in1		|	in2					;	//	OR
		OP_AND			:	alu_o	=			in1		&	in2					;	//	AND
		OP_SLL			:	alu_o	=			in1		<<	in2					;	//	Shift Left Logical
		OP_SRL			:	alu_o	=			in1		>>	in2					;	//	Shift Right Logical
		OP_SRA			:	alu_o	=	$signed(in1)	>>>	$signed(in2)		;	//	Shift Right Arith*
		OP_UNKNOWN		:	alu_o	=			32'd0							;
		default			:	alu_o	=			32'd0							;
	endcase
end

endmodule