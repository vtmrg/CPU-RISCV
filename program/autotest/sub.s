# TAG = sub
    .text

    # Test SUB avec zéro (0 - 0)
    addi x30, x0, 0        # x30 = 0
    addi x29, x0, 0        # x29 = 0
    sub  x31, x30, x29     # x31 = 0

    # Test SUB positif - positif (plus petit)
    addi x30, x0, 10       # x30 = 10
    addi x29, x0, 4        # x29 = 4
    sub  x31, x30, x29     # x31 = 6

    # Test SUB positif - positif (plus grand)
    addi x30, x0, 4        # x30 = 4
    addi x29, x0, 10       # x29 = 10
    sub  x31, x30, x29     # x31 = -6

    # Test SUB positif - négatif
    addi x30, x0, 1234     # x30 = 1234
    addi x29, x0, -1000    # x29 = -1000
    sub  x31, x30, x29     # x31 = 2234

    # Test SUB négatif - positif
    addi x30, x0, -500     # x30 = -500
    addi x29, x0, 300      # x29 = 300
    sub  x31, x30, x29     # x31 = -800

    # Test SUB négatif - négatif
    addi x30, x0, -2000    # x30 = -2000
    addi x29, x0, -100     # x29 = -100
    sub  x31, x30, x29     # x31 = -1900
    
    # retiurner x31 a zero
    addi x30, x0, 0        # x30 = 0
    addi x29, x0, 0        # x29 = 0
    sub  x31, x30, x29     # x31 = 0

    # Test SUB valeur maximale immédiate
    addi x30, x0, 2047     # x30 = 2047
    addi x29, x0, -2048    # x29 = -2048
    sub  x31, x30, x29     # x31 = -4095 = 0xFFF

    # Test SUB valeur minimale immédiate
    addi x30, x0, -2048    # x30 = -2048# 00000000
    addi x29, x0, 2047     # x29 = 2047
    sub  x31, x30, x29     # x31 = -4095 = 0xFFFFF001

    # Test SUB avec lui-même (x - x = 0)
    addi x30, x0, 999      # x30 = 999
    sub  x31, x30, x30     # x31 = 0

# max_cycle 200
# pout_start
# 00000000
# 00000006
# fffffffa
# 000008ba
# fffffce0
# fffff894
# 00000000
# 00000fff
# fffff001
# 00000000
# pout_end
