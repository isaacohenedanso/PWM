module pwm(clk, rst, rise, fall, clk_out);
input clk, rst;
input [3:0] rise, fall;
output clk_out;

reg new_clk;
reg [3:0] count, count_on, count_off;

always @(posedge clk or posedge rst) begin
    if (rst) begin
        count <= 0;
        new_clk <= 1'b1;
    end
    else if (new_clk) begin
        if (count == count_on - 1) begin
            count <= 0;
            new_clk <= 1'b0;
        end
        else begin
            count <= count + 1;
        end
    end
    else begin  // ~new_clk case
        if (count == count_off - 1) begin
            count <= 0;
            new_clk <= 1'b1;
        end
        else begin
            count <= count + 1;
        end
    end
end

always @* begin
    count_on = rise;
    count_off = fall;
end

assign clk_out = new_clk;
endmodule
