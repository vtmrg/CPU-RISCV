library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

library work;
use work.PKG.all;


entity CPU_PC is
    generic(
        mutant: integer := 0
    );
    Port (
        -- Clock/Reset
        clk    : in  std_logic ;
        rst    : in  std_logic ;

        -- Interface PC to PO
        cmd    : out PO_cmd ;
        status : in  PO_status
    );
end entity;

architecture RTL of CPU_PC is
    type State_type is (
        -- Etats définis par défaut
        S_Error,
        S_Init,
        S_Pre_Fetch,
        S_Fetch,
        S_Decode,
	-- Etats associés au sous-ensemble privilégié du RISC-V
	S_Mret,
	S_Csrr,
        -- Déclaration des nouveaux états de votre processeur
        -------------------------------------------------------

    S_Lui,
	S_Auipc,
	S_Addi,
	S_Add,
	S_Sub,
	S_Sll,
	S_And,
	S_Or,
	S_Xor,
	S_Ori,
	S_Andi,
	S_Xori,
	S_Srl,
	S_Sra,
	S_Slli,
	S_Srai,
	S_Srli


	--
        -- à compléter par vos soins
	--
	--
        -------------------------------------------------------
    );

    signal state_d, state_q : State_type;


begin

    FSM_synchrone : process(clk)
    begin
        if clk'event and clk='1' then
            if rst='1' then
                state_q <= S_Init;
            else
                state_q <= state_d;
            end if;
        end if;
    end process FSM_synchrone;

    FSM_comb : process (state_q, status)
    begin

        -- Valeurs par défaut de cmd à définir selon les préférences de chacun
	----------------------------------------------------------------------
        cmd.ALU_op            <= ALU_plus; -- ici on defini le plus comme default
        cmd.LOGICAL_op        <= LOGICAL_and;
        cmd.ALU_Y_sel         <= ALU_Y_immI;

        cmd.SHIFTER_op        <= SHIFT_rl;
        cmd.SHIFTER_Y_sel     <= SHIFTER_Y_ir_sh;

        cmd.RF_we             <= '0';
        cmd.RF_SIZE_sel       <= RF_SIZE_word;
        cmd.RF_SIGN_enable    <= '0';
        cmd.DATA_sel          <= DATA_from_alu;

        cmd.PC_we             <= '0';
        cmd.PC_sel            <= PC_from_alu;

        cmd.PC_X_sel          <= PC_X_cst_x00;
        cmd.PC_Y_sel          <= PC_Y_immU;

        cmd.TO_PC_Y_sel       <= TO_PC_Y_immB;

        cmd.AD_we             <= '0';
        cmd.AD_Y_sel          <= AD_Y_immI;

        cmd.IR_we             <= '0';

        cmd.ADDR_sel          <= ADDR_from_pc;
        cmd.mem_we            <= '0';
        cmd.mem_ce            <= '0';
	----------------------------------------------------------------------

        -- Valeurs par défaut à ne pas modifier
	----------------------------------------------
        cmd.cs.CSR_we            <= CSR_none;

        cmd.cs.TO_CSR_sel        <= TO_CSR_from_rs1;
        cmd.cs.CSR_sel           <= CSR_from_mip;
        cmd.cs.MEPC_sel          <= MEPC_from_pc;

        cmd.cs.MSTATUS_mie_set   <= '0';
        cmd.cs.MSTATUS_mie_reset <= '0';

        cmd.cs.CSR_WRITE_mode    <= WRITE_mode_simple;
	----------------------------------------------

        state_d <= state_q;

        case state_q is
            when S_Error =>
                -- Etat transitoire en cas d'instruction non reconnue 
                -- Aucune action
                state_d <= S_Init;

            when S_Init =>
                -- PC <- RESET_VECTOR
                cmd.PC_we <= '1';
                cmd.PC_sel <= PC_rstvec;
                state_d <= S_Pre_Fetch;

            when S_Pre_Fetch =>
                -- mem[PC]
                cmd.mem_we   <= '0';
                cmd.mem_ce   <= '1';
                cmd.ADDR_sel <= ADDR_from_pc;
                state_d      <= S_Fetch;

            when S_Fetch =>
                -- IR <- mem_datain
                cmd.IR_we <= '1';
                state_d <= S_Decode;


            when S_Decode =>
                -- PC = PC + 4
                cmd.TO_PC_Y_sel <= TO_PC_Y_cst_x04;
                cmd.PC_sel <= PC_from_pc;
                cmd.PC_we <= '1';

                state_d <= S_Error; -- prochain etat

                -- Décodage effectif des instructions,
                
                --lui et auipc
                case status.IR(4 downto 2) is 
                    when "101" => --lui ou auipc
                        case status.IR(6 downto 5) is 
                            when "01" => 
                                state_d <= S_Lui;
                            when "00" => 
                                state_d <= S_Auipc;
                            when others => null;
                        end case;
                    when others => null;
                end case;
                
               --addi, ori, andi, xori, slli, srai, srli
                case status.IR(6 downto 0) is
                    when "0010011" => -- opcode addi / ori / andi / xori
                        case status.IR(14 downto 12) is 
                            when "000" =>      -- addi
                                state_d <= S_Addi;
                            when "001" =>      -- slli
                                state_d <= S_Slli;
                            when "101" =>
                                case status.IR(30) is
                                    when '0' =>
                                        state_d <= S_Srli;
                                    when '1' =>
                                        state_d <= S_Srai;
                                    when others => null;
                                end case;
                            when "110" =>      -- ori
                                state_d <= S_Ori;
                            when "111" =>      -- andi
                                state_d <= S_Andi;
                            when "100" =>      -- xori
                                state_d <= S_Xori;
                            when others => null;
                        end case;
                    when others => null;
                end case;

    

                --add, sub , sll, and, xor, or, srl, sra
                case status.IR(6 downto 0) is
                    when "0110011" => -- opcode add, sub , sll, and, xor, or
                        case status.IR(14 downto 12) is 
                            when "000" =>
                                case status.IR(30) is
                                    when '0' =>
                                        state_d <= S_Add;
                                    when '1' =>
                                        state_d <= S_Sub;
                                    when others => null;
                                end case;
                            when "001" =>
                                state_d <= S_Sll;
                            when "100" =>
                                state_d <= S_Xor;
                            when "101" =>
                                case status.IR(30) is
                                    when '0' =>
                                        state_d <= S_Srl;
                                    when '1' =>
                                        state_d <= S_Sra;
                                    when others => null;
                                end case;
                            when "110" =>
                                state_d <= S_Or;
                            when "111" =>
                                state_d <= S_And;
                            when others => null;
                        end case;
                    when others => null;
                end case;


                
                
                
                                


