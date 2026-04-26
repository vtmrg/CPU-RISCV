# TAG = bltu
    .text

    addi x31, x0, 0              # valeur initiale

    # Test BLTU : 0 < 0 (non pris)
    addi x30, x0, 0
    addi x29, x0, 0
    addi x31, x0, 1
    bltu x30, x29, L1
    addi x31, x0, 2              # non pris
L1:

    # Test BLTU : 5 < 10 (pris)
    addi x30, x0, 5
    addi x29, x0, 10
    addi x31, x0, 3
    bltu x30, x29, L2
    addi x31, x0, 4
L2:
    addi x31, x0, 5              # pris

    # Test BLTU : -1 < 1 (non signé) → FAUX
    addi x30, x0, -1             # 0xFFFFFFFF
    addi x29, x0, 1
    addi x31, x0, 6
    bltu x30, x29, L3
    addi x31, x0, 7              # non pris
L3:

    # Test BLTU : 1 < -1 (non signé) → VRAI
    addi x30, x0, 1
    addi x29, x0, -1             # 0xFFFFFFFF
    addi x31, x0, 8
    bltu x30, x29, L4
    addi x31, x0, 9
L4:
    addi x31, x0, 10             # pris

    # Test BLTU : valeurs limites
    addi x30, x0, 0
    addi x29, x0, -2048          # 0xFFFFF800
    addi x31, x0, 11
    bltu x30, x29, L5
    addi x31, x0, 12
L5:
    addi x31, x0, 13             # pris

# max_cycle 200
# pout_start
# 00000000
# 00000001
# 00000002
# 00000003
# 00000005
# 00000006
# 00000007
# 00000008
# 0000000a
# 0000000b
# 0000000d
# pout_end
