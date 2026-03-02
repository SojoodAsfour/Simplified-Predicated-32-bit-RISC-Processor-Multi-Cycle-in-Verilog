module SWMUX(input SW, input wire [4:0] Rd, Rt, output wire [4:0]out);
	assign out = SW ? Rd : Rt;
	
endmodule	

module ALU(
    input [31:0] operand_a,
    input [31:0] operand_b,
    input [2:0] OP,
    output reg [31:0] Result,
	output reg zeroFlag
);
    always @(*) begin
        case (OP)
            	3'b000: Result <= operand_a + operand_b;
			3'b001: Result <= operand_a - operand_b;
			3'b010: Result <= operand_a | operand_b;
			3'b011: Result <= ~(operand_a | operand_b);
			3'b100: Result <= operand_a & operand_b; 
			default: Result <= 0;	
        endcase					 
		
	assign zeroFlag = ~|Result;
	
    end
endmodule	 

module alu_input_mux(input IType, input wire [31:0] Imm_Ex, DB2, output wire [31:0]out);
	assign out = IType ? Imm_Ex : DB2;
	
endmodule


module ALUR(input wire clk, input wire [31:0] ALU_Result,
    output reg [31:0] Result);
	
	always @(posedge clk) begin	   
		Result <= ALU_Result;
	end
	
endmodule


module CallMux(input CALL, input wire [4:0] Rd, output wire [4:0]out);
	assign out = CALL ? 5'b11111 : Rd;
	
endmodule		 




module DataMemory(
    input clk,
    input [31:0] DIn,
    input [31:0] ADD,      // word address
    input MemWrite,               // Memory write enable
    input MemRead,               // Memory read enable
    output reg [31:0] DOt
);	  
    reg [31:0] RAM [65535:0];	  
	
    // Initialize memory from file
    initial begin
        int i; 
		for (i = 0; i < 32; i = i + 1)
			RAM[i]=i;
    end	  
	
    // Asynchronous read
    always @(*) begin
        if (MemRead)
            DOt = RAM[ADD];
        else
            DOt = 32'hxxxxxxxx;  // Unknown state when not reading
    end
	
    // Synchronous write
    always @(posedge clk) begin
        if (MemWrite) begin
            RAM[ADD] <= DIn;
            $display("[DATA_MEM] Write at time=%0t: RAM[%0d] = %h", $time, ADD, DIn);
        end
    end	
	
endmodule	  