-- Instructions avec immediat de type U
-------------------------------------------------------------------------------------
            -- Etat pour l'etat S_Lui
            when S_Lui =>
                -- rd <= ImmU + 0
                cmd.PC_X_sel <= PC_X_cst_x00;
                cmd.PC_Y_sel <= PC_Y_immu;
                cmd.RF_we    <= '1';
                cmd.DATA_sel <= DATA_from_PC;
                -- lecture mem[PC] prochaine instruction en memoire a ladresse PC
                cmd.ADDR_sel <= ADDR_from_pc;
                cmd.mem_ce <= '1';
                cmd.mem_we <= '0';
                -- next state (apres lui)
                state_d <= S_Fetch;
                
            when S_Auipc =>
                -- rd <= ImmU + pc
                cmd.PC_X_sel <= PC_X_pc;
                cmd.PC_Y_sel <= PC_Y_immu;
                cmd.RF_we    <= '1';
                cmd.DATA_sel <= DATA_from_PC;
                -- lecture mem[PC] prochaine instruction en memoire a ladresse PC
                cmd.ADDR_sel <= ADDR_from_pc;
                cmd.mem_ce <= '1';
                cmd.mem_we <= '0';
                -- next state (apres lui)
                state_d <= S_Fetch;
-------------------------------------------------------------------------------------


