module fulladder (s, cout, a, b, cin);
  input a, b, cin;
  output s, cout;
  assign s = sum(a, b, cin) ;
  assign cout = carry (a, b, cin)
endmodule
    
function sum;
  input x, y, z;
  begin  
    sum = x ^y ^z;
  end
  
function carry;
  input x, y, z;
  begin
    carry = (x&y) | (y&z) | (z|x);
end
