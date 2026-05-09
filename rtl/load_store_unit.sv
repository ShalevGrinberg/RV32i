/********************************************************************************************
 * File Name   : load_store_unit.sv
 * Description : This module handles the load and store operation between processor
                 and memory elements.
 * Author      : Shalev Grinberg
 * Date        : 10/04/2026
 *
 * Revision History:
 * Date       Author       Comments
 * ------------------------------------------------------------------------------------------
 * YY/MM/DD   <Name>       <Short description of changes>
 ******************************************************************************************** */

module load_store_unit (
	input	wire				[31:0]				rd_data_i						,
	output	reg					[31:0]				rd_data_o						,
	input	wire				[31:0]				wr_data_i						,
	output	reg					[31:0]				wr_data_o						,
	input	load_store_sel_t						load_store_sel_i				,
	output	reg					[3:0]				byte_en_o
);


always_comb begin
	case (load_store_sel_i)
	L_B		:	rd_data_o	=	$signed(	rd_data_i[7:0])		;
	L_BU	:	rd_data_o	=	{24{1'b0},	rd_data_i[7:0]}		;
	L_H		:	rd_data_o	=	$signed(	rd_data_i[15:0])	;
	L_HU	:	rd_data_o	=	{16{1'b0},	rd_data_i[15:0]}	;
	L_W		:	rd_data_o	=				rd_data_i			;
	default	:	rd_data_o	=				rd_data_i			;
	endcase
end

always_comb begin
	case (load_store_sel_i)
	S_B		:	begin
				wr_data_o	=	{24{1'b0},	wr_data_i[7:0]}		;
				byte_en_o	=	4'b0001							;
				end
	S_H		:	begin
				wr_data_o	=	{16{1'b0},	wr_data_i[15:0]}	;
				byte_en_o	=	4'b0011							;
				end
	S_W		:	begin
				wr_data_o	=				wr_data_i			;
				byte_en_o	=	4'b1111							;
				end
	default	:	begin
				wr_data_o	=				wr_data_i			;
				byte_en_o	=	4'b0000							;
				end
	endcase
end



endmodule