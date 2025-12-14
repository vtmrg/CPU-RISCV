
# TAG = andi
    .text

    # Test ANDI avec zéro
    addi x28, x0, 0         # x28 = 0
    andi x31, x28, 0        # x31 = 0

    # Test ANDI avec valeur positive maximale immédiate
    addi x28, x0, 0x7FF     # x28 = 2047
    andi x31, x28, 2047     # x31 = 0x7FF

    # Test ANDI avec valeur négative maximale immédiate
    addi x28, x0, -1        # x28 = 0xFFFFFFFF
    andi x31, x28, -2048    # x31 = 0xFFFFF800

    # Test ANDI entre positif et négatif
    addi x28, x0, 0x123     # x28 = 0x123
    andi x31, x28, -1       # x31 = 0x123

    # Test ANDI avec combinaison de bits
    addi x28, x0, 0x1F0     # x28 = 0x1F0
    andi x31, x28, 0x0F0    # x31 = 0x0F0

# max_cycle 200
# pout_start
# 00000000
# 000007ff
# fffff800
# 00000123
# 000000f0
# pout_end
