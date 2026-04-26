# TAG = slt
    .text

    addi x31, x0, 0              # valeur initiale

    # Test SLT : 0 < 0 → faux
    addi x30, x0, 0
    addi x29, x0, 0
    slt  x28, x30, x29           # x31 = 0
    addi x31,x28,0

    # Test SLT : positif < positif → vrai
    addi x30, x0, 5
    addi x29, x0, 10
    slt  x31, x30, x29           # x31 = 1

    # Test SLT : positif < négatif → faux
    addi x30, x0, 10
    addi x29, x0, -5
    slt  x31, x30, x29           # x31 = 0

    # Test SLT : négatif < positif → vrai
    addi x30, x0, -5
    addi x29, x0, 10
    slt  x31, x30, x29           # x31 = 1

    # Test SLT : négatif < négatif → vrai
    addi x30, x0, -20
    addi x29, x0, -10
    slt  x31, x30, x29           # x31 = 1

    # Test SLT : valeurs limites
    addi x30, x0, -2048
    addi x29, x0, 2047
    slt  x31, x30, x29           # x31 = 1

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


