//--> Reversing the array
module top;
	parameter size=10;
	integer arr[size-1:0];
	integer rev_arr[size-1:0];
	integer i=0,x;
	integer j=size-1;

	initial begin
		for(x=0;x<size;x=x+1) begin
			arr[x]=$urandom_range(50,100);
		end
		while(j>=0) begin
			rev_arr[j]=arr[i];
			i=i+1;
			j=j-1;
		end
		$display("Original Arrar: %p",arr);
		$display("Reversed Array: %p",rev_arr);
	end
endmodule

/* Output:-
# Start time: 11:20:55 on Sep 20,2025
# Loading work.top
# Original Arrar: '{72, 67, 51, 90, 51, 96, 67, 99, 87, 59}
# Reversed Array: '{59, 87, 99, 67, 96, 51, 90, 51, 67, 72}
*/
