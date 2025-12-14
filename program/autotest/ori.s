# TAG = ori
    .text

    # Test ORI avec zéro
    addi x28, x0, 0         # x28 = 0
    ori  x31, x28, 0        # x31 = 0

    # Test ORI avec valeur positive maximale immédiate
    addi x28, x0, 0         # x28 = 0
    ori  x31, x28, 2047     # x31 = 0x7FF

    # Test ORI avec valeur négative maximale immédiate
    addi x28, x0, 0         # x28 = 0
    ori  x31, x28, -2048    # x31 = 0xFFFFF800

    # Test ORI entre positif et négatif
    addi x28, x0, 0x100     # x28 = 0x100
    ori  x31, x28, -1       # x31 = 0xFFFFFFFF

    # Test ORI avec combinaison de bits
    addi x28, x0, 0x101     # x28 = 0x101
    ori  x31, x28, 0x010    # x31 = 0x111

# max_cycle 200
# pout_start
# 00000000
# 000007ff
# fffff800
# ffffffff
# 00000111
# pout_end
