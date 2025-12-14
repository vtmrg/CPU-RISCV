# TAG = srai
    .text

    addi x31, x0, 0

    # décalage nul
    addi x30, x0, 32
    srai x31, x30, 0            # 32

    # décalage simple
    srai x31, x30, 1            # 16
    srai x31, x30, 5            # 1

    # négatif → propagation du signe
    addi x30, x0, -1
    srai x31, x30, 4            # 0xFFFFFFFF

    # extrême
    srai x31, x30, 31           # 0xFFFFFFFF

# max_cycle 200
# pout_start
# 00000000
# 00000020
# 00000010
# 00000001
# ffffffff
# ffffffff
# pout_end
