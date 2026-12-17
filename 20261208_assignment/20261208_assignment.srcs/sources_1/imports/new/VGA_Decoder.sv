`timescale 1ns / 1ps

module VGA_Decoder (
    input  logic       clk,
    input  logic       reset,
    output logic       h_sync,
    output logic       v_sync,
    output logic [9:0] x_pixel,
    output logic [9:0] y_pixel,
    output logic       de
);
    logic w_pclk;
    logic [9:0] w_h_count, w_v_count;

    pclk_gen U_PCLK_GEN (
        .clk  (clk),
        .reset(reset),
        .pclk (w_pclk)
    );

    pixel_counter U_PIXEL_COUNTER (
        .clk(clk),
        .reset(reset),
        .pclk(w_pclk),
        .h_count(w_h_count),  // 800 pixel
        .v_count(w_v_count)  // 525 line
    );

    vga_decoder U_VGA_DECODER (
        .h_count(w_h_count),
        .v_count(w_v_count),
        .h_sync (h_sync),
        .v_sync (v_sync),
        .de     (de),         // display area
        .x_pixel(x_pixel),
        .y_pixel(y_pixel)
    );
endmodule

module pclk_gen (
    input  logic clk,
    input  logic reset,
    output logic pclk
);
    logic [1:0] p_counter;

    always_ff @(posedge clk, posedge reset) begin
        if (reset) begin
            p_counter <= 0;
        end else begin
            if (p_counter == 2'd3) begin
                p_counter <= 0;
                pclk      <= 1'b1;
            end else begin
                p_counter <= p_counter + 1;
                pclk      <= 1'b0;
            end
        end
    end
endmodule

module pixel_counter (
    input  logic       clk,
    input  logic       reset,
    input  logic       pclk,
    output logic [9:0] h_count,  // 800 pixel
    output logic [9:0] v_count   // 525 line
);
    localparam H_MAX = 800, V_MAX = 525;

    // horizontal pixel counter
    always_ff @(posedge clk, posedge reset) begin
        if (reset) begin
            h_count <= 0;
        end else begin
            if (pclk) begin
                if (h_count == H_MAX - 1) begin
                    h_count <= 0;
                end else begin
                    h_count <= h_count + 1;
                end
            end
        end
    end

    // vertical line counter
    always_ff @(posedge clk, posedge reset) begin
        if (reset) begin
            v_count <= 0;
        end else begin
            if (pclk) begin
                if (h_count == H_MAX - 1) begin
                    if (v_count == V_MAX - 1) begin
                        v_count <= 0;
                    end else begin
                        v_count <= v_count + 1;
                    end
                end
            end
        end
    end
endmodule

module vga_decoder (
    input  logic [9:0] h_count,
    input  logic [9:0] v_count,
    output logic       h_sync,
    output logic       v_sync,
    output logic       de,       // display area
    output logic [9:0] x_pixel,
    output logic [9:0] y_pixel
);
    localparam H_Visable_area = 640, H_Front_porch = 16, H_Sync_pluse = 96, H_Back_porch = 48, H_Whole_line = 800;
    localparam V_Visable_area = 480, V_Front_porch = 10, V_Sync_pluse = 2, V_Back_porch = 33, V_Whole_line = 525;

    assign x_pixel = h_count;
    assign y_pixel = v_count;

    assign h_sync = !((h_count >= (H_Visable_area + H_Front_porch)) 
                    && (h_count < (H_Visable_area + H_Front_porch + H_Sync_pluse)));
    assign v_sync = !((v_count >= (V_Visable_area + V_Front_porch)) 
                    && (v_count < (V_Visable_area + V_Front_porch + V_Sync_pluse)));
    assign de = ((h_count < H_Visable_area) && (v_count < V_Visable_area));
endmodule
