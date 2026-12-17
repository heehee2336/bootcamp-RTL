`timescale 1ns / 1ps

module draw_engine (
    input  logic        clk,
    input  logic        reset,
    input  logic [ 8:0] pen_x,
    input  logic [ 7:0] pen_y,
    input  logic [ 2:0] pen_color,
    input  logic        pen_seen,
    input  logic        frame_done,
    input  logic        btn_draw,
    input  logic        canvas_clear,
    input  logic        draw_en,
    input  logic        vga_en,
    input  logic [ 9:0] x_pixel,
    input  logic [ 9:0] y_pixel,
    input  logic [15:0] fb_rdata,
    input  logic [14:0] img_raddr,
    output logic [16:0] fb_raddr,
    output logic [11:0] o_rgb,
    output logic [59:0] cell_cnt,
    output logic        clear_done,
    output logic [ 2:0] img_rdata
);
    logic w_draw_start;
    logic [8:0] w_pen_x;
    logic [7:0] w_pen_y;
    logic [2:0] w_pen_color_1, w_pen_color_2, w_canvas_color, w_bram_rdata;
    logic [2:0] w_vga_canvas_color;
    logic w_bram_we, w_bram_re, w_cell_en;
    logic [14:0] w_bram_addr;

    cell_count u_cell_count (
        .clk           (clk),
        .reset         (reset),
        .canvas_clear  (canvas_clear),
        .i_cell_en     (w_cell_en),
        .i_pen_color   (w_pen_color_2),
        .i_canvas_color(w_canvas_color),
        .o_cell_cnt    (cell_cnt)
    );

    draw_selecter u_draw_selecter (
        .clk        (clk),
        .reset      (reset),
        .draw_en    (draw_en),
        .frame_done (frame_done),
        .i_btn_draw (btn_draw),
        .i_pen_color(pen_color),
        .draw_start (w_draw_start),
        .o_pen_color(w_pen_color_1)
    );

    draw_main u_draw_main (
        .clk         (clk),
        .reset       (reset),
        .draw_en     (draw_en),
        .draw_start  (w_draw_start),
        .pen_seen    (pen_seen),
        .frame_done  (frame_done),
        .canvas_clear(canvas_clear),
        .i_pen_x     (pen_x),
        .i_pen_y     (pen_y),
        .i_pen_color (w_pen_color_1),
        .i_bram_rdata(w_bram_rdata),
        .o_bram_addr (w_bram_addr),
        .o_pen_color (w_pen_color_2),
        .o_old_color (w_canvas_color),
        .o_pen_x     (w_pen_x),
        .o_pen_y     (w_pen_y),
        .cell_en     (w_cell_en),
        .bram_re     (w_bram_re),
        .bram_we     (w_bram_we)
    );

    draw_reader u_draw_reader (
        .clk               (clk),
        .reset             (reset),
        .canvas_clear      (canvas_clear),
        .clear_done        (clear_done),
        .i_draw_addr       (w_bram_addr),
        .i_bram_re         (w_bram_re),
        .i_bram_we         (w_brem_we),
        .i_pen_color       (w_pen_color_2),
        .o_bram_rdata      (w_bram_rdata),
        .i_vga_de          (vga_en),
        .i_vga_x           (x_pixel),
        .i_vga_y           (y_pixel[8:0]),
        .o_vga_canvas_valid(),
        .o_vga_canvas_color(w_vga_canvas_color),
        .i_uart_req        (),
        .i_img_raddr       (img_raddr),
        .o_img_rvalid      (),
        .o_img_rdata       (img_rdata)
    );

    vga_video_mux u_vga_video_mux (
        .clk(clk),
        .reset(reset),
        .i_vga_de(vga_en),
        .i_vga_x(x_pixel),
        .i_vga_y(y_pixel),
        .i_pen_seen(pen_seen),
        .i_pen_x(pen_x),
        .i_pen_y(pen_y),
        .i_pen_color(w_pen_color_2),
        .i_canvas_color_d1(w_vga_canvas_color),
        .i_canvas_rgb_d1(),
        .i_fb_rdata_d1(fb_rdata),
        .o_vga_rgb(o_rgb)
    );

endmodule

module draw_selecter (
    input logic clk,
    input logic reset,
    input logic draw_en,
    input logic frame_done,
    input logic i_btn_draw,     // 디바운스 처리된 버튼 신호 (Active-High 기준)
    input logic [2:0] i_pen_color,
    output logic draw_start,
    output logic [2:0] o_pen_color
);

    logic btn_prev_q;  // 버튼 토글을 위한 이전 값 기억할 register
    logic draw_active_q;  // 그리기 활성화 변수
    logic color_locked_q;  // 색 잠금 활성화 변수
    logic [2:0] locked_color_q;  // 잠금된 색

    wire btn_posedge = i_btn_draw & ~btn_prev_q;  // 토글을 위한 장치 

    assign draw_start  = draw_en && draw_active_q;
    assign o_pen_color = draw_start ? locked_color_q : 3'd0;

    always_ff @(posedge clk or posedge reset) begin
        if (reset) begin
            btn_prev_q     <= 1'b0;
            draw_active_q  <= 1'b0;
            color_locked_q <= 1'b0;
            locked_color_q <= 3'd0;
        end else begin
            btn_prev_q <= i_btn_draw;

            if (!draw_en) begin
                draw_active_q  <= 1'b0;
                color_locked_q <= 1'b0;
                locked_color_q <= 3'd0;
            end else if (btn_posedge) begin
                if (!draw_active_q) begin
                    // OFF -> ON 전환: 그리기 활성 및 색상 캡처 대기
                    draw_active_q  <= 1'b1;
                    color_locked_q <= 1'b0;
                    if (i_pen_color != 3'd0) begin
                        locked_color_q <= i_pen_color;
                        color_locked_q <= 1'b1;
                    end
                end else begin
                    // ON -> OFF 전환: 그리기 종료 및 잠금 해제
                    draw_active_q  <= 1'b0;
                    color_locked_q <= 1'b0;
                    locked_color_q <= 3'd0;
                end
            end else if (draw_active_q && !color_locked_q && frame_done && (i_pen_color != 3'd0)) begin
                // 버튼을 누른 시점에 색이 아직 0이었다면, 첫 유효 프레임 색을 잠금
                locked_color_q <= i_pen_color;
                color_locked_q <= 1'b1;
            end
            // 그 외 구간에서는 locked_color_q가 별도 대입 없이 기존 값 유지(잠금)
        end
    end

endmodule

`timescale 1ns / 1ps

