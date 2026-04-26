# TAG = bgeu
    .text

    addi x31, x0, 0              # valeur initiale

    # Test BGEU : 0 >= 0 (pris)
    addi x30, x0, 0
    addi x29, x0, 0
    addi x31, x0, 1
    bgeu x30, x29, L1
    addi x31, x0, 2
L1:
    addi x31, x0, 3              # pris

    # Test BGEU : 10 >= 5 (pris)
    addi x30, x0, 10
    addi x29, x0, 5
    addi x31, x0, 4
    bgeu x30, x29, L2
    addi x31, x0, 5
L2:
    addi x31, x0, 6              # pris

    # Test BGEU : -1 >= 1 (non signé) → VRAI
    addi x30, x0, -1             # 0xFFFFFFFF
    addi x29, x0, 1
    addi x31, x0, 7
    bgeu x30, x29, L3
    addi x31, x0, 8
L3:
    addi x31, x0, 9              

    # Test BGEU : 1 >= -1 (non signé) → FAUX
    addi x30, x0, 1
    addi x29, x0, -1
    addi x31, x0, 10
    bgeu x30, x29, L4
    addi x31, x0, 11             
L4:

    # Test BGEU : valeurs limites
    addi x30, x0, -2048          # 0xFFFFF800
    addi x29, x0, 2047
    addi x31, x0, 12
    bgeu x30, x29, L5
    addi x31, x0, 13
L5:
    addi x31, x0, 14             
# max_cycle 200
# pout_start
# 00000000
# 00000001
# 00000003
# 00000004
# 00000006
# 00000007
# 00000009
# 0000000a
# 0000000b
# 0000000c
# 0000000e
# pout_end
