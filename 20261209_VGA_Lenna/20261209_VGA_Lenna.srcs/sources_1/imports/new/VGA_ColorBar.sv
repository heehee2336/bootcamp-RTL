

module VGA_ColorBar (
    input logic de,
    input logic [9:0] x_pixel,
    input logic [9:0] y_pixel,
    output logic [3:0] port_red,
    output logic [3:0] port_green,
    output logic [3:0] port_blue
);
    //RGB
    localparam logic [11:0] GRAY = 12'hCCC;
    localparam logic [11:0] YELLOW = 12'hCC0;
    localparam logic [11:0] CYAN = 12'h0CC;  // 청록
    localparam logic [11:0] GREEN = 12'h0C0;
    localparam logic [11:0] MAGENTA = 12'hC0C;  // 자홍
    localparam logic [11:0] RED = 12'hC00;
    localparam logic [11:0] BLUE = 12'h00C;
    localparam logic [11:0] WHITE = 12'hFFF;
    localparam logic [11:0] NAVY = 12'h025;  // 남색
    localparam logic [11:0] PURPLE = 12'h306;
    localparam logic [11:0] BLACK = 12'h111;
    localparam logic [11:0] BLACK_0 = 12'h000;  // 가장 어두운 검정
    localparam logic [11:0] BLACK_2 = 12'h222;  // 가장 밝은 검정

    logic [11:0] rgb;  //  현재 픽셀의 색{R,G,B}

    always_comb begin
        if (y_pixel < 320) begin
            if (x_pixel < 91) rgb = GRAY;
            else if (x_pixel < 183) rgb = YELLOW;
            else if (x_pixel < 274) rgb = CYAN;
            else if (x_pixel < 366) rgb = GREEN;
            else if (x_pixel < 457) rgb = MAGENTA;
            else if (x_pixel < 549) rgb = RED;
            else                    rgb = BLUE;
        end else if (y_pixel < 360) begin
            if (x_pixel < 91) rgb = BLUE;
            else if (x_pixel < 183) rgb = BLACK;
            else if (x_pixel < 274) rgb = MAGENTA;
            else if (x_pixel < 366) rgb = BLACK;
            else if (x_pixel < 457) rgb = CYAN;
            else if (x_pixel < 549) rgb = BLACK;
            else                    rgb = GRAY;
        end else begin
            if (x_pixel < 114) rgb = NAVY;
            else if (x_pixel < 228) rgb = WHITE;
            else if (x_pixel < 342) rgb = PURPLE;
            else if (x_pixel < 457) rgb = BLACK;
            else if (x_pixel < 488) rgb = BLACK_0;
            else if (x_pixel < 518) rgb = BLACK;
            else if (x_pixel < 549) rgb = BLACK_2;
            else rgb = BLACK;
        end
    end

    assign port_red   = de ? rgb[11:8] : 4'b0000;
    assign port_green = de ? rgb[7:4] : 4'b0000;
    assign port_blue  = de ? rgb[3:0] : 4'b0000;
endmodule
