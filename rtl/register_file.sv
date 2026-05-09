/********************************************************************************************
 * File Name   : register_file.sv
 * Description : This holds the architectural register file, which contains the registers
                 associated with processor to store data
 * Author      : Shalev Grinberg
 * Date        : 25/03/2026
 *
 * Revision History:
 * Date       Author       Comments
 * ------------------------------------------------------------------------------------------
 * YY/MM/DD   <Name>       <Short description of changes>
 ******************************************************************************************** */

module register_file
(
	input	wire									clk_i							,
	input	wire									wr_en_i							,
	input	wire				[31:0]				wr_data_i						,
	input	wire				[4:0]				wr_address_i					,
	input	wire				[4:0]				rd_address_1_i					,				
	input	wire				[4:0]				rd_address_2_i					,
	output	logic				[31:0]				rd_data_1_o						,									
	output	logic				[31:0]				rd_data_2_o									
);


reg		[31:0]		reg_mem		[31:0]											;


assign rd_data_1_o = (rd_address_1_i == 5'd0) ?	32'd0 :	reg_mem[rd_address_1_i]	;
assign rd_data_2_o = (rd_address_2_i == 5'd0) ?	32'd0 :	reg_mem[rd_address_2_i]	;


always_ff @(posedge clk_i)
begin
	if (wr_en_i && (wr_address_i != 5'd0))
		reg_mem[wr_address_i]	<=	wr_data_i									;
end

// NOTE: The first 32-bit word in address 0x00 is 32'd0	--> thats why we're checking wr_address_i != 5'd0.

endmodule