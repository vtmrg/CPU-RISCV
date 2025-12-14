# TAG = srl
    .text

    addi x31, x0, 0              # x31 = 0 (valeur initiale)

    # décalage nul
    addi x30, x0, 32             # x30 = 32
    addi x29, x0, 0              # shift = 0
    srl  x31, x30, x29           # x31 = 32 >> 0 = 32

    # décalage simple
    addi x29, x0, 1              # shift = 1
    srl  x31, x30, x29           # x31 = 32 >> 1 = 16

    addi x29, x0, 5              # shift = 5
    srl  x31, x30, x29           # x31 = 32 >> 5 = 1

    # SRL sur valeur négative → remplissage par zéros
    addi x30, x0, -1             # x30 = 0xFFFFFFFF
    addi x29, x0, 4              # shift = 4
    srl  x31, x30, x29           # x31 = 0x0FFFFFFF

    # Dépassement 32 bits
    addi x30, x0, -1             # x30 = 0xFFFFFFFF
    addi x29, x0, 32             # shift = 32 → shift = 0
    srl  x31, x30, x29           # x31 = 0xFFFFFFFF

    addi x29, x0, 33             # shift = 33 → shift = 1
    srl  x31, x30, x29           # x31 = 0x7FFFFFFF

    addi x29, x0, 63             # shift = 63 → shift = 31
    srl  x31, x30, x29           # x31 = 0x1

    # Valeur positive test
    addi x30, x0, 1024           # x30 = 1024
    addi x29, x0, 5              # shift = 5
    srl  x31, x30, x29           # x31 = 1024 >> 5 = 32

# max_cycle 200
# pout_start
# 00000000
# 00000020
# 00000010
# 00000001
# 0fffffff
# ffffffff
# 7fffffff
# 00000001
# 00000020
# pout_end
