/********************************************************************************************
 * File Name   : control_unit.sv
 * Description : 
 * Author      : Shalev Grinberg
 * Date        : 19/03/2026
 *
 * Revision History:
 * Date       Author       Comments
 * ------------------------------------------------------------------------------------------
 * YY/MM/DD   <Name>       <Short description of changes>
 ******************************************************************************************** */
import risc_v_32_i_pkg::*;

module control_unit (
	input	wire				[6:0]				func7							,	//	Function 7 field
	input	wire				[2:0]				func3							,	//	Function 7 field
	input	wire				[6:0]				opcode							,	//	Opcode field
	input	wire									branch_enable_i					,	//	Comparator result
	output	alu_sel_t								alu_op_sel_o					,	//	Controlling the alu module
	output	comp_sel_t								comp_op_sel_o					,	//	Controlling the Comparator module
	output	imm_sel_t								imm_sel_o						,
	output	load_store_sel_t						load_store_op_sel_o				,
	output	rd_mux_sel_t							reg_write_data_sel_o			,
	output	reg										reg_write_enable_o				,
	output	reg										pc_mux_sel_o					,
	output	reg										data_mem_write_enable_o			,
	output	reg										port_a_sel_o					,
	output	reg										port_b_sel_o					
);

localparam	OPCODE_R_TYPE 			=	7'b0110011									;
localparam	OPCODE_I_ALU_TYPE 		=	7'b0010011									;
localparam	OPCODE_I_LOAD_TYPE		=	7'b0000011									;
localparam	OPCODE_I_JALR			=	7'b1100111									;
localparam	OPCODE_I_ENV_TYPE 		=	7'b1110011									;
localparam	OPCODE_S_TYPE 			=	7'b0100011									;
localparam	OPCODE_B_TYPE 			=	7'b1100011									;
localparam	OPCODE_J_TYPE 			=	7'b1101111									;
localparam	OPCODE_U_LUI_TYPE 		=	7'b0110111									;
localparam	OPCODE_U_AUIPC_TYPE 	=	7'b0010111									;



