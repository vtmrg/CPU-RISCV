# TAG = xori
    .text

    # Test XORI avec zéro
    addi x28, x0, 0         # x28 = 0
    xori x31, x28, 0        # x31 = 0

    # Test XORI avec valeur positive maximale immédiate
    addi x28, x0, 0x7FF     # x28 = 2047
    xori x31, x28, 2047     # x31 = 0

    # Test XORI avec valeur négative maximale immédiate
    addi x28, x0, -1        # x28 = 0xFFFFFFFF
    xori x31, x28, -2048    # x31 = 0x000007FF

    # Test XORI entre positif et négatif
    addi x28, x0, 0x555     # x28 = 0x555
    xori x31, x28, -1       # x31 = 0xFFFFFAAA

    # Test XORI avec combinaison de bits
    addi x28, x0, 0x101     # x28 = 0x101
    xori x31, x28, 0x010    # x31 = 0x111

# max_cycle 200
# pout_start
# 00000000
# 00000000
# 000007ff
