# TAG = and
    .text

    # Initialisation
    addi x31, x0, 0            # x31 = 0

    # Test AND avec zéro
    addi x30, x0, 0            # x30 = 0
    and  x31, x31, x30         # x31 = 0

    # Test AND avec valeur maximale positive immédiate
    addi x30, x0, 2047         # x30 = 2047
    addi x28, x0, -1           # x31 = 0xFFFFFFFF
    and  x31, x28, x30         # x31 = 0x7FF (2047)

    # Test AND avec valeur maximale négative immédiate
    addi x28, x0, -2048        # x31 = 0xFFFFF800
    addi x30, x0, -1           # x30 = 0xFFFFFFFF
    and  x31, x28, x30         # x31 = 0xFFFFF800 (-2048)

    # Test AND avec combinaison de bits
    addi x28, x0, 0x101      # x31 = 0x0F0F
    addi x30, x0, 0x010       # x30 = 0xF0F0
    and  x31, x28, x30         # x31 = 0x0000

    # Test AND avec lui-même
    addi x28, x0, 1234         # x31 = 1234
    and  x31, x28, x28         # x31 = 1234

# max_cycle 500
# pout_start
# 00000000
# 00000000
# 000007ff
# fffff800
# 00000000
# 000004d2
# pout_end



