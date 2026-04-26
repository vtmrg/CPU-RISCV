# TAG = sltu
    .text

    addi x31, x0, 0

    # Test SLTU : 0 < 0 → faux
    addi x30, x0, 0
    addi x29, x0, 0
    sltu x31, x30, x29           # x31 = 0

    # Test SLTU : 5 < 10 → vrai
    addi x30, x0, 5
    addi x29, x0, 10
    sltu x31, x30, x29           # x31 = 1

    # Test SLTU : -1 < 1 → faux (non signé)
    addi x30, x0, -1             # 0xFFFFFFFF
    addi x29, x0, 1
    sltu x31, x30, x29           # x31 = 0

    # Test SLTU : 1 < -1 → vrai (non signé)
    addi x30, x0, 1
    addi x29, x0, -1
    sltu x31, x30, x29           # x31 = 1

    # Test SLTU : valeurs limites
    addi x30, x0, 0
    addi x29, x0, -2048          # 0xFFFFF800
    sltu x31, x30, x29           # x31 = 1

# max_cycle 200
# pout_start
# 00000000
# 00000000
# 00000001
# 00000000
# 00000001
# 00000001
# pout_end

