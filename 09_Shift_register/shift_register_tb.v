module stimulus;
reg clk;
reg reset;
reg serial_in;
wire [3:0] q;

shift_register DUT(
.clk(clk),
.reset(reset),
.serial_in(serial_in),
.q(q));

always #5 clk = ~clk;
initial begin
clk=0;
reset=1;
serial_in=0;
$display("Time\tReset\tSerial_in\tOutput");
$monitor("%0t\t%b	%b\t%b",$time,reset,serial_in,q);
#10;
reset =0;
serial_in = 1;
#10;
serial_in = 0;
#10;
serial_in = 1;
#10;
serial_in = 1;
#10;
serial_in = 0;
#10;
serial_in = 0;
#10;
reset = 1;
#10;
reset = 0;
serial_in = 1;
#10;
serial_in = 0;
#10;
$finish;
end
endmodule
