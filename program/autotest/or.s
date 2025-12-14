# TAG = or
    .text


    # Initialisation
    addi x31, x0, 0            # x31 = 0

    # Test OR avec zéro
    addi x30, x0, 0            # x30 = 0
    or   x31, x31, x30         # x31 = 0

    # Test OR avec valeur positive maximale immédiate
    addi x30, x0, 2047         # x30 = 2047
    addi x28, x0, 0            # x31 = 0
    or   x31, x28, x30         # x31 = 0x7FF (2047)

    # Test OR avec valeur négative maximale immédiate
    addi x28, x0, -2048        # x31 = 0xFFFFF800
    addi x30, x0, -1           # x30 = 0xFFFFFFFF
    or   x31, x28, x30         # x31 = 0xFFFFFFFF (-1)

    # Test OR avec combinaison de bits
    addi x28, x0, 0x101      # x31 = 0xF0F
    addi x30, x0, 0x010       # x30 = 0x0F0
    or   x31, x28, x30         # x31 = 0x111

    # Test OR avec lui-même
    addi x28, x0, 1234         # x31 = 1234
    or   x31, x28, x28         # x31 = 1234

# max_cycle 200
# pout_start
# 00000000
# 00000000
# 000007ff
# ffffffff
# 00000111
# 000004d2
# pout_end


