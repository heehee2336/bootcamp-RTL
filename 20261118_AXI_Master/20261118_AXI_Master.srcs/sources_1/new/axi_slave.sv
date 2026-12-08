`timescale 1ns / 1ps

module axi_slave (
    input  logic        ACLK,
    input  logic        ARESETn,
    // AW Channel
    input  logic [31:0] AWADDR,
    input  logic        AWVALID,
    output logic        AWREADY,
    // W Channel
    input  logic [31:0] WDATA,
    input  logic        WVALID,
    output logic        WREADY,
    // B Channel
    output logic [ 1:0] BRESP,
    output logic        BVALID,
    input  logic        BREADY,
    // AR Channel
    input  logic [31:0] ARADDR,
    input  logic        ARVALID,
    output logic        ARREADY,
    //R Channel
    output logic [31:0] RDATA,
    output logic        RVALID,
    input  logic        RREADY,
    output logic [ 1:0] RRESP,
    // internal signal
    output logic        transfer,
    input  logic        ready,
    output logic [31:0] addr,
    output logic [31:0] wdata,
    input  logic [31:0] rdata,
    output logic        write
);

    logic [31:0] slv_reg0, slv_reg1, slv_reg2, slv_reg3;
    logic [31:0] aw_addr_reg, w_data_reg;
    logic aw_handshake_ok, w_handshake_ok;

    assign BVALID  = (aw_handshake_ok & w_handshake_ok) ? 1'b1 : 1'b0;
    assign BRESP   = 2'b00;

    // AW Channel
    assign AWREADY = 1'b1;

    always_ff @(posedge ACLK) begin
        if (!ARESETn) begin
            aw_addr_reg <= 32'b0;
            aw_handshake_ok <= 1'b0;
        end else begin
            if (AWVALID & AWREADY) begin
                aw_addr_reg <= AWADDR >> 2;
                aw_handshake_ok <= 1'b1;
            end else if (BREADY & BVALID) begin
                aw_handshake_ok <= 1'b0;
            end
        end
    end

    // W Channel
    assign WREADY = 1'b1;

    always_ff @(posedge ACLK) begin
        if (!ARESETn) begin
            slv_reg0 <= 32'b0;
            slv_reg1 <= 32'b0;
            slv_reg2 <= 32'b0;
            slv_reg3 <= 32'b0;
            w_handshake_ok <= 1'b0;
        end else begin
            if (WVALID & WREADY) begin
                w_handshake_ok <= 1'b1;
                if ((WVALID & WREADY || w_handshake_ok) && aw_handshake_ok) begin
                    case (aw_addr_reg[1:0])
                        2'b00: begin
                            slv_reg0 <= WDATA;
                        end
                        2'b01: begin
                            slv_reg1 <= WDATA;
                        end
                        2'b10: begin
                            slv_reg2 <= WDATA;
                        end
                        2'b11: begin
                            slv_reg3 <= WDATA;
                        end
                        default: begin
                            slv_reg0 <= WDATA;
                        end
                    endcase
                end
            end else if (BREADY & BVALID) begin
                w_handshake_ok <= 1'b0;
            end
        end
    end

endmodule