module cell_count (
    input logic clk,
    input logic reset,
    input logic canvas_clear,
    input logic i_cell_en,  // draw_main S_STEP 유효 펄스
    input logic [2:0] i_pen_color,  // 새로 칠하려는 펜 색
    input logic [2:0] i_canvas_color,  // 1클럭 전 읽힌 기존 칸 색
    output logic [59:0] o_cell_cnt     // {red_cnt[14:0], green_cnt[14:0], blue_cnt[14:0], yellow_cnt[14:0]}
);

    localparam logic [2:0] BACKGROUND = 3'd0;
    localparam logic [2:0] RED = 3'd1;
    localparam logic [2:0] GREEN = 3'd2;
    localparam logic [2:0] BLUE = 3'd3;
    localparam logic [2:0] YELLOW = 3'd4;

    logic [14:0] red_cnt, green_cnt, blue_cnt, yellow_cnt;
    logic is_valid_pen;
    logic is_color_changed;
    logic do_update;

    assign is_valid_pen = (i_pen_color != BACKGROUND);
    assign is_color_changed = (i_canvas_color != i_pen_color);
    assign do_update        = i_cell_en && (!canvas_clear) && is_valid_pen && is_color_changed;

    // {RED[59:45], GREEN[44:30], BLUE[29:15], YELLOW[14:0]}
    assign o_cell_cnt = {red_cnt, green_cnt, blue_cnt, yellow_cnt};

    always_ff @(posedge clk or posedge reset) begin
        if (reset) begin
            red_cnt    <= 15'd0;
            green_cnt  <= 15'd0;
            blue_cnt   <= 15'd0;
            yellow_cnt <= 15'd0;
        end else if (canvas_clear) begin
            red_cnt    <= 15'd0;
            green_cnt  <= 15'd0;
            blue_cnt   <= 15'd0;
            yellow_cnt <= 15'd0;
        end else if (do_update) begin
            // 기존 칸 색은 유지하고, 새로 갱신되는 펜 색 카운트만 +1
            case (i_pen_color)
                RED:    red_cnt    <= red_cnt + 15'd1;
                GREEN:  green_cnt  <= green_cnt + 15'd1;
                BLUE:   blue_cnt   <= blue_cnt + 15'd1;
                YELLOW: yellow_cnt <= yellow_cnt + 15'd1;
                default: ;
            endcase
        end
    end

endmodule