-- Instructions arithmétiques et logiques
-------------------------------------------------------------------------------------
            when S_Addi =>
                -- rd <= rs1 + ImmI
                cmd.ALU_op      <= ALU_plus;
                cmd.ALU_Y_sel   <= ALU_Y_immI;
                cmd.DATA_sel    <= DATA_from_alu;
                cmd.RF_we       <= '1';
                
                cmd.ADDR_sel    <= ADDR_from_pc;
                cmd.mem_ce      <= '1';
                cmd.mem_we      <= '0';

                state_d         <= S_Fetch;
                
            when S_Add =>
                -- rd <= rs1 + rs2
                cmd.ALU_op      <= ALU_plus;
                cmd.ALU_Y_sel   <= ALU_Y_rf_rs2;
                cmd.DATA_sel    <= DATA_from_alu;
                cmd.RF_we       <= '1';
                
                cmd.ADDR_sel    <= ADDR_from_pc;
                cmd.mem_ce      <= '1';
                cmd.mem_we      <= '0';

                state_d         <= S_Fetch;
                
            when S_Sub =>
                -- rd <= rs1 - rs2
                cmd.ALU_op      <= ALU_minus;
                cmd.ALU_Y_sel   <= ALU_Y_rf_rs2;
                cmd.DATA_sel    <= DATA_from_alu;
                cmd.RF_we       <= '1';
                
                cmd.ADDR_sel    <= ADDR_from_pc;
                cmd.mem_ce      <= '1';
                cmd.mem_we      <= '0';

                state_d         <= S_Fetch;
                
            when S_Sll =>
                -- rd = rs1 << (rs2)
                cmd.SHIFTER_op      <= SHIFT_ll;
                cmd.SHIFTER_Y_sel   <= SHIFTER_Y_rs2;
                
                cmd.DATA_sel        <= DATA_from_shifter;
                cmd.RF_we           <= '1';
                
                cmd.ADDR_sel        <= ADDR_from_pc;
                cmd.mem_ce          <= '1';
                cmd.mem_we          <= '0';

                state_d             <= S_Fetch;
                
            when S_And =>
                -- rd <= rs1 AND rs2
                cmd.LOGICAL_op      <= LOGICAL_and;
                cmd.ALU_Y_sel       <= ALU_Y_rf_rs2;
                cmd.DATA_sel        <= DATA_from_logical;
                cmd.RF_we           <= '1';
                
                cmd.ADDR_sel        <= ADDR_from_pc;
                cmd.mem_ce          <= '1';
                cmd.mem_we          <= '0';

                state_d <= S_Fetch;
                
            when S_Or =>
                -- rd <= rs1 OR rs2
                cmd.LOGICAL_op      <= LOGICAL_or;
                cmd.ALU_Y_sel       <= ALU_Y_rf_rs2;
                cmd.DATA_sel        <= DATA_from_logical;
                cmd.RF_we           <= '1';
                
                cmd.ADDR_sel        <= ADDR_from_pc;
                cmd.mem_ce          <= '1';
                cmd.mem_we          <= '0';

                state_d <= S_Fetch;
                
            when S_Xor =>
                -- rd <= rs1 XOR rs2
                cmd.LOGICAL_op      <= LOGICAL_xor;
                cmd.ALU_Y_sel       <= ALU_Y_rf_rs2;
                cmd.DATA_sel        <= DATA_from_logical;
                cmd.RF_we           <= '1';
                
                cmd.ADDR_sel        <= ADDR_from_pc;
                cmd.mem_ce          <= '1';
                cmd.mem_we          <= '0';

                state_d <= S_Fetch;
                
            when S_Andi =>
                -- rd <= rs1 AND ImmI
                cmd.LOGICAL_op      <= LOGICAL_and;
                cmd.ALU_Y_sel       <= ALU_Y_immI;
                cmd.DATA_sel        <= DATA_from_logical;
                cmd.RF_we           <= '1';
                
                cmd.ADDR_sel        <= ADDR_from_pc;
                cmd.mem_ce          <= '1';
                cmd.mem_we          <= '0';

                state_d <= S_Fetch;
                
            when S_Ori =>
                -- rd <= rs1 OR ImmI
                cmd.LOGICAL_op      <= LOGICAL_or;
                cmd.ALU_Y_sel       <= ALU_Y_immI;
                cmd.DATA_sel        <= DATA_from_logical;
                cmd.RF_we           <= '1';
                
                cmd.ADDR_sel        <= ADDR_from_pc;
                cmd.mem_ce          <= '1';
                cmd.mem_we          <= '0';

                state_d <= S_Fetch;
                
            when S_Xori =>
                -- rd <= rs1 XOR ImmI
                cmd.LOGICAL_op      <= LOGICAL_xor;
                cmd.ALU_Y_sel       <= ALU_Y_immI;
                cmd.DATA_sel        <= DATA_from_logical;
                cmd.RF_we           <= '1';
                
                cmd.ADDR_sel        <= ADDR_from_pc;
                cmd.mem_ce          <= '1';
                cmd.mem_we          <= '0';

                state_d <= S_Fetch;
                
                	    
            when S_Srl =>
                -- rd = rs1 >> (rs2)
                cmd.SHIFTER_op      <= SHIFT_rl;
                cmd.SHIFTER_Y_sel   <= SHIFTER_Y_rs2;
                
                cmd.DATA_sel        <= DATA_from_shifter;
                cmd.RF_we           <= '1';
                
                cmd.ADDR_sel        <= ADDR_from_pc;
                cmd.mem_ce          <= '1';
                cmd.mem_we          <= '0';

                state_d             <= S_Fetch;
		
            when S_Sra =>
                -- rd = rs1 >> (rs2)
                cmd.SHIFTER_op      <= SHIFT_ra;
                cmd.SHIFTER_Y_sel   <= SHIFTER_Y_rs2;
                
                cmd.DATA_sel        <= DATA_from_shifter;
                cmd.RF_we           <= '1';
                
                cmd.ADDR_sel        <= ADDR_from_pc;
                cmd.mem_ce          <= '1';
                cmd.mem_we          <= '0';

                state_d             <= S_Fetch;
                
        when S_Srai =>
                -- rd = rs1 >> (imm)
                cmd.SHIFTER_op      <= SHIFT_ra;
                cmd.SHIFTER_Y_sel   <= SHIFTER_Y_ir_sh;
                
                cmd.DATA_sel        <= DATA_from_shifter;
                cmd.RF_we           <= '1';
                
                cmd.ADDR_sel        <= ADDR_from_pc;
                cmd.mem_ce          <= '1';
                cmd.mem_we          <= '0';

                state_d             <= S_Fetch;

	    when S_Slli =>
                -- rd = rs1 << (imm)
                cmd.SHIFTER_op      <= SHIFT_ll;
                cmd.SHIFTER_Y_sel   <= SHIFTER_Y_ir_sh;
                
                cmd.DATA_sel        <= DATA_from_shifter;
                cmd.RF_we           <= '1';
                
                cmd.ADDR_sel        <= ADDR_from_pc;
                cmd.mem_ce          <= '1';
                cmd.mem_we          <= '0';

                state_d             <= S_Fetch;

	    when S_Srli =>
                -- rd = rs1 >> (imm)
                cmd.SHIFTER_op      <= SHIFT_rl;
                cmd.SHIFTER_Y_sel   <= SHIFTER_Y_ir_sh;
                
                cmd.DATA_sel        <= DATA_from_shifter;
                cmd.RF_we           <= '1';
                
                cmd.ADDR_sel        <= ADDR_from_pc;
                cmd.mem_ce          <= '1';
                cmd.mem_we          <= '0';

                state_d             <= S_Fetch;


                
                
