/*--> Verilog code to generate unique random values in range between 50 to60
and segregate even and odd. */
module top;
	parameter size=11;
	parameter max=60;
	parameter mix=50;
	integer arr[size-1:0];
	integer seg_arr[size-1:0];
	integer i=0,x;
	integer j;
	integer temp;
	integer flag;
	integer ev=0,odd=size-1;

	initial begin
		
		while(i<size) begin
			flag=0;
			temp=$urandom_range(min,max);
			for(j=0;j<size;j=j+1) begin
				if(arr[j]==temp) flag=flag+1;
			end
			if(flag==0) begin
				arr[i]=temp;
				i=i+1;
			end
		end
		$display("Original array : %p",arr);
	
		while(ev<odd) begin
			for(x=0;x<size;x=x+1) begin
				if(arr[x]%2==0) begin
					seg_arr[ev]=arr[x];
					ev=ev+1;
				end
				else begin
					seg_arr[odd]=arr[x];
					odd=odd-1;	
				end
			end
		end
		$display("Segregated array : %p",seg_arr);
	end
endmodule

/* Output:-
# Start time: 19:22:23 on Sep 19,2025
# Loading work.top
# '{51, 52, 54, 56, 59, 55, 53, 58, 60, 57}
*/

/* Output:-
# Start time: 17:29:51 on Sep 21,2025
# Loading work.top
# Original array : '{50, 51, 52, 54, 56, 59, 55, 53, 58, 60, 57}
# Segregated array : '{57, 53, 55, 59, 51, 50, 52, 54, 56, 58, 60}
*/