module vga_video_mux (
    input logic clk,
    input logic reset,

    // VGA 스캔 좌표 및 표시 유효 신호 (640x480 기준)
    input logic       i_vga_de,
    input logic [9:0] i_vga_x,   // 0 ~ 639
    input logic [9:0] i_vga_y,   // 0 ~ 479

    // 펜 인식 입력 (320x240 기준 좌표 가정)
    input logic       i_pen_seen,
    input logic [8:0] i_pen_x,     // 0 ~ 319
    input logic [7:0] i_pen_y,     // 0 ~ 239
    input logic [2:0] i_pen_color, // 현재 펜 색 (커서 색상 매핑용)

    // draw_reader (160x120 캔버스) 1클럭 지연 출력
    input logic [2:0] i_canvas_color_d1,  // 0 = 빈칸, 1~7 = 칠해진 색
    input  logic [11:0] i_canvas_rgb_d1,   // 색 혼합 없는 12bit 캔버스 팔레트 RGB

    // frame_buffer (배경/카메라) 1클럭 지연 데이터
    // RGB565 [15:0] 기준 -> 상위 4bit씩 취해 12bit RGB로 변환 (블렌딩 없음)
    input logic [15:0] i_fb_rdata_d1,

    // 최종 12비트 VGA RGB 출력
    output logic [11:0] o_vga_rgb
);

    localparam logic [11:0] CURSOR_COLOR_DEFAULT = 12'hFFF; // 펜 색 미지정 시 흰색 커서

    // 1. 펜 위치를 640x480 VGA 좌표로 환산 (320x240 -> 640x480은 2배)
    logic [9:0] cursor_vga_x;
    logic [9:0] cursor_vga_y;
    logic [9:0] dx, dy;
    logic        cursor_hit_comb;

    // 2. 160x120 캔버스 영역 판별 (640x480 전체가 160x120으로 4배 확대 매핑되는 경우)
    logic        canvas_area_comb;
    logic        canvas_hit_d1;

    // 3. frame_buffer RGB565 -> 12bit RGB444 (단순 상위 4비트 선택, 섞기 없음)
    logic [11:0] fb_rgb12_d1;

    // 4. 커서 색 결정 (현재 펜 색과 맞추되, 0이면 기본 커서 색)
    logic [11:0] cursor_rgb_comb;
    logic [11:0] cursor_rgb_d1;

    // 5. 1클럭 지연 동기화 신호
    logic        vga_de_d1;
    logic        cursor_hit_d1;

    assign cursor_vga_x = {i_pen_x, 1'b0};  // pen_x * 2 (0 ~ 638)
    assign cursor_vga_y = {1'b0, i_pen_y, 1'b0};  // pen_y * 2 (0 ~ 478)

    // 절대값 거리 계산 (반지름 2픽셀 십자/박스 커서)
    assign dx = (i_vga_x >= cursor_vga_x) ? (i_vga_x - cursor_vga_x) : (cursor_vga_x - i_vga_x);
    assign dy = (i_vga_y >= cursor_vga_y) ? (i_vga_y - cursor_vga_y) : (cursor_vga_y - i_vga_y);

    assign cursor_hit_comb = i_pen_seen && ((dx <= 10'd2 && dy == 10'd0) || (dy <= 10'd2 && dx == 10'd0));

    // 640x480 유효 화면 내 160x120 캔버스 매핑 영역
    assign canvas_area_comb = (i_vga_x < 10'd640) && (i_vga_y < 10'd480);

    // RGB565 {R[15:11], G[10:5], B[4:0]} -> {R[15:12], G[10:7], B[4:1]}
    assign fb_rgb12_d1 = {
        i_fb_rdata_d1[15:12], i_fb_rdata_d1[10:7], i_fb_rdata_d1[4:1]
    };

    always_comb begin
        case (i_pen_color)
            3'd1: cursor_rgb_comb = 12'hF00;  // 빨강
            3'd2: cursor_rgb_comb = 12'h0F0;  // 초록
            3'd3: cursor_rgb_comb = 12'h00F;  // 파랑
            3'd4: cursor_rgb_comb = 12'hFF0;  // 노랑
            default:
            cursor_rgb_comb = 12'hFFF;  // 기본 커서 색(예: 흰색)
        endcase
    end

    // BRAM 1클럭 읽기 레이턴시에 맞춰 제어·좌표·커서 신호를 1클럭 지연
    always_ff @(posedge clk or posedge reset) begin
        if (reset) begin
            vga_de_d1     <= 1'b0;
            cursor_hit_d1 <= 1'b0;
            cursor_rgb_d1 <= CURSOR_COLOR_DEFAULT;
            canvas_hit_d1 <= 1'b0;
        end else begin
            vga_de_d1     <= i_vga_de;
            cursor_hit_d1 <= cursor_hit_comb;
            cursor_rgb_d1 <= cursor_rgb_comb;
            canvas_hit_d1 <= canvas_area_comb && (i_canvas_color_d1 != 3'd0);
        end
    end

    // 최종 MUX: 색을 섞지 않고 우선순위대로 선택 (Cursor > Canvas > Frame Buffer)
    always_ff @(posedge clk or posedge reset) begin
        if (reset) begin
            o_vga_rgb <= 12'h000;
        end else if (!vga_de_d1) begin
            o_vga_rgb <= 12'h000;
        end else if (cursor_hit_d1) begin
            o_vga_rgb <= cursor_rgb_d1;
        end else if (canvas_hit_d1) begin
            o_vga_rgb <= i_canvas_rgb_d1;
        end else begin
            o_vga_rgb <= fb_rgb12_d1;
        end
    end

endmodule
