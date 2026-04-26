# TAG = bne
    .text

    addi x31, x0, 0              # valeur initiale

    # Test BNE : 0 != 0 (non pris)
    addi x30, x0, 0
    addi x29, x0, 0
    addi x31, x0, 1
    bne  x30, x29, BNE1
    addi x31, x0, 2              
BNE1:

    # Test BNE : positif != positif (pris)
    addi x30, x0, 10
    addi x29, x0, 20
    addi x31, x0, 3
    bne  x30, x29, BNE2
    addi x31, x0, 4
BNE2:
    addi x31, x0, 5              # pris

    # Test BNE : négatif != négatif (pris)
    addi x30, x0, -10
    addi x29, x0, -20
    addi x31, x0, 6
    bne  x30, x29, BNE3
    addi x31, x0, 7
BNE3:
    addi x31, x0, 8              # pris

    # Test BNE : positif != négatif (pris)
    addi x30, x0, 50
    addi x29, x0, -50
    addi x31, x0, 9
    bne  x30, x29, BNE4
    addi x31, x0, 10
BNE4:
    addi x31, x0, 11             # pris

    # Test BNE : valeurs limites égales (non pris)
    addi x30, x0, 2047
    addi x29, x0, 2047
    addi x31, x0, 12
    bne  x30, x29,BNE5
    addi x31, x0, 13            
BNE5:

# max_cycle 200
# pout_start
# 00000000
# 00000001
# 00000002
# 00000003
# 00000005
# 00000006
# 00000008
# 00000009
# 0000000b
# 0000000c
# 0000000d
# pout_end


