# TAG = sra
    .text

    addi x31, x0, 0              # x31 = 0

    # décalage nul
    addi x30, x0, 32             # x30 = 32
    addi x29, x0, 0              # shift = 0
    sra  x31, x30, x29           # x31 = 32

    # décalage simple positif
    addi x29, x0, 1
    sra  x31, x30, x29           # x31 = 16

    # SRA sur négatif → propagation signe
    addi x30, x0, -1             # x30 = 0xFFFFFFFF
    addi x29, x0, 4
    sra  x31, x30, x29           # x31 = 0xFFFFFFFF

    # Dépassement 32 bits
    addi x29, x0, 32             # shift = 0
    sra  x31, x30, x29           # x31 = 0xFFFFFFFF

    addi x29, x0, 33             # shift = 1
    sra  x31, x30, x29           # x31 = 0xFFFFFFFF

    addi x29, x0, 31             # shift = 31
    sra  x31, x30, x29           # x31 = 0xFFFFFFFF

    # Valeur positive
    addi x30, x0, 1024           # 1024
    addi x29, x0, 5
    sra  x31, x30, x29           # 1024 >> 5 = 32

# max_cycle 200
# pout_start
# 00000000
# 00000020
# 00000010
# ffffffff
# ffffffff
# ffffffff
# ffffffff
# 00000020
# pout_end
