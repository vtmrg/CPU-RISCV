# TAG = add
    .text

    # Test ADD avec zéro (0 + 0)
    addi x30, x0, 0        # x30 = 0
    addi x29, x0, 0        # x29 = 0
    add  x31, x30, x29     # x31 = 0

    # Test ADD positif + positif
    addi x30, x0, 10       # x30 = 10
    addi x29, x0, 25       # x29 = 25
    add  x31, x30, x29     # x31 = 35
    
    # Test ADD positif + negatif
    addi x30, x0, 1000     # x30 = 1000
    addi x29, x0, -500     # x29 = -500
    add  x31, x30, x29     # x31 =  500

    # Test ADD negatif + negatif
    addi x30, x0, -1234    # x30 = -1234
    addi x29, x0, -800     # x29 = -800
    add  x31, x30, x29     # x31 = -2034

    # Test ADD valeur maximale immédiate
    addi x30, x0, 2047     # x30 = +2047
    addi x29, x0, 2047    # x29 = 2047
    add  x31, x30, x29     # x31 = 4094 (0xFFE)

    # Test ADD valeur minimale immédiate
    addi x30, x0, -2048    # x30 = -2048
    addi x29, x0, -2048    # x29 = -2048
    add  x31, x30, x29     # x31 = -4096 (0xFFFFF000)

    # Test ADD positif + valeur minimale immédiate
    addi x30, x0, 2047     # x30 = 2047
    add  x31, x30, x29     # x31 = 2047-2048=-1


    # Test ADD avec lui-même (x + x)
    addi x30, x0, 1     # x30 = 1
    add  x31, x30, x30  # x31 = 0x2

# max_cycle 200
# pout_start
# 00000000
# 00000023
# 000001f4
# fffff80e
# 00000ffe
# fffff000
# ffffffff
# 00000002
# pout_end





