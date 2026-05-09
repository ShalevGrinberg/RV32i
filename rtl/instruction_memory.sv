/********************************************************************************************
 * File Name   : instruction_memory.sv
 * Description : This is a Read Only Memory (ROM) which holds all of the instructions.
 * Author      : Shalev Grinberg
 * Date        : 18/03/2026
 *
 * Revision History:
 * Date       Author       Comments
 * ------------------------------------------------------------------------------------------
 * YY/MM/DD   <Name>       <Short description of changes>
 ******************************************************************************************** */

module instruction_memory (
	input	wire					clk_i							,	//	Clock Source
	input	wire					nrst_i							,	//	Reset, Active 'LOW'
	input	wire	[31:0]			address_i						,	//	Program Counter
	output	wire	[31:0]			data_o								//	32 Bit Instruction Code	
);

reg		[7:0]		rom		[108:0]															;

assign	data_o	=	{rom[pc + 3], rom[pc + 2], rom[pc + 1], rom[pc]}						;

always @ (posedge clk_i) begin
	if (~nrst_i) begin
		// Setting 32-bit instruction: add : 0x00940333 
		rom[3]	<=	8'h00																	;
		rom[2]	<=	8'h94																	;
		rom[1]	<=	8'h03																	;
		rom[0]	<=	8'h33																	;

		// Setting 32-bit instruction: sub : 0x800100b3
		rom[7]	<=	8'h80																	;
		rom[6]	<=	8'h01																	;
		rom[5]	<=	8'h00																	;
		rom[4]	<=	8'hb3																	;

		// Setting 32-bit instruction: sll : 0x00209133
		rom[11]	<=	8'h00																	;
		rom[10]	<=	8'h20																	;
		rom[9]	<=	8'h91																	;
		rom[8]	<=	8'h33																	;

		// Setting 32-bit instruction: xor : 0x00c54ab3 
		rom[15]	<=	8'h00																	;
		rom[14]	<=	8'hc5																	;
		rom[13]	<=	8'h4A																	;
		rom[12]	<=	8'hb3																	;

		// Setting 32-bit instruction: srl : 0x00c55ab3
		rom[19]	<=	8'h00																	;
		rom[18]	<=	8'hc5																	;
		rom[17]	<=	8'h5a																	;
		rom[16]	<=	8'hb3																	;

		// Setting 32-bit instruction: all : 0z01bd5f33
		rom[23]	<=	8'h01																	;
		rom[22]	<=	8'hbd																	;
		rom[21]	<=	8'h5f																	;
		rom[20]	<=	8'h33																	;

		// Setting 32-bit instruction: or : 0x00d67fb3
		rom[27]	<=	8'h00																	;
		rom[26]	<=	8'hd6																	;
		rom[25]	<=	8'h7f																	;
		rom[24]	<=	8'hb3																	;

		// Setting 32-bit instruction: and : 0x00f78b3
		rom[31]	<=	8'h00																	;
		rom[30]	<=	8'hf7																	;
		rom[29]	<=	8'h68																	;
		rom[28]	<=	8'hb3																	;

		// Setting 32-bit instruction : addi : 0x00a08513 
		rom[35]	<=	8'h00																	;
		rom[34]	<=	8'ha0																	;
		rom[33]	<=	8'h85																	;
		rom[32]	<=	8'h13																	;

		// Setting 32-bit instruction : slli : 
		rom[39]	<=	8'h00																	;
		rom[38]	<=	8'h41																	;
		rom[37]	<=	8'h93																	;
		rom[36]	<=	8'h13																	;

		// Setting 32-bit instruction for xor immediate				
		rom[43]	<=	8'h03																	;
		rom[42]	<=	8'hf2																	;
		rom[41]	<=	8'hc7																	;
		rom[40]	<=	8'h26																	;

		// Setting 32-bit instruction for set less than immediate
		rom[47]	<=	8'h00																	;
		rom[46]	<=	8'ha1																	;
		rom[45]	<=	8'h20																	;
		rom[44]	<=	8'h93																	;

		// Setting 32-bit instruction for shift right logical immediate
		rom[51]	<=	8'h00																	;
		rom[50]	<=	8'h31																	;
		rom[49]	<=	8'h50																	;
		rom[48]	<=	8'h93																	;

		// Setting 32-bit instructino for or immediate
		rom[55]	<=	8'h00																	;
		rom[54]	<=	8'hf1																	;
		rom[53]	<=	8'h60																	;
		rom[52]	<=	8'h93																	;

		// Setting 32-bit instrcution for and immediate
		rom[59]	<=	8'h00																	;
		rom[58]	<=	8'hf1																	;
		rom[57]	<=	8'h70																	;
		rom[56]	<=	8'h93																	;

		//LOAD INSTRUCTIONS I TYPE 
		//LOAD WORD
		rom[63]	<=	8'h00																	;
		rom[62]	<=	8'h43																	;
		rom[61]	<=	8'h02																	;
		rom[60]	<=	8'h83																	;

		// STORE INSTUCTION IN I TYPE
		// STORE WORD
		rom[67]	<=	8'h00																	;
		rom[66]	<=	8'h73																	;
		rom[65]	<=	8'h28																	;
		rom[64]	<=	8'h23																	;


		//BRANCH INSTRUCTIONS
		//BRANCH EQUAL
		rom[71]	<=	8'H00																	;
		rom[70]	<=	8'H41																	;
		rom[69]	<=	8'H00																	;
		rom[68]	<=	8'H63																	;

		//BRANCH NOT EQUAL
		rom[75]	<=	8'h00																	;
		rom[74]	<=	8'h20																	;
		rom[73]	<=	8'h94																	;
		rom[72]	<=	8'h63																	;

		//HERE AFTER GIVING BNE INSTRUCTION THE PC VALUE DECIMAL 80
		//BRANCH GREATERTHAN OR EQUAL TO INSTRUCTION
		rom[83]	<=	8'h00																	;
		rom[82]	<=	8'h41																	;
		rom[81]	<=	8'ha4																	;
		rom[80]	<=	8'h63																	;

		//BRANCH LESS THAN INSTRUCTION
		rom[87]	<=	8'h00																	;
		rom[86]	<=	8'h20																	;
		rom[85]	<=	8'hc1																	;
		rom[84]	<=	8'h63																	;

		//LOAD UPPER IMMEDIATE INSTRUCTION
		rom[91]	<=	8'h12																	;
		rom[90]	<=	8'h34																	;
		rom[89]	<=	8'h52																	;
		rom[88]	<=	8'hb7																	;

		// JUMP AND LINK INSTRUCTION
		rom[95]	<=	8'h00																	;
		rom[94]	<=	8'h00																	;
		rom[93]	<=	8'h80																	;
		rom[92]	<=	8'hef																	;
	end
end

endmodule