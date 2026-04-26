# TAG = bge
    .text

    addi x31, x0, 0

    # Test BGE : 0 >= 0 (pris)
    addi x30, x0, 0
    addi x29, x0, 0
    addi x31, x0, 1
    bge  x30, x29, BGE1
    addi x31, x0, 2
BGE1:
    addi x31, x0, 3              # pris

    # Test BGE : positif >= positif (pris)
    addi x30, x0, 10
    addi x29, x0, 5
    addi x31, x0, 4
    bge  x30, x29,BGE2
    addi x31, x0, 5
BGE2:
    addi x31, x0, 6              # pris

    # Test BGE : négatif >= négatif (pris)
    addi x30, x0, -10
    addi x29, x0, -20
    addi x31, x0, 7
    bge  x30, x29, BGE3
    addi x31, x0, 8
BGE3:
    addi x31, x0, 9              # pris

    # Test BGE : positif >= négatif (pris)
    addi x30, x0, 10
    addi x29, x0, -10
    addi x31, x0, 10
    bge  x30, x29, BGE4
    addi x31, x0, 11
BGE4:
    addi x31, x0, 12             # pris

    # Test BGE : valeurs limites
    addi x30, x0, 2047
    addi x29, x0, -2048
    addi x31, x0, 13
    bge  x30, x29, BGE5
    addi x31, x0, 14
BGE5:
    addi x31, x0, 15             # pris

# max_cycle 200
# pout_start
# 00000000
# 00000001
# 00000003
# 00000004
# 00000006
# 00000007
# 00000009
# 0000000a
# 0000000c
# 0000000d
# 0000000f
# pout_end



