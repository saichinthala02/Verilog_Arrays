//--> Verilog code to generate unique random values in range between 50 to 60.
module top;
	parameter size=11;
	integer arr[size-1:0];
	integer i=0;
	integer j;
	integer temp;
	integer flag;

	initial begin
		
		for(i=0;i<size;) begin
			flag=0;
			temp=$urandom_range(50,60);
			for(j=0;j<size;j=j+1) begin
				if(arr[j]==temp) flag=flag+1;
			end
			if(flag==0) begin
				arr[i]=temp;
				i=i+1;
			end
			//else i=i;
		end
		$display("%p",arr);
	end
endmodule

/* Output:-
# Start time: 23:21:19 on Sep 19,2025
# Loading work.top
# '{50, 51, 52, 54, 56, 59, 55, 53, 58, 60, 57}
*/
