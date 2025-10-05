// pattern printing
module pattern;
	parameter size=5;
	integer i,j;
	initial begin
		for(i=0;i<size;i=i+1) begin
			for(j=0;j<=i;j=j+1) begin
				$write("*");
			end
			$write("\n");
		end
	end
endmodule

/* Output:-
# *
# **
# ***
# ****
# *****
*/
