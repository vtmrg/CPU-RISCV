# TAG = auipc
	.text
    # pc =0x100
    
    # Test valeur nulle
    # pc =0x1004
    auipc x31, 0x0              # x31 = PC + 0x0 << 12 = 0x1004
    

    # pc =0x1008
    # Test valeur maximale 20 bits
    auipc x31, 0xfffff           # x31 = PC + 0xFFFFF << 12 = 0xFFFFF000 + 0x1008 = 0x1 00000008 ( 1 bit de overflow)
    
    # pc =0x100C
    # Test valeur intermédiaire quelconque
    auipc x31, 0x12345           # x31 = PC + 0x12345 << 12 = 0x12345000 + 0x100C = 0x1234600C
    
    
    # pc =0x1010
    # Test valeur minimale (0)
    auipc x31, 0x0                # x31 = 0x1010 (retest)

    # pc =0x1014
    # Test avec addition à un registre contenant déjà une valeur
    addi x30, x0, 0x10           # x30 = 0x10
    # pc =0x1018
    auipc x31, 0x1               # x31 = PC + 0x1 << 12 = 0x1018 + 0x1000 = 0x2018
    # pc =0x101C
    add   x31, x31, x30            # x31 = 0x2018 +0x0010 = 0x2028

# max_cycle 200
# pout_start
# 00001004
# 00000008
# 1234600C
# 00001010
# 00002018
# 00002028
# pout_end