always_comb begin
													data_mem_write_enable_o	=	(opcode == OPCODE_S_TYPE)	;
	case (opcode)
	OPCODE_R_TYPE 		:	begin
													imm_sel_o				=	IMM_UNKNOWN_TYPE	;
													load_store_op_sel_o		=	LS_N_A				;
													reg_write_enable_o		=	1'b1				;
													pc_mux_sel_o			=	1'b0				;
													port_a_sel_o			=	1'b0				;
							case (func7)
							7'h00	:	begin
										case (func3)
										3'd0	:	begin
													alu_op_sel_o			=	OP_ADD				;
													comp_op_sel_o			=	OP_BUNKNOWN			;
													reg_write_data_sel_o	=	RD_MUX_ALU			;
													port_b_sel_o			=	1'b0				;
													
													end
										3'd1	:	begin
													alu_op_sel_o			=	OP_SLL				;
													comp_op_sel_o			=	OP_BUNKNOWN			;
													reg_write_data_sel_o	=	RD_MUX_ALU			;
													port_b_sel_o			=	1'b0				;
													
													end
										3'd2	:	begin
													alu_op_sel_o			=	OP_UNKNOWN			;
													comp_op_sel_o			=	OP_BLT				;
													reg_write_data_sel_o	=	RD_MUX_BCU			;
													port_b_sel_o			=	1'b1				;

													end
										3'd3	:	begin
													alu_op_sel_o			=	OP_UNKNOWN			;
													comp_op_sel_o			=	OP_BLTU				;
													reg_write_data_sel_o	=	RD_MUX_BCU			;
													port_b_sel_o			=	1'b1				;
													
													end
										3'd4	:	begin
													alu_op_sel_o			=	OP_XOR				;
													comp_op_sel_o			=	OP_BUNKNOWN			;
													reg_write_data_sel_o	=	RD_MUX_ALU			;
													port_b_sel_o			=	1'b0				;
													
													end
										3'd5	:	begin
													alu_op_sel_o			=	OP_SRL				;
													comp_op_sel_o			=	OP_BUNKNOWN			;
													reg_write_data_sel_o	=	RD_MUX_ALU			;
													port_b_sel_o			=	1'b0				;
													
													end
										3'd6	:	begin
													alu_op_sel_o			=	OP_OR				;
													comp_op_sel_o			=	OP_BUNKNOWN			;
													reg_write_data_sel_o	=	RD_MUX_ALU			;
													port_b_sel_o			=	1'b0				;
													
													end
										3'd7	:	begin
													alu_op_sel_o			=	OP_AND				;
													comp_op_sel_o			=	OP_BUNKNOWN			;
													reg_write_data_sel_o	=	RD_MUX_ALU			;
													port_b_sel_o			=	1'b0				;
													
													end
										endcase
										end
							7'h20	:	begin
										case (func3)
										3'd0	:	begin
													alu_op_sel_o			=	OP_SUB				;
													comp_op_sel_o			=	OP_BUNKNOWN			;
													reg_write_data_sel_o	=	RD_MUX_ALU			;
													port_b_sel_o			=	1'b0				;

													end
										3'd5	:	begin
													alu_op_sel_o			=	OP_SRA				;
													comp_op_sel_o			=	OP_BUNKNOWN			;
													reg_write_data_sel_o	=	RD_MUX_ALU			;
													port_b_sel_o			=	1'b0				;
													
													end
										default	:	begin
													alu_op_sel_o			=	OP_UNKNOWN			;
													comp_op_sel_o			=	OP_BUNKNOWN			;
													reg_write_data_sel_o	=	RD_MUX_ALU			;
													port_b_sel_o			=	1'b0				;
													
													end
										endcase
										end
							// RV32M Multiply Extension (TBA)
							// 7'h01	:	begin
								
							// 			end
							default	:	begin
													alu_op_sel_o			=	OP_UNKNOWN			;
													comp_op_sel_o			=	OP_BUNKNOWN			;
													reg_write_data_sel_o	=	RD_MUX_ALU			;
													port_b_sel_o			=	1'b0				;

										end
							endcase
							end
	OPCODE_I_ALU_TYPE 	:	begin
													imm_sel_o				=	IMM_I_TYPE			;
													load_store_op_sel_o		=	LS_N_A				;
													reg_write_enable_o		=	1'b1				;
													pc_mux_sel_o			=	1'b0				;
													port_a_sel_o			=	1'b0				;
							case (func3)
							3'h0	:	begin
													alu_op_sel_o			=	OP_ADD				;
													comp_op_sel_o			=	OP_BUNKNOWN			;
													reg_write_data_sel_o	=	RD_MUX_ALU			;
													port_b_sel_o			=	1'b0				;

										end
							3'h1	:	begin
													alu_op_sel_o			=	OP_SLL				;
													comp_op_sel_o			=	OP_BUNKNOWN			;
													reg_write_data_sel_o	=	RD_MUX_ALU			;
													port_b_sel_o			=	1'b0				;
										end
							3'h2	:	begin
													alu_op_sel_o			=	OP_UNKNOWN			;
													comp_op_sel_o			=	OP_BLT				;
													reg_write_data_sel_o	=	RD_MUX_BCU			;
													port_b_sel_o			=	1'b1				;
										end
							3'h3	:	begin
													alu_op_sel_o			=	OP_UNKNOWN			;
													comp_op_sel_o			=	OP_BLTU				;
													reg_write_data_sel_o	=	RD_MUX_BCU			;
													port_b_sel_o			=	1'b1				;
										end
							3'h4	:	begin
													alu_op_sel_o			=	OP_XOR				;
													comp_op_sel_o			=	OP_BUNKNOWN			;
													reg_write_data_sel_o	=	RD_MUX_ALU			;
													port_b_sel_o			=	1'b0				;
										end
							3'h5	:	begin
										case (func7)
										7'h00	:	begin
													alu_op_sel_o			=	OP_SRL				;
													comp_op_sel_o			=	OP_BUNKNOWN			;
													reg_write_data_sel_o	=	RD_MUX_ALU			;
													port_b_sel_o			=	1'b0				;

													end
										7'h20	:	begin
													alu_op_sel_o			=	OP_SRA				;
													comp_op_sel_o			=	OP_BUNKNOWN			;
													reg_write_data_sel_o	=	RD_MUX_ALU			;
													port_b_sel_o			=	1'b0				;

													end
										default	:	begin
													alu_op_sel_o			=	OP_UNKNOWN			;
													comp_op_sel_o			=	OP_BUNKNOWN			;
													reg_write_data_sel_o	=	RD_MUX_N_A			;
													port_b_sel_o			=	1'b0				;

													end
										endcase
										end
							3'h6	:	begin
													alu_op_sel_o			=	OP_OR				;
													comp_op_sel_o			=	OP_BUNKNOWN			;
													reg_write_data_sel_o	=	RD_MUX_ALU			;
													port_b_sel_o			=	1'b0				;
										end
							3'h7	:	begin
													alu_op_sel_o			=	OP_AND				;
													comp_op_sel_o			=	OP_BUNKNOWN			;
													reg_write_data_sel_o	=	RD_MUX_ALU			;
													port_b_sel_o			=	1'b0				;
										end
							default	:	begin
													alu_op_sel_o			=	OP_UNKNOWN			;
													comp_op_sel_o			=	OP_BUNKNOWN			;
													reg_write_data_sel_o	=	RD_MUX_N_A			;
													port_b_sel_o			=	1'b0				;
										end
							endcase
							end
	OPCODE_I_LOAD_TYPE	:	begin
													alu_op_sel_o			=	OP_ADD				;
													comp_op_sel_o			=	OP_BUNKNOWN			;
													imm_sel_o				=	IMM_I_TYPE			;
													reg_write_data_sel_o	=	RD_MUX_DMEM			;
													reg_write_enable_o		=	1'b1				;
													pc_mux_sel_o			=	1'b0				;
													port_a_sel_o			=	1'b0				;
													port_b_sel_o			=	1'b1				;

							case (func3)
							3'h0	:				load_store_op_sel_o		=	L_B					;
							3'h1	:				load_store_op_sel_o		=	L_H					;
							3'h2	:				load_store_op_sel_o		=	L_W					;
							3'h4	:				load_store_op_sel_o		=	L_BU				;
							3'h5	:				load_store_op_sel_o		=	L_HU				;
							default	:				load_store_op_sel_o		=	L_W					;
							endcase
							end
	OPCODE_I_JALR		:	begin
													imm_sel_o				=	IMM_I_TYPE			;
													load_store_op_sel_o		=	LS_N_A				;
													reg_write_data_sel_o	=	RD_MUX_PC_N			;
													reg_write_enable_o		=	1'b1				;
													pc_mux_sel_o			=	1'b1				;
													port_a_sel_o			=	1'b0				;
													port_b_sel_o			=	1'b1				;

							end
	OPCODE_I_ENV_TYPE 	:	begin
													imm_sel_o				=	IMM_I_TYPE			;
													load_store_op_sel_o		=	LS_N_A				;
													reg_write_data_sel_o	=	RD_MUX_N_A			;
													reg_write_enable_o		=	1'b0				;
													pc_mux_sel_o			=	1'b0				;
													port_a_sel_o			=	1'b0				;
													port_b_sel_o			=	1'b1				;
							case (func3)
								
							endcase
							end
	OPCODE_S_TYPE 		:	begin
													alu_op_sel_o			=	OP_ADD				;
													comp_op_sel_o			=	OP_BUNKNOWN			;
													imm_sel_o				=	IMM_S_TYPE			;
													reg_write_data_sel_o	=	RD_MUX_N_A			;
													reg_write_enable_o		=	1'b0				;
													pc_mux_sel_o			=	1'b0				;
													port_a_sel_o			=	1'b0				;
													port_b_sel_o			=	1'b1				;
							case (func3)
							3'h0	:				load_store_op_sel_o		=	S_B					;
							3'h1	:				load_store_op_sel_o		=	S_H					;
							3'h2	:				load_store_op_sel_o		=	S_W					;
							endcase
							end
	OPCODE_B_TYPE 		:	begin
													imm_sel_o				=	IMM_B_TYPE			;
													load_store_op_sel_o		=	LS_N_A				;
													reg_write_data_sel_o	=	RD_MUX_N_A			;
													reg_write_enable_o		=	1'b0				;
													pc_mux_sel_o			=	branch_enable_i		;
													port_a_sel_o			=	1'b1				;
													port_b_sel_o			=	1'b1				;
							case (func3)
							3'h0	:	begin
													alu_op_sel_o			=	OP_UNKNOWN			;
													comp_op_sel_o			=	OP_BEQ				;
										end
							3'h1	:	begin
													alu_op_sel_o			=	OP_UNKNOWN			;
													comp_op_sel_o			=	OP_BNE				;


										end
							3'h4	:	begin
													alu_op_sel_o			=	OP_UNKNOWN			;
													comp_op_sel_o			=	OP_BLT				;


										end
							3'h5	:	begin
													alu_op_sel_o			=	OP_UNKNOWN			;
													comp_op_sel_o			=	OP_BGE				;


										end
							3'h6	:	begin
													alu_op_sel_o			=	OP_UNKNOWN			;
													comp_op_sel_o			=	OP_BLTU				;


										end
							3'h7	:	begin
													alu_op_sel_o			=	OP_UNKNOWN			;
													comp_op_sel_o			=	OP_BGEU				;


										end
							default	:	begin
													alu_op_sel_o			=	OP_UNKNOWN			;
													comp_op_sel_o			=	OP_BUNKNOWN			;


										end
							endcase
							end
	OPCODE_J_TYPE 		:	begin
													imm_sel_o				=	IMM_J_TYPE			;
													load_store_op_sel_o		=	LS_N_A				;
													reg_write_data_sel_o	=	RD_MUX_PC_N			;
													reg_write_enable_o		=	1'b1				;
													pc_mux_sel_o			=	1'b1				;
													port_a_sel_o			=	1'b1				;
													port_b_sel_o			=	1'b1				;


							end
	OPCODE_U_LUI_TYPE 	:	begin
													imm_sel_o				=	IMM_U_TYPE			;
													load_store_op_sel_o		=	LS_N_A				;
													reg_write_data_sel_o	=	RD_MUX_ALU			;
													reg_write_enable_o		=	1'b1				;
													pc_mux_sel_o			=	1'b0				;
													port_a_sel_o			=	1'b1				;
													port_b_sel_o			=	1'b1				;
							end
	OPCODE_U_AUIPC_TYPE :	begin
													imm_sel_o				=	IMM_U_TYPE			;
													load_store_op_sel_o		=	LS_N_A				;
													reg_write_data_sel_o	=	RD_MUX_ALU			;
													reg_write_enable_o		=	1'b1				;
													pc_mux_sel_o			=	1'b0				;
													port_a_sel_o			=	1'b1				;
													port_b_sel_o			=	1'b1				;
							end
	default				:	begin
													alu_op_sel_o			=	OP_UNKNOWN			;
													comp_op_sel_o			=	OP_BUNKNOWN			;
													imm_sel_o				=	IMM_UNKNOWN_TYPE	;
													load_store_op_sel_o		=	LS_N_A				;
													reg_write_data_sel_o	=	RD_MUX_N_A			;
													reg_write_enable_o		=	1'b0				;
													pc_mux_sel_o			=	1'b0				;
													port_a_sel_o			=	1'b0				;
													port_b_sel_o			=	1'b0				;
							end
	endcase
