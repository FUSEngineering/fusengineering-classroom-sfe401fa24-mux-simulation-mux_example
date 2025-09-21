-- Editor: Juan Garcia
entity mux is
  -- `a`, `b` and `s` are inputs of the multiplexer element.
  -- `C` is the output, 
  port (a, b : in bit; s : in bit; C : out bit );
end mux;

architecture rtl of mux is
begin
 
  -- Broken computation: using not(b) instead of b
  C <= (a and not(s)) or (not(b) and s);
  
end rtl;
