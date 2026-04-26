library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use work.PKG.all;

entity CPU_CND is
    generic (
        mutant      : integer := 0
    );
    port (
        rs1         : in w32;
        alu_y       : in w32;
        IR          : in w32;
        slt         : out std_logic;
        jcond       : out std_logic
    );
end entity;

architecture RTL of CPU_CND is
    signal inter_0, inter_1 , extension, inter_2, inter_teste : std_logic := '0';
    signal z , s : std_logic := '0';
    signal rs1_33, alu_33, sub_33, zero : unsigned(32 downto 0) := (others => '0');

begin
    inter_0 <= (not IR(6))and (not IR(12));
    inter_1 <= (IR(6)) and (not IR(13));
    extension <= inter_0 or inter_1;
    
    
    rs1_33 <= (rs1(31) & rs1) when extension = '1' else  ('0' & rs1); 

    alu_33 <= (alu_y(31) & alu_y) when extension = '1' else ('0' & alu_y);
    
    sub_33 <= rs1_33-alu_33;
    
    inter_2 <= sub_33(32) and '1';
    
    s <= '1' when inter_2 = '1' else ('0');
    
    z <= '1' when sub_33 = zero else ('0');
    
    jcond <= ((IR(12) xor z) and ( not IR(14))) or ((IR(12) xor s) and IR(14));
    
    slt <= s;
    

end architecture;
