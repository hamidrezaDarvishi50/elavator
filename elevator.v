module elevator(
    s1, s2, s3, s4, s5,     // Sensors for 5 floors
    f1, f2, f3, f4, f5,     // Internal floor buttons
    u1, u2, u3, u4,         // Up buttons
    d2, d3, d4, d5,         // Down buttons
    clk, rst, 
    ac, display, doorOpen
);

    input s1, s2, s3, s4, s5, f1, f2, f3, f4, f5;
    input u1, u2, u3, u4, d2, d3, d4, d5, clk, rst;
    output reg [1:0] ac = 2'b00;  // Motor Control: 00 = Stop, 01 = Down, 10 = Up
    output reg [2:0] display = 1; // Display floor number (3 bits for 5 floors)
    output reg doorOpen = 0;

    reg [5:0] reg_f = 0; // Floor button register
    reg [5:0] reg_u = 0; // Up button register
    reg [5:0] reg_d = 0; // Down button register

    reg [4:0] state = 15;       // Current state
    reg [4:0] next_state = 15;  // Next state

    // Registers for Floor Requests
    always @(posedge f1) if (!rst) reg_f[1] = 1;
    always @(posedge f2) if (!rst) reg_f[2] = 1;
    always @(posedge f3) if (!rst) reg_f[3] = 1;
    always @(posedge f4) if (!rst) reg_f[4] = 1;
    always @(posedge f5) if (!rst) reg_f[5] = 1;

    always @(posedge u1) if (!rst) reg_u[1] = 1;
    always @(posedge u2) if (!rst) reg_u[2] = 1;
    always @(posedge u3) if (!rst) reg_u[3] = 1;
    always @(posedge u4) if (!rst) reg_u[4] = 1;

    always @(posedge d2) if (!rst) reg_d[2] = 1;
    always @(posedge d3) if (!rst) reg_d[3] = 1;
    always @(posedge d4) if (!rst) reg_d[4] = 1;
    always @(posedge d5) if (!rst) reg_d[5] = 1;



    always @(posedge clk, posedge s1, posedge s2, posedge s3, posedge s4, posedge s5, rst) begin
        case (state)
            0: begin
                if (reg_f[2] || reg_f[3] || reg_f[4] || reg_f[5] || reg_d[2] || reg_d[3] || reg_d[4] || reg_d[5] || reg_u[2] || reg_u[3] || reg_u[4]) begin
                    next_state = 1;
                    assign ac = 2'b10;
                    assign display = 1;
                    assign doorOpen = 0;
                end
                else begin
                    next_state = 16;
                    assign ac = 2'b00;
                    assign display = 1;
                    assign doorOpen = 0;
                end
            end

            1: begin
                if (s2) begin
                    if (reg_f[2] || reg_u[2]) begin
                        next_state = 2;
                        assign ac = 2'b00;
                        assign display = 2;
                        assign doorOpen = 1;
                        reg_u[2] = 0;
                        reg_f[2] = 0;
                        reg_d[2] = 0;
                    end
                    else if (reg_f[3] || reg_f[4] || reg_f[5] || reg_u[3] || reg_u[4] || reg_d[3] || reg_d[4] || reg_d[5]) begin
                        next_state = 3;
                        assign ac = 2'b10;
                        assign display = 2;
                        assign doorOpen = 0;
                    end
                    else if (reg_d[2]) begin
                        next_state = 14;
                        assign ac = 2'b00;
                        assign display = 2;
                        assign doorOpen = 1;
                        reg_d[2] = 0;
                        reg_f[2] = 0;
                        reg_u[2] = 0;
                    end
                end
            end

	    2: begin
                if (reg_f[3] || reg_f[4] || reg_f[5] || reg_d[3] || reg_d[4] || reg_d[5] || reg_u[3] || reg_u[4]) begin
                    next_state = 3;
                    assign ac = 2'b10;
                    assign display = 2;
                    assign doorOpen = 0;
                end
                else begin
                    next_state = 18;
                    assign ac = 2'b00;
                    assign display = 2;
                    assign doorOpen = 1;
                end
            end

            3: begin
                if (s3) begin
                    if (reg_f[3] || reg_u[3]) begin
                        next_state = 4;
                        assign ac = 2'b00;
                        assign display = 3;
                        assign doorOpen = 1;
                        reg_u[3] = 0;
                        reg_f[3] = 0;
                        reg_d[3] = 0;
                    end
                    else if (reg_f[4] || reg_f[5] || reg_u[4] || reg_d[4] || reg_d[5]) begin
                        next_state = 5 ;
                        assign ac = 2'b10;
                        assign display = 3;
                        assign doorOpen = 0;
                    end
                    else if (reg_d[3]) begin
                        next_state = 12;
                        assign ac = 2'b00;
                        assign display = 3;
                        assign doorOpen = 1;
                        reg_d[3] = 0;
                        reg_f[3] = 0;
                        reg_u[3] = 0;
                    end
                end
            end

	    4: begin
                if (reg_f[4] || reg_f[5] || reg_d[4] || reg_d[5] || reg_u[4]) begin
                    next_state = 5;
                    assign ac = 2'b10;
                    assign display = 3;
                    assign doorOpen = 0;
                end
                else begin
                    next_state = 20;
                    assign ac = 2'b00;
                    assign display = 3;
                    assign doorOpen = 1;
                end
            end

            5: begin
                if (s4) begin
                    if (reg_f[4] || reg_u[4]) begin
                        next_state = 6;
                        assign ac = 2'b00;
                        assign display = 4;
                        assign doorOpen = 1;
                        reg_u[4] = 0;
                        reg_f[4] = 0;
                        reg_d[4] = 0;
                    end
                    else if (reg_f[5] || reg_d[5]) begin
                        next_state = 7 ;
                        assign ac = 2'b10;
                        assign display = 4;
                        assign doorOpen = 0;
                    end
                    else if (reg_d[4]) begin
                        next_state = 10;
                        assign ac = 2'b00;
                        assign display = 4;
                        assign doorOpen = 1;
                        reg_d[4] = 0;
                        reg_f[4] = 0;
                        reg_u[4] = 0;
                    end
                end
            end

	    6: begin
                if (reg_f[5] || reg_d[5]) begin
                    next_state = 7;
                    assign ac = 2'b10;
                    assign display = 4;
                    assign doorOpen = 0;
                end
                else begin
                    next_state = 22;
                    assign ac = 2'b00;
                    assign display = 4;
                    assign doorOpen = 1;
                end
            end

            7: begin
                if (s5) begin
                    next_state = 8;
                    assign ac = 2'b00;
                    assign display = 5;
                    assign doorOpen = 1;
                    reg_f[5] = 0;
                    reg_u[5] = 0;
                    reg_d[5] = 0;
                end
            end

            8: begin
                if (reg_f[1] || reg_f[2] || reg_f[3] || reg_f[4] || reg_d[1] || reg_d[2] || reg_d[3] || reg_d[4] || reg_u[1] || reg_u[2] || reg_u[3] || reg_u[4]) begin
                    next_state = 9;
                    assign ac = 2'b01;
                    assign display = 5;
                    assign doorOpen = 0;
                end
                else begin
                    next_state = 23;
                    assign ac = 2'b00;
                    assign display = 5;
                    assign doorOpen = 0;
                end
            end

            9: begin
                if (s4) begin
                    if (reg_f[4] || reg_d[4]) begin
                        next_state = 10;
                        assign ac = 2'b00;
                        assign display = 4;
                        assign doorOpen = 1;
                        reg_d[4] = 0;
                        reg_f[4] = 0;
                        reg_u[4] = 0;
                    end
                    else if (reg_f[1] || reg_f[2] || reg_f[3] || reg_u[1] || reg_u[2] || reg_u[3] || reg_d[2] || reg_d[3]) begin
                        next_state = 11;
                        assign ac = 2'b01;
                        assign display = 4;
                        assign doorOpen = 0;
                    end
                    else if (reg_u[4]) begin
                        next_state = 6;
                        assign ac = 2'b00;
                        assign display = 4;
                        assign doorOpen = 1;
                        reg_u[4] = 0;
                        reg_f[4] = 0;
                        reg_d[4] = 0;
                    end
                end
            end

            10: begin
                if (reg_f[1] || reg_f[2] || reg_f[3] || reg_u[1] || reg_u[2] || reg_u[3] || reg_d[2] || reg_d[3]) begin
                    next_state = 11;
                    assign ac = 2'b01;
                    assign display = 4;
                    assign doorOpen = 0;
                end
                else begin
                    next_state = 22;
                    assign ac = 2'b00;
                    assign display = 4;
                    assign doorOpen = 1;
                end
            end

	    11: begin
                if (s3) begin
                    if (reg_f[3] || reg_d[3]) begin
                        next_state = 12;
                        assign ac = 2'b00;
                        assign display = 3;
                        assign doorOpen = 1;
                        reg_d[3] = 0;
                        reg_f[3] = 0;
                        reg_u[3] = 0;
                    end
                    else if (reg_f[1] || reg_f[2] || reg_u[1] || reg_u[2] || reg_d[2]) begin
                        next_state = 13;
                        assign ac = 2'b01;
                        assign display = 3;
                        assign doorOpen = 0;
                    end
                    else if (reg_u[3]) begin
                        next_state = 4;
                        assign ac = 2'b00;
                        assign display = 3;
                        assign doorOpen = 1;
                        reg_u[3] = 0;
                        reg_f[3] = 0;
                        reg_d[3] = 0;
                    end
                end
            end

	    12: begin
                if (reg_f[1] || reg_f[2] || reg_u[1] || reg_u[2] || reg_d[2]) begin
                    next_state = 13;
                    assign ac = 2'b01;
                    assign display = 3;
                    assign doorOpen = 0;
                end
                else begin
                    next_state = 20;
                    assign ac = 2'b00;
                    assign display = 3;
                    assign doorOpen = 1;
                end
            end

	    13: begin
                if (s2) begin
                    if (reg_f[2] || reg_d[2]) begin
                        next_state = 14;
                        assign ac = 2'b00;
                        assign display = 2;
                        assign doorOpen = 1;
                        reg_d[2] = 0;
                        reg_f[2] = 0;
                        reg_u[2] = 0;
                    end
                    else if (reg_f[1] || reg_u[1]) begin
                        next_state = 15;
                        assign ac = 2'b01;
                        assign display = 2;
                        assign doorOpen = 0;
                    end
                    else if (reg_u[2]) begin
                        next_state = 2;
                        assign ac = 2'b00;
                        assign display = 2;
                        assign doorOpen = 1;
                        reg_u[2] = 0;
                        reg_f[2] = 0;
                        reg_d[2] = 0;
                    end
                end
            end

            14: begin //6
                if (reg_f[1] || reg_u[1]) begin
                    next_state = 15;
                    assign ac = 2'b01;
                    assign display = 2;
                    assign doorOpen = 0;
                end
                else begin
                    next_state = 18;
                    assign ac = 2'b00;
                    assign display = 2;
                    assign doorOpen = 1;
                end
            end

            15: begin
                if (s1) begin
                    next_state = 0;
                    assign ac = 2'b00;
                    assign display = 1;
                    assign doorOpen = 1;
                    reg_f[1] = 0;
                    reg_u[1] = 0;
                end
            end

            16: begin //9    floor1 sleep
                if (reg_f[1] || reg_u[1]) begin
                    next_state = 0;
                    assign ac = 2'b00;
                    assign display = 1;
                    assign doorOpen = 1;
                    reg_f[1] = 0;
                    reg_u[1] = 0;
                    reg_d[1] = 0;
                end
                else if (reg_f[2] || reg_f[3] || reg_f[4] || reg_f[5] || reg_d[2] || reg_d[3] || reg_d[4] || reg_d[5] || reg_u[2] || reg_u[3] || reg_u[4]) begin
                    next_state = 1;
                    assign ac = 2'b10;
                    assign display = 1;
                    assign doorOpen = 0;
                end
            end

	    17:begin //8     floor2 sleep
		if (reg_d[2] || reg_u[2] || reg_d[2]) begin
                    next_state = 18;
                    assign ac = 2'b00;
                    assign display = 2;
                    assign doorOpen = 1;
                    reg_d[2] = 0;
                    reg_f[2] = 0;
                    reg_u[2] = 0;
                end
                else if (reg_f[1] || reg_u[1]) begin
                    next_state = 15;
                    assign ac = 2'b01;
                    assign display = 2;
                    assign doorOpen = 0;
                end
                else if (reg_f[3] || reg_f[4] || reg_f[5] || reg_u[3] || reg_u[4] || reg_d[3] || reg_d[4] || reg_d[5]) begin
                    next_state = 3;
                    assign ac = 2'b10;
                    assign display = 2;
                    assign doorOpen = 0;
                end
	    end

	    18:begin //11    floor2 neutral
		if (reg_f[3] || reg_f[4] || reg_f[5] || reg_u[3] || reg_u[4] || reg_d[3] || reg_d[4] || reg_d[5]) begin
                    next_state = 2;
                    assign ac = 2'b00;
                    assign display = 2;
                    assign doorOpen = 1;
                end
                else if (reg_f[1] || reg_d[1] || reg_u[1]) begin
                    next_state = 14;
                    assign ac = 2'b00;
                    assign display = 2;
                    assign doorOpen = 1;
                end
                else begin 
                    next_state = 17;
                    assign ac = 2'b00;
                    assign display = 2;
                    assign doorOpen = 0;
                end
	    end

	    19:begin //10    floor3 sleep
		if (reg_d[3] || reg_u[3] || reg_d[3]) begin
                    next_state = 20;
                    assign ac = 2'b00;
                    assign display = 3;
                    assign doorOpen = 1;
                    reg_d[3] = 0;
                    reg_f[3] = 0;
                    reg_u[3] = 0;
                end
                else if (reg_f[1] || reg_f[2] || reg_u[1] || reg_u[2] || reg_d[2]) begin
                    next_state = 13;
                    assign ac = 2'b01;
                    assign display = 3;
                    assign doorOpen = 0;
                end
                else if (reg_f[4] || reg_f[5] || reg_u[4] || reg_d[4] || reg_d[5]) begin
                    next_state = 5;
                    assign ac = 2'b10;
                    assign display = 3;
                    assign doorOpen = 0;
                end
	    end

	    20:begin   //floor3 neutral
		if (reg_f[4] || reg_f[5] || reg_u[4] || reg_d[4] || reg_d[5]) begin
                    next_state = 4;
                    assign ac = 2'b00;
                    assign display = 3;
                    assign doorOpen = 1;
                end
                else if (reg_f[1] || reg_u[1] || reg_f[2] || reg_u[2] || reg_d[2]) begin
                    next_state = 12;
                    assign ac = 2'b00;
                    assign display = 3;
                    assign doorOpen = 1;
                end
                else begin 
                    next_state = 19;
                    assign ac = 2'b00;
                    assign display = 3;
                    assign doorOpen = 0;
                end
	    end

	    21:begin  //floor4 sleep
		if (reg_d[4] || reg_u[4] || reg_d[4]) begin
                    next_state = 22;
                    assign ac = 2'b00;
                    assign display = 4;
                    assign doorOpen = 1;
                    reg_d[4] = 0;
                    reg_f[4] = 0;
                    reg_u[4] = 0;
                end
                else if (reg_f[1] || reg_f[2] || reg_f[3] || reg_u[1] || reg_u[2] || reg_u[3] || reg_d[2] || reg_d[3]) begin
                    next_state = 11;
                    assign ac = 2'b01;
                    assign display = 4;
                    assign doorOpen = 0;
                end
                else if ( reg_f[5] || reg_d[5]) begin
                    next_state = 7;
                    assign ac = 2'b10;
                    assign display = 4;
                    assign doorOpen = 0;
                end
	    end

	    22:begin   //floor4 neutral
		if (reg_f[5] || reg_d[5]) begin
                    next_state = 6;
                    assign ac = 2'b00;
                    assign display = 4;
                    assign doorOpen = 1;
                end
                else if (reg_f[1] || reg_u[1] || reg_f[2] || reg_u[2] || reg_d[2] || reg_f[3] || reg_u[3] || reg_d[3]) begin
                    next_state = 10;
                    assign ac = 2'b00;
                    assign display = 4;
                    assign doorOpen = 1;
                end
                else begin 
                    next_state = 21;
                    assign ac = 2'b00;
                    assign display = 4;
                    assign doorOpen = 0;
                end
	    end

	    23:begin   //floor5 sleep
		if (reg_f[5] || reg_d[5]) begin
                    next_state = 8;
                    assign ac = 2'b00;
                    assign display = 5;
                    assign doorOpen = 1;
                    reg_f[5] = 0;
                    reg_u[5] = 0;
                    reg_d[5] = 0;
                end
                else if (reg_f[1] || reg_f[2] || reg_f[3] || reg_f[4] || reg_d[2] || reg_d[3] || reg_d[4] || reg_u[1] || reg_u[2] || reg_u[3] || reg_u[4]) begin
                    next_state = 9;
                    assign ac = 2'b01;
                    assign display = 5;
                    assign doorOpen = 0;
                end
	    end


        endcase

        if (rst) begin
            next_state = 16;
            assign ac = 2'b00;
            assign display = 1;
            assign doorOpen = 0;
        end

        state = next_state;
    end

endmodule