//////////////////////////////////////////////////////////////////////////////
//////////////////// MODULE DEC ////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////
module MiniCounter(
input wire[0: 0] rst,
input wire[0: 0] en,
output wire[7: 0] out_cnt,
input wire clk
);
////regDecVar
reg [0: 0] SR_ST3_startNode;
////wireDecVar
reg [0: 0] WIRE1_rstWire_SYS;
////_exprPool
wire [0: 0]EXPR6_startExpr;
////_nestPool

////_valPool
wire [0: 0]VAL2_upState_SYS = 1'h1;
wire [0: 0]VAL4_stateRegUpFull_SYS = 1'h1;
wire [0: 0]VAL5_stateRegDownFull_SYS = 1'h0;
////_memBlockPool

////_memBlockElePool

////input of submodule
wire [0: 0] WIRE25_AIP_0_rstWire_SYS;
wire [0: 0] WIRE27_AIP_1_en;
////output of submodule
wire [7: 0] WIRE23_AOP_0_out_cnt;
////bridgeVec
wire [7: 0] WIRE22_ABD_0_out_cnt;
wire [0: 0] WIRE24_ABD_1_rstWire_SYS;
wire [0: 0] WIRE26_ABD_2_en;
///////////////////////////////////////////////
//////////////////// operation///////////////////
/////////////////////////////////////////////////

///regOp
    always @(posedge clk ) begin
            if(SR_ST3_startNode)begin
                SR_ST3_startNode <= VAL5_stateRegDownFull_SYS;
            end 
            if(WIRE1_rstWire_SYS)begin
                SR_ST3_startNode <= VAL4_stateRegUpFull_SYS;
            end 
    end
///_wirePoolOp
    always @(* ) begin
        WIRE1_rstWire_SYS = rst;
    end
///_exprPoolOp
assign EXPR6_startExpr = SR_ST3_startNode ==   VAL2_upState_SYS;
///_nestPoolOp

///_valPoolOp

///_memBlockPoolOp

///_memBlockElePoolOp

///output User VecOp

///outputVecOp

///outputVecOp global
    assign out_cnt = WIRE22_ABD_0_out_cnt;

////input of submodule
    assign WIRE25_AIP_0_rstWire_SYS = WIRE24_ABD_1_rstWire_SYS;

    assign WIRE27_AIP_1_en = WIRE26_ABD_2_en;

///bridgeVecOp
    assign WIRE22_ABD_0_out_cnt = WIRE23_AOP_0_out_cnt;

    assign WIRE24_ABD_1_rstWire_SYS = WIRE1_rstWire_SYS;

    assign WIRE26_ABD_2_en = en;
/// sub module declaration
MODULE7_dut  MODULE7_dut(
WIRE25_AIP_0_rstWire_SYS,
WIRE27_AIP_1_en,
WIRE23_AOP_0_out_cnt,
clk);

endmodule

//////////////////////////////////////////////////////////////////////////////
//////////////////// MODULE DEC ////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////
module MODULE7_dut(
input wire[0: 0] WIRE25_AIP_0_rstWire_SYS,
input wire[0: 0] WIRE27_AIP_1_en,
output wire[7: 0] WIRE23_AOP_0_out_cnt,
input wire clk
);
////regDecVar
reg [7: 0] REG10_cnt;
////wireDecVar
reg [0: 0] WIRE8_en;
reg [7: 0] WIRE11_out_cnt;
////_exprPool
wire [0: 0]EXPR16_UN_INIT_VN_SYS;
wire [7: 0]EXPR18_UN_INIT_VN_SYS;
////_nestPool

////_valPool
wire [0: 0]VAL9_defWireVal_SYS = 1'h0;
wire [7: 0]VAL12_defWireVal_SYS = 8'h0;
wire [7: 0]VAL13_rstRegVal_SYS = 8'h10;
wire [7: 0]VAL17_optUserAutoVal_SYS = 8'h1;
////_memBlockPool

////_memBlockElePool

////input of submodule

////output of submodule

////bridgeVec

///////////////////////////////////////////////
//////////////////// operation///////////////////
/////////////////////////////////////////////////

///regOp
    always @(posedge clk ) begin
            if(1'b1)begin
                    if(WIRE8_en)begin
                        REG10_cnt <= EXPR18_UN_INIT_VN_SYS;
                    end 
            end 
            if(WIRE25_AIP_0_rstWire_SYS)begin
                REG10_cnt <= VAL13_rstRegVal_SYS;
            end 
    end
///_wirePoolOp
    always @(* ) begin
        WIRE8_en = VAL9_defWireVal_SYS;
        WIRE8_en = WIRE27_AIP_1_en;
    end
    always @(* ) begin
        WIRE11_out_cnt = VAL12_defWireVal_SYS;
            if(1'b1)begin
                WIRE11_out_cnt = REG10_cnt;
            end 
    end
///_exprPoolOp
assign EXPR16_UN_INIT_VN_SYS =  !    WIRE8_en;
assign EXPR18_UN_INIT_VN_SYS = REG10_cnt   +  VAL17_optUserAutoVal_SYS;
///_nestPoolOp

///_valPoolOp

///_memBlockPoolOp

///_memBlockElePoolOp

///output User VecOp

///outputVecOp
    assign WIRE23_AOP_0_out_cnt = WIRE11_out_cnt;

///outputVecOp global

////input of submodule

///bridgeVecOp
/// sub module declaration

endmodule

