# TAG = sltiu
    .text

    addi x31, x0, 0

    # Test SLTIU : 0 < 0 → faux
    addi x30, x0, 0
    sltiu x31, x30, 0            # x31 = 0

    # Test SLTIU : 5 < 10 → vrai
    addi x30, x0, 5
    sltiu x31, x30, 10           # x31 = 1

    # Test SLTIU : -1 < 1 → faux (non signé)
    addi x30, x0, -1             # 0xFFFFFFFF
    sltiu x31, x30, 1            # x31 = 0

    # Test SLTIU : 1 < -1 → vrai (non signé)
    addi x30, x0, 1
    sltiu x31, x30, -1           # x31 = 1

    # Test SLTIU : valeur limite
    addi x30, x0, 0
    sltiu x31, x30, -2048        # x31 = 1

# max_cycle 200
# pout_start
# 00000000
# 00000000
# 00000001
# 00000000
# 00000001
# 00000001
# pout_end
