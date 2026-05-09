/********************************************************************************************
 * File Name   : comparator_unit.sv
 * Description : Comparator unit, for compare instructions such as B-type instructions.
 * Author      : Shalev Grinberg
 * Date        : 23/03/2026
 *
 * Revision History:
 * Date       Author       Comments
 * ------------------------------------------------------------------------------------------
 * YY/MM/DD   <Name>       <Short description of changes>
 ******************************************************************************************** */
import risc_v_32_i_pkg::*;

module comparator_unit (
	input	wire				[31:0]				comp_a_i								,	//	32-bit Input Source
	input	wire				[31:0]				comp_b_i								,	//	32-bit Input Source
	input	branch_sel_t							branch_sel_i						    ,	//	Comparator Conrol For Wanted Operation
	output	reg					    				comp_o								    ,	//	Comparator Calculation Result
);

always_comb	begin
	case (branch_sel_i)
		OP_BEQ		:	comp_o	=			comp_a_i	==	comp_b_i						;	//	Branch ==
		OP_BNE		:	comp_o	=			comp_a_i	!=	comp_b_i						;	//	Branch !=
		OP_BLT		:	comp_o	=	$signed(comp_a_i)	<	$signed(comp_b_i)				;	//	Branch <
		OP_BGE		:	comp_o	=	$signed(comp_a_i)	>=	$signed(comp_b_i)				;	//	Branch ≥
		OP_BLTU		:	comp_o	=			comp_a_i	<	comp_b_i						;	//	Branch < (U)
		OP_BGEU		:	comp_o	=			comp_a_i	>=	comp_b_i						;	//	Branch ≥ (U)
		OP_BUNKNOWN	:	comp_o	=			1'b0											;
		default		:	comp_o	=			1'b0											;
	endcase
end

endmodule