end

/*	The case tree above is based on the following table:
_____________________________________________________________________RV32I Base Integer Instructions_____________________________________________________________________
=========================================================================================================================================================================
Inst	|	Name 					|	FMT	|	Opcode		|	funct3	|	funct7							|	Description (C)					|	Note
________|___________________________|_______|_______________|___________|___________________________________|___________________________________|________________________
add		|	ADD						|	R	|	0110011		|	0x0		|	0x00							|	rd = rs1	+	rs2				|	
sub		|	SUB						|	R	|	0110011		|	0x0		|	0x20							|	rd = rs1	-	rs2				|	
xor		|	XOR						|	R	|	0110011		|	0x4		|	0x00							|	rd = rs1	ˆ	rs2				|	
or		|	OR						|	R	|	0110011		|	0x6		|	0x00							|	rd = rs1	|	rs2				|	
and		|	AND						|	R	|	0110011		|	0x7		|	0x00							|	rd = rs1	&	rs2				|	
sll		|	Shift Left Logical		|	R	|	0110011		|	0x1		|	0x00							|	rd = rs1	<<	rs2				|	
srl		|	Shift Right Logical		|	R	|	0110011		|	0x5		|	0x00							|	rd = rs1	>>	rs2				|	
sra		|	Shift Right Arith*		|	R	|	0110011		|	0x5		|	0x20							|	rd = rs1	>>	rs2				|	msb-extends
slt		|	Set Less Than			|	R	|	0110011		|	0x2		|	0x00							|	rd = (rs1	<	rs2) ? 1 : 0	|	
sltu	|	Set Less Than (U)		|	R	|	0110011		|	0x3		|	0x00							|	rd = (rs1	<	rs2) ? 1 : 0	|	zero-extends
________|___________________________|_______|_______________|___________|___________________________________|___________________________________|________________________
addi	|	ADD Immediate			|	I	|	0010011		|	0x0		|									|	rd = rs1	+	imm				|	
xori	|	XOR Immediate			|	I	|	0010011		|	0x4		|									|	rd = rs1	ˆ	imm				|	
ori		|	OR Immediate			|	I	|	0010011		|	0x6		|									|	rd = rs1	|	imm				|	
andi	|	AND Immediate			|	I	|	0010011		|	0x7		|									|	rd = rs1	&	imm				|	
slli	|	Shift Left Logical Imm	|	I	|	0010011		|	0x1		|	imm[5:11] = 0x00				|	rd = rs1	<<	imm[0:4]		|	
srli	|	Shift Right Logical Imm	|	I	|	0010011		|	0x5		|	imm[5:11] = 0x00				|	rd = rs1	>>	imm[0:4]		|	
srai	|	Shift Right Arith Imm	|	I	|	0010011		|	0x5		|	imm[5:11] = 0x20				|	rd = rs1	>>	imm[0:4]		|	msb-extends
slti	|	Set Less Than Imm		|	I	|	0010011		|	0x2		|									|	rd = (rs1	<	imm)?1:0		|	
sltiu	|	Set Less Than Imm (U)	|	I	|	0010011		|	0x3		|									|	rd = (rs1	<	imm)?1:0		|	zero-extends
________|___________________________|_______|_______________|___________|___________________________________|___________________________________|________________________
lb		|	Load Byte				|	I	|	0000011		|	0x0		|									|	rd = M[rs1+imm][0:7]			|	
lh		|	Load Half				|	I	|	0000011		|	0x1		|									|	rd = M[rs1+imm][0:15]			|	
lw		|	Load Word				|	I	|	0000011		|	0x2		|									|	rd = M[rs1+imm][0:31]			|	
lbu		|	Load Byte (U)			|	I	|	0000011		|	0x4		|									|	rd = M[rs1+imm][0:7]			|	zero-extends
lhu		|	Load Half (U)			|	I	|	0000011		|	0x5		|									|	rd = M[rs1+imm][0:15]			|	zero-extends
________|___________________________|_______|_______________|___________|___________________________________|___________________________________|________________________
sb		|	Store Byte				|	S	|	0100011		|	0x0		|	M[rs1+imm][0:7]	 = rs2[0:7]		|									|	
sh		|	Store Half				|	S	|	0100011		|	0x1		|	M[rs1+imm][0:15] = rs2[0:15]	|									|	
sw		|	Store Word				|	S	|	0100011		|	0x2		|	M[rs1+imm][0:31] = rs2[0:31]	|									|	
________|___________________________|_______|_______________|___________|___________________________________|___________________________________|________________________
beq		|	Branch ==				|	B	|	1100011		|	0x0		|									|	if(rs1	==	rs2)	PC += imm	|	
bne		|	Branch !=				|	B	|	1100011		|	0x1		|									|	if(rs1	!=	rs2)	PC += imm	|	
blt		|	Branch <				|	B	|	1100011		|	0x4		|									|	if(rs1	<	rs2)	PC += imm	|	
bge		|	Branch ≥				|	B	|	1100011		|	0x5		|									|	if(rs1	>=	rs2)	PC += imm	|	
bltu	|	Branch < (U)			|	B	|	1100011		|	0x6		|									|	if(rs1	<	rs2)	PC += imm	|	zero-extends
bgeu	|	Branch ≥ (U)			|	B	|	1100011		|	0x7		|									|	if(rs1	>=	rs2)	PC += imm	|	zero-extends
________|___________________________|_______|_______________|___________|___________________________________|___________________________________|________________________
jal		|	Jump And Link			|	J	|	1101111		|			|									|	rd = PC + 4; PC += imm			|	
jalr	|	Jump And Link Reg		|	I	|	1100111		|	0x0		|									|	rd = PC + 4; PC = rs1 + imm		|	
________|___________________________|_______|_______________|___________|___________________________________|___________________________________|________________________
lui		|	Load Upper Imm			|	U	|	0110111		|			|									|	rd = imm << 12					|	
auipc	|	Add Upper Imm to PC		|	U	|	0010111		|			|									|	rd = PC + (imm << 12)			|	
________|___________________________|_______|_______________|___________|___________________________________|___________________________________|________________________
ecall	|	Environment Call		|	I	|	1110011		|	0x0		|	imm = 0x0						|	Transfer control to OS			|	
ebreak	|	Environment Break		|	I	|	1110011		|	0x0		|	imm = 0x1						|	Transfer control to debugger	|	
________|___________________________|_______|_______________|___________|___________________________________|___________________________________|________________________
*/

endmodule