# TAG = xor
.text

    # Initialisation
    addi x31, x0, 0            # x31 = 0

    # Test XOR avec zéro
    addi x30, x0, 0            # x30 = 0
    xor  x31, x31, x30         # x31 = 0

    # Test XOR avec valeur positive maximale immédiate
    addi x30, x0, 2047         # x30 = 2047
    addi x28, x0, 0            # x31 = 0
    xor  x31, x28, x30         # x31 = 0x7FF (2047)

    # Test XOR avec valeur négative maximale immédiate
    addi x28, x0, -2048        # x31 = 0xFFFFF800
    addi x30, x0, -1           # x30 = 0xFFFFFFFF
    xor  x31, x28, x30         # x31 = 0x000007FF (2047)

    # Test XOR avec combinaison de bits
    addi x28, x0, 0x101       # x31 = 0x0F0F
    addi x30, x0, 0x010       # x30 = 0xF0F0p   
    xor  x31, x28, x30         # x31 = 0x111

    # Test XOR avec lui-même
    addi x28, x0, 1234         # x31 = 1234
    xor  x31, x28, x28         # x31 = 0

# max_cycle 200
# pout_start
# 00000000
# 00000000
# 000007ff
# 000007ff
# 00000111
# 00000000
# pout_end



