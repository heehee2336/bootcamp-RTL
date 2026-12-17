

module imgLenna (
    input  logic        clk,
    input  logic        reset,
    input  logic        de,
    input  logic [ 9:0] x_pixel,
    input  logic [ 9:0] y_pixel,
    output logic [11:0] o_rgb
);
    logic [16:0] addr;
    logic [15:0] data;

    imgRom u_imgRom (
        .clk (clk),
        .addr(addr),
        .data(data)
    );

    rom_reader u_rom_reader (
        .clk(clk),
        .reset(reset),
        .de(de),
        .x_pixel(x_pixel),
        .y_pixel(y_pixel),
        .addr(addr),
        .data(data),
        .o_rgb(o_rgb)
    );
endmodule

module imgRom (
    input  logic        clk,
    input  logic [16:0] addr,
    output logic [15:0] data
);
    logic [15:0] mem[0:320*240-1];
    initial begin
        $readmemh("Lenna_320x240.mem", mem);
    end

    // assign data = mem[addr];

    always_ff @(posedge clk) begin
        data <= mem[addr];
    end
endmodule

module rom_reader (
    input  logic        clk,
    input  logic        reset,
    input  logic        de,
    input  logic [ 9:0] x_pixel,
    input  logic [ 9:0] y_pixel,
    output logic [16:0] addr,
    input  logic [15:0] data,
    output logic [11:0] o_rgb
);

    logic dispArea;
    logic dispArea_d;

    //assign addr  = y_pixel * 640 + x_pixel;
    //assign o_rgb = {data[15:12], data[10:7], data[4:1]};  // RGB565 -> RGB444

    // assign addr  = de ? (y_pixel >> 1) * 320 + (x_pixel >> 1) : 16'h0; // 
    // assign o_rgb = de ? {data[15:12], data[10:7], data[4:1]} : 12'h000; // RGB565 -> RGB444

    // assign dispArea = de && (x_pixel < 320) && (y_pixel < 240); // 320 * 240 
    // assign addr = dispArea ? (y_pixel * 320 + x_pixel) : 0;
    // assign o_rgb = dispArea ? {data[15:12], data[10:7], data[4:1]} : 0;

    assign dispArea = de;  // 640 * 480
    assign addr = dispArea ? (y_pixel[9:1] * 320 + x_pixel[9:1]) : 0;

    always_ff @(posedge clk, posedge reset) begin
        if (reset) begin
            dispArea_d <= 0;
        end else begin
            dispArea_d <= dispArea;
        end
    end

    assign o_rgb = dispArea_d ? {data[15:12], data[10:7], data[4:1]} : 0;
endmodule
