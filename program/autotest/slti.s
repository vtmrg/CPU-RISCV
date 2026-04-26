# TAG = slti
    .text

    addi x31, x0, 0

    # Test SLTI : 0 < 0 → faux
    addi x30, x0, 0
    slti x31, x30, 0             # x31 = 0

    # Test SLTI : positif < positif → vrai
    addi x30, x0, 5
    slti x31, x30, 10            # x31 = 1

    # Test SLTI : positif < négatif → faux
    addi x30, x0, 10
    slti x31, x30, -5            # x31 = 0

    # Test SLTI : négatif < positif → vrai
    addi x30, x0, -5
    slti x31, x30, 10            # x31 = 1

    # Test SLTI : négatif < négatif → vrai
    addi x30, x0, -20
    slti x31, x30, -10           # x31 = 1

    # Test SLTI : valeur limite
    addi x30, x0, -2048
    slti x31, x30, 2047          # x31 = 1

# max_cycle 200
# pout_start
# 00000000
# 00000000
# 00000001
# 00000000
# 00000001
# 00000001
# 00000001
# pout_end


