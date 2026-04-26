# TAG = beq
    .text

    addi x31, x0, 0              # x31 = 0 (valeur initiale)

    # Test BEQ : 0 == 0 (branche prise)
    addi x30, x0, 0              # x30 = 0
    addi x29, x0, 0              # x29 = 0
    addi x31, x0, 1              # valeur par défaut
    beq  x30, x29, L1
    addi x31, x0, 2              # non pris
L1:
    addi x31, x0, 3              # pris → x31 = 3

    # Test BEQ : positif == positif
    addi x30, x0, 123            # x30 = 123
    addi x29, x0, 123            # x29 = 123
    addi x31, x0, 4
    beq  x30, x29, L2
    addi x31, x0, 5
L2:
    addi x31, x0, 6              # pris → x31 = 6

    # Test BEQ : positif != positif
    addi x30, x0, 10
    addi x29, x0, 20
    addi x31, x0, 7
    beq  x30, x29, L3
    addi x31, x0, 8              # non pris → x31 = 8
L3:

    # Test BEQ : négatif == négatif
    addi x30, x0, -100
    addi x29, x0, -100
    addi x31, x0, 9
    beq  x30, x29, L4
    addi x31, x0, 10
L4:
    addi x31, x0, 11             # pris → x31 = 11

    # Test BEQ : négatif != négatif
    addi x30, x0, -50
    addi x29, x0, -60
    addi x31, x0, 12
    beq  x30, x29, L5
    addi x31, x0, 13             # non pris → x31 = 13
L5:

    # Test BEQ : positif vs négatif
    addi x30, x0, 50
    addi x29, x0, -50
    addi x31, x0, 14
    beq  x30, x29, L6
    addi x31, x0, 15            
L6:

    # Test BEQ : valeurs limites immédiates
    addi x30, x0, 2047
    addi x29, x0, 2047
    addi x31, x0, 16
    beq  x30, x29, L7
    addi x31, x0, 17
L7:
    addi x31, x0, 18             # pris → x31 = 18

    addi x30, x0, -2048
    addi x29, x0, 2047
    addi x31, x0, 19
    beq  x30, x29, L8
    addi x31, x0, 20            
L8:

# max_cycle 200
# pout_start
# 00000000
# 00000001
# 00000003
# 00000004
# 00000006
# 00000007
# 00000008
# 00000009
# 0000000b
# 0000000c
# 0000000d
# 0000000e
# 0000000f
# 00000010
# 00000012
# 00000013
# 00000014
# pout_end

