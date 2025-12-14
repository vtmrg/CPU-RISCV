# TAG = srli
    .text

    addi x31, x0, 0

    # décalage nul
    addi x30, x0, 32
    srli x31, x30, 0            # 32

    srli x31, x30, 1            # 16
    srli x31, x30, 5            # 1

    # valeur négative → shift logique
    addi x30, x0, -1
    srli x31, x30, 4            # 0x0FFFFFFF

    # extrêmes
    srli x31, x30, 31           # 1

# max_cycle 200
# pout_start
# 00000000
# 00000020
# 00000010
# 00000001
# 0fffffff
# 00000001
# pout_end
