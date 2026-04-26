
# TAG = lw
    .text

    addi x31, x0, 0              # x31 = 0 (valeur initiale)

    # --- Préparer base mémoire ---
    lui  x30, 1             # x30 = 0x10000000 (base mémoire)

    # --- Test 1 : store + load valeur positive ---
    addi x29, x0, 5              # x29 = 5
    sw   x29, 100(x30)             # MEM[0x10000000] = 5
    lw   x31, 100(x30)             # x31 = 5

    # --- Test 2 : store + load valeur négative ---
    addi x29, x0, -10            # x29 = -10
    sw   x29, 100(x30)             # MEM[0x10000004] = -10
    lw   x31, 100(x30)             # x31 = -10

    # --- Test 3 : store + load zéro ---
    addi x29, x0, 0
    sw   x29, 100(x30)
    lw   x31, 100(x30)             # x31 = 0

    # --- Test 4 : store + load valeur maximale 32 bits ---
    addi x29, x0, 2047           # on ne peut mettre que 12 bits dans addi, donc on fait +lui pour les grands nombres
    lui  x29, 0xFFFFF             # x29 = 0xFFFFF800
    sw   x29, 100(x30)
    lw   x31, 100(x30)            # x31 = 0xFFFFF800

    # --- Test 5 : store + load valeur minimale 32 bits ---
    addi x29, x0, -2048           # x29 = 0xFFFFF800
    sw   x29, 100(x30)
    lw   x31, 100(x30)             # x31 = 0xFFFFF800


# max_cycle 200
# pout_start
# 00000000
# 00000005
# fffffff6
# 00000000
# FFFFF000
# FFFFF800
# pout_end