module Extender(ExtType, Imm_input, out);
	input ExtType;
	input [11:0] Imm_input;
	output reg [31:0] out; 
	
	always @(*) begin
		if(ExtType)
			out = {{20{Imm_input[11]}},Imm_input};
		else
			out = {20'b0,Imm_input};   
			
	end
		
endmodule		 


module PCMUX(input  JType,JR,input [31:0] offset, nextPC,RS, output reg [31:0] PC);
	always @(*) begin
	  case ({JType, JR})
	    2'b00: PC = nextPC;
	    2'b01: PC = RS;
	    2'b10: PC = offset;
	    default: PC = 32'bx;
	  endcase
	end
endmodule			 


//Register File module
module RegisterFile(PC,Rs,Rt,Rd,Rp,DIn,RegWr,PCWr,clk,DB1,DB2,PC_out,Prd);
  input [4:0] Rs, Rt, Rp, Rd;	
  input [31:0] PC;
  input [31:0] DIn;
  input RegWr, clk, PCWr;
  output reg [31:0] DB1,DB2, PC_out; 
  output reg Prd;
  reg [31:0] Registers[31:0];  
  
  integer i;
  initial begin
	  for (i = 0; i < 32; i = i + 1)
            	Registers[i] = 0;		 

  end	 
  
  always @(posedge clk) begin
	   // R0 always zero
        Registers[0] <= 32'b0;

        // Write PC only if PCWr is enabled
        if (PCWr)
            Registers[30] <= PC;
            
        if (RegWr) begin
            if (Rd != 5'd0 && Rd != 5'd30)
                Registers[Rd] <= DIn;
        end
		
		// Print each register in a separate line
	    $display("Time=%0t | R0 = %h", $time, Registers[0]);
	    $display("Time=%0t | R1 = %h", $time, Registers[1]);
	    $display("Time=%0t | R2 = %h", $time, Registers[2]);
	    $display("Time=%0t | R3 = %h", $time, Registers[3]);
	    $display("Time=%0t | R4 = %h", $time, Registers[4]);
	    $display("Time=%0t | R5 = %h", $time, Registers[5]);
	    $display("Time=%0t | R6 = %h", $time, Registers[6]);
	    $display("Time=%0t | R7 = %h", $time, Registers[7]);
	    $display("Time=%0t | R8 = %h", $time, Registers[8]);
	    $display("Time=%0t | R9 = %h", $time, Registers[9]);
	    $display("Time=%0t | R10 = %h", $time, Registers[10]);
	    $display("Time=%0t | R11 = %h", $time, Registers[11]);
	    $display("Time=%0t | R12 = %h", $time, Registers[12]);
	    $display("Time=%0t | R13 = %h", $time, Registers[13]);
	    $display("Time=%0t | R14 = %h", $time, Registers[14]);
	    $display("Time=%0t | R15 = %h", $time, Registers[15]);
	    $display("Time=%0t | R16 = %h", $time, Registers[16]);
	    $display("Time=%0t | R17 = %h", $time, Registers[17]);
	    $display("Time=%0t | R18 = %h", $time, Registers[18]);
	    $display("Time=%0t | R19 = %h", $time, Registers[19]);
	    $display("Time=%0t | R20 = %h", $time, Registers[20]);
	    $display("Time=%0t | R21 = %h", $time, Registers[21]);
	    $display("Time=%0t | R22 = %h", $time, Registers[22]);
	    $display("Time=%0t | R23 = %h", $time, Registers[23]);
	    $display("Time=%0t | R24 = %h", $time, Registers[24]);
	    $display("Time=%0t | R25 = %h", $time, Registers[25]);
	    $display("Time=%0t | R26 = %h", $time, Registers[26]);
	    $display("Time=%0t | R27 = %h", $time, Registers[27]);
	    $display("Time=%0t | R28 = %h", $time, Registers[28]);
	    $display("Time=%0t | R29 = %h", $time, Registers[29]);
	    $display("Time=%0t | R30 = %h", $time, Registers[30]);
	    $display("Time=%0t | R31 = %h\n", $time, Registers[31]);
  end	  
  
  assign DB1 = (Rs == 5'd0) ? 32'b0 : Registers[Rs];
  assign DB2 = (Rt == 5'd0) ? 32'b0 : Registers[Rt];	 
  assign Prd = (Rp == 5'd0 || Registers[Rp] != 32'b0) ? 1'b1 : 1'b0;
  assign PC_out = Registers[30];  

  
endmodule



module RegSrcMUX(input  [1:0] RegSrc ,input [31:0] DataMem, ALUres,nextPC, output reg [31:0] DIn);
	always @(*) begin
	  case (RegSrc)
	    2'b00: DIn= DataMem;
	    2'b01:DIn = ALUres;
	    2'b10: DIn = nextPC;
	    default: DIn = 32'bxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx;
	  endcase
	end
endmodule 



module signExt(Off_In, out);
	input wire [21:0] Off_In;
	output wire [31:0] out; 
	
	assign out = {{10{Off_In[21]}}, Off_In};   
		
endmodule		


//module to Split the instruction into OpCode, Registers, ...
module Split(Inst,OpC, Rd, Rs, Rt, Rp, Imm, Off);
  input [31:0] Inst;
  output [4:0] OpC;
  output [4:0] Rd, Rs, Rt,Rp;
  //Rd_s means that the Rd in R-type and Rs in I-type
  //Rs_t means that the Rs in R-type and Rt in I-type
  output [11:0] Imm;
  output [21:0] Off;
  
  assign OpC = Inst[31:27];
  assign Rp = Inst[26:22];
  assign Rd = Inst[21:17];
  assign Rs = Inst[16:12];
  assign Rt = Inst[11:7];
  assign Imm = Inst[11:0];
  assign Off = Inst[21:0];
  
endmodule			  


                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                     
module InstructionMem (input  [31:0] address, output [31:0] inst);

    reg [31:0] ROM [65535:0];

    initial begin

	//initial values using ADDI
        // ADDI R1, R0, 10      ; R1 = 10
        ROM[0]  = 32'b00101_00000_00001_00000_000000001010;

        // ADDI R2, R0, 3       ; R2 = 3
        ROM[1]  = 32'b00101_00000_00010_00000_000000000011;

        // ADDI R4, R0, 1       ; R4 = 1
        ROM[2]  = 32'b00101_00000_00100_00000_000000000001;

        // ======================================================
        // R-TYPE ARITHMETIC
        // ======================================================

        //ADD  R3, R1, R2, R4  ; R3 = R1 + R2 = 13, executes only if R4 != 0
        ROM[3]  = 32'b00000_00100_00011_00001_00010_0000000;

        // ADD  R5, R1, R2, R7  ; Will NOT execute because R7 = 0 (Prd = 0)
        ROM[4]  = 32'b00000_00111_00101_00001_00010_0000000;

        // SUB  R6, R1, R2, R4  ; R6 = R1 - R2 = 7, executes only if R4 != 0
        ROM[5]  = 32'b00001_00100_00110_00001_00010_0000000;

        // AND  R7, R1, R2, R4  ; R7 = R1 & R2, executes only if R4 != 0
        ROM[6]  = 32'b00100_00100_00111_00001_00010_0000000;

        // OR   R8, R1, R2, R0 ; R8 = R1 | R2
        ROM[7]  = 32'b00010_00000_01000_00001_00010_0000000;

        // NOR  R9, R1, R2, R4  ; R9 = ~(R1 | R2), executes only if R4 != 0
        ROM[8]  = 32'b00011_00100_01001_00001_00010_0000000;

        // ======================================================
        // I-TYPE (Immediate, Sign & Zero Extend)
        // ======================================================

        //ADDI R10, R1, -1, R4 ; R10 = R1 + (-1), executes only if R4 != 0
        ROM[9]  = 32'b00101_00100_01010_00001_111111111111;

        // ANDI R11, R1, 3, R0  ; R11 = R1 & 3
        ROM[10] = 32'b01000_00000_01011_00001_000000000011;

        // ORI  R12, R1, 1, R4  ; R12 = R1 | 1, executes only if R4 != 0
        ROM[11] = 32'b00110_00100_01100_00001_000000000001;

        // NORI R13, R1, 1, R4  ; R13 = ~(R1 | 1), executes only if R4 != 0
        ROM[12] = 32'b00111_00100_01101_00001_000000000001;

	    // NORI R14, R1, 1, R17 ; Will NOT execute because Rp = R17 = 0
        ROM[13] = 32'b00111_10001_01110_00001_000000000001;

        // ======================================================
        // MEMORY ACCESS
        // ======================================================

        // SW   R3, 4(R1), R4   ; Mem[R1 + 4] = R3, executes only if R4 != 0
        ROM[14] = 32'b01010_00100_00011_00001_000000000100;

        // LW   R14, 4(R1), R4  ; R14 = Mem[R1 + 4]
        ROM[15] = 32'b01001_00000_01110_00001_000000000100;

        // LW   R15, 4(R1), R17 ; Will NOT execute because Rp = R17 = 0
        ROM[16] = 32'b01001_10001_01111_00001_000000000100;

        // ======================================================
        // JUMP / CALL / RETURN
        // ======================================================

        // J    LABEL1, R0     
        ROM[17] = 32'b01011_00000_0000000000000000000010;

        // (Instruction at ROM[18] is skipped because of the jump)
        ROM[18] = 32'b00101_00001_10000_00000_000000000111;

        // CALL FUNC, R0        ; Jump to FUNC and store return address in R31
        ROM[19] = 32'b01100_00000_0000000000000000000010;

        // JR   R31, R4          ; Return from CALL, executes only if R4 != 0
        ROM[20] = 32'b01101_00100_00000_11111_00000_0000000;

        // JR   R31, R20         ; Will NOT execute because Rp = R20 = 0
        ROM[21] = 32'b01101_10100_00000_11111_00000_0000000;

        // ======================================================
        // END PROGRAM (NOPs)
        // ======================================================
        ROM[22] = 32'b0;
        ROM[23] = 32'b0;
    end

    // Word-addressable instruction fetch
    assign inst = ROM[address];

endmodule		 


module DATA_PATH(
	);
	reg clk;
	 
	
//PC diffrent values , one value choosen using PC_control  
	
	wire [31:0] PC_value		;		//now value
	
	wire [31:0] PC_plus_one		;		//PC+1(normal instruction procidural)
	wire [31:0] PC_jump			;		//Jump value  
	wire [31:0] PC_JR			;		//Jump reg value
	
	wire [31:0] PC_next  		;		//the final PC value   
	
//ALU operands and result
	wire [31:0] alu_result		;	
	wire [31:0] Alu_result		;
	//ALU flags
	wire 		zeroFlag		;

	
//register file output and input 
	wire [31:0] DB1				;
	wire [31:0] DB2				;
	wire [31:0] Reg_in			;  		//the value to write

//instruction Decode (input to CU) (used as inputs for MUXs and extenders)
	wire [31:0] instruction		;		//instruction (input to CU) 
	wire [4 :0] Opcode			;

	wire [4 :0] Rs				;  
	wire [4 :0] Rt				; 
	wire [4 :0] Rd				; 
	wire [4 :0] Rp				;
	
	wire [4 :0] RT, RD			;

	//offset and immediate
	wire [21:0] Off				;
	wire [11:0] Imm				;
	wire [31:0] EXTOff			;
	wire [31:0] EXTImm			;
	 	

	wire [31:0] ALUSrc2			;

//register to handle the memory data
	wire [31:0] DataMem;

//////CU FLAGS//////	
	wire J_Type;
	wire I_Type;
	wire Prd;
	wire CALL;	
	wire SW;
    wire PCWrite;						//flag to give the PC new value (output)
	wire RegWrite; 						//flag to give the reg file new value (output)
	wire MemRead; 						//flag to read the memory
	wire MemWrite;						//flag to write on the memory
	
	wire JR;							//flag used in the reg file to choose the address of the regs	
	
	wire [2:0] OP;
	wire ExtType;	 
	wire [1:0]  RFSource;				//flag to know the source for RF (memory, ALU, PC, SHIFTED OFFSET)
	wire [3:0]	S;
	
	
	InstructionMem 	IM	(	PC_value	,   
							instruction	); 
	
	Split			IS	(	instruction	,
							Opcode		,
							Rd			, 
							Rs			, 
							Rt			, 	
							Rp			, 
							Imm			, 
							Off			);
							
	CallMux	   		CM	(   CALL		,
							Rd			,
							RD			);
							
	SWMUX			SM	(	SW			, 
							Rd			, 
							Rt			, 
							RT			);	
							
	PCMUX			PM	(	J_Type		,
							JR			,
							PC_jump		, 
							PC_plus_one	,
							PC_JR		, 
							PC_next		);	  
							
	RegisterFile	RF	(	PC_next		,
							Rs			,
							RT			,
							RD			,
							Rp			,
							Reg_in		,
							RegWrite	,
							PCWrite		,
							clk			,
							DB1			,
							DB2			,
							PC_value	,
							Prd			);
							
	Extender		EXT	(	ExtType		, 
							Imm			,
							EXTImm		); 
	
	signExt			SExt(	Off			, 
							EXTOff		); 
	
	alu_input_mux	AM	(	I_Type		, 
							EXTImm		, 
							DB2			, 
							ALUSrc2		);
							
	ALU				ALUI(	DB1			,
    						ALUSrc2		,
    						OP			,
    						alu_result	,
							zeroFlag	);
							
	ALUR			RALU(	clk			, 
							alu_result	,
    						Alu_result	);	
							
	
	DataMemory		DM	(	clk			,
  							DB2			,
    						Alu_result	,      
    						MemWrite	,              
    					 	MemRead		,            
							DataMem		);
							
	RegSrcMUX		RM	(	RFSource	,
							DataMem		, 
							Alu_result	,
							PC_plus_one	, 
							Reg_in		);	
							
	ControlUnit		CU	(  	clk			,
							Opcode		,
							Prd			,
							J_Type		,
							JR			,
							SW			,
							CALL		,
							PCWrite		,
							ExtType		,
							I_Type		,
							RegWrite	,
							MemRead		,
							MemWrite	,
							RFSource	,
							OP			,
							S			);
							
							
							
	assign	PC_jump		=	PC_value	+ 	EXTOff	;
	assign	PC_plus_one	=	PC_value	+ 	1		;
	assign	PC_JR		=	DB1						;

	
							
    always
    #20 clk = ~clk; 

    initial begin
        // Initialize Inputs
        clk = 0;
		
		#20
		clk = 0; 
		#4000
		$finish;
    end	
	
	
endmodule	  


	module ControlUnit(
					input 				clk		,
					input 		[4:0]	OpC		, 
					input 				Prd		, 
					output reg 			JType	, 
										JR_F	, 
										SW_F	, 
										CALL_F 	, 
										PCWr	, 	
										ExtType	, 
										IType	, 
										RegWr	, 
										MemRead	, 	
										MemWrite, 
					output reg 	[1:0] 	RegSrc	, 
					output reg 	[2:0] 	OP		,
					output reg	[3:0]	S		); 	 
					
		parameter ADD   = 5'b00000;
	    	parameter SUB   = 5'b00001;
	    	parameter OR    = 5'b00010;
	    	parameter NOR   = 5'b00011;
	    	parameter AND   = 5'b00100;
			
	    	parameter ADDI  = 5'b00101;
	    	parameter ORI   = 5'b00110;
	    	parameter NORI  = 5'b00111;	 
		parameter ANDI  = 5'b01000; 
			
	    	parameter LW    = 5'b01001;
	    	parameter SW    = 5'b01010;
	    	parameter J	  = 5'b01011;
	    	parameter CALL  = 5'b01100;
	    	parameter JR   	= 5'b01101;
	    
					
			reg [3:0] state = 10; // State variable for the control unit FSM

    		// State encoding
    		parameter IF  	= 0	;
    		parameter ID  	= 1	;
    		parameter EX  	= 2	;
   			parameter MEM 	= 3	;
    		parameter WB  	= 4	;
    		parameter start = 10;
			
			initial begin 
				state <= start;
			end 
			
			assign S = state;
			
    always @(posedge clk) begin    // Synchronous block triggered by clock

        case (state)
            start: begin 
				
				state 		<= IF;              
				PCWr	 	<= 0;
				RegWr	 	<= 0;
				
	            MemRead 	<= 0;              
	            MemWrite	<= 0;
				
				SW_F		<= 0;
				CALL_F	  	<= 0;
				JR_F	   	<= 0; 
				JType   	<= 0;
				IType   	<= 0;
				RegSrc		<= 0; 
				OP			<= 0;
				ExtType		<= 0;
				
            end

            IF: begin
	            MemRead 	<= 0;              
	            MemWrite	<= 0;                
			
	 			PCWr	 	<= 0;
				RegWr	 	<= 0;
				
	            MemRead 	<= 0;              
	            MemWrite	<= 0;
				
				SW_F		<= 0;
				CALL_F	  	<= 0;
				JR_F	   	<= 0; 
				JType   	<= 0;
				IType   	<= 0;
				RegSrc		<= 0; 
				OP			<= 0;
				ExtType		<= 0;
				state 		<= ID;
            end

            ID: begin  
				if (Prd == 0 || OpC == J || OpC == JR) begin
					PCWr 	<= 1; 
					state 	<= IF;
				end  
				
				else if (OpC == CALL )begin 
					PCWr 	<= 0; 
					state 	<= WB;
					RegSrc  <= 2;
				end 
				
				else begin 
					PCWr 	<= 0; 
					state 	<= EX;
				end 
			   	
				JType 	<= (OpC == J  || OpC == CALL) && Prd; 
				JR_F 	<= 	OpC == JR && Prd;
				SW_F 	<=  Prd && OpC == SW;
				CALL_F 	<= 	Prd && OpC == CALL;
				ExtType <= (OpC == ADDI || OpC == LW || OpC == SW);	  
				IType	<= (OpC>4 && OpC<11);
				
				case (OpC)
	        		ADD	: OP = 3'b000; // ADD
	        		ADDI: OP = 3'b000; // ADDI
	        		LW	: OP = 3'b000; // LW
	        		SW	: OP = 3'b000; // SW
	
	        		SUB	: OP = 3'b001; // SUB
	
	        		OR	: OP = 3'b010; // OR
	        		ORI	: OP = 3'b010; // ORI
	
	        		NOR	: OP = 3'b011; // NOR
	        		NORI: OP = 3'b011; // NORI
	
	       		 AND	: OP = 3'b100; // AND
	        		ANDI: OP = 3'b100; // ANDI
	
	        		default:  OP = 3'bxxx;
    			endcase
			end 
				
		  EX: begin
			case (OpC)		 
				
				LW: begin
					state 	<=	MEM;
					MemRead	<=	1;
				end 
				
				SW: begin
					state 	<=	MEM; 
					MemWrite <=	1;
				end				  
				
				default: begin
					state 	 <=	WB;
					RegSrc	 <=	1; 
				end
			endcase

           end

           MEM: begin            
                case (OpC)
                    LW: begin 
							state <= WB;
							RegSrc	<=	0;
						
						end 
                    SW:	begin 
							PCWr    <= 1; 
							state 	<= IF;
							MemWrite<= 0;
						end 
                endcase
           end


           WB: begin  
			   	RegWr	<= 1; 
			   	PCWr	<= 1;
            	state 	<= IF;      
           end

        endcase
    end			
	
endmodule	
