/********************************************************************************************
 * File Name   : top_riscv.sv
 * Description : This is the top of the RISC-V processor module, logic is minimal.
				 It's all about connections between sub-modules.
 * Author      : Shalev Grinberg
 * Date        : 19/03/2026
 *
 * Revision History:
 * Date       Author       Comments
 * ------------------------------------------------------------------------------------------
 * YY/MM/DD   <Name>       <Short description of changes>
 ******************************************************************************************** */
import risc_v_32_i_pkg::*;

module top_riscv (
	input	wire					clk_i									,	//	Clock Source
	input	wire					nrst_i										//	Reset, Active 'LOW'
);

//************************************** Internal Signals ***************************************

wire							[31:0]					rd										;

wire							[31:0]					pc										;
wire							[31:0]					pc_next									;
wire							[31:0]					pc_update								;

//	Core Instruction Formats Variables
wire							[31:0]					instruction								;
wire							[31:0]					imm_o									;
wire							[31:0]					rs1										;
wire							[31:0]					rs2										;

//	ALU Ports
wire							[31:0]					alu_a									;
wire							[31:0]					alu_b									;
wire							[31:0]					alu_o									;

//	Comparator Ports
wire							[31:0]					comp_a									;
wire							[31:0]					comp_b									;
wire													comp_o									;

wire							[31:0]					dmem_o									;
wire							[31:0]					dmem_o_aligned							;

load_store_sel_t										load_store_op_sel						;
wire							[3:0]					byte_en_o								;

alu_sel_t												alu_op_sel								;			
comp_sel_t												comp_op_sel								;			
imm_sel_t												imm_sel									;				
rd_mux_sel_t											reg_write_data_sel						;	
wire													reg_write_enable						;		
wire													pc_mux_sel								;			
wire													data_mem_write_enable					;	


//***************************************** Assignments *****************************************

assign	alu_a	=	port_a_sel	?	pc	:	rs1													;
assign	alu_b	=	port_b_sel	?	imm	:	rs2													;
assign	comp_a	=	rs1																			;
assign	comp_b	=	port_b_sel	?	rs2	:	imm													;


//******************************************** Logic ********************************************

always_comb	begin
	case (reg_write_data_sel)
	RD_MUX_DMEM	:	rd	=	dmem_o_aligned								;
	RD_MUX_ALU	:	rd	=	alu_o										;
	RD_MUX_BCU	:	rd	=	{31'd0, comp_o}								;
	RD_MUX_IMM	:	rd	=	imm_o										;
	RD_MUX_PC_N	:	rd	=	pc_next										;
	default		:	rd	=	32'bz										;
	endcase
end


//***************************************** Sub-Modules *****************************************

register_file regf
(
	.clk_i							(clk_i							)	,	//	Clock signal
	.wr_en_i						(reg_write_enable				)	,	//	write enable
	.wr_data_i						(rd								)	,	//	rd data in
	.wr_address_i					(instruction[11:7]				)	,	//	rd address in
	.rd_address_1_i					(instruction[19:15]				)	,	//	rs1 address in
	.rd_address_2_i					(instruction[24:20]				)	,	//	rs2 address in
	.rd_data_1_o					(rs1							)	,	//	rs1 data out
	.rd_data_2_o					(rs2							)		//	rs2 data out
);


instruction_memory	imem
(
	.clk_i							(clk_i							)	,
	.nrst_i							(nrst_i							)	,
	.address_i						(pc								)	,
	.data_o							(instruction					)	
);


instruction_fetch_unit ifu
(
	.clk_i							(clk_i							)	,
	.nrst_i							(nrst_i							)	,
	.pc_update_i					(alu_o							)	,
	.pc_mux_sel_i					(pc_mux_sel						)	,
	.pc_o							(pc								)	,
	.pc_next_o						(pc_next						)	
);


control_unit cu
(
	.func7							(instruction[31:25]				)	,					
	.func3							(instruction[14:12]				)	,					
	.opcode							(instruction[6:0]				)	,					
	.branch_enable_i				(comp_o							)	,			
	.alu_op_sel_o					(alu_op_sel						)	,			
	.comp_op_sel_o					(comp_op_sel					)	,			
	.imm_sel_o						(imm_sel						)	,				
	.load_store_op_sel_o			(load_store_op_sel				)	,		
	.reg_write_data_sel_o			(reg_write_data_sel				)	,	
	.reg_write_enable_o				(reg_write_enable				)	,		
	.pc_mux_sel_o					(pc_mux_sel						)	,			
	.data_mem_write_enable_o		(data_mem_write_enable			)	,			
	.port_a_sel_o					(port_a_sel						)	,			
	.port_b_sel_o					(port_b_sel						)			
);


arithmetic_logic_unit alu
(
	.alu_a_i						(alu_a							)	,
	.alu_b_i						(alu_b							)	,
	.alu_op_sel_i					(alu_op_sel						)	,
	.alu_o							(alu_o							)	
);


comparator_unit cu
(
	.comp_a_i						(comp_a							)	,
	.comp_b_i						(comp_b							)	,
	.branch_sel_i					(comp_op_sel					)	,
	.comp_o							(comp_o							)	
);


load_store_unit lsu
(
	.rd_data_i						(dmem_o							)	,
	.rd_data_o						(dmem_o_aligned					)	,
	.wr_data_i						(dmem_i							)	,
	.wr_data_o						(dmem_i_aligned					)	,
	.load_store_sel_i				(load_store_op_sel				)	,
	.byte_en_o						(byte_en_o						)	
);


data_memory dmem
(
	.clk_i							(clk_i							)	,
	.address_i						(alu_o							)	,
	.wr_data_i						(dmem_i_aligned					)	,
	.wr_en_i						(data_mem_write_enable			)	,
	.byte_en_i						(byte_en_o						)	,
	.rd_data_o						(dmem_o							)	
);


imm_sign_extend	immse
(
	.imm_i							(instruction[31:7]				)	,
	.imm_sel_i						(imm_sel						)	,
	.imm_o							(imm_o							)	
);

endmodule