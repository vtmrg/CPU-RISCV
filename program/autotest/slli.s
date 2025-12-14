# TAG = slli
    .text

    addi x31, x0, 0

    # décalage nul
    addi x30, x0, 5
    slli x31, x30, 0            # 5 << 0 = 5

    # décalage simple
    slli x31, x30, 1            # 10
    slli x31, x30, 3            # 40

    # négatif
    addi x30, x0, -1
    slli x31, x30, 4            # FFFFFFF0

    # limite
    addi x30, x0, 1
    slli x31, x30, 31           # 0x80000000

# max_cycle 200
# pout_start
# 00000000
# 00000005
# 0000000a
# 00000028
# fffffff0
# 80000000
# pout_end
