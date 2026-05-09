/********************************************************************************************
 * File Name   : data_memory.sv
 * Description : This is the data memory
 * Author      : Shalev Grinberg
 * Date        : 10/04/2026
 *
 * Revision History:
 * Date       Author       Comments
 * ------------------------------------------------------------------------------------------
 * YY/MM/DD   <Name>       <Short description of changes>
 ******************************************************************************************** */

module data_memory 
(
	input   wire                                    clk_i							,
	input	wire				[31:0]				address_i						,
	input	wire				[31:0]				wr_data_i						,
	input	wire				    				wr_en_i							,
	input	wire				[3:0]				byte_en_i						,
	output	reg					[31:0]				rd_data_o						
);

//	The data memory is set to be 8KB
reg		[31:0]		dmem		[65535:0];


always_ff @(posedge clk_i)	begin
	if (wr_en_i) begin
		if	(byte_en_i[0])	dmem[address_i][7:0]	<=	wr_data_i[7:0]				;
		if	(byte_en_i[0])	dmem[address_i][15:8]	<=	wr_data_i[15:8]				;
		if	(byte_en_i[0])	dmem[address_i][23:16]	<=	wr_data_i[23:16]			;
		if	(byte_en_i[0])	dmem[address_i][31:24]	<=	wr_data_i[31:24]			;
	end
end
		

    
endmodule