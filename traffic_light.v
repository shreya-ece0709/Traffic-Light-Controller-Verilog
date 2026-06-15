`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/13/2026 11:42:09 AM
// Design Name: 
// Module Name: traffic_light
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////
module traffic_light(
    input clk,
    input rst,
    output reg red,
    output reg yellow,
    output reg green
    );
  //  creating states where every states has 2 total bits as binary number
    parameter GREEN = 2'b00;
    parameter YELLOW = 2'b01;
    parameter RED = 2'b10;
  // creating register 
    reg[1:0] state; // store current traffic light state
    reg[3:0] count; // count clock cycles
  // state transition logic  
    always @(posedge clk or posedge rst)
    begin
        if(rst) // when reset is pressed
        begin
            state <= GREEN; // green starts
            count <= 0;     // counter becomes 0
        end
        else
        begin
            case(state)
            GREEN: // if state is green then after 5 count it moves to yellow
            begin
                if(count<5)
                count <= count + 1;
                else
                begin
                    state <= YELLOW;
                    count <= 0;
                end  
            end 
            YELLOW: // if state is yeelow then after 2 count it moves to red 
            begin
                if (count < 2)
                count <= count +1;
                else
                begin
                state <= RED;
                count <= 0;
                end
            end
            RED:  // if state is red then after count 5 it turns to green
            begin
                if(count<5)
                count <= count + 1;
                else
                begin
                state <= GREEN;
                count <= 0;
                end
            end
    endcase // closes case(stage)
    end  // closes else begin
    end  // closes always block
           
            always @(*)
            begin
                case(state)
                    GREEN:
                    begin
                        red = 0;
                        yellow = 0;
                        green = 1;
                    end
                    YELLOW:
                    begin
                        red = 0;
                        yellow = 1;
                        green = 0;
                    end
                    RED:
                    begin
                        red = 1;
                        yellow = 0;
                        green = 0;
                    end
            endcase
     end
 endmodule 
