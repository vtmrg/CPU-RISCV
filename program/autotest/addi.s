# TAG = addi
    .text

    addi x31, x0, 0        # x31 = 0
    addi x31, x31, 0       # x31 = 0
    addi x31, x31, 4       # x31 = 4
    addi x31, x31, 5       # x31 = 9
    addi x31, x31, -10     # x31 = -1

    addi x31, x0, 5        # x31 = 5
    addi x31, x31, -5      # x31 = 0

    addi x31, x0, 2047     # x31 = 2047
    addi x31, x31, -2048   # x31 = -1

    addi x31, x0, 123      # x31 = 123
    addi x31, x0, -123     # x31 = -123

# max_cycle 200
# pout_start
# 00000000
# 00000000
# 00000004
# 00000009
# ffffffff
# 00000005
# 00000000
# 000007ff
# ffffffff
# 0000007b
# pout_end



