/********************************************************************************************
 * File Name   : instruction_fetch_unit.sv
 * Description : -
 * Author      : Shalev Grinberg
 * Date        : 18/03/2026
 *
 * Revision History:
 * Date       Author       Comments
 * ------------------------------------------------------------------------------------------
 * YY/MM/DD   <Name>       <Short description of changes>
 ******************************************************************************************** */

module instruction_fetch_unit (
    input	wire					clk_i							,	//	Clock Source
    input	wire					nrst_i							,	//	Reset, Active 'LOW'
	input	wire	[31:0]			pc_update_i						,	//	PC value after jump or branch instruction
	input	wire					pc_mux_sel_i					,	//	Mux select -> 'LOW' PC+4 | 'HIGH' PC=pc_post_alu
	output	reg		[31:0]			pc_o							,	//	Program counter
	output	reg		[31:0]			pc_next_o
);

/* __________________________________________________________________________________________
   -----------------------------| Logic For Incrementing The PC |---------------------------- */

assign	pc_next_o	=	pc_o	+	32'd4							;

/* __________________________________________________________________________________________
   --------------------| Logic For Storing The Return Address Of The PC |-------------------- */

always @ (posedge clk_i)	begin
	if		(~nrst_i)	pc_o	<=	32'd0							;
	else
		case (pc_mux_sel_i)
			1'b0	:	pc_o	<=	pc_next_o						;
			1'b1	:	pc_o	<=	pc_update						;
			default	:	pc_o	<=	pc_next_o						;
		endcase
end

endmodule