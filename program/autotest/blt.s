# TAG = blt
    .text

    addi x31, x0, 0

    # Test BLT : 0 < 0 (non pris)
    addi x30, x0, 0
    addi x29, x0, 0
    addi x31, x0, 1
    blt  x30, x29, BLT1
    addi x31, x0, 2              # non pris
BLT1:

    # Test BLT : positif < positif (pris)
    addi x30, x0, 5
    addi x29, x0, 10
    addi x31, x0, 3
    blt  x30, x29, BLT2
    addi x31, x0, 4
BLT2:
    addi x31, x0, 5              # pris

    # Test BLT : négatif < positif (pris)
    addi x30, x0, -10
    addi x29, x0, 10
    addi x31, x0, 6
    blt  x30, x29, BLT3
    addi x31, x0, 7
BLT3:
    addi x31, x0, 8              # pris

    # Test BLT : négatif < négatif (pris)
    addi x30, x0, -20
    addi x29, x0, -10
    addi x31, x0, 9
    blt  x30, x29, BLT4
    addi x31, x0, 10
BLT4:
    addi x31, x0, 11             # pris

    # Test BLT : valeurs limites
    addi x30, x0, -2048
    addi x29, x0, 2047
    addi x31, x0, 12
    blt  x30, x29, BLT5
    addi x31, x0, 13
BLT5:
    addi x31, x0, 14             # pris

# max_cycle 200
# pout_start
# 00000000
# 00000001
# 00000002
# 00000003
# 00000005
# 00000006
# 00000008
# 00000009
# 0000000b
# 0000000c
# 0000000e
# pout_end


