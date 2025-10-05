//--> take 3 arrays, randomize two arrays. assign the sum of two arrays to 3rd
module top;
	integer a[9:0];
	integer b[9:0];
	integer c[9:0];
	integer i;
	initial begin 
		for(i=0;i<10;i=i+1) begin
			a[i]=$urandom_range(10,25);
			b[i]=$urandom_range(20,55);
			c[i]=a[i]+b[i];
		end
		$display("A=%p",a);
		$display("B=%p",b);
		$display("C=%p",c);
	end
endmodule

/* Output:-
# Start time: 23:32:12 on Sep 19,2025
# Loading work.top
# A='{21, 24, 15, 25, 20, 17, 12, 16, 16, 18}
# B='{21, 37, 52, 38, 52, 30, 54, 30, 46, 30}
# C='{42, 61, 67, 63, 72, 47, 66, 46, 62, 48}
*/
