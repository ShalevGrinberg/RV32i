/********************************************************************************************
 * File Name   : risc_v_32_i_pkg.sv
 * Description : This package contains all the parameters and enums required.
 * Author      : Shalev Grinberg
 * Date        : 23/03/2026
 *
 * Revision History:
 * Date       Author       Comments
 * ------------------------------------------------------------------------------------------
 * YY/MM/DD   <Name>       <Short description of changes>
 ******************************************************************************************** */

package risc_v_32_i_pkg


parameter	ALU_SEL_LEN			=	4;

typedef enum logic [ALU_SEL_LEN - 1:0]
{
	OP_ADD				,
	OP_SUB				,
	OP_XOR				,
	OP_OR				,
	OP_AND				,
	OP_SLL				,
	OP_SRL				,
	OP_SRA				,
	OP_UNKNOWN	
}	alu_sel_t;


parameter	COMPARATOR_SEL_LEN	=	3;

typedef enum logic [COMPARATOR_SEL_LEN - 1:0]
{
	OP_BEQ				,
	OP_BNE				,
	OP_BLT				,
	OP_BGE				,
	OP_BLTU				,
	OP_BGEU				,
	OP_BUNKNOWN
}	comp_sel_t;


parameter	IMM_SEL_LEN			=	3;

typedef enum logic[IMM_SEL_LEN - 1:0] {
    IMM_B_TYPE			,
    IMM_S_TYPE			,
    IMM_U_TYPE			,
    IMM_I_TYPE			,
    IMM_J_TYPE			,
    IMM_UNKNOWN_TYPE
} imm_sel_t;


parameter	LOAD_STORE_TYPE_LEN	=	4;

typedef enum logic [LOAD_STORE_TYPE_LEN-1:0]
{
    L_B					,
    L_H					,
    L_W					,
    L_BU				,
    L_HU				,
    S_B					,
    S_H					,
    S_W					,
    LS_N_A
} load_store_sel_t;


parameter	RD_MUX_SEL_LEN	=	3;

typedef enum logic [RD_MUX_SEL_LEN - 1:0]
{
    RD_MUX_DMEM			,
    RD_MUX_ALU			,
    RD_MUX_BCU			,
    RD_MUX_IMM			,
    RD_MUX_PC_N			,
    RD_MUX_N_A
} rd_mux_sel_t;



//	RV32I Base Integer Instructions	Opcodes
localparam	OPCODE_R_TYPE 			=	7'b0110011												;
localparam	OPCODE_I_TYPE 			=	7'b0010011												;
localparam	OPCODE_I_LOAD_TYPE		=	7'b0000011												;
localparam	OPCODE_S_TYPE 			=	7'b0100011												;
localparam	OPCODE_B_TYPE 			=	7'b1100011												;
localparam	OPCODE_J_TYPE 			=	7'b1101111												;
localparam	OPCODE_U_TYPE 			=	7'b0110111												;
localparam	OPCODE_I_ENV_TYPE 		=	7'b1110011												;



endpackage