-------------------------------------------------------------------------------------


-- Instructions de saut
-------------------------------------------------------------------------------------
--
--
-- à compléter par vos soins
--
--
-------------------------------------------------------------------------------------


-- Instructions de chargement à partir de la mémoire
-------------------------------------------------------------------------------------
--
--
-- à compléter par vos soins
--
--
-------------------------------------------------------------------------------------


-- Instructions de sauvegarde en mémoire
-------------------------------------------------------------------------------------
--
--
-- à compléter par vos soins
--
--
-------------------------------------------------------------------------------------


-- Instructions d'accès aux CSR
-------------------------------------------------------------------------------------
--
-- debut des instructions du sous-ensemble privilégié du RISC-V : a ne pas modifier
--
-- Attention : une fois toutes les instructions codées, dans l'etat S_Decode
-- vous devez decoder les etats S_Mret et S_Csrr !!!
--
            -- Etat associé à l'instruction mret du sous-ensemble privilégié du RISC-V
            when S_Mret =>
                -- PC <- MEPC
                cmd.PC_sel <= PC_from_mepc;
                cmd.PC_we <= '1';
                cmd.cs.MSTATUS_mie_reset <= '1';
                state_d <= S_Pre_Fetch;

            -- Etat unique associé à toutes les instructions csrxx du sous-ensemble
            -- privilégié du RISC-V
            when S_Csrr =>
                -- Immédiat ou registre
                if status.IR(14) = '0' then
                    cmd.cs.TO_CSR_sel <= TO_CSR_from_rs1;
                else
                    cmd.cs.TO_CSR_sel <= TO_CSR_from_imm;
                end if;
                -- Mode d'écriture
                case status.IR( 13 downto 12 ) is
                    when "01" => cmd.cs.CSR_WRITE_mode <= WRITE_mode_simple;
                    when "10" => cmd.cs.CSR_WRITE_mode <= WRITE_mode_set;
                    when "11" => cmd.cs.CSR_WRITE_mode <= WRITE_mode_clear;
                    when others => null;
                end case;
                -- Registre CSR d'écriture
                case status.IR( 31 downto 20 ) is
                    when x"300" => -- MSTATUS
                        cmd.cs.CSR_we <= CSR_MSTATUS;
                        cmd.cs.CSR_sel    <= CSR_from_mstatus;
                    when x"304" => -- MIE
                        cmd.cs.CSR_we <= CSR_MIE;
                        cmd.cs.CSR_sel <= CSR_from_mie;
                    when x"305" => -- MTVEC
                        cmd.cs.CSR_we <= CSR_MTVEC;
                        cmd.cs.CSR_sel  <= CSR_from_mtvec;
                    when x"341" => -- MEPC
                        cmd.cs.CSR_we <= CSR_MEPC;
                        cmd.cs.CSR_sel <= CSR_from_mepc;
                    when x"342" => -- MCAUSE
                        cmd.cs.CSR_sel   <= CSR_from_mcause;
                    when x"344" => -- MIP
                        cmd.cs.CSR_sel <= CSR_from_mip;
                    when others => null;
                end case;
                cmd.cs.MEPC_sel <= MEPC_from_csr;
                cmd.DATA_sel <= DATA_from_csr;
                cmd.RF_we <= '1';
                state_d <= S_Fetch;
                -- mem[PC]
                cmd.mem_ce <= '1';
                


                
-------------------------------------------------------------------------------------

            when others => null;
        end case;

    end process FSM_comb;

end architecture;
